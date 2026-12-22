--[[
	AZ-AOTR :: Auto Reload / Refill test script
	Run in an executor while in Attack on Titan: Revolution.

	What it does:
	- Reads blade sets from HUD ("X / 3")
	- Auto reload when sets are 1/3 or 2/3 (normal reload): GET("Blades","Reload")
	- Refill when sets are 0/3 (station refill + full reload): GET("Blades","Full_Reload","Left"/"Right")
	- Refills anywhere by default (fires reload/refill remotes directly, no station teleport)
	- Optional station refill mode: set CONFIG.UseStationReload/MoveToStation = true
	- Broken blade detection is used as fallback when HUD sets are unavailable

	Controls:
	- _G.AOTR_AUTO_RELOAD = true/false   (toggle loop)
	- _G.AOTR_AUTO_REFILL = true/false   (toggle supply refill calls)
	- RightAlt toggles auto reload
	- _G.AOTR_ReloadNow() forces one reload attempt
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")

local LP = Players.LocalPlayer

_G.AOTR_AUTO_RELOAD = _G.AOTR_AUTO_RELOAD ~= false
_G.AOTR_AUTO_REFILL = _G.AOTR_AUTO_REFILL ~= false

local CONFIG = {
	CheckInterval = 0.35,
	ReloadCooldown = 1.0,
	RefillCooldown = 2.0,
	StationWait = 0.15,
	MoveToStation = false,     -- refill anywhere by default (no station teleport)
	UseStationReload = true,   -- try GET("Attacks","Reload", stationPart) without teleporting
	UseNearestStation = true,  -- true = nearest; false = safest (farthest from nearest titan)
	StationKeywords = { "refill", "supply", "supplies", "station", "gastank", "gas tank", "horse", "resupply", "depot" },
	StationPartKeywords = { "refill", "gastank", "supplystation" },
	Debug = true,
}

local state = {
	lastReload = 0,
	lastRefill = 0,
	lastAction = "idle",
	station = nil,
	running = false,
}

local function log(...)
	if CONFIG.Debug then
		print("[AOTR-Reload]", ...)
	end
end

local function warnf(...)
	warn("[AOTR-Reload]", ...)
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

local function getInterface()
	local pg = LP and LP:FindFirstChildOfClass("PlayerGui")
	return pg and (pg:FindFirstChild("Interface") or pg)
end

-- Remote resolver -----------------------------------------------------------

local postRemote, getRemote, resolvedAt = nil, nil, 0

local function findRemote(name)
	local assets = ReplicatedStorage:FindFirstChild("Assets")
	local containers = {
		assets and assets:FindFirstChild("Remotes"),
		ReplicatedStorage:FindFirstChild("Remotes"),
	}
	for _, container in ipairs(containers) do
		if container then
			local r = container:FindFirstChild(name)
			if r and (r:IsA("RemoteEvent") or r:IsA("RemoteFunction")) then
				return r
			end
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
	if not force and postRemote and getRemote and (now() - resolvedAt) < 30 then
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

local function get(...)
	local _, getR = resolveRemotes()
	-- AOTR reload actions are observed on GET; fall back to POST only if GET missing.
	local remote = getR or postRemote
	return select(2, callRemote(remote, ...))
end

-- Path helpers --------------------------------------------------------------

local function findByBracketPath(root, path)
	if not root then return nil end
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
				if not close then return nil end
				value = string.sub(path, i + 2, close - 1)
				nextIndex = close + 2
			else
				local close = string.find(path, "]", i + 1, true)
				if not close then return nil end
				value = string.sub(path, i + 1, close - 1)
				nextIndex = close + 1
			end
			local nextNode = node:FindFirstChild(value)
			if not nextNode then return nil end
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
				if not nextNode then return nil end
				node = nextNode
			end
			i = j
		end
	end
	return node
end

-- Blade state ---------------------------------------------------------------

local function bladeParts(char)
	char = char or getCharacter()
	local blades = {}
	if not char then return blades end
	for _, node in ipairs(char:GetDescendants()) do
		if node:IsA("BasePart") and string.match(node.Name, "^Blade_%d+$") then
			table.insert(blades, node)
		end
	end
	return blades
end

local function spareBladesState(char)
	char = char or getCharacter()
	local found = false
	if not char then return true, false end
	for _, node in ipairs(char:GetDescendants()) do
		if node:IsA("BasePart") then
			local name = node.Name
			if string.match(name, "^Left_%d+$") or string.match(name, "^Right_%d+$") then
				found = true
				local used = node:GetAttribute("Used")
				local broken = node:GetAttribute("Broken")
				if used ~= true and broken ~= true then
					return true, true -- has available spare
				end
			end
		end
	end
	-- No spare parts found: unknown, don't force full reload just because.
	return not found, found
end

local function getBladeSetCount()
	local interface = getInterface()
	if not interface then return nil end

	local setsLabel = findByBracketPath(interface, "HUD.Main.Top.Blades.Sets")
	if not setsLabel then
		-- fallback: search for a TextLabel named Sets under Top.Blades
		local top = findByBracketPath(interface, "HUD.Main.Top")
		local bladesTop = top and top:FindFirstChild("Blades")
		local searchRoot = bladesTop or interface:FindFirstChild("HUD") or interface
		for _, d in ipairs(searchRoot:GetDescendants()) do
			if d.Name == "Sets" and (d:IsA("TextLabel") or d:IsA("TextButton")) then
				setsLabel = d
				break
			end
		end
	end

	local function parseSetsText(text)
		local a, b = string.match(text, "(%d+)%s*/%s*(%d+)")
		if a then
			return tonumber(a), tonumber(b), text
		end
		local n = string.match(text, "(%d+)")
		if n then
			return tonumber(n), nil, text
		end
		return nil
	end

	if setsLabel and (setsLabel:IsA("TextLabel") or setsLabel:IsA("TextButton")) then
		local a,b,t = parseSetsText(tostring(setsLabel.Text or ""))
		if a ~= nil then return a,b,t end
	end

	-- Last fallback: scan HUD texts for an "X / 3" style value
	local hud = interface:FindFirstChild("HUD") or interface
	for _, d in ipairs(hud:GetDescendants()) do
		if d:IsA("TextLabel") or d:IsA("TextButton") then
			local text = tostring(d.Text or "")
			local a,b = string.match(text, "^(%d+)%s*/%s*(%d+)$")
			if a and b then
				return tonumber(a), tonumber(b), text
			end
		end
	end
	return nil
end

local function isBroken(char)
	char = char or getCharacter()
	if not char then return false end

	if char:GetAttribute("BladesBroken") == true
		or char:GetAttribute("Broken") == true
		or char:GetAttribute("BladeBroken") == true then
		return true, "character-attribute"
	end

	local durability = char:GetAttribute("Durability") or char:GetAttribute("BladeDurability")
	if type(durability) == "number" and durability <= 2 then
		return true, "character-durability"
	end

	local tool = char:FindFirstChildOfClass("Tool")
	if tool then
		local td = tool:GetAttribute("Durability") or tool:GetAttribute("Dur")
		if type(td) == "number" and td <= 2 then
			return true, "tool-durability"
		end
	end

	local blades = bladeParts(char)
	local intact = false
	for _, blade in ipairs(blades) do
		local broken = blade:GetAttribute("Broken") == true
		local bd = blade:GetAttribute("Durability") or blade:GetAttribute("Dur")
		if type(bd) == "number" and bd <= 0 then broken = true end
		if blade.Transparency >= 1 then broken = true end
		if broken then
			return true, "blade:" .. blade.Name
		end
		intact = true
	end
	if intact then
		return false, "blade-intact"
	end

	-- No blade parts found; fall back to HUD gauge if present
	local interface = getInterface()
	if interface then
		local gauge = findByBracketPath(interface, 'HUD.Main.Top["7"].Blades.Inner.Bar.Gradient')
		if gauge and gauge:IsA("GuiObject") then
			-- heuristic: very small X scale means broken/empty
			local sx = gauge.Size and gauge.Size.X and gauge.Size.X.Scale
			if type(sx) == "number" and sx <= 0.02 then
				return true, "hud-gauge"
			end
		end
	end

	return false, "unknown"
end

local function needsFullReload(char)
	char = char or getCharacter()
	local sets, maxSets, raw = getBladeSetCount()
	if type(sets) == "number" then
		-- User rule: refill when 0/3
		if sets <= 0 then
			return true, string.format("sets=%s/%s", tostring(sets), tostring(maxSets or "?"))
		end
		-- 1/3 or 2/3 means normal reload path (not full refill)
		return false, string.format("sets=%s/%s", tostring(sets), tostring(maxSets or "?"))
	end

	-- Fallback when HUD sets are unavailable: inspect spare parts
	local available, found = spareBladesState(char)
	if found and not available then
		return true, "no-spares"
	end
	return false, "sets-unknown"
end

local function shouldAutoReload(char)
	char = char or getCharacter()
	local sets, maxSets, raw = getBladeSetCount()
	local broken, why = isBroken(char)
	local full, reason = needsFullReload(char)

	if type(sets) == "number" then
		-- Refill when 0/3
		if sets <= 0 then
			return true, "refill", reason, broken, why, sets, maxSets
		end
		-- Auto reload when 2/3 or 1/3 (and blades are broken)
		if (sets == 1 or sets == 2) and broken then
			return true, "reload", reason, broken, why, sets, maxSets
		end
		-- If sets are full (3/3), don't reload (prevents wasting a fresh refill)
		if type(maxSets) == "number" and sets >= maxSets then
			return false, "none", "sets-full", broken, why, sets, maxSets
		end
		-- If broken but sets count is unexpected (not 0/1/2/3), allow reload.
		if broken then
			return true, "reload", "broken-but-sets=" .. tostring(sets), broken, why, sets, maxSets
		end
		return false, "none", reason, broken, why, sets, maxSets
	end

	-- HUD unavailable fallback
	if full then
		return true, "refill", reason, broken, why, sets, maxSets
	end
	if broken then
		return true, "reload", reason, broken, why, sets, maxSets
	end
	return false, "none", reason, broken, why, sets, maxSets
end

-- Stations ------------------------------------------------------------------

local function promptPosition(prompt)
	local parent = prompt.Parent
	if not parent then return nil end
	if parent:IsA("BasePart") then return parent.Position, parent end
	if parent:IsA("Model") then return parent:GetPivot().Position, parent.PrimaryPart or parent:FindFirstChildWhichIsA("BasePart", true) end
	if parent:IsA("Attachment") and parent.Parent and parent.Parent:IsA("BasePart") then
		return parent.Parent.Position, parent.Parent
	end
	return nil
end

local function collectStations()
	local stations = {}
	local root = getRoot()
	local seen = {}

	for _, obj in ipairs(Workspace:GetDescendants()) do
		if obj:IsA("ProximityPrompt") then
			local hay = string.lower(obj.Name .. " " .. tostring(obj.ActionText) .. " " .. tostring(obj.ObjectText))
			local match = false
			for _, kw in ipairs(CONFIG.StationKeywords) do
				if string.find(hay, kw, 1, true) then match = true break end
			end
			if match then
				local pos, part = promptPosition(obj)
				if pos then
					local key = tostring(part or obj) .. "@" .. tostring(math.floor(pos.X)) .. "," .. tostring(math.floor(pos.Z))
					if not seen[key] then
						seen[key] = true
						table.insert(stations, {
							prompt = obj,
							part = part,
							position = pos,
							distance = root and (pos - root.Position).Magnitude or math.huge,
						})
					end
				end
			end
		end
	end

	for _, part in ipairs(Workspace:GetDescendants()) do
		if part:IsA("BasePart") then
			local name = string.lower(part.Name)
			local match = false
			for _, kw in ipairs(CONFIG.StationPartKeywords) do
				if string.find(name, kw, 1, true) then match = true break end
			end
			if match then
				local pos = part.Position
				local key = tostring(part) .. "@" .. tostring(math.floor(pos.X)) .. "," .. tostring(math.floor(pos.Z))
				if not seen[key] then
					seen[key] = true
					table.insert(stations, {
						prompt = nil,
						part = part,
						position = pos,
						distance = root and (pos - root.Position).Magnitude or math.huge,
					})
				end
			end
		end
	end

	return stations
end

local function nearestTitanDistance(pos)
	local titans = Workspace:FindFirstChild("Titans")
	if not titans then return 500 end
	local best = math.huge
	for _, titan in ipairs(titans:GetChildren()) do
		if titan:IsA("Model") then
			local nape = titan:FindFirstChild("Nape", true)
			if nape and nape:IsA("BasePart") then
				local d = (nape.Position - pos).Magnitude
				if d < best then best = d end
			else
				local ok, pivot = pcall(function() return titan:GetPivot().Position end)
				if ok and pivot then
					local d = (pivot - pos).Magnitude
					if d < best then best = d end
				end
			end
		end
	end
	if best == math.huge then return 500 end
	return best
end

local function pickStation()
	local stations = collectStations()
	if #stations == 0 then return nil, stations end
	local best = stations[1]
	local bestScore = CONFIG.UseNearestStation and best.distance or nearestTitanDistance(best.position)
	for i = 2, #stations do
		local s = stations[i]
		local score = CONFIG.UseNearestStation and s.distance or nearestTitanDistance(s.position)
		local better = CONFIG.UseNearestStation and (score < bestScore) or (score > bestScore)
		if better then
			best = s
			bestScore = score
		end
	end
	return best, stations
end

local function triggerPrompt(prompt)
	if not prompt then return false end
	if type(fireproximityprompt) == "function" then
		local ok = pcall(fireproximityprompt, prompt)
		return ok
	end
	-- fallback: try InputHoldBegin/End if supported by executor
	local ok = pcall(function()
		prompt:InputHoldBegin()
		task.wait(0.05)
		prompt:InputHoldEnd()
	end)
	return ok
end

local function moveToStation(station)
	if not station or not CONFIG.MoveToStation then return false end
	local root = getRoot()
	if not root then return false end
	local dest = station.position + Vector3.new(0, 3, 0)
	local ok = pcall(function()
		root.CFrame = CFrame.new(dest)
	end)
	return ok
end

-- Actions -------------------------------------------------------------------

local function doSupplyRefill()
	local ok1 = post("S_Equipment", "Refill")
	local ok2 = post("Equipment", "Refill")
	local ok3 = post("Character", "Refill")
	local ok4 = post("Attacks", "Refill")
	return ok1 or ok2 or ok3 or ok4
end

local function doReloadBlade()
	return get("Blades", "Reload")
end

local function doFullReload()
	local left = get("Blades", "Full_Reload", "Left")
	local right = get("Blades", "Full_Reload", "Right")
	return left, right
end

local function doStationReload(station)
	if not station then return false end
	-- try actual station part/object first (common in scripts)
	if station.part then
		local ok = get("Attacks", "Reload", station.part)
		if ok then return true end
	end
	if station.prompt and station.prompt.Parent then
		local ok = get("Attacks", "Reload", station.prompt.Parent)
		if ok then return true end
	end
	-- some implementations pass position-like refs; best-effort only
	return false
end

local function performReload(force)
	if not force and (now() - state.lastReload) < CONFIG.ReloadCooldown then
		return false, "cooldown"
	end
	state.lastReload = now()

	local char = getCharacter()

	-- Try to find a station part (used for Attacks/Reload remote even without teleporting)
	local station, stations = pickStation()
	state.station = station
	if station then
		log("station found:", station.part and station.part:GetFullName() or tostring(station.position), "distance=", string.format("%.1f", station.distance or -1), "total=", #stations)
	else
		log("no refill station found")
	end

	local full, reason = needsFullReload(char)
	local ok
	if full then
		-- 0/3: refill anywhere by firing remotes directly
		pcall(doSupplyRefill)

		-- Try station reload remote without moving (some games accept the station arg remotely)
		local stationReloadOk = false
		if station then
			if CONFIG.MoveToStation then
				moveToStation(station)
				task.wait(CONFIG.StationWait)
			end
			if CONFIG.UseStationReload or not CONFIG.MoveToStation then
				triggerPrompt(station.prompt)
				stationReloadOk = doStationReload(station)
			end
		end

		-- Also try common refill part names directly
		local gasTanks = Workspace:FindFirstChild("Unclimbable")
		gasTanks = gasTanks and gasTanks:FindFirstChild("Reloads")
		gasTanks = gasTanks and gasTanks:FindFirstChild("GasTanks")
		if gasTanks then
			local refillPart = gasTanks:FindFirstChild("Refill") or gasTanks:FindFirstChildWhichIsA("BasePart")
			if refillPart then
				local okRefill = get("Attacks", "Reload", refillPart)
				log("direct GasTanks refill:", tostring(okRefill), "part=", refillPart:GetFullName())
				stationReloadOk = stationReloadOk or okRefill
			end
		end

		local left, right = doFullReload()
		ok = left or right or stationReloadOk
		state.lastAction = "full_reload_refill"
		-- prevent immediate follow-up reload from wasting a fresh 3/3
		state.lastReload = now() + 2.5
		log("0/3 refill/full reload:", "left=", tostring(left), "right=", tostring(right), "stationReload=", tostring(stationReloadOk), "reason=", reason)
	else
		-- 1/3 or 2/3: normal reload
		ok = doReloadBlade()
		state.lastAction = "reload"
		log("1/3-2/3 reload:", tostring(ok), "reason=", reason)
	end

	return ok, state.lastAction
end

_G.AOTR_ReloadNow = function(force)
	return performReload(force ~= false)
end

_G.AOTR_CollectStations = collectStations
_G.AOTR_PickStation = pickStation
_G.AOTR_IsBladeBroken = function()
	return isBroken(getCharacter())
end
_G.AOTR_NeedsFullReload = function()
	return needsFullReload(getCharacter())
end
_G.AOTR_ShouldAutoReload = function()
	return shouldAutoReload(getCharacter())
end
_G.AOTR_GetBladeSets = getBladeSetCount
_G.AOTR_Remotes = {
	resolve = resolveRemotes,
	post = post,
	get = get,
}

-- UI toggle -----------------------------------------------------------------

UIS.InputBegan:Connect(function(input, gp)
	if gp then return end
	if input.KeyCode == Enum.KeyCode.RightAlt then
		_G.AOTR_AUTO_RELOAD = not _G.AOTR_AUTO_RELOAD
		log("AUTO_RELOAD =", _G.AOTR_AUTO_RELOAD)
	end
end)

-- Main loop -----------------------------------------------------------------

if _G.__AOTR_AUTO_RELOAD_RUNNING then
	log("already running; updating globals only")
	return
end
_G.__AOTR_AUTO_RELOAD_RUNNING = true

resolveRemotes(true)
local initSets, initMaxSets, initRaw = getBladeSetCount()
local initBroken, initWhy = isBroken()
log("loaded. AUTO_RELOAD=", _G.AOTR_AUTO_RELOAD, "AUTO_REFILL=", _G.AOTR_AUTO_REFILL)
log("POST=", postRemote and postRemote:GetFullName() or "nil", "GET=", getRemote and getRemote:GetFullName() or "nil")
log("sets=", tostring(initSets), "/", tostring(initMaxSets), "raw=", tostring(initRaw), "broken=", tostring(initBroken), "why=", tostring(initWhy))
log("RightAlt toggles. Use _G.AOTR_ReloadNow() to force.")

task.spawn(function()
	-- immediate check on load
	local function tick()
		if _G.AOTR_AUTO_REFILL and (now() - state.lastRefill) >= CONFIG.RefillCooldown then
			state.lastRefill = now()
			doSupplyRefill()
		end

		if not _G.AOTR_AUTO_RELOAD then return end

		local should, mode, reason, broken, why, sets, maxSets = shouldAutoReload()
		if should then
			log(string.format("trigger %s; sets=%s/%s broken=%s why=%s reason=%s", tostring(mode), tostring(sets), tostring(maxSets), tostring(broken), tostring(why), tostring(reason)))
			performReload(false)
		end
	end

	local ok0, err0 = pcall(tick)
	if not ok0 then warnf("startup check error:", err0) end

	while _G.__AOTR_AUTO_RELOAD_RUNNING do
		task.wait(CONFIG.CheckInterval)
		local ok, err = pcall(tick)
		if not ok then
			warnf("loop error:", err)
		end
	end
end)

return {
	Config = CONFIG,
	State = state,
	ReloadNow = _G.AOTR_ReloadNow,
}
