--[[
	AZ-AOTR :: Tween farm (top of titan) + M1/Slash_Release nape hit test script
	Run in an executor while in Attack on Titan: Revolution.

	What it does:
	- Finds a titan nape (Workspace.Titans / common folders)
	- Tweens/holds you above the titan nape (BodyPosition + BodyVelocity)
	- Automatically uses M1 / Slash_Release attack to hit the nape (1 hit per attack cycle)
	- Optionally registers hitbox (current contract) if enabled

	Controls:
	- _G.AOTR_TWEEN_FARM = true/false   (toggle)
	- RightAlt toggles
	- _G.AOTR_TweenFarmStop() stops and cleans up movers
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")

local LP = Players.LocalPlayer

_G.AOTR_TWEEN_FARM = _G.AOTR_TWEEN_FARM ~= false
_G.AOTR_TWEEN_STYLE = _G.AOTR_TWEEN_STYLE or "Slow" -- "Slow" | "Fast"

local CONFIG = {
	-- Tween
	HeightAboveNape = 45,      -- how high above nape to hold (top of titan)
	TweenStyle = "Slow",      -- "Slow" | "Fast" (toggleable for GUI later)
	TweenSpeedSlow = 70,       -- studs/sec
	TweenSpeedFast = 180,      -- studs/sec
	TweenSpeed = 70,           -- active speed (auto-set from TweenStyle)
	NoClip = true,
	UseTweenMovers = false,    -- false = direct CFrame move (more reliable). true = BodyPosition+BodyVelocity

	-- Attack
	AttackMode = "All",        -- "All" (remote register + M1/Slash_Release + click fallback) | "Register" | "M1" | "SlashRelease" | "Both"
	HitCooldown = 0.45,        -- seconds between M1 hits
	HitDistance = 160,         -- max distance from nape to attempt hit
	DamageFactor = 1.0,        -- 0.1..1.0
	UseM1Click = true,         -- also simulate left mouse click (M1) for slash
	HitVelocityBoost = 0,      -- set >0 for a short momentum burst before hit (off by default)
	HitVelocityTime = 0.08,    -- seconds to apply velocity burst before hit

	-- Targeting
	TargetRefresh = 0.25,
	Debug = true,
}

local state = {
	target = nil,
	lastScan = 0,
	lastHit = 0,
	bp = nil,
	bv = nil,
	root = nil,
	collisionBackup = {},
	running = false,
}
_G.__AOTR_TWEEN_COLLISION_BACKUP = state.collisionBackup

local function log(...)
	if CONFIG.Debug then
		print("[AOTR-TweenFarm]", ...)
	end
end

local function warnf(...)
	warn("[AOTR-TweenFarm]", ...)
end

local function now()
	return os.clock()
end

local function getCharacter()
	return LP and LP.Character
end

local function getRoot(char)
	char = char or getCharacter()
	return char and char:FindFirstChild("HumanoidRootPart")
end

local function getHumanoid(char)
	char = char or getCharacter()
	return char and char:FindFirstChildOfClass("Humanoid")
end

-- Remotes -------------------------------------------------------------------

local postRemote, getRemote, resolvedAt = nil, nil, 0

local function findRemote(name)
	local assets = ReplicatedStorage:FindFirstChild("Assets")
	for _, container in ipairs({ assets and assets:FindFirstChild("Remotes"), ReplicatedStorage:FindFirstChild("Remotes") }) do
		if container then
			local r = container:FindFirstChild(name)
			if r and (r:IsA("RemoteEvent") or r:IsA("RemoteFunction")) then return r end
		end
	end
	for _, d in ipairs(ReplicatedStorage:GetDescendants()) do
		if d.Name == name and (d:IsA("RemoteEvent") or d:IsA("RemoteFunction")) then
			return d
		end
	end
	return nil
end

local function resolveRemotes(force)
	if not force and postRemote and (now() - resolvedAt) < 30 then
		return postRemote, getRemote
	end
	postRemote = findRemote("POST")
	getRemote = findRemote("GET")
	resolvedAt = now()
	return postRemote, getRemote
end

local function callRemote(remote, ...)
	if not remote then return nil, false end
	local args = table.pack(...)
	if remote:IsA("RemoteFunction") then
		local ok, result = pcall(function()
			return remote:InvokeServer(table.unpack(args, 1, args.n))
		end)
		return result, ok
	end
	local ok = pcall(function()
		remote:FireServer(table.unpack(args, 1, args.n))
	end)
	return nil, ok
end

local function post(...)
	local postR = resolveRemotes()
	return select(2, callRemote(postR, ...))
end

-- Targeting -----------------------------------------------------------------

local function findNape(model)
	if not model or not model.Parent then return nil end
	local hitboxes = model:FindFirstChild("Hitboxes")
	if hitboxes then
		local hit = hitboxes:FindFirstChild("Hit")
		local nape = (hit and hit:FindFirstChild("Nape")) or hitboxes:FindFirstChild("Nape")
		if nape and nape:IsA("BasePart") then return nape end
	end
	local nape = model:FindFirstChild("Nape", true)
	if nape and nape:IsA("BasePart") then return nape end
	for _, name in ipairs({ "WeakPoint", "Core", "Neck" }) do
		local p = model:FindFirstChild(name, true)
		if p and p:IsA("BasePart") then return p end
	end
	return nil
end

local function isAlive(model, nape)
	if not model or not model.Parent then return false end
	if nape and (not nape.Parent or not nape:IsDescendantOf(model)) then return false end
	local hum = model:FindFirstChildOfClass("Humanoid")
	if hum and hum.Health <= 0 then return false end
	-- some games make nape transparent/anchored weirdly; only reject obvious dead markers
	if hum and hum:GetAttribute("Dead") == true then return false end
	return true
end

local function collectTitans()
	local models = {}
	local seen = {}
	local function addFolder(folder)
		if not folder then return end
		for _, child in ipairs(folder:GetChildren()) do
			if child:IsA("Model") and not seen[child] then
				seen[child] = true
				table.insert(models, child)
			end
		end
		-- some raid setups nest deeper
		for _, desc in ipairs(folder:GetDescendants()) do
			if desc:IsA("Model") and not seen[desc] and desc:FindFirstChild("Hitboxes") then
				seen[desc] = true
				table.insert(models, desc)
			end
		end
	end

	for _, name in ipairs({ "Titans", "Enemies", "Boss", "Bosses", "Raid", "RaidTitans", "Spawns", "Entities", "Living", "Targets" }) do
		addFolder(Workspace:FindFirstChild(name))
	end
	local map = Workspace:FindFirstChild("Map")
	if map then
		for _, child in ipairs(map:GetChildren()) do
			if child:IsA("Folder") or child:IsA("Model") then
				addFolder(child)
			end
		end
	end

	return models
end

local function pickTarget()
	local root = getRoot()
	local best, bestDist = nil, math.huge
	for _, model in ipairs(collectTitans()) do
		local nape = findNape(model)
		if nape and isAlive(model, nape) then
			local dist = root and (nape.Position - root.Position).Magnitude or 0
			if dist < bestDist then
				bestDist = dist
				best = { model = model, nape = nape, dist = dist }
			end
		end
	end
	return best
end

-- Movement / tween ----------------------------------------------------------

local function restoreCollisions()
	for part, canCollide in pairs(state.collisionBackup) do
		if part and part.Parent then
			pcall(function() part.CanCollide = canCollide end)
		end
	end
	table.clear(state.collisionBackup)
end

local function disableCollisions(char)
	char = char or getCharacter()
	if not char then return end
	for _, part in ipairs(char:GetDescendants()) do
		if part:IsA("BasePart") then
			if state.collisionBackup[part] == nil then
				state.collisionBackup[part] = part.CanCollide == true
			end
			pcall(function() part.CanCollide = false end)
		end
	end
end

local function cleanupTween()
	if state.bp then pcall(function() state.bp:Destroy() end) end
	if state.bv then pcall(function() state.bv:Destroy() end) end
	state.bp, state.bv = nil, nil
	if state.root and state.root.Parent then
		for _, name in ipairs({ "AOTR_TweenBP", "AOTR_TweenBV" }) do
			local old = state.root:FindFirstChild(name)
			if old then pcall(function() old:Destroy() end) end
		end
	end
	state.root = nil
	restoreCollisions()
end

local function ensureMovers(root)
	if state.root ~= root or not state.bp or not state.bp.Parent or not state.bv or not state.bv.Parent then
		cleanupTween()
		local bp = Instance.new("BodyPosition")
		bp.Name = "AOTR_TweenBP"
		bp.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
		bp.D = 1000
		bp.P = 10000
		bp.Position = root.Position
		bp.Parent = root

		local bv = Instance.new("BodyVelocity")
		bv.Name = "AOTR_TweenBV"
		bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
		bv.P = 1250
		bv.Velocity = Vector3.zero
		bv.Parent = root

		state.bp = bp
		state.bv = bv
		state.root = root
	end
end

local function getTweenSpeed()
	local style = tostring(_G.AOTR_TWEEN_STYLE or CONFIG.TweenStyle or "Slow")
	if string.lower(style) == "fast" then
		return tonumber(CONFIG.TweenSpeedFast) or 180
	end
	return tonumber(CONFIG.TweenSpeedSlow) or 70
end

local function moveAboveNape(target, dt)
	local char = getCharacter()
	local root = getRoot(char)
	local hum = getHumanoid(char)
	if not root or not hum or hum.Health <= 0 then return false end
	if not target or not target.nape or not target.nape.Parent then return false end

	local napePos = target.nape.Position
	local desired = napePos + Vector3.new(0, CONFIG.HeightAboveNape, 0)
	local speed = getTweenSpeed()
	CONFIG.TweenSpeed = speed

	-- face the nape while floating above it
	local lookAt = CFrame.lookAt(desired, napePos)

	if CONFIG.UseTweenMovers then
		ensureMovers(root)
		state.bp.Position = desired
		local delta = desired - root.Position
		local dist = delta.Magnitude
		if dist > 1 then
			local moveSpeed = math.min(dist * 4, speed)
			state.bv.Velocity = (delta / dist) * moveSpeed
		else
			state.bv.Velocity = Vector3.zero
		end
		-- smooth facing
		root.CFrame = root.CFrame:Lerp(lookAt, math.clamp((dt or 0.03) * 8, 0, 1))
	else
		-- cleanup movers when using CFrame mode
		if state.bp or state.bv then
			if state.bp then pcall(function() state.bp:Destroy() end) end
			if state.bv then pcall(function() state.bv:Destroy() end) end
			state.bp, state.bv, state.root = nil, nil, nil
		end
		local delta = desired - root.Position
		local dist = delta.Magnitude
		local step = math.min(dist, (speed * math.clamp(dt or 0.03, 0.01, 0.05)))
		if dist > 0.25 then
			local nextPos = root.Position + (delta.Unit * step)
			local targetCf = CFrame.lookAt(nextPos, napePos)
			-- smooth lerp to avoid flicker/snapping
			root.CFrame = root.CFrame:Lerp(targetCf, math.clamp((dt or 0.03) * 10, 0, 1))
		else
			root.CFrame = root.CFrame:Lerp(lookAt, math.clamp((dt or 0.03) * 10, 0, 1))
		end
		root.AssemblyLinearVelocity = Vector3.zero
	end

	if CONFIG.NoClip then
		disableCollisions(char)
	else
		restoreCollisions()
	end

	return true
end

-- Attack --------------------------------------------------------------------

local function simulateM1Click()
	-- Some AOTR setups need actual M1 input to play slash animation/hit.
	local ok = false

	local vim = game:GetService("VirtualInputManager")
	local char = getCharacter()
	local tool = char and char:FindFirstChildOfClass("Tool")

	if tool then
		ok = pcall(function() tool:Activate() end) or ok
	end

	ok = pcall(function()
		vim:SendMouseButtonEvent(0, 0, 0, true, game, 0)
		task.delay(0.03, function()
			pcall(function() vim:SendMouseButtonEvent(0, 0, 0, false, game, 0) end)
		end)
	end) or ok

	return ok
end

local function doM1Hit(nape)
	resolveRemotes()
	local mode = CONFIG.AttackMode
	local did = false

	-- Reliable 1-hit contract (slash start -> register nape -> slash end)
	local function doRegister()
		if not (nape and nape.Parent) then return false end
		post("Attacks", "Slash", true)
		local factor = math.clamp(tonumber(CONFIG.DamageFactor) or 1, 0.1, 1)
		local ok = post("Hitboxes", "Register", nape, factor)
		post("Attacks", "Slash", false)
		return ok ~= false
	end

	if mode == "M1" or mode == "Both" or mode == "All" then
		did = post("Attacks", "M1") or did
	end
	if mode == "SlashRelease" or mode == "Both" or mode == "All" then
		did = post("Attacks", "Slash_Release") or did
	end
	if mode == "Register" or mode == "All" or CONFIG.AlsoRegisterHitbox then
		did = doRegister() or did
	end

	if CONFIG.UseM1Click then
		did = simulateM1Click() or did
	end

	return did
end

-- Control -------------------------------------------------------------------

_G.AOTR_TweenFarmStop = function()
	_G.AOTR_TWEEN_FARM = false
	cleanupTween()
	state.target = nil
	log("stopped")
end

UIS.InputBegan:Connect(function(input, gp)
	if gp then return end
	if input.KeyCode == Enum.KeyCode.RightAlt then
		_G.AOTR_TWEEN_FARM = not _G.AOTR_TWEEN_FARM
		log("AOTR_TWEEN_FARM =", _G.AOTR_TWEEN_FARM)
		if not _G.AOTR_TWEEN_FARM then
			cleanupTween()
		end
	end
end)

if _G.__AOTR_TWEEN_FARM_RUNNING then
	log("already running; globals updated")
	return
end
_G.__AOTR_TWEEN_FARM_RUNNING = true

resolveRemotes(true)
log("loaded. AOTR_TWEEN_FARM=", _G.AOTR_TWEEN_FARM)
log("POST=", postRemote and postRemote:GetFullName() or "nil")
log("Mode=", CONFIG.AttackMode, "HeightAboveNape=", CONFIG.HeightAboveNape, "HitCooldown=", CONFIG.HitCooldown, "TweenStyle=", tostring(_G.AOTR_TWEEN_STYLE))
log("Set _G.AOTR_TWEEN_STYLE = \"Slow\" or \"Fast\" to toggle speed.")
log("RightAlt toggles. _G.AOTR_TweenFarmStop() to stop.")

task.spawn(function()
	local last = now()
	while _G.__AOTR_TWEEN_FARM_RUNNING do
		local dt = now() - last
		last = now()
		local ok, err = pcall(function()
			if not _G.AOTR_TWEEN_FARM then
				if state.bp or state.bv or next(state.collisionBackup) ~= nil then cleanupTween() end
				state.target = nil
				return
			end

			local char = getCharacter()
			local root = getRoot(char)
			local hum = getHumanoid(char)
			if not char or not root or not hum or hum.Health <= 0 then
				cleanupTween()
				state.target = nil
				return
			end

			if CONFIG.NoClip then
				disableCollisions(char)
			end

			if (now() - state.lastScan) >= CONFIG.TargetRefresh or not state.target or not state.target.model or not state.target.model.Parent or not isAlive(state.target.model, state.target.nape) then
				state.lastScan = now()
				local newTarget = pickTarget()
				if newTarget then
					if not state.target or state.target.model ~= newTarget.model then
						log("target:", newTarget.model.Name, "dist=", string.format("%.1f", newTarget.dist or 0))
					end
					state.target = newTarget
				else
					if state.target ~= nil or (now() - (state.lastNoTargetLog or 0)) > 3 then
						log("no titan target found")
						state.lastNoTargetLog = now()
					end
					state.target = nil
				end
			else
				-- refresh nape ref
				if not state.target.nape or not state.target.nape.Parent then
					state.target.nape = findNape(state.target.model)
				end
			end

			local target = state.target
			if not target or not target.nape or not target.nape.Parent then
				return
			end

			moveAboveNape(target, dt)

			local dist = (target.nape.Position - root.Position).Magnitude
			if dist <= CONFIG.HitDistance and (now() - state.lastHit) >= CONFIG.HitCooldown then
				state.lastHit = now()

				-- Quick velocity burst (momentum) to help M1 register, but stay above nape
				local boost = tonumber(CONFIG.HitVelocityBoost) or 0
				local boostTime = tonumber(CONFIG.HitVelocityTime) or 0
				if boost > 0 and boostTime > 0 and target.nape and target.nape.Parent and root and root.Parent then
					local aboveNape = target.nape.Position + Vector3.new(0, CONFIG.HeightAboveNape, 0)
					local dir = (aboveNape - root.Position)
					if dir.Magnitude > 0.1 then
						dir = dir.Unit
					else
						dir = root.CFrame.LookVector
					end
					-- keep burst mostly horizontal/above, not diving into titan
					dir = Vector3.new(dir.X, math.max(dir.Y, 0), dir.Z)
					if dir.Magnitude < 0.1 then
						dir = root.CFrame.LookVector
					else
						dir = dir.Unit
					end
					local vel = dir * boost
					root.AssemblyLinearVelocity = vel
					if state.bv and state.bv.Parent then
						state.bv.Velocity = vel
					end
					task.wait(boostTime)
					root.AssemblyLinearVelocity = Vector3.zero
				end

				local did = doM1Hit(target.nape)
				log("hit sent:", tostring(did), "mode=", CONFIG.AttackMode, "target=", target.model.Name, "dist=", string.format("%.1f", dist))
			end
		end)
		if not ok then
			warnf("loop error:", err)
		end
		task.wait(0.03)
	end
	cleanupTween()
end)

return {
	Config = CONFIG,
	State = state,
	Stop = _G.AOTR_TweenFarmStop,
}
