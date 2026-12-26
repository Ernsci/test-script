-- Xourav2 Full Lobby & Match Deep Dumper
-- Dumps every Remote, ReplicatedStorage tree, Workspace/NPC/Prompt tree,
-- PlayerGui menus/buttons, LocalPlayer data/attributes, and ModuleScript paths
-- for building Xoura Hub features (Lobby, Missions, Raids, Spins, Shop, Quests, Farm).

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local StarterGui = game:GetService("StarterGui")
local StarterPlayer = game:GetService("StarterPlayer")
local Lighting = game:GetService("Lighting")
local LocalPlayer = Players.LocalPlayer

local lines = {}
local function add(msg)
	lines[#lines + 1] = tostring(msg)
end

local function section(title)
	add("")
	add("======================================================================")
	add(" " .. title)
	add("======================================================================")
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

local function formatValue(inst)
	if inst:IsA("ValueBase") then
		local ok, v = pcall(function()
			return inst.Value
		end)
		if ok then
			return " = " .. tostring(v)
		end
	end
	return ""
end

local function formatAttrs(inst)
	local ok, attrs = pcall(function()
		return inst:GetAttributes()
	end)
	if not ok or type(attrs) ~= "table" then
		return ""
	end
	local keys = {}
	for k in pairs(attrs) do
		keys[#keys + 1] = k
	end
	if #keys == 0 then
		return ""
	end
	table.sort(keys)
	local parts = {}
	for i = 1, math.min(#keys, 8) do
		local k = keys[i]
		parts[#parts + 1] = tostring(k) .. "=" .. tostring(attrs[k])
	end
	if #keys > 8 then
		parts[#parts + 1] = ("...+%d"):format(#keys - 8)
	end
	return " {" .. table.concat(parts, ", ") .. "}"
end

-- Depth-bounded tree printer with noise suppression for massive geometry folders
local SKIP_CHILDREN_CLASSES = {
	MeshPart = true,
	UnionOperation = true,
	SpecialMesh = true,
	Texture = true,
	Decal = true,
	ParticleEmitter = true,
	Sound = true,
	Animation = true,
}

local function dumpTree(root, maxDepth, maxChildrenPerNode, skipGeometry)
	maxDepth = maxDepth or 4
	maxChildrenPerNode = maxChildrenPerNode or 60
	local totalNodes = 0
	local maxNodes = 2500

	local function walk(inst, depth, prefix)
		if totalNodes >= maxNodes then
			return
		end
		local ok, children = pcall(function()
			return inst:GetChildren()
		end)
		if not ok or not children or #children == 0 then
			return
		end
		table.sort(children, function(a, b)
			if a.ClassName ~= b.ClassName then
				return a.ClassName < b.ClassName
			end
			return a.Name < b.Name
		end)

		local shown = 0
		for idx, child in ipairs(children) do
			if totalNodes >= maxNodes then
				add(prefix .. "... (node cap reached)")
				return
			end
			if shown >= maxChildrenPerNode then
				add(prefix .. ("... (+%d more children)"):format(#children - shown))
				return
			end

			local isNoise = skipGeometry and SKIP_CHILDREN_CLASSES[child.ClassName]
				and not child:FindFirstChildOfClass("ProximityPrompt")
				and not child:FindFirstChildOfClass("ClickDetector")
			if not isNoise then
				shown = shown + 1
				totalNodes = totalNodes + 1
				local subCount = 0
				pcall(function()
					subCount = #child:GetChildren()
				end)
				local extra = ""
				if child:IsA("TextLabel") or child:IsA("TextButton") or child:IsA("TextBox") then
					local txt = tostring(child.Text or ""):gsub("%s+", " ")
					if #txt > 40 then
						txt = txt:sub(1, 40) .. "..."
					end
					if txt ~= "" then
						extra = ' Text="' .. txt .. '"'
					end
				elseif child:IsA("ProximityPrompt") then
					extra = (' Action="%s" Obj="%s" Dist=%s'):format(
						tostring(child.ActionText),
						tostring(child.ObjectText),
						tostring(child.MaxActivationDistance)
					)
				end
				local countTag = subCount > 0 and (" (" .. tostring(subCount) .. ")") or ""
				add(string.format(
					"%s%s [%s]%s%s%s%s",
					prefix,
					child.Name,
					child.ClassName,
					countTag,
					formatValue(child),
					extra,
					formatAttrs(child)
				))
				if depth < maxDepth and subCount > 0 and not SKIP_CHILDREN_CLASSES[child.ClassName] then
					walk(child, depth + 1, prefix .. "  ")
				end
			end
		end
	end

	add(safePath(root) .. " [" .. root.ClassName .. "]" .. formatAttrs(root))
	walk(root, 1, "  ")
end

-- ======================================================================
-- 1. GAME & ENVIRONMENT
-- ======================================================================
section("1. GAME & ENVIRONMENT")
add("PlaceId   : " .. tostring(game.PlaceId))
add("GameId    : " .. tostring(game.GameId))
add("JobId     : " .. tostring(game.JobId))
add("Player    : " .. (LocalPlayer and (LocalPlayer.Name .. " (" .. tostring(LocalPlayer.UserId) .. ")") or "nil"))
add("Timestamp : " .. os.date("%Y-%m-%d %H:%M:%S"))
local modeGuess = workspace:FindFirstChild("Titans") and "MATCH / RAID" or "LOBBY"
add("ModeGuess : " .. modeGuess)

-- ======================================================================
-- 2. ALL REMOTES & BINDABLES ACROSS THE ENTIRE GAME
-- ======================================================================
section("2. ALL REMOTES & BINDABLES (ALL SERVICES)")
local remoteClasses = {
	RemoteEvent = true,
	RemoteFunction = true,
	UnreliableRemoteEvent = true,
	BindableEvent = true,
	BindableFunction = true,
}
local servicesToScan = {
	ReplicatedStorage,
	workspace,
	Players,
	StarterGui,
	StarterPlayer,
	Lighting,
}
local foundRemotes = {}
local seenRemote = {}
for _, svc in ipairs(servicesToScan) do
	pcall(function()
		for _, desc in ipairs(svc:GetDescendants()) do
			if remoteClasses[desc.ClassName] and not seenRemote[desc] then
				seenRemote[desc] = true
				foundRemotes[#foundRemotes + 1] = desc
			end
		end
	end)
end
table.sort(foundRemotes, function(a, b)
	return safePath(a) < safePath(b)
end)
add("Total Remotes/Bindables found: " .. tostring(#foundRemotes))
for _, r in ipairs(foundRemotes) do
	add(string.format("  [%-21s] %s%s", r.ClassName, safePath(r), formatAttrs(r)))
end

-- ======================================================================
-- 3. FULL REPLICATEDSTORAGE TREE
-- ======================================================================
section("3. REPLICATEDSTORAGE TREE (depth 4)")
dumpTree(ReplicatedStorage, 4, 80, true)

-- ======================================================================
-- 4. ALL MODULESCRIPTS (ReplicatedStorage & LocalPlayer)
-- ======================================================================
section("4. ALL MODULESCRIPTS")
local modules = {}
local function collectModules(root)
	pcall(function()
		for _, desc in ipairs(root:GetDescendants()) do
			if desc:IsA("ModuleScript") then
				modules[#modules + 1] = safePath(desc)
			end
		end
	end)
end
collectModules(ReplicatedStorage)
if LocalPlayer then
	local ps = LocalPlayer:FindFirstChildOfClass("PlayerScripts")
	if ps then
		collectModules(ps)
	end
	if LocalPlayer.Character then
		collectModules(LocalPlayer.Character)
	end
end
table.sort(modules)
add("Total ModuleScripts: " .. tostring(#modules))
for _, m in ipairs(modules) do
	add("  - " .. m)
end

-- ======================================================================
-- 5. LOCALPLAYER ATTRIBUTES, DATA FOLDERS & VALUES
-- ======================================================================
section("5. LOCALPLAYER ATTRIBUTES & DATA")
if LocalPlayer then
	local attrs = LocalPlayer:GetAttributes()
	local keys = {}
	for k in pairs(attrs) do
		keys[#keys + 1] = k
	end
	table.sort(keys)
	add("LocalPlayer Attributes (" .. tostring(#keys) .. "):")
	for _, k in ipairs(keys) do
		add(string.format("  - %-24s = %s", tostring(k), tostring(attrs[k])))
	end
	add("")
	add("LocalPlayer Children Tree (excluding PlayerGui/PlayerScripts):")
	for _, child in ipairs(LocalPlayer:GetChildren()) do
		if child.Name ~= "PlayerGui" and child.Name ~= "PlayerScripts" and child.Name ~= "Backpack" then
			dumpTree(child, 4, 60, false)
		end
	end
	local bp = LocalPlayer:FindFirstChild("Backpack")
	if bp then
		add("")
		dumpTree(bp, 2, 40, true)
	end
end

-- ======================================================================
-- 6. WORKSPACE TOP-LEVEL & INTERACTABLES (NPCs, PROMPTS, CLICKDETECTORS)
-- ======================================================================
section("6. WORKSPACE TOP-LEVEL CHILDREN")
local wsChildren = workspace:GetChildren()
table.sort(wsChildren, function(a, b)
	return a.Name < b.Name
end)
for _, c in ipairs(wsChildren) do
	local n = 0
	pcall(function()
		n = #c:GetChildren()
	end)
	add(string.format("  - %-30s [%-16s] children=%d%s", c.Name, c.ClassName, n, formatAttrs(c)))
end

section("7. ALL PROXIMITYPROMPTS & CLICKDETECTORS IN WORKSPACE")
local prompts, clicks = {}, {}
pcall(function()
	for _, desc in ipairs(workspace:GetDescendants()) do
		if desc:IsA("ProximityPrompt") then
			prompts[#prompts + 1] = desc
		elseif desc:IsA("ClickDetector") then
			clicks[#clicks + 1] = desc
		end
	end
end)
table.sort(prompts, function(a, b)
	return safePath(a) < safePath(b)
end)
table.sort(clicks, function(a, b)
	return safePath(a) < safePath(b)
end)
add("ProximityPrompts (" .. tostring(#prompts) .. "):")
for i = 1, math.min(#prompts, 120) do
	local p = prompts[i]
	local posStr = ""
	if p.Parent and p.Parent:IsA("BasePart") then
		local pos = p.Parent.Position
		posStr = string.format(" Pos=(%.0f,%.0f,%.0f)", pos.X, pos.Y, pos.Z)
	end
	add(string.format(
		"  - %s | Action='%s' | Obj='%s' | Dist=%s | Enabled=%s%s",
		safePath(p),
		tostring(p.ActionText),
		tostring(p.ObjectText),
		tostring(p.MaxActivationDistance),
		tostring(p.Enabled),
		posStr
	))
end
add("ClickDetectors (" .. tostring(#clicks) .. "):")
for i = 1, math.min(#clicks, 80) do
	local c = clicks[i]
	add(string.format("  - %s | MaxDist=%s", safePath(c), tostring(c.MaxActivationDistance)))
end

-- ======================================================================
-- 8. LOBBY / MAP FOLDERS & NPCS
-- ======================================================================
section("8. WORKSPACE INTERESTING FOLDERS (NPCs / Interactables / Map / Titans)")
local interestingNames = {
	"NPCs", "NPC", "Interactables", "Interactable", "Portals", "Queues", "Queue",
	"Missions", "Raids", "Lobby", "Shop", "Spawns", "Titans", "Unclimbable", "Climbable",
	"Characters", "Waves", "Cannon", "Supply", "Reloads", "Map",
}
for _, name in ipairs(interestingNames) do
	local folder = workspace:FindFirstChild(name)
	if folder then
		add("")
		dumpTree(folder, 3, 40, true)
	end
end

-- ======================================================================
-- 9. PLAYERGUI FULL MENU & BUTTON TREE
-- ======================================================================
section("9. PLAYERGUI SCREENGUIS & INTERACTIVE ELEMENTS")
local pg = LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui")
if pg then
	local guis = pg:GetChildren()
	table.sort(guis, function(a, b)
		return a.Name < b.Name
	end)
	add("Total PlayerGui children: " .. tostring(#guis))
	for _, g in ipairs(guis) do
		local enabled = g:IsA("LayerCollector") and tostring(g.Enabled) or "n/a"
		add(string.format("  * %-28s [%s] Enabled=%s", g.Name, g.ClassName, enabled))
	end
	add("")
	for _, g in ipairs(guis) do
		if g:IsA("ScreenGui") and g.Name ~= "XouraHub" and g.Name ~= "Chat" and g.Name ~= "BubbleChat" and g.Name ~= "Freecam" then
			add("--- ScreenGui: " .. g.Name .. " (Enabled=" .. tostring(g.Enabled) .. ") ---")
			dumpTree(g, 4, 50, true)
		end
	end
else
	add("  (PlayerGui not found)")
end

-- ======================================================================
-- 10. CHARACTER RIG, BLADES & WEAPON STATE
-- ======================================================================
section("10. CHARACTER RIG & BLADE/SPEAR STATE")
local char = LocalPlayer and LocalPlayer.Character
if char then
	add("Character: " .. safePath(char) .. formatAttrs(char))
	local rig = char:FindFirstChild("Rig_" .. LocalPlayer.Name) or char:FindFirstChild("Rig")
	if rig then
		dumpTree(rig, 3, 40, false)
	else
		add("  (No Rig_<Name> child on character — normal in Lobby)")
	end
else
	add("  (Character not spawned)")
end

-- ======================================================================
-- SAVE & COPY
-- ======================================================================
local report = table.concat(lines, "\n")
local fileName = "Xourav2_FullDump_" .. tostring(game.PlaceId) .. ".txt"
local saved, savedLatest, copied = false, false, false

if type(writefile) == "function" then
	saved = pcall(writefile, fileName, report)
	savedLatest = pcall(writefile, "Xourav2_FullDump.txt", report)
end
if type(setclipboard) == "function" then
	copied = pcall(setclipboard, report)
end

print("============================================================")
print("[Xourav2 Full Dump] Complete!")
print("  Mode       : " .. modeGuess .. " (PlaceId=" .. tostring(game.PlaceId) .. ")")
print("  Total Lines: " .. tostring(#lines) .. " (" .. tostring(#report) .. " bytes)")
print("  Remotes    : " .. tostring(#foundRemotes) .. " | Modules: " .. tostring(#modules) .. " | Prompts: " .. tostring(#prompts))
print("  Saved File : " .. (saved and fileName or "failed") .. " (latest=" .. tostring(savedLatest) .. ")")
print("  Clipboard  : " .. tostring(copied))
print("============================================================")
