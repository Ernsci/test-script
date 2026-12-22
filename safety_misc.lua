--[[
	AZ-AOTR :: Safety / Misc test script
	Run in an executor while in Attack on Titan: Revolution.

	Features:
	- Anti-grab / escape helpers (detect common grabbed states, remove grab constraints/welds, unsit)
	- Auto unstuck (when not moving / stuck in place too long)
	- Anti-AFK
	- Manual keybinds (configurable)

	Controls (defaults):
	- RightShift: toggle safety features
	- F: force escape attempt
	- G: unstuck/teleport to safe height
	- H: toggle anti-grab

	Globals:
	- _G.AOTR_SAFETY = true/false
	- _G.AOTR_ANTIGRAB = true/false
	- _G.AOTR_UNSTUCK_NOW()
	- _G.AOTR_ESCAPE_NOW()
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local VIM = game:GetService("VirtualInputManager")

local LP = Players.LocalPlayer

_G.AOTR_SAFETY = _G.AOTR_SAFETY ~= false
_G.AOTR_ANTIGRAB = _G.AOTR_ANTIGRAB ~= false

local CONFIG = {
	Debug = true,

	-- Keybinds
	ToggleSafetyKey = Enum.KeyCode.RightShift,
	EscapeKey = Enum.KeyCode.F,
	UnstuckKey = Enum.KeyCode.G,
	ToggleAntiGrabKey = Enum.KeyCode.H,

	-- Anti-AFK
	AntiAFK = true,

	-- Anti-grab
	AntiGrab = true,
	AutoEscapeWhenGrabbed = true,
	BreakGrabWelds = true,
	DisableSit = true,
	EscapeCooldown = 0.75,

	-- Unstuck
	AutoUnstuck = true,
	StuckSeconds = 4.0,
	StuckMoveDistance = 2.5,
	UnstuckCooldown = 5.0,
	UnstuckHeight = 120, -- teleport up by this much when stuck
}

local state = {
	running = false,
	lastEscape = 0,
	lastUnstuck = 0,
	lastPos = nil,
	lastMovedAt = os.clock(),
	lastNoclip = false,
}

local function log(...) if CONFIG.Debug then print("[AOTR-Safety]", ...) end end
local function warnf(...) warn("[AOTR-Safety]", ...) end
local function now() return os.clock() end

local function char() return LP and LP.Character end
local function hum(c) c = c or char(); return c and c:FindFirstChildOfClass("Humanoid") end
local function root(c) c = c or char(); return c and c:FindFirstChild("HumanoidRootPart") end

-- Anti-AFK ------------------------------------------------------------------

local antiAfkConn
local function setupAntiAfk()
	if antiAfkConn then antiAfkConn:Disconnect(); antiAfkConn = nil end
	if not CONFIG.AntiAFK then return end
	if not LP then return end
	antiAfkConn = LP.Idled:Connect(function()
		pcall(function()
			local vu = game:GetService("VirtualUser")
			vu:Button2Down(Vector2.new(0,0), Workspace.CurrentCamera.CFrame)
			task.wait(0.05)
			vu:Button2Up(Vector2.new(0,0), Workspace.CurrentCamera.CFrame)
		end)
		pcall(function()
			VIM:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
			task.wait(0.03)
			VIM:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
		end)
		log("anti-afk nudged")
	end)
end

-- Grab detection / escape ---------------------------------------------------

local function looksLikeGrabInstance(obj)
	if not obj then return false end
	local n = string.lower(obj.Name)
	if string.find(n, "grab", 1, true) then return true end
	if string.find(n, "hold", 1, true) and (obj:IsA("WeldConstraint") or obj:IsA("Weld") or obj:IsA("Motor6D")) then return true end
	return false
end

local function isGrabbed()
	local c = char()
	local h = hum(c)
	local r = root(c)
	if not c or not h or not r then return false, "no-character" end

	local pg = LP and LP:FindFirstChildOfClass("PlayerGui")
	local ui = pg and (pg:FindFirstChild("Interface") or pg)
	local buttons = ui and ui:FindFirstChild("Buttons")
	if buttons and #buttons:GetChildren() > 0 then
		return true, "escape-prompt"
	end

	local parent = c.Parent
	if parent and parent ~= Workspace and string.find(string.lower(parent.Name), "titan", 1, true) then
		return true, "parented-to-titan"
	end

	for _, d in ipairs(r:GetChildren()) do
		if (d:IsA("WeldConstraint") or d:IsA("Weld") or d:IsA("Motor6D") or d:IsA("AlignPosition") or d:IsA("AlignOrientation")) and looksLikeGrabInstance(d) then
			return true, "grab-constraint:" .. d.Name
		end
		if d:IsA("WeldConstraint") or d:IsA("Weld") then
			local p0 = d.Part0
			local p1 = d.Part1
			local other = (p0 == r and p1) or (p1 == r and p0) or nil
			local titans = Workspace:FindFirstChild("Titans")
			if other and titans and other:IsDescendantOf(titans) then
				return true, "weld-to-titan:" .. tostring(other:GetFullName())
			end
			if other and not other:IsDescendantOf(c) then
				return true, "external-weld:" .. tostring(other.Name)
			end
		end
	end

	local st = h:GetState()
	if st == Enum.HumanoidStateType.Physics and h.Sit == true then
		return true, "sit-physics"
	end
	return false, "none"
end

local function breakGrabConstraints()
	local c = char()
	local r = root(c)
	if not c or not r then return 0 end
	local removed = 0
	for _, d in ipairs(c:GetDescendants()) do
		if d:IsA("WeldConstraint") or d:IsA("Weld") or d:IsA("Motor6D") or d:IsA("BallSocketConstraint") or d:IsA("HingeConstraint") then
			local shouldRemove = looksLikeGrabInstance(d)
			-- also remove welds linking HRP to titan parts
			if not shouldRemove and (d:IsA("WeldConstraint") or d:IsA("Weld")) then
				local p0 = d.Part0
				local p1 = d.Part1
				local other = (p0 == r and p1) or (p1 == r and p0) or nil
				local titans = Workspace:FindFirstChild("Titans")
				if other and titans and other:IsDescendantOf(titans) then
					shouldRemove = true
				end
			end
			if shouldRemove then
				pcall(function() d:Destroy() end)
				removed += 1
			end
		end
	end
	return removed
end

local function pressEscapePrompts()
	local pg = LP and LP:FindFirstChildOfClass("PlayerGui")
	local ui = pg and (pg:FindFirstChild("Interface") or pg)
	local buttons = ui and ui:FindFirstChild("Buttons")
	if not buttons then return 0 end
	local pressed = 0
	for _,v in ipairs(buttons:GetChildren()) do
		if v and v.Name ~= "" then
			local keyName = string.sub(tostring(v.Name), 1, 1)
			local keyCode = Enum.KeyCode[keyName]
			if keyCode then
				pcall(function() VIM:SendKeyEvent(true, keyCode, false, game); task.wait(0.03); VIM:SendKeyEvent(false, keyCode, false, game) end)
				pressed += 1
			end
		end
	end
	return pressed
end

local function doEscape(reason)
	if (now() - state.lastEscape) < CONFIG.EscapeCooldown then return false end
	state.lastEscape = now()

	local c = char()
	local h = hum(c)
	local r = root(c)
	if not c or not h or not r then return false end

	local pressed = pressEscapePrompts()
	log("escape attempt:", tostring(reason), "pressedPrompts=", pressed)

	if CONFIG.DisableSit then
		pcall(function() h.Sit = false; h.PlatformStand=false end)
		pcall(function() h.Jump = true end)
		pcall(function() h:ChangeState(Enum.HumanoidStateType.Jumping) end)
		pcall(function() h:ChangeState(Enum.HumanoidStateType.GettingUp) end)
	end

	local removed = 0
	if CONFIG.BreakGrabWelds then
		removed = breakGrabConstraints()
	end

	pcall(function()
		r.CFrame = r.CFrame + Vector3.new(0, 12, 0)
		r.AssemblyLinearVelocity = Vector3.new(0, 30, 0)
	end)

	task.spawn(function()
		for _=1,8 do
			pressEscapePrompts()
			local cc=char(); local hh=hum(cc); local rr=root(cc)
			if hh then pcall(function() hh.Sit=false; hh.PlatformStand=false; hh:ChangeState(Enum.HumanoidStateType.GettingUp) end) end
			if CONFIG.BreakGrabWelds then breakGrabConstraints() end
			if rr then pcall(function() rr.AssemblyLinearVelocity = Vector3.new(0,20,0) end) end
			task.wait(0.08)
		end
	end)

	log("escape done. removed constraints:", removed)
	return true
end

_G.AOTR_ESCAPE_NOW = function() return doEscape("manual") end

-- Unstuck -------------------------------------------------------------------

local function doUnstuck(reason)
	if (now() - state.lastUnstuck) < CONFIG.UnstuckCooldown then return false end
	state.lastUnstuck = now()

	local c = char()
	local r = root(c)
	local h = hum(c)
	if not c or not r then return false end

	local up = tonumber(CONFIG.UnstuckHeight) or 120
	pcall(function()
		r.CFrame = r.CFrame + Vector3.new(0, up, 0)
		r.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
	end)
	pcall(function()
		if h then
			h.Sit = false
			h.PlatformStand = false
			h:ChangeState(Enum.HumanoidStateType.GettingUp)
		end
	end)
	log("unstuck:", tostring(reason), "moved up", up)
	return true
end

_G.AOTR_UNSTUCK_NOW = function() return doUnstuck("manual") end

local function updateUnstuck()
	if not CONFIG.AutoUnstuck then return end
	local r = root()
	if not r then return end

	local pos = r.Position
	if not state.lastPos then
		state.lastPos = pos
		state.lastMovedAt = now()
		return
	end

	local moved = (pos - state.lastPos).Magnitude
	if moved >= CONFIG.StuckMoveDistance then
		state.lastPos = pos
		state.lastMovedAt = now()
		return
	end

	-- only unstuck if character is alive and not intentionally idle in menu
	local h = hum()
	if not h or h.Health <= 0 then return end

	if (now() - state.lastMovedAt) >= CONFIG.StuckSeconds then
		doUnstuck("no-movement")
		state.lastPos = root() and root().Position or pos
		state.lastMovedAt = now()
	end
end

-- Input ---------------------------------------------------------------------

UIS.InputBegan:Connect(function(input, gp)
	if gp then return end
	if input.KeyCode == CONFIG.ToggleSafetyKey then
		_G.AOTR_SAFETY = not _G.AOTR_SAFETY
		log("AOTR_SAFETY =", _G.AOTR_SAFETY)
	elseif input.KeyCode == CONFIG.ToggleAntiGrabKey then
		_G.AOTR_ANTIGRAB = not _G.AOTR_ANTIGRAB
		CONFIG.AntiGrab = _G.AOTR_ANTIGRAB
		log("AOTR_ANTIGRAB =", _G.AOTR_ANTIGRAB)
	elseif input.KeyCode == CONFIG.EscapeKey then
		doEscape("keybind")
	elseif input.KeyCode == CONFIG.UnstuckKey then
		doUnstuck("keybind")
	end
end)

-- Main ----------------------------------------------------------------------

if _G.__AOTR_SAFETY_RUNNING then
	log("already running")
	return
end
_G.__AOTR_SAFETY_RUNNING = true

setupAntiAfk()
log("loaded. SAFETY=", _G.AOTR_SAFETY, "ANTIGRAB=", _G.AOTR_ANTIGRAB)
log("Keys: RightShift toggle safety, H toggle anti-grab, F escape, G unstuck")

task.spawn(function()
	while _G.__AOTR_SAFETY_RUNNING do
		local ok, err = pcall(function()
			if not _G.AOTR_SAFETY then return end

			-- keep anti-afk hook alive/configured
			if CONFIG.AntiAFK and not antiAfkConn then
				setupAntiAfk()
			end

			local h = hum()
			if h and _G.AOTR_ANTIGRAB then
				local grabbed, reason = isGrabbed()
				if grabbed then
					log("grab detected:", reason)
					if CONFIG.AutoEscapeWhenGrabbed then
						doEscape(reason)
					end
				end
			end

			updateUnstuck()
		end)
		if not ok then warnf("loop error:", err) end
		task.wait(0.25)
	end
end)

return { Config = CONFIG, State = state, EscapeNow = _G.AOTR_ESCAPE_NOW, UnstuckNow = _G.AOTR_UNSTUCK_NOW }
