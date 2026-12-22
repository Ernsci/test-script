--[[
	AZ-AOTR :: Remote/Path checker
	Run this in an executor while in Attack on Titan: Revolution.

	It only checks whether remotes/paths/objects exist.
	It does NOT fire combat/reload actions.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local localPlayer = Players.LocalPlayer
local playerGui = localPlayer and localPlayer:FindFirstChildOfClass("PlayerGui")
local interface = playerGui and (playerGui:FindFirstChild("Interface") or playerGui)

local results = {}
local passed, failed = 0, 0

local function add(ok, label, detail)
	table.insert(results, { ok = ok == true, label = label, detail = detail or "" })
	if ok then
		passed += 1
	else
		failed += 1
	end
end

local function fmt(v)
	if v == nil then return "nil" end
	local t = typeof(v)
	if t == "Instance" then
		return string.format("%s (%s)", v:GetFullName(), v.ClassName)
	end
	return tostring(v)
end

local function findChildPath(root, path)
	if not root then return nil, "root is nil" end
	local node = root
	for segment in string.gmatch(path, "[^%.]+") do
		local nextNode = node:FindFirstChild(segment)
		if not nextNode then
			return nil, "missing segment: " .. segment
		end
		node = nextNode
	end
	return node
end

local function findByBracketPath(root, path)
	-- Supports: HUD.Main.Top["7"].Blades.Inner.Bar.Gradient
	if not root then return nil, "root is nil" end
	local node = root
	local i = 1
	while i <= #path do
		local c = string.sub(path, i, i)
		if c == "." then
			i += 1
		elseif c == "[" then
			local quote = string.sub(path, i + 1, i + 1)
			local value, nextIndex
			if quote == '"' or quote == "'" then
				local close = string.find(path, quote .. "]", i + 2, true)
				if not close then return nil, "bad bracket path" end
				value = string.sub(path, i + 2, close - 1)
				nextIndex = close + 2
			else
				local close = string.find(path, "]", i + 1, true)
				if not close then return nil, "bad bracket path" end
				value = string.sub(path, i + 1, close - 1)
				nextIndex = close + 1
			end
			local nextNode = node:FindFirstChild(value)
			if not nextNode then return nil, "missing segment: [" .. value .. "]" end
			node = nextNode
			i = nextIndex
		else
			local j = i
			while j <= #path do
				local cj = string.sub(path, j, j)
				if cj == "." or cj == "[" then break end
				j += 1
			end
			local seg = string.sub(path, i, j - 1)
			if seg ~= "" then
				local nextNode = node:FindFirstChild(seg)
				if not nextNode then return nil, "missing segment: " .. seg end
				node = nextNode
			end
			i = j
		end
	end
	return node
end

local function deepFind(root, predicate, maxDepth)
	if not root then return nil end
	local stack = { { node = root, depth = 0 } }
	while #stack > 0 do
		local item = table.remove(stack)
		local node = item.node
		if predicate(node) then return node end
		if item.depth < (maxDepth or 6) then
			for _, child in ipairs(node:GetChildren()) do
				table.insert(stack, { node = child, depth = item.depth + 1 })
			end
		end
	end
	return nil
end

local function checkPath(label, root, path, bracket)
	local node, err
	if bracket then
		node, err = findByBracketPath(root, path)
	else
		node, err = findChildPath(root, path)
	end
	add(node ~= nil, label, node and fmt(node) or err)
	return node
end

print("===== AZ-AOTR REMOTE/PATH CHECK =====")
print("PlaceId:", game.PlaceId, "GameId:", game.GameId)
print("Player:", localPlayer and localPlayer.Name or "nil")

-- Services / roots
add(localPlayer ~= nil, "Players.LocalPlayer exists", fmt(localPlayer))
add(playerGui ~= nil, "PlayerGui exists", fmt(playerGui))
add(interface ~= nil, "PlayerGui.Interface exists", fmt(interface))
add(ReplicatedStorage ~= nil, "ReplicatedStorage exists", fmt(ReplicatedStorage))
add(Workspace ~= nil, "Workspace exists", fmt(Workspace))

-- Remotes
local assets = ReplicatedStorage:FindFirstChild("Assets")
local remotesFolder = (assets and assets:FindFirstChild("Remotes")) or ReplicatedStorage:FindFirstChild("Remotes")
add(assets ~= nil, "ReplicatedStorage.Assets exists", fmt(assets))
add(remotesFolder ~= nil, "Remotes folder exists (Assets.Remotes or ReplicatedStorage.Remotes)", fmt(remotesFolder))

local post = remotesFolder and remotesFolder:FindFirstChild("POST")
local get = remotesFolder and remotesFolder:FindFirstChild("GET")
if not post then
	post = deepFind(ReplicatedStorage, function(n) return n.Name == "POST" and (n:IsA("RemoteEvent") or n:IsA("RemoteFunction")) end, 8)
end
if not get then
	get = deepFind(ReplicatedStorage, function(n) return n.Name == "GET" and (n:IsA("RemoteEvent") or n:IsA("RemoteFunction")) end, 8)
end
add(post ~= nil, "POST remote exists", fmt(post))
add(get ~= nil, "GET remote exists", fmt(get))
if post then add(post:IsA("RemoteEvent") or post:IsA("RemoteFunction"), "POST is RemoteEvent/RemoteFunction", post.ClassName) end
if get then add(get:IsA("RemoteEvent") or get:IsA("RemoteFunction"), "GET is RemoteEvent/RemoteFunction", get.ClassName) end

-- Character / rig / blades
local character = localPlayer and localPlayer.Character
add(character ~= nil, "LocalPlayer.Character exists", fmt(character))
local hrp = character and character:FindFirstChild("HumanoidRootPart")
local humanoid = character and character:FindFirstChildOfClass("Humanoid")
add(hrp ~= nil, "HumanoidRootPart exists", fmt(hrp))
add(humanoid ~= nil, "Humanoid exists", fmt(humanoid))

local rigName = localPlayer and ("Rig_" .. localPlayer.Name) or nil
local rig = character and rigName and character:FindFirstChild(rigName)
add(rig ~= nil, "Rig_<PlayerName> exists", fmt(rig) .. (rigName and (" expected=" .. rigName) or ""))

local leftHand = rig and rig:FindFirstChild("LeftHand")
local rightHand = rig and rig:FindFirstChild("RightHand")
add(leftHand ~= nil, "Rig.LeftHand exists", fmt(leftHand))
add(rightHand ~= nil, "Rig.RightHand exists", fmt(rightHand))

local function findBlade(parent)
	if not parent then return nil end
	for _, child in ipairs(parent:GetDescendants()) do
		if child:IsA("BasePart") and string.match(child.Name, "^Blade_%d+$") then
			return child
		end
	end
	return nil
end

local anyBlade = findBlade(rig) or findBlade(character)
add(anyBlade ~= nil, "Any Blade_# exists (rig/character)", fmt(anyBlade))
if anyBlade then
	local okBroken, broken = pcall(function() return anyBlade:GetAttribute("Broken") end)
	add(true, "Blade_1/Blade_# Broken attribute readable", "Broken=" .. tostring(okBroken and broken) .. " Transparency=" .. tostring(anyBlade.Transparency))
end

-- HUD / UI
checkPath("Interface.HUD exists", interface, "HUD", false)
checkPath("Interface.Rewards exists", interface, "Rewards", false)
checkPath("Interface.Missions exists", interface, "Missions", false)
checkPath("Interface.Title_Screen exists", interface, "Title_Screen", false)
checkPath("HUD.Main.Top.Blades.Sets exists", interface, "HUD.Main.Top.Blades.Sets", false)
checkPath("HUD.Main.Top[\"7\"].Blades.Inner.Bar.Gradient exists", interface, 'HUD.Main.Top["7"].Blades.Inner.Bar.Gradient', true)
checkPath("HUD.Main.Top[\"7\"].Gas.Inner.Bar.Gradient exists", interface, 'HUD.Main.Top["7"].Gas.Inner.Bar.Gradient', true)

local bladesSets = interface and findByBracketPath(interface, "HUD.Main.Top.Blades.Sets")
if bladesSets and (bladesSets:IsA("TextLabel") or bladesSets:IsA("TextButton")) then
	add(true, "Blade Sets text readable", "Text=" .. tostring(bladesSets.Text))
end

-- World / titans / stations
local titans = Workspace:FindFirstChild("Titans")
add(titans ~= nil, "Workspace.Titans exists", fmt(titans))
if titans then
	add(true, "Titans child count", tostring(#titans:GetChildren()))
end

local unclimbable = Workspace:FindFirstChild("Unclimbable")
add(unclimbable ~= nil, "Workspace.Unclimbable exists", fmt(unclimbable))
local reloads = unclimbable and unclimbable:FindFirstChild("Reloads")
add(reloads ~= nil, "Workspace.Unclimbable.Reloads exists", fmt(reloads))
local gasTanks = reloads and reloads:FindFirstChild("GasTanks")
add(gasTanks ~= nil, "Workspace.Unclimbable.Reloads.GasTanks exists", fmt(gasTanks))

local refillKeywords = { "refill", "supply", "station", "gastank", "gas tank", "resupply", "depot" }
local stationCount = 0
local firstStation = nil
for _, obj in ipairs(Workspace:GetDescendants()) do
	if obj:IsA("ProximityPrompt") then
		local hay = string.lower(obj.Name .. " " .. obj.ActionText .. " " .. obj.ObjectText)
		for _, kw in ipairs(refillKeywords) do
			if string.find(hay, kw, 1, true) then
				stationCount += 1
				if not firstStation then firstStation = obj end
				break
			end
		end
	end
end
add(stationCount > 0, "Refill station ProximityPrompt(s) found", "count=" .. tostring(stationCount) .. (firstStation and (" first=" .. fmt(firstStation)) or ""))

-- Titan nape sample
local sampleNape = nil
if titans then
	for _, titan in ipairs(titans:GetChildren()) do
		if titan:IsA("Model") then
			local hitboxes = titan:FindFirstChild("Hitboxes")
			local hit = hitboxes and hitboxes:FindFirstChild("Hit")
			local nape = (hit and hit:FindFirstChild("Nape")) or (hitboxes and hitboxes:FindFirstChild("Nape")) or titan:FindFirstChild("Nape", true)
			if nape and nape:IsA("BasePart") then
				sampleNape = nape
				break
			end
		end
	end
end
add(sampleNape ~= nil, "Sample titan nape path found (if titans present)", fmt(sampleNape))

-- Report
print("")
print("----- RESULTS -----")
for _, r in ipairs(results) do
	local mark = r.ok and "[OK]" or "[MISS]"
	print(mark, r.label, "-", r.detail)
end
print("-------------------")
print(string.format("Passed: %d  Failed: %d  Total: %d", passed, failed, passed + failed))
print("===== END CHECK =====")

return {
	passed = passed,
	failed = failed,
	total = passed + failed,
	results = results,
}
