--[[
	AZ-AOTR :: Fast Farm / Titan Ripper (from scratch)
	Based on the local "Optimized haha's script" idea: move titan napes to a target for fast kills.

	What it does:
	- Finds Workspace.Titans napes
	- Moves napes to a target point (Fake_Head if exists, else above local player)
	- Makes napes big / non-collide / invisible (configurable)
	- Optional: auto retry/skill remotes (off by default)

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
	UseFakeHead = true,          -- use Workspace.Fake_Head if present
	FollowPlayerIfNoFakeHead = true, -- else move napes above local HRP
	PlayerOffset = Vector3.new(0, 8, 0),
	NapeSize = Vector3.new(10000, 10000, 10000),
	NapeTransparency = 1,
	NapeCanCollide = false,
	EnableRetryRemote = false,   -- GET("Functions","Retry","Add")
	EnableSkillRemotes = false,  -- GET("S_Skills","Usage","23"/"14")
	RemoteInterval = 1.0,
}

local state = { running=false, conns={}, lastRemote=0, lastLog=0 }

local function log(...) if CONFIG.Debug then print("[AOTR-FastFarm]", ...) end end
local function warnf(...) warn("[AOTR-FastFarm]", ...) end
local function now() return os.clock() end

local function getChar() return LP and LP.Character end
local function getRoot() local c=getChar(); return c and c:FindFirstChild("HumanoidRootPart") end

local function getRemotes()
	local assets = ReplicatedStorage:FindFirstChild("Assets")
	local folder = (assets and assets:FindFirstChild("Remotes")) or ReplicatedStorage:FindFirstChild("Remotes")
	if not folder then return nil,nil end
	return folder:FindFirstChild("POST"), folder:FindFirstChild("GET")
end

local function targetCFrame()
	if CONFIG.UseFakeHead then
		local fh = Workspace:FindFirstChild("Fake_Head")
		if fh and fh:IsA("BasePart") then return fh.CFrame end
		if fh and fh:IsA("Model") then return fh:GetPivot() end
	end
	if CONFIG.FollowPlayerIfNoFakeHead then
		local r = getRoot()
		if r then return r.CFrame + CONFIG.PlayerOffset end
	end
	return nil
end

local function processNape(nape, cf)
	if not (nape and nape:IsA("BasePart") and cf) then return end
	pcall(function()
		-- PivotTo is used by original script
		nape:PivotTo(cf)
		nape.Size = CONFIG.NapeSize
		nape.CanCollide = CONFIG.NapeCanCollide
		nape.Transparency = CONFIG.NapeTransparency
	end)
end

local function processTitans()
	local titans = Workspace:FindFirstChild("Titans")
	if not titans then return 0 end
	local cf = targetCFrame()
	if not cf then return 0 end
	local count = 0
	for _, titan in ipairs(titans:GetChildren()) do
		local hitboxes = titan:FindFirstChild("Hitboxes")
		local hit = hitboxes and hitboxes:FindFirstChild("Hit")
		local nape = hit and hit:FindFirstChild("Nape")
		if nape and nape:IsA("BasePart") then
			processNape(nape, cf)
			count += 1
		end
	end
	return count
end

local function doRemotes()
	if (now() - state.lastRemote) < CONFIG.RemoteInterval then return end
	state.lastRemote = now()
	local _, GET = getRemotes()
	if not GET then return end
	if CONFIG.EnableSkillRemotes then
		pcall(function() GET:InvokeServer("S_Skills","Usage","23") end)
		pcall(function() GET:InvokeServer("S_Skills","Usage","14") end)
	end
	if CONFIG.EnableRetryRemote then
		pcall(function() GET:InvokeServer("Functions","Retry","Add") end)
	end
end

local function disconnectAll()
	for _,c in ipairs(state.conns) do pcall(function() c:Disconnect() end) end
	table.clear(state.conns)
end

_G.AOTR_FastFarmStop = function()
	_G.AOTR_FAST_FARM = false
	disconnectAll()
	_G.__AOTR_FAST_FARM_RUNNING = false
	log("stopped")
end

UIS.InputBegan:Connect(function(input,gp)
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
	local ok, err = pcall(function()
		local n = processTitans()
		if CONFIG.Debug and n > 0 and (now() - state.lastLog) > 2 then
			state.lastLog = now()
			log("processed napes:", n)
		end
		doRemotes()
	end)
	if not ok and CONFIG.Debug then warnf(err) end
end))

return { Config = CONFIG, State = state, Stop = _G.AOTR_FastFarmStop }
