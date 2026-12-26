-- Xourav2 Complete Everything Dumper (Paths, Remotes, Modules & Exported Functions, UI, Workspace, Data)
-- Designed to run in Lobby or Match/Raid without freezing or crashing.
-- Writes full untruncated files via writefile and copies summary/full dump to clipboard.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ReplicatedFirst = game:GetService("ReplicatedFirst")
local StarterGui = game:GetService("StarterGui")
local StarterPlayer = game:GetService("StarterPlayer")
local Lighting = game:GetService("Lighting")
local Teams = game:GetService("Teams")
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
			local s = tostring(v):gsub("%s+", " ")
			if #s > 80 then
				s = s:sub(1, 80) .. "..."
			end
			return " = " .. s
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
	for _, k in ipairs(keys) do
		parts[#parts + 1] = tostring(k) .. "=" .. tostring(attrs[k])
	end
	return " {" .. table.concat(parts, ", ") .. "}"
end

local function formatUiExtra(inst)
	if inst:IsA("TextLabel") or inst:IsA("TextButton") or inst:IsA("TextBox") then
		local txt = tostring(inst.Text or ""):gsub("%s+", " ")
		if #txt > 60 then
			txt = txt:sub(1, 60) .. "..."
		end
		return string.format(' Vis=%s Text="%s"', tostring(inst.Visible), txt)
	elseif inst:IsA("ImageButton") or inst:IsA("ImageLabel") then
		return string.format(" Vis=%s Img=%s", tostring(inst.Visible), tostring(inst.Image))
	elseif inst:IsA("ProximityPrompt") then
		return string.format(
			' Action="%s" Obj="%s" Dist=%s Enabled=%s',
			tostring(inst.ActionText),
			tostring(inst.ObjectText),
			tostring(inst.MaxActivationDistance),
			tostring(inst.Enabled)
		)
	elseif inst:IsA("ClickDetector") then
		return string.format(" MaxDist=%s", tostring(inst.MaxActivationDistance))
	elseif inst:IsA("LayerCollector") then
		return string.format(" Enabled=%s", tostring(inst.Enabled))
	end
	return ""
end

-- Helper to dump ALL full paths of a service/root (no depth limit)
local PURE_DECO = {
	Part = true,
	MeshPart = true,
	WedgePart = true,
	CornerWedgePart = true,
	UnionOperation = true,
	SpecialMesh = true,
	Texture = true,
	Decal = true,
	SurfaceAppearance = true,
	PointLight = true,
	SpotLight = true,
	SurfaceLight = true,
	ParticleEmitter = true,
	Beam = true,
	Trail = true,
	Weld = true,
	WeldConstraint = true,
	Motor6D = true,
	Attachment = true,
	Sound = true,
}

local function hasInterestingChild(inst)
	for _, c in ipairs(inst:GetChildren()) do
		if not PURE_DECO[c.ClassName] then
			return true
		end
	end
	return false
end

local function dumpAllPaths(root, skipPureDeco, maxLines)
	maxLines = maxLines or 6000
	local count = 0
	local skippedDeco = 0
	local all = {}
	pcall(function()
		all = root:GetDescendants()
	end)
	for _, inst in ipairs(all) do
		local skip = false
		if skipPureDeco and PURE_DECO[inst.ClassName] then
			local hasAttr = formatAttrs(inst) ~= ""
			if not hasAttr and not hasInterestingChild(inst) then
				skip = true
				skippedDeco = skippedDeco + 1
			end
		end
		if not skip then
			count = count + 1
			if count <= maxLines then
				add(string.format(
					"  %s [%s]%s%s%s",
					safePath(inst),
					inst.ClassName,
					formatValue(inst),
					formatUiExtra(inst),
					formatAttrs(inst)
				))
			end
		end
	end
	if count > maxLines then
		add(string.format("  ... (+%d more paths truncated at cap %d)", count - maxLines, maxLines))
	end
	add(string.format("  [Summary] Total=%d | Shown=%d | SkippedDecoParts=%d", #all, math.min(count, maxLines), skippedDeco))
end

-- Safe table/function inspector for ModuleScripts
local function inspectExport(val, depth, maxDepth, indent)
	depth = depth or 0
	maxDepth = maxDepth or 2
	indent = indent or "    "
	local t = type(val)
	if t == "function" then
		local info = ""
		if type(debug) == "table" and type(debug.info) == "function" then
			local ok, name, nparams, isvararg = pcall(debug.info, val, "na")
			if ok then
				info = string.format(" (params=%s%s)", tostring(nparams), isvararg and ", ..." or "")
			end
		end
		return "function" .. info
	elseif t ~= "table" then
		local s = tostring(val):gsub("%s+", " ")
		if #s > 70 then
			s = s:sub(1, 70) .. "..."
		end
		return t .. " = " .. s
	end

	local keys = {}
	for k in pairs(val) do
		keys[#keys + 1] = k
	end
	table.sort(keys, function(a, b)
		return tostring(a) < tostring(b)
	end)

	if depth >= maxDepth or #keys == 0 then
		return string.format("table (%d keys)", #keys)
	end

	local out = { string.format("table (%d keys):", #keys) }
	local limit = math.min(#keys, 40)
	for i = 1, limit do
		local k = keys[i]
		local v = val[k]
		if type(v) == "table" and depth + 1 < maxDepth then
			local subKeys = {}
			for sk in pairs(v) do
				subKeys[#subKeys + 1] = tostring(sk)
			end
			table.sort(subKeys)
			local preview = table.concat(subKeys, ", ", 1, math.min(#subKeys, 10))
			if #subKeys > 10 then
				preview = preview .. ", ..."
			end
			out[#out + 1] = string.format("%s.%s -> table(%d) [%s]", indent, tostring(k), #subKeys, preview)
		else
			out[#out + 1] = string.format("%s.%s -> %s", indent, tostring(k), inspectExport(v, depth + 1, maxDepth, indent .. "  "))
		end
	end
	if #keys > limit then
		out[#out + 1] = string.format("%s... (+%d more keys)", indent, #keys - limit)
	end
	return table.concat(out, "\n")
end

-- ======================================================================
-- 1. GAME & ENVIRONMENT
-- ======================================================================
section("1. GAME & ENVIRONMENT")
local modeGuess = workspace:FindFirstChild("Titans") and "MATCH / RAID" or "LOBBY"
add("PlaceId   : " .. tostring(game.PlaceId))
add("GameId    : " .. tostring(game.GameId))
add("JobId     : " .. tostring(game.JobId))
add("Player    : " .. (LocalPlayer and (LocalPlayer.Name .. " (" .. tostring(LocalPlayer.UserId) .. ")") or "nil"))
add("ModeGuess : " .. modeGuess)
add("Timestamp : " .. os.date("%Y-%m-%d %H:%M:%S"))

-- ======================================================================
-- 2. ALL REMOTES & BINDABLES ACROSS EVERY SERVICE IN GAME
-- ======================================================================
section("2. ALL REMOTES & BINDABLES (EVERY SERVICE)")
local remoteClasses = {
	RemoteEvent = true,
	RemoteFunction = true,
	UnreliableRemoteEvent = true,
	BindableEvent = true,
	BindableFunction = true,
}
local foundRemotes = {}
local seenRemote = {}
for _, svc in ipairs(game:GetChildren()) do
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
-- 3. ALL MODULESCRIPTS & EXPORTED FUNCTIONS / TABLES (ReplicatedStorage)
-- ======================================================================
section("3. ALL REPLICATEDSTORAGE MODULESCRIPTS (EXPORTS & FUNCTIONS)")
local rsModules = {}
pcall(function()
	for _, desc in ipairs(ReplicatedStorage:GetDescendants()) do
		if desc:IsA("ModuleScript") then
			rsModules[#rsModules + 1] = desc
		end
	end
end)
table.sort(rsModules, function(a, b)
	return safePath(a) < safePath(b)
end)
add("Total ReplicatedStorage ModuleScripts: " .. tostring(#rsModules))

local modLines = {}
modLines[#modLines + 1] = "=== REPLICATEDSTORAGE MODULESCRIPT EXPORTS (" .. tostring(#rsModules) .. ") ==="
for _, mod in ipairs(rsModules) do
	local p = safePath(mod)
	add("")
	add("MODULE: " .. p)
	modLines[#modLines + 1] = ""
	modLines[#modLines + 1] = "MODULE: " .. p
	local ok, res = pcall(require, mod)
	if ok then
		local desc = inspectExport(res, 0, 2, "    ")
		add("  EXPORTS: " .. desc)
		modLines[#modLines + 1] = "  EXPORTS: " .. desc
	else
		local errStr = tostring(res):gsub("%s+", " ")
		add("  REQUIRE_ERR: " .. errStr)
		modLines[#modLines + 1] = "  REQUIRE_ERR: " .. errStr
	end
end

-- Also list client-side ModuleScripts / LocalScripts (paths only — don't require client bootstrappers)
section("4. ALL SCRIPTS & MODULES IN PLAYERSCRIPTS / STARTERPLAYER / CHARACTER")
local clientScripts = {}
local function collectScripts(root)
	if not root then
		return
	end
	pcall(function()
		for _, desc in ipairs(root:GetDescendants()) do
			if desc:IsA("LuaSourceContainer") then
				clientScripts[#clientScripts + 1] = string.format("  [%-12s] %s", desc.ClassName, safePath(desc))
			end
		end
	end)
end
if LocalPlayer then
	collectScripts(LocalPlayer:FindFirstChildOfClass("PlayerScripts"))
	collectScripts(LocalPlayer.Character)
end
collectScripts(StarterPlayer)
collectScripts(ReplicatedFirst)
table.sort(clientScripts)
add("Total client/starter scripts: " .. tostring(#clientScripts))
for _, s in ipairs(clientScripts) do
	add(s)
end

-- ======================================================================
-- 5. LOCALPLAYER ATTRIBUTES & ALL DATA PATHS
-- ======================================================================
section("5. LOCALPLAYER ATTRIBUTES & ALL DATA PATHS")
if LocalPlayer then
	local attrs = LocalPlayer:GetAttributes()
	local keys = {}
	for k in pairs(attrs) do
		keys[#keys + 1] = k
	end
	table.sort(keys)
	add("LocalPlayer Attributes (" .. tostring(#keys) .. "):")
	for _, k in ipairs(keys) do
		add(string.format("  - %-26s = %s", tostring(k), tostring(attrs[k])))
	end
	add("")
	add("LocalPlayer Non-GUI Children Paths:")
	for _, child in ipairs(LocalPlayer:GetChildren()) do
		if child.Name ~= "PlayerGui" and child.Name ~= "PlayerScripts" then
			add("  [Root] " .. safePath(child) .. " [" .. child.ClassName .. "]" .. formatValue(child) .. formatAttrs(child))
			dumpAllPaths(child, false, 1500)
		end
	end
end

-- ======================================================================
-- 6. ALL REPLICATEDSTORAGE PATHS (NO DEPTH LIMIT)
-- ======================================================================
section("6. ALL REPLICATEDSTORAGE PATHS")
dumpAllPaths(ReplicatedStorage, true, 5000)

-- ======================================================================
-- 7. ALL WORKSPACE INTERACTIVE / NON-DECO PATHS (NPCs, PROMPTS, TITANS, LOBBY)
-- ======================================================================
section("7. ALL WORKSPACE PATHS (ALL NON-DECO + PROMPTS + CLICKDETECTORS)")
dumpAllPaths(workspace, true, 5000)

-- ======================================================================
-- 8. ALL PLAYERGUI PATHS (EVERY MENU, FRAME, BUTTON, TEXT)
-- ======================================================================
section("8. ALL PLAYERGUI PATHS")
local pg = LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui")
if pg then
	for _, g in ipairs(pg:GetChildren()) do
		if g.Name ~= "XouraHub" and g.Name ~= "Chat" and g.Name ~= "BubbleChat" and g.Name ~= "Freecam" then
			add("")
			add("--- ScreenGui: " .. safePath(g) .. " [" .. g.ClassName .. "]" .. formatUiExtra(g) .. " ---")
			dumpAllPaths(g, true, 2500)
		end
	end
end

-- ======================================================================
-- 9. OTHER SERVICES (StarterGui, Teams, Lighting, ReplicatedFirst)
-- ======================================================================
section("9. OTHER SERVICES (StarterGui, Teams, Lighting, ReplicatedFirst)")
for _, svc in ipairs({ StarterGui, Teams, Lighting, ReplicatedFirst }) do
	add("--- " .. svc.Name .. " ---")
	dumpAllPaths(svc, true, 500)
end

-- ======================================================================
-- SAVE FILES & CLIPBOARD
-- ======================================================================
local report = table.concat(lines, "\n")
local modReport = table.concat(modLines, "\n")
local fullFile = "Xourav2_FullDump_" .. tostring(game.PlaceId) .. ".txt"
local modFile = "Xourav2_Modules_" .. tostring(game.PlaceId) .. ".txt"

local savedFull, savedLatest, savedMods, copied = false, false, false, false
if type(writefile) == "function" then
	savedFull = pcall(writefile, fullFile, report)
	savedLatest = pcall(writefile, "Xourav2_FullDump.txt", report)
	savedMods = pcall(writefile, modFile, modReport)
end
if type(setclipboard) == "function" then
	copied = pcall(setclipboard, report)
end

print("============================================================")
print("[Xourav2 Complete Dump] Done!")
print("  Mode          : " .. modeGuess .. " (PlaceId=" .. tostring(game.PlaceId) .. ")")
print("  Total Lines   : " .. tostring(#lines) .. " (" .. tostring(#report) .. " bytes)")
print("  Remotes       : " .. tostring(#foundRemotes) .. " | RS Modules: " .. tostring(#rsModules) .. " | Client Scripts: " .. tostring(#clientScripts))
print("  Saved Full    : " .. (savedFull and fullFile or "failed") .. " (latest=" .. tostring(savedLatest) .. ")")
print("  Saved Modules : " .. (savedMods and modFile or "failed"))
print("  Clipboard     : " .. tostring(copied))
print("============================================================")
