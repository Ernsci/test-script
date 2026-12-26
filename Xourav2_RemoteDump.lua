-- Xourav2 Dependency & Remote Inspector
-- Checks every RemoteEvent, RemoteFunction, ReplicatedStorage folder, workspace object,
-- and character blade/refill dependency required by Xourav2.lua.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer

local lines = {}
local function log(msg)
	local s = tostring(msg)
	lines[#lines + 1] = s
	print(s)
end

local function section(title)
	log("")
	log("============================================================")
	log(" " .. title)
	log("============================================================")
end

local function safePath(inst)
	if not inst then
		return "nil"
	end
	local ok, res = pcall(function()
		return inst:GetFullName()
	end)
	return ok and res or tostring(inst)
end

local function findByPath(root, parts)
	local cur = root
	for _, name in ipairs(parts) do
		if not cur then
			return nil
		end
		cur = cur:FindFirstChild(name)
	end
	return cur
end

local function checkPath(label, root, parts, expectedClass)
	local inst = findByPath(root, parts)
	if not inst then
		log(string.format("[MISSING] %-36s -> %s.%s", label, root.Name, table.concat(parts, ".")))
		return nil
	end
	local classOk = (not expectedClass) or inst:IsA(expectedClass)
	local tag = classOk and "[  OK   ]" or "[ WARN  ]"
	log(string.format("%s %-36s -> %s (%s)", tag, label, safePath(inst), inst.ClassName))
	return inst
end

-- 1. Environment / Place Info
section("1. GAME & ENVIRONMENT")
log("PlaceId  : " .. tostring(game.PlaceId))
log("GameId   : " .. tostring(game.GameId))
log("JobId    : " .. tostring(game.JobId))
log("Player   : " .. (LocalPlayer and (LocalPlayer.Name .. " (" .. tostring(LocalPlayer.UserId) .. ")") or "nil"))

-- 2. Core Xourav2 Required Remotes & Folders
section("2. REQUIRED REPLICATEDSTORAGE PATHS")
checkPath("Assets folder", ReplicatedStorage, { "Assets" })
local remotesFolder = checkPath("Assets.Remotes folder", ReplicatedStorage, { "Assets", "Remotes" })
checkPath("POST remote (Slash/Register/Reload)", ReplicatedStorage, { "Assets", "Remotes", "POST" }, "RemoteEvent")
checkPath("GET remote (Blades/Spears/Lobby)", ReplicatedStorage, { "Assets", "Remotes", "GET" }, "RemoteFunction")
checkPath("Top-level Remotes (optional)", ReplicatedStorage, { "Remotes" })
checkPath("Missions folder", ReplicatedStorage, { "Missions" })
checkPath("Modules folder", ReplicatedStorage, { "Modules" })
checkPath("Objectives folder", ReplicatedStorage, { "Objectives" })
checkPath("Perks folder", ReplicatedStorage, { "Perks" })

-- 3. All Children of ReplicatedStorage.Assets.Remotes
section("3. ALL INSTANCES IN Assets.Remotes")
if remotesFolder then
	local children = remotesFolder:GetChildren()
	table.sort(children, function(a, b)
		return a.Name < b.Name
	end)
	for _, child in ipairs(children) do
		log(string.format("  - %-28s [%s]", child.Name, child.ClassName))
	end
else
	log("  (ReplicatedStorage.Assets.Remotes not found)")
end

-- 4. Full Scan of ALL RemoteEvents / RemoteFunctions / Bindables in ReplicatedStorage
section("4. ALL REMOTES IN REPLICATEDSTORAGE")
local remoteClasses = {
	RemoteEvent = true,
	RemoteFunction = true,
	UnreliableRemoteEvent = true,
}
local allRemotes = {}
for _, desc in ipairs(ReplicatedStorage:GetDescendants()) do
	if remoteClasses[desc.ClassName] then
		allRemotes[#allRemotes + 1] = desc
	end
end
table.sort(allRemotes, function(a, b)
	return safePath(a) < safePath(b)
end)
log("Total remotes found in ReplicatedStorage: " .. tostring(#allRemotes))
for _, r in ipairs(allRemotes) do
	log(string.format("  [%s] %s", r.ClassName, safePath(r)))
end

-- 5. Workspace Dependencies
section("5. REQUIRED WORKSPACE PATHS")
local titansFolder = checkPath("workspace.Titans", workspace, { "Titans" })
checkPath("workspace.Characters", workspace, { "Characters" })
local unclimbable = checkPath("workspace.Unclimbable", workspace, { "Unclimbable" })
checkPath("workspace.Climbable", workspace, { "Climbable" })
checkPath("workspace.Waves", workspace, { "Waves" })
checkPath("workspace.Cannon", workspace, { "Cannon" })

-- 6. Sample Titans & Hitboxes / Nape Check
section("6. LIVE TITANS & NAPE HITBOX CHECK")
if titansFolder then
	local titans = titansFolder:GetChildren()
	log("Titans count: " .. tostring(#titans))
	local shown = 0
	for _, t in ipairs(titans) do
		if t:IsA("Model") then
			shown = shown + 1
			if shown <= 6 then
				local hum = t:FindFirstChildOfClass("Humanoid")
				local hitboxes = t:FindFirstChild("Hitboxes")
				local hit = hitboxes and hitboxes:FindFirstChild("Hit")
				local nape = (hit and hit:FindFirstChild("Nape"))
					or (hitboxes and hitboxes:FindFirstChild("Nape"))
					or t:FindFirstChild("Nape", true)
				local fake = t:FindFirstChild("Fake")
				log(string.format(
					"  - %-22s | HP=%s/%s | Hitboxes=%s | Nape=%s | Fake=%s",
					t.Name,
					hum and string.format("%.0f", hum.Health) or "nil",
					hum and string.format("%.0f", hum.MaxHealth) or "nil",
					hitboxes and "yes" or "no",
					nape and safePath(nape) or "MISSING",
					fake and "yes" or "no"
				))
			end
		end
	end
else
	log("  (workspace.Titans not present — probably in Lobby)")
end

-- 7. Refill Stations & ProximityPrompts
section("7. REFILL STATIONS & PROMPTS")
local prompts = {}
local searchRoots = {}
if unclimbable then
	searchRoots[#searchRoots + 1] = unclimbable
end
searchRoots[#searchRoots + 1] = workspace
local seenPrompt = {}
for _, root in ipairs(searchRoots) do
	for _, desc in ipairs(root:GetDescendants()) do
		if desc:IsA("ProximityPrompt") and not seenPrompt[desc] then
			seenPrompt[desc] = true
			local txt = (desc.ActionText or "") .. " " .. (desc.ObjectText or "") .. " " .. safePath(desc)
			if txt:lower():find("reload") or txt:lower():find("refill") or txt:lower():find("gas") or txt:lower():find("blade") or txt:lower():find("supply") then
				prompts[#prompts + 1] = desc
			end
		end
	end
end
log("Matching refill prompts found: " .. tostring(#prompts))
for i = 1, math.min(#prompts, 10) do
	local p = prompts[i]
	log(string.format(
		"  - %s | Action='%s' | Object='%s' | MaxDist=%s | Enabled=%s",
		safePath(p),
		tostring(p.ActionText),
		tostring(p.ObjectText),
		tostring(p.MaxActivationDistance),
		tostring(p.Enabled)
	))
end

-- 8. Character Blade / Rig / Attribute Inspection
section("8. CHARACTER RIG, BLADES & ATTRIBUTES")
local char = LocalPlayer and LocalPlayer.Character
if char then
	log("Character: " .. safePath(char))
	local rig = char:FindFirstChild("Rig_" .. LocalPlayer.Name) or char:FindFirstChild("Rig")
	log("Rig child: " .. safePath(rig))
	local bladeCount = 0
	for _, desc in ipairs(char:GetDescendants()) do
		if desc.Name:lower():find("blade") then
			bladeCount = bladeCount + 1
			if bladeCount <= 12 then
				log(string.format(
					"  - %s (%s) | Broken=%s | Transparency=%s",
					safePath(desc),
					desc.ClassName,
					tostring(desc:GetAttribute("Broken")),
					desc:IsA("BasePart") and tostring(desc.Transparency) or "n/a"
				))
			end
		end
	end
	log("Total blade-named descendants on character: " .. tostring(bladeCount))
else
	log("  (Character not spawned)")
end

if LocalPlayer then
	local attrs = LocalPlayer:GetAttributes()
	local attrKeys = {}
	for k in pairs(attrs) do
		attrKeys[#attrKeys + 1] = k
	end
	table.sort(attrKeys)
	log("LocalPlayer attributes (" .. tostring(#attrKeys) .. "):")
	for _, k in ipairs(attrKeys) do
		log(string.format("  - %s = %s", tostring(k), tostring(attrs[k])))
	end
end

-- 9. Xourav2 Remote Call Reference
section("9. XOURAV2 EXPECTED REMOTE ACTIONS")
log('  POST:FireServer("Attacks", "Slash", true)')
log('  POST:FireServer("Hitboxes", "Register", napePart, dmgNum)')
log('  POST:FireServer("Attacks", "Reload", stationPart)')
log('  POST:FireServer("Spears", "S_Explode", pos, dt)')
log('  POST:FireServer("S_Skills", "Impact", ...)')
log('  POST:FireServer("Functions", "Retry", "Add")')
log('  POST:FireServer("Functions", "Teleport")')
log('  GET:InvokeServer("Blades", "Reload")')
log('  GET:InvokeServer("Spears", "Reload")')
log('  GET:InvokeServer("Spears", "Full_Reload", "Left" | "Right")')
log('  GET:InvokeServer("Spears", "S_Fire", id)')
log('  GET:InvokeServer("Functions", "Quest", "Daily " .. i, "Daily")')
log('  GET:InvokeServer("Functions", "Teleport", "Lobby", nil)')

-- Save & Copy Output
local report = table.concat(lines, "\n")
local saved = false
if type(writefile) == "function" then
	local ok = pcall(writefile, "Xourav2_RemoteDump.txt", report)
	saved = ok
end
local copied = false
if type(setclipboard) == "function" then
	local ok = pcall(setclipboard, report)
	copied = ok
end

print("")
print("[Xourav2 Inspector] Done! Lines=" .. tostring(#lines)
	.. " | SavedFile=" .. tostring(saved)
	.. " | CopiedClipboard=" .. tostring(copied))
