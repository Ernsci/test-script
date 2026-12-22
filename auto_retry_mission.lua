--[[
	AZ-AOTR :: Auto Retry / Mission Flow test script
	Run in an executor while in Attack on Titan: Revolution.

	What it does:
	- Detects mission end (Interface.Rewards visible)
	- Auto retries mission (click Retry button / optional remote)
	- Optional: leaves after X missions, or returns to lobby
	- Basic mission rejoin/start flow from lobby/title screen

	Controls:
	- _G.AOTR_AUTO_RETRY = true/false
	- _G.AOTR_RETRY_NOW() force retry click
	- RightCtrl toggles auto retry
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UIS = game:GetService("UserInputService")
local VIM = game:GetService("VirtualInputManager")

local LP = Players.LocalPlayer

_G.AOTR_AUTO_RETRY = _G.AOTR_AUTO_RETRY ~= false

local CONFIG = {
	CheckInterval = 0.5,
	RetryDelay = 1.0,          -- wait before clicking retry after rewards appear
	RetryCooldown = 3.0,
	UseRetryRemote = false,    -- also try GET("Functions","Retry","Add")
	AutoLeaveAfterMissions = 0, -- 0 = disabled, else leave after N mission ends
	LeaveAction = "Leave",     -- "Leave" (Leave_2 button) or "Return"
	RejoinFromLobby = false,   -- try to start mission when in lobby (basic)
	LobbyStartDelay = 3.0,
	Debug = true,
}

local state = {
	lastRetry = 0,
	lastRewardsVisible = false,
	missionEnds = 0,
	running = false,
	lastLobbyAction = 0,
}

local function log(...)
	if CONFIG.Debug then print("[AOTR-Retry]", ...) end
end
local function warnf(...)
	warn("[AOTR-Retry]", ...)
end
local function now() return os.clock() end

local function getUI()
	local pg = LP and LP:FindFirstChildOfClass("PlayerGui")
	return pg and (pg:FindFirstChild("Interface") or pg)
end

local function getNode(path)
	local ui = getUI()
	if not ui then return nil end
	local node = ui
	for seg in string.gmatch(path, "[^%.]+") do
		node = node:FindFirstChild(seg)
		if not node then return nil end
	end
	return node
end

local function isVisible(obj)
	if not obj or not obj:IsA("GuiObject") then return false end
	local ok, v = pcall(function() return obj.Visible end)
	return ok and v == true
end

local function clickGui(obj)
	if not obj then return false end
	local ok = pcall(function()
		if typeof(firesignal) == "function" then
			if obj.Activated then firesignal(obj.Activated) end
			if obj.MouseButton1Click then firesignal(obj.MouseButton1Click) end
		end
	end)
	-- fallback VirtualInputManager click
	pcall(function()
		if obj:IsA("GuiButton") then
			local pos = obj.AbsolutePosition
			local size = obj.AbsoluteSize
			local x = pos.X + size.X / 2
			local y = pos.Y + size.Y / 2
			VIM:SendMouseButtonEvent(x, y, 0, true, game, 0)
			task.wait(0.03)
			VIM:SendMouseButtonEvent(x, y, 0, false, game, 0)
		end
	end)
	return ok
end

-- Remotes (optional)
local postRemote, getRemote
local function findRemote(name)
	local rs = ReplicatedStorage
	local assets = rs:FindFirstChild("Assets")
	for _, container in ipairs({ assets and assets:FindFirstChild("Remotes"), rs:FindFirstChild("Remotes") }) do
		if container then
			local r = container:FindFirstChild(name)
			if r and (r:IsA("RemoteEvent") or r:IsA("RemoteFunction")) then return r end
		end
	end
	for _, d in ipairs(rs:GetDescendants()) do
		if d.Name == name and (d:IsA("RemoteEvent") or d:IsA("RemoteFunction")) then return d end
	end
end
local function resolveRemotes()
	postRemote = postRemote or findRemote("POST")
	getRemote = getRemote or findRemote("GET")
	return postRemote, getRemote
end
local function callRemote(remote, ...)
	if not remote then return false end
	local args = table.pack(...)
	local ok = pcall(function()
		if remote:IsA("RemoteFunction") then
			remote:InvokeServer(table.unpack(args, 1, args.n))
		else
			remote:FireServer(table.unpack(args, 1, args.n))
		end
	end)
	return ok
end

local function rewardsVisible()
	local rewards = getNode("Rewards")
	if rewards and rewards:IsA("GuiObject") then
		return isVisible(rewards)
	end
	-- fallback: any visible Rewards screen
	local ui = getUI()
	if not ui then return false end
	local r = ui:FindFirstChild("Rewards", true)
	return r and r:IsA("GuiObject") and isVisible(r)
end

local function findRetryButton()
	local btn = getNode("Rewards.Main.Info.Main.Buttons.Retry")
	if btn then return btn end
	-- fallback by text/name
	local rewards = getNode("Rewards") or (getUI() and getUI():FindFirstChild("Rewards", true))
	if not rewards then return nil end
	for _, d in ipairs(rewards:GetDescendants()) do
		if d:IsA("GuiButton") then
			local name = string.lower(d.Name)
			local text = ""
			pcall(function() text = string.lower(d.Text or "") end)
			if string.find(name, "retry", 1, true) or string.find(text, "retry", 1, true) or string.find(text, "again", 1, true) then
				return d
			end
		end
	end
	return nil
end

local function findLeaveButton()
	local name = CONFIG.LeaveAction == "Return" and "Leave" or "Leave_2"
	local btn = getNode("Rewards.Main.Info.Main.Buttons." .. name) or getNode("Rewards.Main.Info.Main.Buttons.Leave_2") or getNode("Rewards.Main.Info.Main.Buttons.Leave")
	if btn then return btn end
	local rewards = getNode("Rewards") or (getUI() and getUI():FindFirstChild("Rewards", true))
	if not rewards then return nil end
	for _, d in ipairs(rewards:GetDescendants()) do
		if d:IsA("GuiButton") then
			local n = string.lower(d.Name)
			local text = ""
			pcall(function() text = string.lower(d.Text or "") end)
			if string.find(n, "leave", 1, true) or string.find(text, "leave", 1, true) or string.find(text, "return", 1, true) then
				return d
			end
		end
	end
end

local function doRetry()
	if (now() - state.lastRetry) < CONFIG.RetryCooldown then return false, "cooldown" end
	state.lastRetry = now()

	local btn = findRetryButton()
	if btn then
		clickGui(btn)
		log("clicked Retry button:", btn:GetFullName())
	else
		log("Retry button not found")
	end

	if CONFIG.UseRetryRemote then
		resolveRemotes()
		local ok = callRemote(getRemote or postRemote, "Functions", "Retry", "Add")
		log("retry remote sent:", tostring(ok))
	end
	return true
end

_G.AOTR_RETRY_NOW = doRetry

local function inLobby()
	local title = getNode("Title_Screen")
	return title and title:IsA("GuiObject") and isVisible(title)
end

local function tryLobbyStart()
	if not CONFIG.RejoinFromLobby then return end
	if (now() - state.lastLobbyAction) < CONFIG.LobbyStartDelay then return end
	if not inLobby() then return end
	state.lastLobbyAction = now()

	-- Basic lobby flow: click Play if visible
	local play = getNode("Title_Screen.Buttons.Play")
	if play and isVisible(play) then
		clickGui(play)
		log("clicked Title_Screen Play")
	end
end

UIS.InputBegan:Connect(function(input, gp)
	if gp then return end
	if input.KeyCode == Enum.KeyCode.RightControl then
		_G.AOTR_AUTO_RETRY = not _G.AOTR_AUTO_RETRY
		log("AOTR_AUTO_RETRY =", _G.AOTR_AUTO_RETRY)
	end
end)

if _G.__AOTR_AUTO_RETRY_RUNNING then
	log("already running")
	return
end
_G.__AOTR_AUTO_RETRY_RUNNING = true
log("loaded. AUTO_RETRY=", _G.AOTR_AUTO_RETRY, "RightCtrl toggles")

task.spawn(function()
	while _G.__AOTR_AUTO_RETRY_RUNNING do
		local ok, err = pcall(function()
			if not _G.AOTR_AUTO_RETRY then return end

			local visible = rewardsVisible()
			if visible and not state.lastRewardsVisible then
				state.missionEnds += 1
				log("mission end detected (#" .. tostring(state.missionEnds) .. ")")
				task.wait(CONFIG.RetryDelay)

				if CONFIG.AutoLeaveAfterMissions > 0 and state.missionEnds % CONFIG.AutoLeaveAfterMissions == 0 then
					local leave = findLeaveButton()
					if leave then
						clickGui(leave)
						log("clicked Leave/Return")
					else
						log("Leave button not found")
					end
				else
					doRetry()
				end
			end
			state.lastRewardsVisible = visible

			if not visible then
				tryLobbyStart()
			end
		end)
		if not ok then warnf("loop error:", err) end
		task.wait(CONFIG.CheckInterval)
	end
end)

return { Config = CONFIG, State = state, RetryNow = doRetry }
