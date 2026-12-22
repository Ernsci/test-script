--[[
	AZ-AOTR :: Fast Farm / Titan Ripper (optimized)
	Based on local "Optimized haha's script" idea: move titan napes to a target for fast kills.

	Optimizations vs original:
	- no external queue_on_teleport/loadstring
	- cached services/remotes/target refs
	- processes only changed/new napes (no redundant property writes)
	- toggleable, stoppable, no spam logs
	- optional remotes with cooldown

	Controls:
	- RightAlt toggle
	- _G.AOTR_FAST_FARM = true/false
	- _G.AOTR_FastFarmStop()
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")

local LP = Players.LocalPlayer
_G.AOTR_FAST_FARM = _G.AOTR_FAST_FARM ~= false

local CONFIG = {
	Debug = false,
	UseFakeHead = true,              -- use Workspace.Fake_Head if present
	FollowPlayerIfNoFakeHead = true, -- else move napes above local HRP
	PlayerOffset = Vector3.new(0, 8, 0),
	NapeSize = Vector3.new(10000, 10000, 10000),
	NapeTransparency = 1,
	NapeCanCollide = false,
	EnableRetryRemote = false,       -- GET("Functions","Retry","Add")
	EnableSkillRemotes = false,      -- GET("S_Skills","Usage","23"/"14")
	RemoteInterval = 1.0,
	RescanInterval = 0.15,           -- how often to scan for new titans/nape refs
}

local state = {
	running = false,
	conns = {},
	lastRemote = 0,
	lastScan = 0,
	lastLog = 0,
	seen = {}, -- [nape] = true
	cachedTitans = nil,
	cachedFakeHead = nil,
	cachedGET = nil,
}

local function log(...) if CONFIG.Debug then print("[AOTR-FastFarm]", ...) end end
local function now() return os.clock() end

local function getRoot()
	local c = LP and LP.Character
	return c and c:FindFirstChild("HumanoidRootPart")
end

local function getTitans()
	local t = state.cachedTitans
	if t and t.Parent then return t end
	t = Workspace:FindFirstChild("Titans")
	state.cachedTitans = t
	return t
end

local function getFakeHead()
	local fh = state.cachedFakeHead
	if fh and fh.Parent then return fh end
	fh = Workspace:FindFirstChild("Fake_Head")
	state.cachedFakeHead = fh
	return fh
end

local function getGET()
	local g = state.cachedGET
	if g and g.Parent then return g end
	local assets = ReplicatedStorage:FindFirstChild("Assets")
	local remotes = (assets and assets:FindFirstChild("Remotes")) or ReplicatedStorage:FindFirstChild("Remotes")
	g = remotes and remotes:FindFirstChild("GET")
	state.cachedGET = g
	return g
end

local function getTargetCF()
	if CONFIG.UseFakeHead then
		local fh = getFakeHead()
		if fh then
			if fh:IsA("BasePart") then return fh.CFrame end
			if fh:IsA("Model") then
				local ok, cf = pcall(function() return fh:GetPivot() end)
				if ok then return cf end
			end
		end
	end
	if CONFIG.FollowPlayerIfNoFakeHead then
		local r = getRoot()
		if r then return r.CFrame + CONFIG.PlayerOffset end
	end
	return nil
end

local function applyNape(nape, cf)
	-- only write when needed
	if nape.Size ~= CONFIG.NapeSize then nape.Size = CONFIG.NapeSize end
	if nape.CanCollide ~= CONFIG.NapeCanCollide then nape.CanCollide = CONFIG.NapeCanCollide end
	if nape.Transparency ~= CONFIG.NapeTransparency then nape.Transparency = CONFIG.NapeTransparency end
	-- always pivot to keep it on target
	nape:PivotTo(cf)
end

local function processTitans(cf)
	local titans = getTitans()
	if not titans then return 0 end

	local count = 0
	for _, titan in ipairs(titans:GetChildren()) do
		local nape = state.seen[titan]
		if nape and not (nape.Parent and nape:IsDescendantOf(titan)) then
			nape = nil
			state.seen[titan] = nil
		end
		if not nape then
			local hitboxes = titan:FindFirstChild("Hitboxes")
			local hit = hitboxes and hitboxes:FindFirstChild("Hit")
			nape = hit and hit:FindFirstChild("Nape")
			if nape and nape:IsA("BasePart") then
				state.seen[titan] = nape
			else
				nape = nil
			end
		end
		if nape then
			local ok = pcall(applyNape, nape, cf)
			if ok then count += 1 end
		end
	end
	return count
end

local function doRemotes()
	if not (CONFIG.EnableRetryRemote or CONFIG.EnableSkillRemotes) then return end
	local t = now()
	if (t - state.lastRemote) < CONFIG.RemoteInterval then return end
	state.lastRemote = t

	local GET = getGET()
	if not GET then return end

	if CONFIG.EnableSkillRemotes then
		pcall(function() GET:InvokeServer("S_Skills", "Usage", "23") end)
		pcall(function() GET:InvokeServer("S_Skills", "Usage", "14") end)
	end
	if CONFIG.EnableRetryRemote then
		pcall(function() GET:InvokeServer("Functions", "Retry", "Add") end)
	end
end

local function disconnectAll()
	for _, c in ipairs(state.conns) do
		pcall(function() c:Disconnect() end)
	end
	table.clear(state.conns)
end

_G.AOTR_FastFarmStop = function()
	_G.AOTR_FAST_FARM = false
	disconnectAll()
	table.clear(state.seen)
	state.cachedTitans = nil
	state.cachedFakeHead = nil
	_G.__AOTR_FAST_FARM_RUNNING = false
	log("stopped")
end

UIS.InputBegan:Connect(function(input, gp)
	if gp then return end
	if input.KeyCode == Enum.KeyCode.RightAlt then
		_G.AOTR_FAST_FARM = not _G.AOTR_FAST_FARM
		log("FAST_FARM =", _G.AOTR_FAST_FARM)
	end
end)

if _G.__AOTR_FAST_FARM_RUNNING then
	log("already running; toggle with _G.AOTR_FAST_FARM")
	return
end
_G.__AOTR_FAST_FARM_RUNNING = true

log("loaded. FAST_FARM=", _G.AOTR_FAST_FARM, "Fake_Head=", tostring(Workspace:FindFirstChild("Fake_Head") ~= nil))

table.insert(state.conns, RunService.Heartbeat:Connect(function()
	if not _G.AOTR_FAST_FARM then return end

	local t = now()
	-- light rescan throttle (nape refs still processed every heartbeat for movement)
	if (t - state.lastScan) >= CONFIG.RescanInterval then
		state.lastScan = t
		state.cachedTitans = Workspace:FindFirstChild("Titans") or state.cachedTitans
		if CONFIG.UseFakeHead then state.cachedFakeHead = Workspace:FindFirstChild("Fake_Head") or state.cachedFakeHead end
	end

	local cf = getTargetCF()
	if not cf then return end

	local ok, count = pcall(processTitans, cf)
	if CONFIG.Debug and ok and count > 0 and (t - state.lastLog) > 2 then
		state.lastLog = t
		log("processed napes:", count)
	end

	doRemotes()
end))

return { Config = CONFIG, State = state, Stop = _G.AOTR_FastFarmStop }
