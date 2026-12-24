-- AZ AOTR v2 (rebranded/stripped from SmoothHub AOTR AE65 deobfuscated source)
-- Target Game: Attack on Titan Revolution (PlaceId: 13379208636, GameId/UniverseId: 4658598196)
-- Rebranded/stripped by AZ for personal use.

local ok4, ok5 = xpcall(function(...)
	repeat
		wait()
	until game:IsLoaded() and game.Players.LocalPlayer
	do
		local tmp = {
			[13379208636] = true,
			[14916516914] = true,
			[13379349730] = true,
			[14012874501] = true,
			[13904207646] = true,
			[14638336319] = true,
			[15220308770] = true,
			[17688739434] = true,
			[15824912319] = true,
			[126678335159530] = true,
		}
		local val = tmp[game.PlaceId] == true
		if not val then
			pcall(function()
				if not game:IsLoaded() then
					game.Loaded:Wait()
				end
				local ReplicatedStorage = game:GetService("ReplicatedStorage"):WaitForChild("Assets", 5)
				local remotes = ReplicatedStorage and ReplicatedStorage:WaitForChild("Remotes", 5)
				val = remotes ~= nil and remotes:FindFirstChild("GET") ~= nil and remotes:FindFirstChild("POST") ~= nil
			end)
		end
		if not val then
			pcall(function()
				game:GetService("Players").LocalPlayer:Kick(
					"This script works only in Attack on Titan Revolution. / สคริปต์นี้ใช้ได้เฉพาะเกม Attack on Titan Revolution"
				)
			end)
			return
		end
	end
	local LOBBY_PLACE_ID = 13379208636
	local MIN_DELAY, MAX_DELAY = 5, 60
	local Players2 = game:GetService("Players")
	local HttpService2 = game:GetService("HttpService")
	local GuiService2 = game:GetService("GuiService")
	local ReplicatedStorage2 = game:GetService("ReplicatedStorage")
	local TweenService2 = game:GetService("TweenService")
	local RunService2 = game:GetService("RunService")
	local VirtualInputManager2 = game:GetService("VirtualInputManager")
	local LocalPlayer = Players2.LocalPlayer
	while not LocalPlayer do
		task.wait(0.1)
		LocalPlayer = Players2.LocalPlayer
	end
	local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
	local InLobby = (game.PlaceId == LOBBY_PLACE_ID)
	local Hub = { DEV = false }
	do
		local val = (getgenv and getgenv()) or _G
		val.SH = Hub
	end
	function Hub.out(...)
		if Hub.DEV then
			print(...)
		end
	end
	Hub.BUILD = "AE65"
	Hub._sayLast = 0
	Hub._sayN = 0
	function Hub.say(...)
		Hub._sayN = Hub._sayN + 1
		local now = os.clock()
		if Hub._sayN > 20 and now - Hub._sayLast < 0.5 then
			return
		end
		if now - Hub._sayLast > 1 then
			Hub._sayN = 0
		end
		Hub._sayLast = now
		Hub.out("[AZ AOTR v2]", ...)
	end
	Hub.PROFILE = true
	Hub.T0 = os.clock()
	function Hub.prof(name8)
		Hub.LastProf = tostring(name8)
		if Hub.PROFILE then
			Hub.out(string.format("[AZ AOTR v2] +%.2fs main: %s", os.clock() - Hub.T0, name8))
		end
	end
	Hub.Warmup = {}
	do
		local warmup = Hub.Warmup
		local now = os.clock()
		local prev = 90
		local tmp, cur = 0.35, 1.0
		function warmup.Factor()
			local n = math.clamp((os.clock() - now) / prev, 0, 1)
			local val = n * n * (3 - 2 * n)
			return tmp + (cur - tmp) * val
		end
		function warmup.IsWarmup()
			return os.clock() - now < prev
		end
		function warmup.Remaining()
			return math.max(0, prev - (os.clock() - now))
		end
	end
	function Hub.dbg(...)
		if Hub.DEV then
			print(...)
		end
	end
	function Hub.T(name7)
		return name7
	end
	function Hub.Guard(name5, name6)
		local ok, res = xpcall(name6, function(key)
			return tostring(key) .. "\n" .. debug.traceback()
		end)
		if not ok then
			Hub.out("[AZ AOTR v2] block " .. tostring(name5) .. " failed to load: " .. tostring(res))
		end
	end
	Hub.say(
		"Loading AZ AOTR v2 | Attack on Titan Revolution ("
			.. (InLobby and "Lobby" or "In-game")
			.. ") ... [build "
			.. Hub.BUILD
			.. "]"
	)

	if type(_G.AZ_AOTR_v2_Cleanup) == "function" then
		pcall(_G.AZ_AOTR_v2_Cleanup)
	end
	local replayToken = {}
	_G.AZ_AOTR_v2_ReplayToken = replayToken
	local function isAlive()
		return _G.AZ_AOTR_v2_ReplayToken == replayToken
	end
	local cleanupHandle = nil
	_G.AZ_AOTR_v2_Cleanup = function()
		pcall(function()
			if cleanupHandle and cleanupHandle.Destroy then
				cleanupHandle:Destroy()
			end
		end)
	end
	Hub.KickGuard = {}
	do
		local KickGuard = Hub.KickGuard
		local out = "AZ_AOTR_v2/KickLog.json"
		local prev = {}
		local cur = 30
		local tmp = {
			"suspicious",
			"flagged",
			"automatic",
			"cheat",
			"exploit",
			"violation",
			"banned",
			"unauthorized",
			"detected",
			"review",
		}
		pcall(function()
			if type(isfile) == "function" and isfile(out) then
				local ok, res = pcall(function()
					return HttpService2:JSONDecode(readfile(out))
				end)
				if ok and type(res) == "table" then
					prev = res
				end
			end
		end)
		local function cb()
			pcall(function()
				if type(writefile) ~= "function" then
					return
				end
				if type(makefolder) == "function" and type(isfolder) == "function" and not isfolder("AZ_AOTR_v2") then
					makefolder("AZ_AOTR_v2")
				end
				writefile(out, HttpService2:JSONEncode(prev))
			end)
		end
		function KickGuard.Analyze(obj)
			local text = tostring(obj or ""):lower()
			for i, v in ipairs(tmp) do
				if text:find(v, 1, true) then
					return true
				end
			end
			return false
		end
		function KickGuard.Record(item)
			prev[#prev + 1] = { time = os.time(), reason = tostring(item or "") }
			while #prev > cur do
				table.remove(prev, 1)
			end
			cb()
		end
		function KickGuard.SuspiciousCount(key)
			local now, val = os.time(), 0
			for i, v in ipairs(prev) do
				if now - (v.time or 0) < (key or 60) * 60 and KickGuard.Analyze(v.reason) then
					val = val + 1
				end
			end
			return val
		end
		function KickGuard.ShouldRejoin()
			return KickGuard.SuspiciousCount(60) < 2
		end
		pcall(function()
			if type(hookmetamethod) == "function" and type(getnamecallmethod) == "function" then
				local val
				val = hookmetamethod(game, "__namecall", function(flag, ...)
					local res = getnamecallmethod()
					if res == "Kick" and flag == LocalPlayer then
						KickGuard.Record(...)
					end
					return val(flag, ...)
				end)
			end
		end)
		KickGuard.Record("join")
	end
	local Settings = {
		Slot = 1,
		AutoSelect = false,
		AutoJoin = false,
		JoinDelay = 10,
		AutoClaimMain = true,
		AutoClaimSide = true,
		AutoClaimAchievements = true,
		AutoClaimWeekly = true,
		AutoClaimDaily = true,
		AutoCloseDailyReward = true,
		AutoOpenPages = true,
		AutoQuestThunder = false,
		AutoQuestThunderR1 = false,
		AutoQuestThunderR2 = false,
		AutoQuestThunderR3 = false,
		QuestR3Played = 0,
		AutoUpgradeBlade = false,
		AutoUpgradeThunder = false,
		AutoEquipThunder = false,
		AutoEquipBlade = false,
		UseThunderSpears = false,
		MissionSelect = "Shiganshina",
		MissionObjective = "Skirmish",
		MissionDifficulty = {},
		MissionModifiers = {},
		AutoBestGrade = false,
		AutoBoostMission = false,
		AdvMissionSelect = "Shiganshina",
		AdvMissionObjective = "Skirmish",
		AdvMissionLevel = "Easy (E- Grade)",
		AdvMissionModifiers = {},
		AdvAutoStartMission = false,
		AdvMissionJoinDelay = 10,
		AutoCreateMission = false,
		AutoStartMission = false,
		MissionLevel = "Easy (E- Grade)",
		MissionJoinDelay = 10,
		RaidSelect = "Attack Titan",
		RaidModifiers = {},
		RaidLevel = "Hard",
		AutoCreateRaid = false,
		AutoStartRaid = false,
		AutoFarmRaid = false,
		RaidBossOnly = {},
		RaidJoinDelay = 10,
		WaveSelect = "Trost",
		WaveLevel = "Easy (E- Grade)",
		AutoCreateWave = false,
		AutoStartWave = false,
		WaveJoinDelay = 10,
		AutoRefillWave = false,
		WaveCollectCrate = false,
		WaveUpgradeGear = false,
		WaveShopBuy = false,
		WaveShopTabs = { "Perks", "Artifacts", "Memories" },
		WaveShopRarity = { "Mythic" },
		WaveUpgradeBlades = false,
		WaveBaseUpgrade = false,
		WaveBaseMax = true,
		WaveBaseRegen = true,
		WaveBaseReplenish = true,
		WaveBaseRefills = true,
		WaveBaseRevive = true,
		WaveBaseSelect = { "Max", "Regen", "Replenish", "Refills", "Revive" },
		WaveBuySpears = false,
		WaveDieAt = false,
		WaveDieAtNum = 20,
		AutoRollBlessing = false,
		RollStopOnMatch = true,
		AutoHealInjuries = false,
		AutoUpgradeChar = false,
		AutoUpgradeBlades = false,
		UpgMaxHP = true,
		UpgRegen = true,
		UpgReplenish = false,
		UpgRefills = false,
		UpgRevive = false,
		AutoLootCrate = false,
		AutoShop = false,
		ShopPerk = true,
		ShopArtifact = false,
		ShopMemory = false,
		ShopCrates = false,
		ShopStar1 = true,
		ShopStar2 = true,
		ShopStar3 = true,
		ShopStar4 = true,
		ShopStar5 = true,
		ShopPerkStar1 = true,
		ShopPerkStar2 = true,
		ShopPerkStar3 = true,
		ShopPerkStar4 = true,
		ShopPerkStar5 = true,
		ShopArtifactStar1 = true,
		ShopArtifactStar2 = true,
		ShopArtifactStar3 = true,
		ShopArtifactStar4 = true,
		ShopArtifactStar5 = true,
		ShopMemoryStar1 = true,
		ShopMemoryStar2 = true,
		ShopMemoryStar3 = true,
		ShopMemoryStar4 = true,
		ShopMemoryStar5 = true,
		ShopPriority = "Highest star first",
		ShopMaxPrice = 0,
		ShopReserve = 0,
		WaveMinGold = 0,
		AutoSpin = false,
		SpinStopRarity = "Epic",
		SpinShowList = false,
		SpinListSize = 15,
		SpinUseDelay = true,
		SpinDelay = 3,
		SpinOnKeep = "Stop",
		SpinFamilyRules = "",
		AutoFarm = false,
		AutoClickHold = false,
		HitFxOnMe = false,
		SlashFx = true,
		AutoPlay = false,
		AutoClearWave = false,
		ClearWaveRange = 300,
		AutoFarmThunder = false,
		ThunderTargets = 200,
		ThunderRange = 10000,
		AutoFarmSmart = false,
		FarmMode = "Smart",
		RefillEnabled = false,
		RefillSmart = true,
		RefillPickBlade = true,
		RefillPickThunder = true,
		RefillFar = true,
		RefillStandoff = 7,
		SafeFarm = false,
		SafeFarmHookDelay = 0.8,
		AutoReload = false,
		AutoRefillsBlade = false,
		AutoRefillsThunder = false,
		DamageMultiplier = false,
		SafeTime = 32,
		HoldLastTitan = false,
		FailSafeAt = 20,
		AutoFailSafe = false,
		Streak = 0,
		NoClip = true,
		HitAllParts = true,
		MultiHitCount = 20,
		FlySpeed = 600,
		StartDelay = 4,
		PartCooldown = 7,
		FlyHeight = 230,
		WaitForBoss = false,
		BossSettle = 5,
		AttackSpeed = 0,
		AutoOpenChestFree = false,
		AutoCannon = false,
		CannonFarmSmall = false,
		AutoDefendEren = false,
		DefendErenRadius = 400,
		AutoFinishChest = false,
		AutoOpenChestPremium = false,
		AutoSkipCutscene = false,
		SkipCutsceneDelay = 0,
		AutoRetry = false,
		AutoLeave = false,
		AutoReady = false,
		AutoVoteSkip = false,
		AutoLeaveAtWave = false,
		LeaveAtWave = 10,
		AutoSkillOn = false,
		AutoSkill1 = false,
		AutoSkill2 = false,
		AutoSkill3 = false,
		AutoSkill4 = false,
		AutoSkill5 = false,
		AutoSkillMode1 = "Instant",
		AutoSkillMode2 = "Instant",
		AutoSkillMode3 = "Instant",
		AutoSkillMode4 = "Instant",
		AutoSkillMode5 = "Instant",
		AutoSkillHoldTime = 3,
		AutoSkillDelay = 2,
		RetryAmount = 3,
		RetryDone = 0,
		AutoLeaveWhenRetryComplete = false,
		AutoLeaveOnRetryBug = true,
		AutoUpgradeSkills = false,
		SkillLeft = false,
		SkillMiddle = false,
		SkillRight = false,
		SkillLeftPick = "Regen VI",
		SkillMiddlePick = "Damage V",
		SkillRightPick = "Tank VIII",
		SkillLeftPriority = 1,
		SkillMiddlePriority = 2,
		SkillRightPriority = 1,
		AutoCraftPerks = false,
		CraftCommonRare = false,
		CraftRareEpic = false,
		CraftEpicLegendary = false,
		CraftLegendaryMythic = false,
		CraftMythicDivine = false,
		CraftChanceCommonRare = 100,
		CraftChanceRareEpic = 100,
		CraftChanceEpicLegendary = 100,
		CraftChanceLegendaryMythic = 100,
		CraftChanceMythicDivine = 100,
		AutoPrestige = false,
		PrestigeBoost1 = "Luck",
		PrestigeBoost2 = "Luck",
		PrestigeBoost3 = "Luck",
		PrestigeBoost4 = "Luck",
		PrestigeBoost5 = "Luck",
		PrestigeStopAt = 3,
		AutoBuyBoosts = false,
		MarketBoosts = {},
		MarketBoostAmount = 1,
		AutoUsePotions = false,
		MarketPotions = {},
		AutoBuySpins = false,
		MarketSpinPack = "5",
		MarketSpinAmount = 1,
		AutoBuyCrates = false,
		MarketCrateBuy = {},
		MarketCrateAmount = 1,
		AutoOpenCrates = false,
		MarketCrateOpen = {},
		NetRate = 50,
	}
	function Hub.PlayOn()
		return true
	end
	Hub.Net = {}
	do
		local data, inst, node = 20, 100, 50
		local out = 8
		local cur, prev = 1, os.clock()
		local val, tmp = 1, 0
		local function helper()
			local num = tonumber(Settings.NetRate) or node
			if num ~= num then
				num = node
			end
			if Hub.AntiBan and Hub.AntiBan.Config and Hub.AntiBan.Config.Enabled then
				num = math.min(num, Hub.AntiBan.Config.BaseRate + 5)
			end
			return math.clamp(num, data, inst)
		end
		function Hub.Net.GetRate()
			local res = helper()
			if Hub.Warmup then
				res = res * Hub.Warmup.Factor()
			end
			if Hub.Density then
				res = res * Hub.Density.Factor()
			end
			return math.max(1, math.floor(res))
		end
		local function cb()
			local now = os.clock()
			if now >= tmp then
				val = 0.8 + math.random() * 0.4
				tmp = now + 0.2 + math.random() * 0.3
			end
			local res = (Hub.Warmup and Hub.Warmup.Factor()) or 1
			cur = math.min(out, cur + (now - prev) * helper() * val * res)
			prev = now
		end
		function Hub.Net.TryTake()
			cb()
			if cur >= 1 then
				cur = cur - 1
				return true
			end
			return false
		end
		function Hub.Net.Acquire()
			local now = os.clock()
			while not Hub.Net.TryTake() do
				if not isAlive() or os.clock() - now > 5 then
					break
				end
				task.wait(0.008 + math.random() * 0.02)
			end
		end
		function Hub.Net.Fire(key, ...)
			Hub.Net.Acquire()
			if Hub.AntiBan and Hub.AntiBan.IsBlocked() then
				return
			end
			if Hub.AntiBan then
				task.wait(0.02 + math.random() * 0.04)
			end
			return key:FireServer(...)
		end
		function Hub.Net.Invoke(remote, ...)
			Hub.Net.Acquire()
			if Hub.AntiBan and Hub.AntiBan.IsBlocked() then
				return
			end
			if Hub.AntiBan then
				task.wait(0.04 + math.random() * 0.06)
			end
			return remote:InvokeServer(...)
		end
	end
	Hub.Coord = { jobs = {}, last = nil }
	function Hub.Coord.Register(opts10, opts11, opts12, name3, name4)
		Hub.Coord.jobs[opts10] =
			{ prio = opts11, pending = opts12, busy = name3, giveUp = name4 or 240, since = nil, seen = nil, warned = false }
	end
	function Hub.Coord.Blocker(opts9)
		local now = os.clock()
		local val = nil
		for i, v in pairs(Hub.Coord.jobs) do
			local ok2, res = pcall(v.busy)
			local ok, err = pcall(v.pending)
			res = ok2 and res == true
			err = ok and err == true
			if res or err then
				v.since = v.since or now
				if v.seen and now - v.seen > 5 then
					v.since = now
				end
				v.seen = now
				if now - v.since > (res and v.giveUp * 2 or v.giveUp) then
					if not v.warned then
						v.warned = true
						Hub.say(i .. " is taking too long - continuing with the other features")
					end
				elseif v.prio < opts9 and not val then
					val = i
				end
			else
				v.since, v.seen, v.warned = nil, nil, false
			end
		end
		Hub.Coord.last = val
		return val
	end
	Hub.Warn = { MAX = 5, LIFETIME = 3600, list = {} }
	do
		local Warn = Hub.Warn
		local cur = "AZ_AOTR_v2/" .. tostring(LocalPlayer.UserId) .. "/Warnings.json"
		local function handler()
			return type(isfile) == "function" and type(readfile) == "function" and type(writefile) == "function"
		end
		local function helper()
			if not handler() then
				return
			end
			pcall(function()
				if type(makefolder) == "function" and type(isfolder) == "function" then
					if not isfolder("AZ_AOTR_v2") then
						makefolder("AZ_AOTR_v2")
					end
					local val = "AZ_AOTR_v2/" .. tostring(LocalPlayer.UserId)
					if not isfolder(val) then
						makefolder(val)
					end
				end
				writefile(cur, HttpService2:JSONEncode({ t = Warn.list }))
			end)
		end
		local function cb()
			local now, tmp = os.time(), {}
			for i, v in ipairs(Warn.list) do
				if type(v) == "number" and now - v < Warn.LIFETIME and v <= now + 60 then
					tmp[#tmp + 1] = v
				end
			end
			local val = #tmp ~= #Warn.list
			Warn.list = tmp
			return val
		end
		pcall(function()
			if handler() and isfile(cur) then
				local data = HttpService2:JSONDecode(readfile(cur))
				if type(data) == "table" and type(data.t) == "table" then
					Warn.list = data.t
				end
			end
		end)
		cb()
		function Warn.Count()
			if cb() then
				helper()
			end
			if Warn.BanProbe then
				local ok, err = pcall(Warn.BanProbe)
				if ok and err then
					return Warn.MAX
				end
			end
			return math.min(math.max(#Warn.list, Warn.AttrCount or 0), Warn.MAX)
		end
		function Warn.IsBanned()
			return Warn.Count() >= Warn.MAX
		end
		function Warn.Add(key)
			cb()
			Warn.list[#Warn.list + 1] = os.time()
			table.sort(Warn.list)
			while #Warn.list > Warn.MAX do
				table.remove(Warn.list, 1)
			end
			helper()
			Hub.say(("[Warning] %d/%d%s"):format(#Warn.list, Warn.MAX, key and (" | " .. tostring(key)) or ""))
		end
		function Warn.NextExpiry()
			cb()
			local list = Warn.list[1]
			if not list then
				return nil
			end
			return math.max(0, Warn.LIFETIME - (os.time() - list))
		end
		function Warn.Test()
			Warn.Add("test (manual)")
		end
		function Warn.Clear()
			Warn.list = {}
			Warn.SeenMap = {}
			Warn.AttrCount = nil
			helper()
			Hub.say("[Warning] counter cleared (0/5)")
		end
	end
	do
		local cur = Hub.Warn
		local tbl = { Enabled = false, Limit = 3, Active = false, Since = 0, Saved = {}, Island = false }
		cur.Pause = tbl
		local tmp = "AZ_AOTR_v2/" .. tostring(LocalPlayer.UserId) .. "/WarnPause.json"
		local function cb()
			return type(isfile) == "function" and type(readfile) == "function" and type(writefile) == "function"
		end
		function tbl.Save()
			if not cb() then
				return
			end
			pcall(function()
				if type(makefolder) == "function" and type(isfolder) == "function" then
					if not isfolder("AZ_AOTR_v2") then
						makefolder("AZ_AOTR_v2")
					end
					local val = "AZ_AOTR_v2/" .. tostring(LocalPlayer.UserId)
					if not isfolder(val) then
						makefolder(val)
					end
				end
				writefile(
					tmp,
					HttpService2:JSONEncode({
						enabled = tbl.Enabled,
						limit = tbl.Limit,
						active = tbl.Active,
						since = tbl.Since,
						saved = tbl.Saved,
						island = tbl.Island,
					})
				)
			end)
		end
		pcall(function()
			if cb() and isfile(tmp) then
				local data = HttpService2:JSONDecode(readfile(tmp))
				if type(data) == "table" then
					tbl.Enabled = data.enabled == true
					tbl.Island = data.island == true
					tbl.Limit = math.clamp(math.floor(tonumber(data.limit) or 3), 1, 4)
					tbl.Active = data.active == true
					tbl.Since = tonumber(data.since) or 0
					if type(data.saved) == "table" then
						tbl.Saved = data.saved
					end
				end
			end
		end)
	end
	do
		local Warn = Hub.Warn
		Warn.LogOn = true
		Warn.LogLines = {}
		local data = "AZ_AOTR_v2/SignalLog.txt"
		local cur, prev = {}, 0
		function Warn.Log(obj, target)
			if not Warn.LogOn or prev >= 600 then
				return
			end
			target = tostring(target):gsub("[\r\n]+", " ")
			if #target > 160 then
				target = target:sub(1, 160)
			end
			local out = obj .. "|" .. (target:gsub("%d+", "#"))
			if cur[out] then
				return
			end
			cur[out] = true
			prev += 1
			local text = ("[%s] %s: %s"):format(os.date("%H:%M:%S"), obj, target)
			Warn.LogLines[#Warn.LogLines + 1] = text
			pcall(function()
				if type(makefolder) == "function" and type(isfolder) == "function" and not isfolder("AZ_AOTR_v2") then
					makefolder("AZ_AOTR_v2")
				end
				if type(appendfile) == "function" then
					appendfile(data, text .. "\n")
				elseif type(writefile) == "function" then
					writefile(data, table.concat(Warn.LogLines, "\n"))
				end
			end)
		end
		function Warn.LogText()
			return table.concat(Warn.LogLines, "\n")
		end
		task.spawn(function()
			pcall(function()
				for v, k in pairs(LocalPlayer:GetAttributes()) do
					if not tostring(v):match("^SH_") then
						Warn.Log("ATTR", v .. " = " .. tostring(k))
					end
				end
				local tmp = {}
				local function readAttr(item)
					local text = tostring(item)
					if text:match("^SH_") then
						return
					end
					local child = LocalPlayer:GetAttribute(item)
					Warn.Log("ATTR", text .. " = " .. tostring(child))
					local key = text:lower()
					if key:find("warn", 1, true) or key:find("strike", 1, true) then
						if type(child) == "number" then
							Warn.AttrCount = math.clamp(math.floor(child), 0, Warn.MAX)
							local val = tmp[item] or 0
							tmp[item] = child
							for i = 1, math.min(math.floor(child) - math.floor(val), Warn.MAX) do
								Warn.Add("attribute: " .. text .. " = " .. tostring(child))
							end
						end
					end
					if
						key:find("ban", 1, true)
						or key:find("exploit", 1, true)
						or key:find("cheat", 1, true)
						or key:find("blacklist", 1, true)
						or key:find("suspic", 1, true)
						or key:find("punish", 1, true)
					then
						if
							child == true
							or (type(child) == "number" and child ~= 0)
							or (type(child) == "string" and child ~= "" and child:lower() ~= "false")
						then
							Warn.AttrCount = Warn.MAX
						end
					end
				end
				for i in pairs(LocalPlayer:GetAttributes()) do
					readAttr(i)
				end
				LocalPlayer.AttributeChanged:Connect(readAttr)
			end)
			task.wait(3)
			pcall(function()
				local ReplicatedStorage = game:GetService("ReplicatedStorage").Assets.Remotes:FindFirstChild("POST")
				if ReplicatedStorage then
					ReplicatedStorage.OnClientEvent:Connect(function(...)
						for i, v in ipairs({ ... }) do
							if type(v) == "string" and #v > 3 then
								Warn.Log("REMOTE", v)
								if Warn.Match and Warn.Match(v) and not Warn.SeenText(v) then
									pcall(Warn.Add, "remote: " .. tostring(v):sub(1, 60))
								end
							end
						end
					end)
				end
			end)
			pcall(function()
				local textChatService = game:GetService("TextChatService")
				if textChatService.OnIncomingMessage then
					textChatService.OnIncomingMessage:Connect(function(key)
						local text = tostring(key.Text or (key.Message and key.Message.Text) or "")
						local dkTextSource = key.TextSource or key.Source
						if dkTextSource == nil and text ~= "" then
							Warn.Log("CHAT", text)
							if Warn.Match and Warn.Match(text) and not Warn.SeenText(text) then
								pcall(Warn.Add, "chat: " .. text:sub(1, 60))
							end
						end
					end)
				end
			end)
		end)
	end
	do
		local prev = Hub.Warn
		local function isGui(src)
			local gui = src:FindFirstAncestorOfClass("ScreenGui")
			if not gui then
				return false
			end
			local name = gui.Name
			return name:find("AZ AOTR v2", 1, true) or name:find("AZ_AOTR_v2", 1, true) or name:find("Cascade", 1, true)
		end
		local function isA(arg)
			local val = arg
			while val and val ~= game do
				if val:IsA("GuiObject") and not val.Visible then
					return false
				end
				if val:IsA("ScreenGui") then
					return val.Enabled
				end
				val = val.Parent
			end
			return true
		end
		function prev.Snapshot()
			local tmp, cur = {}, 0
			local function cb(key, val)
				tmp[key] = tostring(val)
			end
			pcall(function()
				for i, v in pairs(LocalPlayer:GetAttributes()) do
					if not tostring(i):match("^SH_") then
						cb("ATTR player." .. i, v)
					end
				end
			end)
			pcall(function()
				local char = LocalPlayer.Character
				if char then
					for k, item in pairs(char:GetAttributes()) do
						cb("ATTR character." .. k, item)
					end
					local hum = char:FindFirstChildOfClass("Humanoid")
					if hum then
						for i, v in pairs(hum:GetAttributes()) do
							cb("ATTR humanoid." .. i, v)
						end
					end
				end
			end)
			pcall(function()
				for i, v in pairs(workspace:GetAttributes()) do
					cb("ATTR workspace." .. i, v)
				end
			end)
			pcall(function()
				for i, v in ipairs(LocalPlayer:GetDescendants()) do
					if v:IsA("ValueBase") and not v:GetFullName():find("PlayerGui", 1, true) then
						cb("VALUE " .. v:GetFullName():gsub("^Players%.[^%.]+%.", ""), v.Value)
					end
				end
			end)
			local playerGui = LocalPlayer:FindFirstChild("PlayerGui")
			if playerGui then
				for i, k in ipairs(playerGui:GetChildren()) do
					if k:IsA("ScreenGui") and not isGui(k) then
						cb("GUI " .. k.Name, k.Enabled and "on" or "off")
					end
				end
				for i, v in ipairs(playerGui:GetDescendants()) do
					cur += 1
					if cur % 400 == 0 then
						task.wait()
					end
					if
						(v:IsA("TextLabel") or v:IsA("TextButton"))
						and v.Text ~= ""
						and #v.Text < 200
						and not isGui(v)
						and isA(v)
					then
						cb("TEXT " .. v:GetFullName():gsub("^Players%.[^%.]+%.PlayerGui%.", ""), v.Text)
					end
				end
			end
			return tmp
		end
		local function helper(input)
			return (tostring(input):gsub("%d+", "#"))
		end
		function prev.Diff(key, obj)
			local val, tmp = {}, 0
			for item, row in pairs(obj) do
				if key[item] == nil then
					val[#val + 1] = "NEW      " .. item .. "  =  " .. row
				elseif key[item] ~= row then
					if helper(key[item]) ~= helper(row) then
						val[#val + 1] = "CHANGED  " .. item .. "  :  " .. key[item] .. "  ->  " .. row
					else
						tmp += 1
					end
				end
			end
			for v, k in pairs(key) do
				if obj[v] == nil then
					val[#val + 1] = "GONE     " .. v .. "  (was: " .. k .. ")"
				end
			end
			table.sort(val)
			local res = {
				"AZ AOTR v2 signal compare  " .. os.date("%H:%M:%S"),
				("%d changes, %d number-only changes hidden"):format(#val, tmp),
				"",
			}
			for i = 1, math.min(#val, 300) do
				res[#res + 1] = val[i]
			end
			if #val > 300 then
				res[#res + 1] = ("... %d more not shown"):format(#val - 300)
			end
			return table.concat(res, "\n")
		end
		function prev.TakeBase()
			task.spawn(function()
				prev.Base = prev.Snapshot()
				Hub.say("[Warning] baseline snapshot taken")
			end)
		end
		function prev.Compare(cb)
			task.spawn(function()
				local val = prev.Snapshot()
				local res = prev.Diff(prev.Base or {}, val)
				pcall(function()
					if type(writefile) == "function" then
						writefile("AZ_AOTR_v2/SignalDiff.txt", res)
					end
				end)
				if cb then
					cb(res)
				end
			end)
		end
	end
	do
		local Warn = Hub.Warn
		local data = {
			"you have been flagged",
			"account flagged",
			"account has been suspended",
			"suspicious activity detected",
			"cheating detected",
			"exploit detected",
			"you will be banned",
			"you have been banned",
			"shadow banned",
			"shadowban issued",
			"under review for",
			"anti-cheat triggered",
			"anticheat triggered",
			"automated detection",
			"reviewed by our team",
			"violation of terms",
			"kicked for suspicious",
			"ถูกแบน",
			"แบนถาวร",
			"คำเตือน",
			"ตรวจพบการโกง",
			"ตรวจพบการใช้",
			"บัญชีถูกระงับ",
			"ระงับการใช้งาน",
		}
		local out = {
			"banned",
			"shadow ban",
			"shadowban",
			"exploiter",
			"exploiting",
			"cheating",
			"cheater",
			"suspended",
			"anti-cheat",
			"anticheat",
			"flagged",
			"violation",
			"suspicious",
			"warn",
			"strike",
			"moderation",
			"penalt",
			"แบน",
			"โกง",
			"เตือน",
			"ระงับ",
		}
		local cur, prev = {}, true
		Warn.SeenMap = Warn.SeenMap or {}
		function Warn.Match(target)
			target = tostring(target):lower()
			if target == "" or #target >= 200 then
				return false
			end
			for i, k in ipairs(data) do
				if target:find(k, 1, true) then
					return true
				end
			end
			for i, v in ipairs(out) do
				if target:find(v, 1, true) then
					return true
				end
			end
			return false
		end
		function Warn.NormText(src)
			return tostring(src):lower():gsub("%d+", "#")
		end
		function Warn.SeenText(arg)
			local res = Warn.NormText(arg)
			local now = os.clock()
			local seenMap = Warn.SeenMap[res]
			if type(seenMap) == "number" and now - seenMap < 20 then
				return true
			end
			Warn.SeenMap[res] = now
			return false
		end
		local function isGui(input)
			local gui = input:FindFirstAncestorOfClass("ScreenGui")
			if not gui then
				return false
			end
			local name = gui.Name
			return name:find("AZ AOTR v2", 1, true) or name:find("AZ_AOTR_v2", 1, true) or name:find("Cascade", 1, true)
		end
		local function cb(obj)
			local val = obj
			while val and val ~= game do
				if val:IsA("GuiObject") and not val.Visible then
					return false
				end
				if val:IsA("ScreenGui") then
					return val.Enabled
				end
				val = val.Parent
			end
			return true
		end
		local tmp = {}
		local function isA(item)
			if not (item:IsA("TextLabel") or item:IsA("TextButton")) then
				return
			end
			if isGui(item) then
				return
			end
			local key = (item.Text or ""):lower()
			if key == "" or #key >= 200 then
				return
			end
			if item.Name == "Username" then
				return
			end
			if not prev then
				Warn.Log("TEXT", item.Text .. "   <" .. item.Name .. ">")
			end
			if Warn.Match(key) and cb(item) then
				local path = item:GetFullName() .. "|" .. Warn.NormText(key)
				tmp[path] = true
				if not cur[path] then
					cur[path] = true
					if not prev and not Warn.SeenText(key) then
						pcall(Warn.Add, item.Name .. ": " .. item.Text:sub(1, 60))
					end
				end
			end
		end
		task.spawn(function()
			task.wait(15)
			local playerGui = LocalPlayer:FindFirstChild("PlayerGui")
			if playerGui then
				playerGui.DescendantAdded:Connect(function(inst)
					pcall(function()
						if prev then
							return
						end
						isA(inst)
						if (inst:IsA("TextLabel") or inst:IsA("TextButton")) and not isGui(inst) then
							inst:GetPropertyChangedSignal("Text"):Connect(function()
								pcall(isA, inst)
							end)
							inst:GetPropertyChangedSignal("Visible"):Connect(function()
								pcall(isA, inst)
							end)
						end
					end)
				end)
			end
			while isAlive() do
				playerGui = LocalPlayer:FindFirstChild("PlayerGui")
				if playerGui then
					local val = 0
					tmp = {}
					for v, k in ipairs(playerGui:GetDescendants()) do
						val += 1
						if val % 500 == 0 then
							task.wait()
						end
						isA(k)
					end
					for i in pairs(cur) do
						if not tmp[i] then
							cur[i] = nil
						end
					end
					prev = false
				end
				task.wait(3)
			end
		end)
	end
	Hub.AntiBan = nil
	Hub.Stealth = {}
	do
		local Stealth = Hub.Stealth
		local UserInputService = game:GetService("UserInputService")
		Stealth.Config = {
			Enabled = true,
			MouseHumanize = true,
			ErrorBackoff = true,
			ProximityCheck = true,
			PatternBreak = true,
			AdaptiveCooldown = true,
			SuspiciousPlayerScan = true,
			WatchRadius = 120,
			MaxErrorStreak = 4,
			CooldownBase = 3,
			CooldownMax = 30,
			AnomalyThreshold = 0.001,
		}
		Stealth.Errors, Stealth.Cooldowns, Stealth.Watchers, Stealth.ActionVariety = {}, {}, {}, {}
		Stealth.SuspiciousScore, Stealth.LastWatchScan, Stealth.Clicks, Stealth.LastActionAt = 0, 0, {}, 0
		function Stealth.NoteError(input)
			if not Stealth.Config.ErrorBackoff then
				return
			end
			Stealth.Errors[input] = (Stealth.Errors[input] or 0) + 1
			if Stealth.Errors[input] >= Stealth.Config.MaxErrorStreak then
				local n = math.min(Stealth.Config.CooldownMax, Stealth.Config.CooldownBase * Stealth.Errors[input])
				Stealth.Cooldowns[input] = os.clock() + n
				Stealth.Errors[input] = 0
				if Hub.say then
					Hub.say("[Stealth] backoff " .. tostring(input) .. " " .. n .. "s")
				end
			end
		end
		function Stealth.IsCooling(obj)
			return (Stealth.Cooldowns[obj] or 0) > os.clock()
		end
		function Stealth.NoteAction(item)
			Stealth.ActionVariety[item] = (Stealth.ActionVariety[item] or 0) + 1
			Stealth.LastActionAt = os.clock()
		end
		function Stealth.ShouldBreakPattern()
			if not Stealth.Config.PatternBreak then
				return false
			end
			local val = 0
			for i, v in pairs(Stealth.ActionVariety) do
				val = val + v
			end
			if val < 20 then
				return false
			end
			return math.random() < 0.05
		end
		function Stealth.ScanWatchers()
			if not Stealth.Config.ProximityCheck then
				return
			end
			local now = os.clock()
			if now - Stealth.LastWatchScan < 2 then
				return
			end
			Stealth.LastWatchScan = now
			local char = LocalPlayer.Character
			local tmp = char and char:FindFirstChild("HumanoidRootPart")
			if not tmp then
				return
			end
			Stealth.Watchers = {}
			for i, v in ipairs(Players2:GetPlayers()) do
				if v ~= LocalPlayer and v.Character then
					local hrp = v.Character:FindFirstChild("HumanoidRootPart")
					if hrp then
						local val = (hrp.Position - tmp.Position).Magnitude
						if val <= Stealth.Config.WatchRadius then
							Stealth.Watchers[#Stealth.Watchers + 1] = { player = v, dist = val }
						end
					end
				end
			end
			table.sort(Stealth.Watchers, function(key, val)
				return key.dist < val.dist
			end)
		end
		function Stealth.IsWatched()
			return #Stealth.Watchers > 0
		end
		function Stealth.SuspiciousPlayer(name)
			if not name then
				return false
			end
			local val, tmp = pcall(function()
				return name:GetAttributes()
			end)
			if val and type(tmp) == "table" then
				for i, v in pairs(tmp) do
					local text = tostring(i):lower()
					if
						text:find("admin")
						or text:find("mod")
						or text:find("staff")
						or text:find("watcher")
						or text:find("owner")
						or text:find("dev")
					then
						if v == true or (type(v) == "number" and v > 0) then
							return true
						end
					end
				end
			end
			local ok2, err = pcall(function()
				return name:GetRankInGroup(game.CreatorId)
			end)
			if ok2 and err and err >= 200 then
				return true
			end
			local ok, res = pcall(function()
				return name.Name:lower()
			end)
			if ok and res and (res:find("admin") or res:find("moderator")) then
				return true
			end
			return false
		end
		function Stealth.ScanForSuspicious()
			if not Stealth.Config.SuspiciousPlayerScan then
				return false
			end
			for i, v in ipairs(Players2:GetPlayers()) do
				if Stealth.SuspiciousPlayer(v) then
					Stealth.SuspiciousScore = math.min(20, Stealth.SuspiciousScore + 1)
					if Hub.AntiBan then
						Hub.AntiBan.AddScore(8, "suspicious-player")
					end
					return true
				end
			end
			return false
		end
		function Stealth.AdaptiveWait(key)
			if not Stealth.Config.AdaptiveCooldown then
				return key
			end
			local val = 1
			if Hub.AntiBan then
				val = val + (Hub.AntiBan.Score or 0) / 100
			end
			if Stealth.IsWatched() then
				val = val * 1.4
			end
			return key * val
		end
		function Stealth.AnomalyCheck()
			if #Stealth.Clicks < 5 then
				return false
			end
			local prev = {}
			for i = 2, #Stealth.Clicks do
				prev[#prev + 1] = Stealth.Clicks[i] - Stealth.Clicks[i - 1]
			end
			if #prev < 3 then
				return false
			end
			local tmp, cur = 0, 0
			for i, v in ipairs(prev) do
				tmp = tmp + v
				cur = cur + v * v
			end
			local val = tmp / #prev
			return ((cur / #prev) - (val * val)) < Stealth.Config.AnomalyThreshold
		end
		function Stealth.RecordClick()
			Stealth.Clicks[#Stealth.Clicks + 1] = os.clock()
			if #Stealth.Clicks > 15 then
				table.remove(Stealth.Clicks, 1)
			end
		end
		function Stealth.BreakAnomaly()
			if Stealth.AnomalyCheck() then
				Stealth.Clicks = {}
				if Hub.say then
					Hub.say("[Stealth] click pattern reset")
				end
				task.wait(1.5 + math.random() * 2)
			end
		end
		task.spawn(function()
			while isAlive() do
				task.wait(3)
				pcall(Stealth.ScanWatchers)
				pcall(Stealth.ScanForSuspicious)
				pcall(Stealth.BreakAnomaly)
				if Stealth.SuspiciousScore > 0 then
					Stealth.SuspiciousScore = math.max(0, Stealth.SuspiciousScore - 0.1)
				end
			end
		end)
	end
	Hub.NetGuard = {}
	do
		local NetGuard = Hub.NetGuard
		local Stats = game:GetService("Stats")
		NetGuard.Config =
			{ Enabled = true, PingThreshold = 250, LagSpikeLimit = 8, MaxFails = 5, BackoffMin = 5, BackoffMax = 60 }
		NetGuard.PingHistory, NetGuard.LagSpikes, NetGuard.LastLagAt, NetGuard.ConsecutiveFails, NetGuard.BackoffUntil = {}, 0, 0, 0, 0
		function NetGuard.MeasurePing()
			local ok, res = pcall(function()
				return Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
			end)
			return (ok and tonumber(res)) or 0
		end
		function NetGuard.CheckPing()
			local res = NetGuard.MeasurePing()
			NetGuard.PingHistory[#NetGuard.PingHistory + 1] = res
			if #NetGuard.PingHistory > 30 then
				table.remove(NetGuard.PingHistory, 1)
			end
			if res > NetGuard.Config.PingThreshold then
				local now = os.clock()
				if now - NetGuard.LastLagAt > 5 then
					NetGuard.LastLagAt = now
					NetGuard.LagSpikes = NetGuard.LagSpikes + 1
					if Hub.AntiBan then
						Hub.AntiBan.AddScore(3, "lag-spike")
					end
				end
			end
		end
		function NetGuard.PingVariance()
			if #NetGuard.PingHistory < 5 then
				return 0
			end
			local tmp, cur, prev = 0, 0, 0
			for i, v in ipairs(NetGuard.PingHistory) do
				tmp = tmp + v
				cur = cur + v * v
				prev = prev + 1
			end
			local val = tmp / prev
			return math.sqrt(math.max(0, (cur / prev) - (val * val)))
		end
		function NetGuard.NoteFail()
			NetGuard.ConsecutiveFails = NetGuard.ConsecutiveFails + 1
			if NetGuard.ConsecutiveFails >= NetGuard.Config.MaxFails then
				local n = math.min(NetGuard.Config.BackoffMax, NetGuard.Config.BackoffMin * NetGuard.ConsecutiveFails)
				NetGuard.BackoffUntil = os.clock() + n
				NetGuard.ConsecutiveFails = 0
				if Hub.say then
					Hub.say("[NetGuard] backoff " .. n .. "s")
				end
			end
		end
		function NetGuard.NoteSuccess()
			NetGuard.ConsecutiveFails = 0
		end
		function NetGuard.IsBlocked()
			return os.clock() < NetGuard.BackoffUntil
		end
		task.spawn(function()
			while isAlive() do
				task.wait(2)
				if NetGuard.Config.Enabled then
					pcall(NetGuard.CheckPing)
				end
			end
		end)
	end
	Hub.Behavioral = {}
	do
		local Behavioral = Hub.Behavioral
		Behavioral.Config = {
			Enabled = true,
			MicroMove = true,
			OccasionalPause = true,
			PauseChance = 0.06,
			MicroMoveChance = 0.15,
			LookAroundChance = 0.10,
		}
		Behavioral.PauseUntil, Behavioral.LastMicroMove = 0, 0
		function Behavioral.MicroMove()
			if not Behavioral.Config.MicroMove then
				return
			end
			local currentCamera = workspace.CurrentCamera
			if not currentCamera then
				return
			end
			local cf = currentCamera.CFrame.Position
			local val = cf
				+ Vector3.new(math.random(-60, 60) / 100, math.random(-30, 30) / 100, math.random(-60, 60) / 100)
				+ currentCamera.CFrame.LookVector * 5
			pcall(function()
				currentCamera.CFrame = CFrame.lookAt(cf, val)
			end)
			Behavioral.LastMicroMove = os.clock()
		end
		function Behavioral.MaybePause()
			if not Behavioral.Config.OccasionalPause then
				return false
			end
			if math.random() < Behavioral.Config.PauseChance then
				Behavioral.PauseUntil = os.clock() + math.random(2, 8)
				return true
			end
			return false
		end
		function Behavioral.IsPaused()
			return os.clock() < Behavioral.PauseUntil
		end
		function Behavioral.HumanDelay(key)
			local pick = 0.7 + math.random() * 0.6
			local val = 0
			if math.random() < 0.1 then
				val = 0.2 + math.random() * 0.5
			end
			return key * pick + val
		end
		function Behavioral.LookAround()
			local currentCamera = workspace.CurrentCamera
			if not currentCamera then
				return
			end
			local cf = currentCamera.CFrame.Position
			local pick = math.random() * math.pi * 2
			local obj = cf + Vector3.new(math.cos(pick) * 50, math.random(-10, 10), math.sin(pick) * 50)
			pcall(function()
				currentCamera.CFrame = CFrame.lookAt(cf, obj)
			end)
		end
		task.spawn(function()
			while isAlive() do
				task.wait(2 + math.random() * 3)
				if Behavioral.Config.Enabled then
					if math.random() < Behavioral.Config.MicroMoveChance then
						pcall(Behavioral.MicroMove)
					end
					if math.random() < Behavioral.Config.LookAroundChance then
						pcall(Behavioral.LookAround)
					end
					pcall(Behavioral.MaybePause)
				end
			end
		end)
	end
	Hub.Fingerprint = {}
	do
		local Fingerprint = Hub.Fingerprint
		Fingerprint.Data = {
			SessionId = string.format("%06d", math.random(0, 999999)),
			StartTime = os.time(),
			Clicks = {},
			LastActivity = os.clock(),
		}
		function Fingerprint.RecordClick(key, item)
			Fingerprint.Data.Clicks[#Fingerprint.Data.Clicks + 1] = { x = key, y = item, t = os.clock() }
			if #Fingerprint.Data.Clicks > 30 then
				table.remove(Fingerprint.Data.Clicks, 1)
			end
			Fingerprint.Data.LastActivity = os.clock()
		end
		function Fingerprint.DetectAnomaly()
			if #Fingerprint.Data.Clicks < 5 then
				return false
			end
			local prev = {}
			for i = 2, #Fingerprint.Data.Clicks do
				prev[#prev + 1] = Fingerprint.Data.Clicks[i].t - Fingerprint.Data.Clicks[i - 1].t
			end
			if #prev < 3 then
				return false
			end
			local tmp, cur = 0, 0
			for i, v in ipairs(prev) do
				tmp = tmp + v
				cur = cur + v * v
			end
			local val = tmp / #prev
			return ((cur / #prev) - (val * val)) < 0.0008
		end
		function Fingerprint.BreakAnomaly()
			if Fingerprint.DetectAnomaly() then
				Fingerprint.Data.Clicks = {}
				task.wait(1 + math.random() * 2)
			end
		end
		function Fingerprint.AgeMinutes()
			return (os.time() - Fingerprint.Data.StartTime) / 60
		end
		task.spawn(function()
			while isAlive() do
				task.wait(5)
				pcall(Fingerprint.BreakAnomaly)
			end
		end)
	end
	Hub.DetectorSim = {}
	do
		local DetectorSim = Hub.DetectorSim
		DetectorSim.Signals, DetectorSim.History = {}, {}
		function DetectorSim.Record(key, item)
			DetectorSim.Signals[key] = (DetectorSim.Signals[key] or 0) + (item or 1)
			DetectorSim.History[#DetectorSim.History + 1] = { t = os.clock(), s = key, w = item or 1 }
			if #DetectorSim.History > 100 then
				table.remove(DetectorSim.History, 1)
			end
		end
		function DetectorSim.Score()
			local now, val = os.clock(), 0
			for i, v in ipairs(DetectorSim.History) do
				val = val + v.w * math.exp(-(now - v.t) / 300)
			end
			return val
		end
		function DetectorSim.Level()
			local res = DetectorSim.Score()
			if res < 5 then
				return "green"
			end
			if res < 15 then
				return "yellow"
			end
			if res < 30 then
				return "orange"
			end
			return "red"
		end
		function DetectorSim.Recommendation()
			local res = DetectorSim.Level()
			if res == "green" then
				return 1
			end
			if res == "yellow" then
				return 0.8
			end
			if res == "orange" then
				return 0.5
			end
			return 0.2
		end
	end
	do
		local tmp = Hub.Net.Fire
		function Hub.Net.Fire(val, ...)
			if Hub.NetGuard and Hub.NetGuard.IsBlocked() then
				return
			end
			if Hub.Stealth and Hub.Stealth.ShouldBreakPattern() then
				task.wait(0.3 + math.random() * 1.5)
			end
			local ok = pcall(tmp, val, ...)
			if Hub.NetGuard then
				if ok then
					Hub.NetGuard.NoteSuccess()
				else
					Hub.NetGuard.NoteFail()
				end
			end
			if Hub.Stealth then
				Hub.Stealth.RecordClick()
			end
			if Hub.DetectorSim then
				Hub.DetectorSim.Record("net-fire", 0.05)
			end
			return ok
		end
		local net = Hub.Net.Invoke
		function Hub.Net.Invoke(key, ...)
			if Hub.NetGuard and Hub.NetGuard.IsBlocked() then
				return
			end
			if Hub.Stealth and Hub.Stealth.ShouldBreakPattern() then
				task.wait(0.3 + math.random() * 1.5)
			end
			local ok, err = pcall(net, key, ...)
			if Hub.NetGuard then
				if ok then
					Hub.NetGuard.NoteSuccess()
				else
					Hub.NetGuard.NoteFail()
				end
			end
			if Hub.DetectorSim then
				Hub.DetectorSim.Record("net-invoke", 0.05)
			end
			return ok, err
		end
	end
	task.spawn(function()
		while isAlive() do
			task.wait(4)
			if Hub.DetectorSim and Hub.AntiBan then
				local res = Hub.DetectorSim.Level()
				if res == "orange" then
					Hub.AntiBan.Paused = true
					task.wait(4 + math.random() * 8)
					Hub.AntiBan.Paused = false
				elseif res == "red" then
					Hub.AntiBan.Paused = true
					Hub.AntiBan.Resting = true
					if Hub.say then
						Hub.say("[DetectorSim] red level, resting")
					end
					task.wait(15 + math.random() * 20)
					Hub.AntiBan.Resting = false
					Hub.AntiBan.Paused = false
					Hub.DetectorSim.History = {}
				end
			end
		end
	end)
	Hub.DamageGuard = {}
	do
		local DamageGuard = Hub.DamageGuard
		DamageGuard.Config = { Enabled = true, MaxHitsPerSecond = 120, MaxKillsPerMinute = 90, MinTitanLifeSeconds = 1.2 }
		DamageGuard.Hits, DamageGuard.Kills = {}, {}
		DamageGuard.TitanLife = setmetatable({}, { __mode = "k" })
		DamageGuard.Paused = false
		function DamageGuard.NoteTitan(item)
			if item and not DamageGuard.TitanLife[item] then
				DamageGuard.TitanLife[item] = os.clock()
			end
		end
		function DamageGuard.CanHit()
			return true
		end
		function DamageGuard.NoteHit()
			DamageGuard.Hits[#DamageGuard.Hits + 1] = os.clock()
			while #DamageGuard.Hits > 200 do
				table.remove(DamageGuard.Hits, 1)
			end
		end
		function DamageGuard.NoteKill(key)
			DamageGuard.Kills[#DamageGuard.Kills + 1] = os.clock()
			while #DamageGuard.Kills > 500 do
				table.remove(DamageGuard.Kills, 1)
			end
			if key then
				DamageGuard.TitanLife[key] = nil
			end
			local now, val = os.clock(), 0
			for i = #DamageGuard.Kills, 1, -1 do
				if now - DamageGuard.Kills[i] > 60 then
					break
				end
				val = val + 1
			end
			if val > DamageGuard.Config.MaxKillsPerMinute then
				DamageGuard.Paused = true
				if Hub.AntiBan then
					Hub.AntiBan.AddScore(20, "kill-rate")
				end
				if Hub.say then
					Hub.say("[DamageGuard] kill rate too high, pausing 10s")
				end
				task.delay(10, function()
					DamageGuard.Paused = false
				end)
			end
		end
	end
	Hub.RemoteGuard = {}
	do
		local remoteGuard = Hub.RemoteGuard
		remoteGuard.Config = {
			Enabled = true,
			KnownRemotes = {
				POST = true,
				GET = true,
				S_Missions = true,
				S_Equipment = true,
				S_Achievements = true,
				S_Skills = true,
				Cannon = true,
				Family = true,
			},
			KnownArgs = {
				POST = { Attacks = true, Hitboxes = true, Spears = true, Functions = true, S_Skills = true },
				GET = {
					Blades = true,
					Functions = true,
					Family = true,
					Spears = true,
					S_Missions = true,
					S_Equipment = true,
					S_Achievements = true,
					S_Skills = true,
					Cannon = true,
				},
			},
		}
		remoteGuard.Blocked = {}
		function remoteGuard.IsSafe(name, ...)
			if not remoteGuard.Config.Enabled or not name then
				return true
			end
			local text = tostring(name.Name)
			if not remoteGuard.Config.KnownRemotes[text] then
				remoteGuard.Blocked[#remoteGuard.Blocked + 1] = text
				if Hub.say then
					Hub.say("[RemoteGuard] blocked unknown remote: " .. text)
				end
				return false
			end
			local gIConfig = remoteGuard.Config.KnownArgs[text]
			if gIConfig then
				local picked = select(1, ...)
				if type(picked) == "string" and not gIConfig[picked] then
					remoteGuard.Blocked[#remoteGuard.Blocked + 1] = text .. "." .. picked
					if Hub.say then
						Hub.say("[RemoteGuard] blocked unknown call: " .. text .. "." .. picked)
					end
					return false
				end
			end
			return true
		end
	end
	Hub.MovementGuard = {}
	do
		local MovementGuard = Hub.MovementGuard
		MovementGuard.Config =
			{ Enabled = true, MaxSpeed = 500, MaxTeleport = 400, TeleportWindow = 10, MaxTeleportsInWindow = 5 }
		MovementGuard.LastPos, MovementGuard.LastT = nil, 0
		MovementGuard.Teleports = {}
		function MovementGuard.Check()
			if not MovementGuard.Config.Enabled then
				return
			end
			local char = LocalPlayer.Character
			local hrp = char and char:FindFirstChild("HumanoidRootPart")
			if not hrp then
				MovementGuard.LastPos = nil
				return
			end
			local now = os.clock()
			if MovementGuard.LastPos then
				local cur = now - MovementGuard.LastT
				if cur > 0.01 then
					local tmp = (hrp.Position - MovementGuard.LastPos).Magnitude
					if tmp > MovementGuard.Config.MaxTeleport then
						MovementGuard.Teleports[#MovementGuard.Teleports + 1] = now
						while #MovementGuard.Teleports > 0 and now - MovementGuard.Teleports[1] > MovementGuard.Config.TeleportWindow do
							table.remove(MovementGuard.Teleports, 1)
						end
						if #MovementGuard.Teleports >= MovementGuard.Config.MaxTeleportsInWindow then
							if Hub.AntiBan then
								Hub.AntiBan.AddScore(15, "teleport-spam")
							end
							if Hub.say then
								Hub.say("[MovementGuard] teleport spam -> pausing fly")
							end
							if Hub.Farm then
								Hub.Farm.PauseUntil = math.max(Hub.Farm.PauseUntil or 0, now + 3)
							end
							MovementGuard.Teleports = {}
						end
					end
					local val = tmp / cur
					if val > MovementGuard.Config.MaxSpeed and not (Hub.Farm and Hub.Farm.Refilling) then
						if Hub.AntiBan then
							Hub.AntiBan.AddScore(1, "speed")
						end
					end
				end
			end
			MovementGuard.LastPos, MovementGuard.LastT = hrp.Position, now
		end
		task.spawn(function()
			while isAlive() do
				task.wait(0.1)
				pcall(MovementGuard.Check)
			end
		end)
	end
	do
		local tmp = Hub.Net.Fire
		function Hub.Net.Fire(val, ...)
			if Hub.RemoteGuard and not Hub.RemoteGuard.IsSafe(val, ...) then
				return
			end
			if Hub.DamageGuard then
				local picked = select(1, ...)
				if picked == "Hitboxes" or picked == "Attacks" then
					if not Hub.DamageGuard.CanHit() then
						return
					end
					Hub.DamageGuard.NoteHit()
				end
			end
			return tmp(val, ...)
		end
		local net = Hub.Net.Invoke
		function Hub.Net.Invoke(key, ...)
			if Hub.RemoteGuard and not Hub.RemoteGuard.IsSafe(key, ...) then
				return false, "blocked"
			end
			return net(key, ...)
		end
	end
	task.spawn(function()
		local titans = workspace:WaitForChild("Titans", 30)
		if not titans then
			return
		end
		local val
		val = titans.ChildAdded:Connect(function(key)
			if not isAlive() then
				if val then
					val:Disconnect()
				end
				return
			end
			if Hub.DamageGuard then
				Hub.DamageGuard.NoteTitan(key)
			end
		end)
		for i, v in ipairs(titans:GetChildren()) do
			if Hub.DamageGuard then
				Hub.DamageGuard.NoteTitan(v)
			end
		end
	end)
	Hub.Density = {}
	do
		local density = Hub.Density
		local val, tmp = 1.0, 1.0
		local now = os.clock() + 60
		function density.Tick()
			if os.clock() < now then
				return
			end
			now = os.clock() + 45 + math.random() * 90
			local pick = math.random()
			if pick < 0.15 then
				tmp = 0.5
			elseif pick < 0.55 then
				tmp = 0.85
			elseif pick < 0.85 then
				tmp = 1.0
			else
				tmp = 0.65
			end
		end
		function density.Factor()
			val = val + (tmp - val) * 0.1
			return val
		end
		task.spawn(function()
			while isAlive() do
				task.wait(1)
				density.Tick()
			end
		end)
	end
	Hub.CombatRealism = {}
	do
		local combatRealism = Hub.CombatRealism
		local prev = 0
		local cur = os.clock()
		function combatRealism.Tick()
			local now = os.clock() - cur
			prev = math.min(0.45, now / 14400)
		end
		function combatRealism.MissChance()
			local pick = 0.05 + math.random() * 0.07
			local tmp = prev * 0.20
			local val = 0
			if Hub.AntiBan and Hub.AntiBan.Score then
				val = Hub.AntiBan.Score / 100 * 0.15
			end
			return math.min(0.35, pick + tmp + val)
		end
		function combatRealism.ShouldMiss()
			return math.random() < combatRealism.MissChance()
		end
		function combatRealism.AttackGap(key)
			local pick = math.random()
			if pick < 0.1 then
				return key * (1.6 + math.random() * 1.2)
			end
			if pick < 0.2 then
				return key * 0.6
			end
			return key * (0.9 + math.random() * 0.2)
		end
		task.spawn(function()
			while isAlive() do
				task.wait(30)
				combatRealism.Tick()
			end
		end)
	end
	Hub.Filler = {}
	do
		local filler = Hub.Filler
		local now = os.clock() + math.random(180, 400)
		local function playAnim()
			local currentCamera = workspace.CurrentCamera
			if not currentCamera then
				return
			end
			local cf = currentCamera.CFrame.Position
			local obj = cf + Vector3.new(math.random(-120, 120), math.random(-20, 20), math.random(-120, 120))
			TweenService2:Create(currentCamera, TweenInfo.new(1.2, Enum.EasingStyle.Sine), { CFrame = CFrame.lookAt(cf, obj) }):Play()
		end
		local function helper()
			VirtualInputManager2:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
			task.wait(0.15)
			VirtualInputManager2:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
		end
		local function findChild()
			local interface = PlayerGui:FindFirstChild("Interface")
			local topbar = interface and interface:FindFirstChild("Topbar")
			local main = topbar and topbar:FindFirstChild("Main")
			local icons = main and main:FindFirstChild("Icons")
			if not icons then
				return
			end
			for i, v in ipairs(icons:GetChildren()) do
				if v:IsA("GuiButton") and math.random() > 0.7 then
					local hFAbsolutePosition = v.AbsolutePosition + v.AbsoluteSize / 2
					VirtualInputManager2:SendMouseButtonEvent(hFAbsolutePosition.X, hFAbsolutePosition.Y, 0, true, game, 0)
					task.wait(0.05)
					VirtualInputManager2:SendMouseButtonEvent(hFAbsolutePosition.X, hFAbsolutePosition.Y, 0, false, game, 0)
					task.wait(2 + math.random() * 3)
					VirtualInputManager2:SendKeyEvent(true, Enum.KeyCode.Escape, false, game)
					task.wait(0.05)
					VirtualInputManager2:SendKeyEvent(false, Enum.KeyCode.Escape, false, game)
					break
				end
			end
		end
		function filler.MaybeRun()
			if os.clock() < now then
				return
			end
			if not Farm.CanUseHere() and not InLobby then
				return
			end
			if Hub.AntiBan and Hub.AntiBan.IsBlocked() then
				return
			end
			if Farm.Blades and Farm.Blades.Status == "Attacking" then
				return
			end
			now = os.clock() + math.random(180, 480)
			local pick = math.random(3)
			if pick == 1 then
				pcall(playAnim)
			elseif pick == 2 then
				pcall(helper)
			else
				pcall(findChild)
			end
		end
		task.spawn(function()
			while isAlive() do
				task.wait(15)
				pcall(filler.MaybeRun)
			end
		end)
	end
	local SliderLimits = {
		SafeTime = { 0, 300 },
		FailSafeAt = { 0, 100 },
		FlySpeed = { 600, 2000 },
		StartDelay = { 0, 60 },
		PartCooldown = { 4, 10 },
		FlyHeight = { 150, 500 },
		BossSettle = { 0, 30 },
		LeaveAtWave = { 1, 100 },
		WaveDieAtNum = { 1, 100 },
		ShopMaxPrice = { 0, 1000000 },
		MarketBoostAmount = { 1, 99 },
		MarketSpinAmount = { 1, 99 },
		MarketCrateAmount = { 1, 99 },
		ShopReserve = { 0, 1000000 },
		ClearWaveRange = { 50, 2000 },
		WaveMinGold = { 0, 10000000 },
		AutoSkillHoldTime = { 1, 10 },
		AutoSkillDelay = { 1, 30 },
		AttackSpeed = { 0, 5 },
		MultiHitCount = { 2, 20 },
		RetryAmount = { 1, 50 },
		SpinListSize = { 5, 100 },
		DefendErenRadius = { 50, 2000 },
		SkipCutsceneDelay = { 0, 30 },
		ThunderTargets = { 0, 200 },
		ThunderRange = { 50, 10000 },
		SkillLeftPriority = { 1, 3 },
		SkillMiddlePriority = { 1, 3 },
		SkillRightPriority = { 1, 3 },
		CraftChanceCommonRare = { 0, 100 },
		CraftChanceRareEpic = { 0, 100 },
		CraftChanceEpicLegendary = { 0, 100 },
		CraftChanceLegendaryMythic = { 0, 100 },
		CraftChanceMythicDivine = { 0, 100 },
		PrestigeStopAt = { 1, 5 },
		NetRate = { 20, 100 },
		RefillStandoff = { 0, 15 },
	}
	Hub.Memories = {
		{
			Id = "Thanatophobia",
			Name = "[Defense] Thanatophobia",
			Stars = 4,
			Desc = "When below 40.0% HEALTH: +25.0% DMG RED., +15.0% INJURY CHANCE RED. and heal an injury every 15s",
		},
		{
			Id = "Necromantic",
			Name = "[Defense] Necromantic",
			Stars = 4,
			Desc = "Upon ignoring death, gain +20.0% DMG, +25.0% HEALTH and +15.0% SPEED",
		},
		{
			Id = "SteelFrame",
			Name = "[Defense] Steel Frame",
			Stars = 3,
			Desc = "All explosions deal 25.0% less self DMG and grant immunity to any explosions for 5s",
		},
		{ Id = "Resilience", Name = "[Defense] Resilience", Stars = 3, Desc = "Ignore up to 1 killing blows per match" },
		{
			Id = "Vengeflare",
			Name = "[Defense] Vengeflare",
			Stars = 3,
			Desc = "Reflect 50.0% of any incoming damage for the next 20s when Tough As Nails is active",
		},
		{
			Id = "Aegisurge",
			Name = "[Defense] Aegisurge",
			Stars = 2,
			Desc = "Gain a temporary shield that has 15.0% of your MAX HEALTH for 20s after a titan kill",
		},
		{ Id = "Riposte", Name = "[Defense] Riposte", Stars = 2, Desc = "Successful counters instantly execute a titan" },
		{ Id = "Guardian", Name = "[Defense] Guardian", Stars = 1, Desc = "Ignore up to 2 injuries per match" },
		{ Id = "Deflectra", Name = "[Defense] Deflectra", Stars = 1, Desc = "5.0% chance to completely block incoming damage" },
		{
			Id = "Afterimages",
			Name = "[Offense] Afterimages",
			Stars = 4,
			Desc = "Explosions create a smaller explosion in their wake, doing 40.0% DMG (4s CD)",
		},
		{
			Id = "Overslash",
			Name = "[Offense] Overslash",
			Stars = 4,
			Desc = "30.0% of any excess DMG from a finishing blow applies to other titans in a 125m radius (4s CD)",
		},
		{
			Id = "Gambler",
			Name = "[Offense] Gambler",
			Stars = 4,
			Desc = "All DMG dealt fluctuates between 75.0% - 130.0% (Perfect Form makes this 85.0% - 140.0%)",
		},
		{
			Id = "Supernova",
			Name = "[Offense] Supernova",
			Stars = 3,
			Desc = "Increase TS DMG by 25.0%, but for every 100m away from your explosion, lose 2.5% TS DMG",
		},
		{
			Id = "Amputation",
			Name = "[Offense] Amputation",
			Stars = 3,
			Desc = "Critical hits dealt to non-boss type titans' limbs disables limb regeneration",
		},
		{
			Id = "Assassin",
			Name = "[Offense] Assassin",
			Stars = 3,
			Desc = "Blade skills deal 25.0% more DMG and have +15.0% SKILL CD REDUCTION",
		},
		{
			Id = "Quakestrike",
			Name = "[Offense] Quakestrike",
			Stars = 3,
			Desc = "Each kill increases DMG by 1.5%, resets after reloading",
		},
		{ Id = "Furyforge", Name = "[Offense] Furyforge", Stars = 3, Desc = "Increase DMG by 0.4% for every 1.0% of HEALTH lost" },
		{
			Id = "Stormcharged",
			Name = "[Offense] Stormcharged",
			Stars = 2,
			Desc = "DMG increases by 3.0% for each shifter currently active in a match",
		},
		{
			Id = "Stalwart",
			Name = "[Offense] Stalwart",
			Stars = 2,
			Desc = "BLADE DURABILITY increases by 3.0% for every broken segment",
		},
		{
			Id = "Surgeshot",
			Name = "[Offense] Surgeshot",
			Stars = 1,
			Desc = "Holding your Spears M1 for longer increases the BLAST RADIUS",
		},
		{ Id = "Swiftshot", Name = "[Offense] Swiftshot", Stars = 1, Desc = "Refilling your gas and blades is 25.0% faster" },
		{
			Id = "Crescendo",
			Name = "[Offense] Crescendo",
			Stars = 1,
			Desc = "Deal an additional 20.0% DMG to titans that are stunned",
		},
		{
			Id = "Blitzblade",
			Name = "[Offense] Blitzblade",
			Stars = 1,
			Desc = "Holding your Blades M1 for longer increases the total DMG",
		},
		{
			Id = "Bloodthief",
			Name = "[Support] Bloodthief",
			Stars = 4,
			Desc = "Being hooked onto an enemy titan recovers 3.0% HEALTH every 2s",
		},
		{
			Id = "Apotheosis",
			Name = "[Support] Apotheosis",
			Stars = 4,
			Desc = "Awakening Bar fills 15.0% faster, can shift at 60.0% bar and +1.25% DMG for every 10.0% of Bar filled",
		},
		{ Id = "Tactician", Name = "[Support] Tactician", Stars = 3, Desc = "All support skill effects are multiplied by 1.15x" },
		{
			Id = "Omnirange",
			Name = "[Support] Omnirange",
			Stars = 3,
			Desc = "Any ranged skills now affect all players, regardless of range",
		},
		{ Id = "Flashstep", Name = "[Support] Flashstep", Stars = 3, Desc = "Dashes/Flips now have I-Frames" },
		{ Id = "GemFiend", Name = "[Support] Gem Fiend", Stars = 2, Desc = "Obtain +10.0% more Gems from AFK Zone/Mission Streak" },
		{
			Id = "Vitalize",
			Name = "[Support] Vitalize",
			Stars = 2,
			Desc = "Saving a teammate heals both of you for 10.0% HEALTH, each dealing 25.0% more DMG next hit",
		},
		{ Id = "Lifefeed", Name = "[Support] Lifefeed", Stars = 2, Desc = "Gain 2.0% of your HEALTH back per titan kill" },
		{
			Id = "CooldownBlitz",
			Name = "[Support] Cooldown Blitz",
			Stars = 1,
			Desc = "SKILL COOLDOWN REDUCTION increases by 10.0%",
		},
		{
			Id = "Mendmaster",
			Name = "[Support] Mendmaster",
			Stars = 1,
			Desc = "Gain 1 extra bandage after refilling your gas and blades",
		},
	}
	for v12, k2 in ipairs(Hub.Memories) do
		k2.Key = "Mem_" .. k2.Id
		Settings[k2.Key] = 5
		SliderLimits[k2.Key] = { 0, 10 }
	end
	local Widgets = { Defaults = { Cfg = {}, Hub = {} }, Refreshers = {} }
	for i8, v11 in pairs(Settings) do
		if type(v11) == "table" then
			local val = {}
			for i, v in ipairs(v11) do
				val[i] = v
			end
			Widgets.Defaults.Cfg[i8] = val
		else
			Widgets.Defaults.Cfg[i8] = v11
		end
	end
	function Widgets.Add(opts8)
		Widgets.Refreshers[#Widgets.Refreshers + 1] = opts8
	end
	function Widgets.Link(opts4, opts5, opts6, opts7)
		Widgets.Add(function()
			local val = opts5[opts6]
			if opts4.Value ~= val then
				opts4.Value = val
			end
			if opts7 then
				opts7(opts4, val)
			end
		end)
		return opts4
	end
	function Widgets.Refresh()
		for i, v in ipairs(Widgets.Refreshers) do
			pcall(v)
		end
	end
	local DATA_DIR = "AZ_AOTR_v2"
	local MENU_STATE_FILE = DATA_DIR .. "/AOTR_Menu_" .. tostring(LocalPlayer.UserId) .. ".json"
	local hasFileIO = type(writefile) == "function" and type(readfile) == "function" and type(isfile) == "function"
	local function clampDelay(target9)
		target9 = tonumber(target9) or 10
		return math.clamp(math.floor(target9 + 0.5), MIN_DELAY, MAX_DELAY)
	end
	local function applyConfig(opts3)
		if type(opts3) ~= "table" then
			return
		end
		if type(opts3.Slot) == "number" and opts3.Slot >= 1 and opts3.Slot <= 3 then
			Settings.Slot = math.floor(opts3.Slot)
		end
		if opts3.JoinDelay ~= nil then
			Settings.JoinDelay = clampDelay(opts3.JoinDelay)
		end
		if opts3.MissionJoinDelay ~= nil then
			Settings.MissionJoinDelay = clampDelay(opts3.MissionJoinDelay)
		end
		if opts3.AdvMissionJoinDelay ~= nil then
			Settings.AdvMissionJoinDelay = clampDelay(opts3.AdvMissionJoinDelay)
		end
		if opts3.RaidJoinDelay ~= nil then
			Settings.RaidJoinDelay = clampDelay(opts3.RaidJoinDelay)
		end
		if opts3.WaveJoinDelay ~= nil then
			Settings.WaveJoinDelay = clampDelay(opts3.WaveJoinDelay)
		end
		for key, child in ipairs({
			"AutoSelect",
			"AutoJoin",
			"AutoSpin",
			"SpinUseDelay",
			"SpinShowList",
			"AutoClaimMain",
			"AutoClaimSide",
			"AutoClaimAchievements",
			"AutoClaimWeekly",
			"AutoClaimDaily",
			"AutoCloseDailyReward",
			"AutoOpenPages",
			"AutoQuestThunder",
			"AutoQuestThunderR1",
			"AutoQuestThunderR2",
			"AutoQuestThunderR3",
			"AutoUpgradeBlade",
			"AutoUpgradeThunder",
			"AutoEquipThunder",
			"AutoEquipBlade",
			"AutoBestGrade",
			"AutoBoostMission",
			"AutoCreateMission",
			"AutoStartMission",
			"AdvAutoStartMission",
			"AutoCreateRaid",
			"AutoStartRaid",
			"AutoFarmRaid",
			"WaveUpgradeBlades",
			"WaveShopBuy",
			"AutoCreateWave",
			"AutoStartWave",
			"AutoRefillWave",
			"AutoRollBlessing",
			"WaveCollectCrate",
			"WaveUpgradeGear",
			"WaveBaseUpgrade",
			"WaveBaseMax",
			"WaveBaseRegen",
			"WaveBaseReplenish",
			"WaveBaseRefills",
			"WaveBaseRevive",
			"WaveBuySpears",
			"WaveDieAt",
			"RollStopOnMatch",
			"UpgMaxHP",
			"UpgRegen",
			"UpgReplenish",
			"UpgRefills",
			"UpgRevive",
			"ShopPerk",
			"ShopArtifact",
			"ShopMemory",
			"ShopCrates",
			"ShopStar1",
			"ShopStar2",
			"ShopStar3",
			"ShopStar4",
			"ShopStar5",
			"ShopPerkStar1",
			"ShopPerkStar2",
			"ShopPerkStar3",
			"ShopPerkStar4",
			"ShopPerkStar5",
			"ShopArtifactStar1",
			"ShopArtifactStar2",
			"ShopArtifactStar3",
			"ShopArtifactStar4",
			"ShopArtifactStar5",
			"ShopMemoryStar1",
			"ShopMemoryStar2",
			"ShopMemoryStar3",
			"ShopMemoryStar4",
			"ShopMemoryStar5",
			"AutoFarm",
			"AutoClickHold",
			"HitFxOnMe",
			"SlashFx",
			"WaitForBoss",
			"AutoFarmThunder",
			"AutoFarmSmart",
			"RefillEnabled",
			"RefillSmart",
			"RefillPickBlade",
			"RefillPickThunder",
			"RefillFar",
			"SafeFarm",
			"AutoReload",
			"AutoRefillsBlade",
			"AutoRefillsThunder",
			"DamageMultiplier",
			"HoldLastTitan",
			"AutoFailSafe",
			"NoClip",
			"HitAllParts",
			"AutoRetry",
			"AutoLeave",
			"AutoLeaveWhenRetryComplete",
			"AutoLeaveOnRetryBug",
			"AutoReady",
			"AutoVoteSkip",
			"AutoLeaveAtWave",
			"AutoSkipCutscene",
			"AutoOpenChestFree",
			"AutoOpenChestPremium",
			"AutoFinishChest",
			"CannonFarmSmall",
			"AutoDefendEren",
			"AutoCannon",
			"UseThunderSpears",
			"AutoSkillOn",
			"AutoSkill1",
			"AutoSkill2",
			"AutoSkill3",
			"AutoSkill4",
			"AutoSkill5",
			"AutoUpgradeSkills",
			"SkillLeft",
			"SkillMiddle",
			"SkillRight",
			"AutoBuyBoosts",
			"AutoUsePotions",
			"AutoBuySpins",
			"AutoBuyCrates",
			"AutoOpenCrates",
			"AutoCraftPerks",
			"CraftCommonRare",
			"CraftRareEpic",
			"CraftEpicLegendary",
			"CraftLegendaryMythic",
			"CraftMythicDivine",
			"AutoPrestige",
		}) do
			if type(opts3[child]) == "boolean" then
				Settings[child] = opts3[child]
			end
		end
		for j = 1, 5 do
			local val = opts3["ShopStar" .. j]
			if type(val) == "boolean" then
				for i, v in ipairs({ "ShopPerkStar", "ShopArtifactStar", "ShopMemoryStar" }) do
					if opts3[v .. j] == nil then
						Settings[v .. j] = val
					end
				end
			end
		end
		if type(opts3.RetryDone) == "number" and opts3.RetryDone == opts3.RetryDone and opts3.RetryDone >= 0 then
			Settings.RetryDone = math.floor(opts3.RetryDone)
		end
		if
			type(opts3.QuestR3Played) == "number"
			and opts3.QuestR3Played == opts3.QuestR3Played
			and opts3.QuestR3Played >= 0
		then
			Settings.QuestR3Played = math.floor(opts3.QuestR3Played)
		end
		if type(opts3.Streak) == "number" and opts3.Streak == opts3.Streak and opts3.Streak >= 0 then
			Settings.Streak = math.floor(opts3.Streak)
		end
		for i, entry in pairs(SliderLimits) do
			if type(opts3[i]) == "number" and opts3[i] == opts3[i] then
				Settings[i] = math.clamp(math.floor(opts3[i] + 0.5), entry[1], entry[2])
			end
		end
		if type(opts3.SpinDelay) == "number" and opts3.SpinDelay == opts3.SpinDelay then
			Settings.SpinDelay = math.clamp(math.floor(opts3.SpinDelay * 2 + 0.5) / 2, 0.5, 10)
		end
		if type(opts3.SafeFarmHookDelay) == "number" and opts3.SafeFarmHookDelay == opts3.SafeFarmHookDelay then
			Settings.SafeFarmHookDelay = math.clamp(math.floor(opts3.SafeFarmHookDelay * 10 + 0.5) / 10, 0.3, 3.0)
		end
		if opts3.AutoCreateMission == nil and type(opts3.RememberAutoCreate) == "boolean" then
			Settings.AutoCreateMission = opts3.RememberAutoCreate
		end
		if opts3.AutoStartMission == nil and type(opts3.RememberAutoStart) == "boolean" then
			Settings.AutoStartMission = opts3.RememberAutoStart
		end
		for i, row in ipairs({
			"MarketSpinPack",
			"FarmMode",
			"MissionSelect",
			"MissionObjective",
			"MissionLevel",
			"AdvMissionSelect",
			"AdvMissionObjective",
			"AdvMissionLevel",
			"RaidSelect",
			"RaidLevel",
			"WaveSelect",
			"WaveLevel",
			"ShopPriority",
			"SpinStopRarity",
			"SpinOnKeep",
			"SpinFamilyRules",
			"AutoSkillMode1",
			"AutoSkillMode2",
			"AutoSkillMode3",
			"AutoSkillMode4",
			"AutoSkillMode5",
			"SkillLeftPick",
			"SkillMiddlePick",
			"SkillRightPick",
			"PrestigeBoost1",
			"PrestigeBoost2",
			"PrestigeBoost3",
			"PrestigeBoost4",
			"PrestigeBoost5",
		}) do
			if type(opts3[row]) == "string" then
				Settings[row] = opts3[row]
			end
		end
		for i, item in ipairs({ "MarketCrateBuy", "MarketCrateOpen" }) do
			if type(opts3[item]) == "string" then
				opts3[item] = { opts3[item] }
			end
		end
		for i, k in ipairs({
			"MissionDifficulty",
			"MissionModifiers",
			"AdvMissionModifiers",
			"RaidModifiers",
			"RaidBossOnly",
			"WaveShopTabs",
			"WaveShopRarity",
			"WaveBaseSelect",
			"MarketBoosts",
			"MarketPotions",
			"MarketCrateBuy",
			"MarketCrateOpen",
		}) do
			if type(opts3[k]) == "table" then
				local val = {}
				for i, v in ipairs(opts3[k]) do
					if type(v) == "string" then
						val[#val + 1] = v
					end
				end
				Settings[k] = val
			end
		end
	end
	local function readMenuState()
		if not hasFileIO then
			return nil
		end
		local ok, res = pcall(function()
			if not isfile(MENU_STATE_FILE) then
				return nil
			end
			return HttpService2:JSONDecode(readfile(MENU_STATE_FILE))
		end)
		if ok and type(res) == "table" then
			return res
		end
		return nil
	end
	local onSaveHook = nil
	local syncLock = false
	local function scheduleRefresh()
		if syncLock then
			return
		end
		syncLock = true
		task.delay(0.4, function()
			syncLock = false
			if onSaveHook then
				pcall(onSaveHook)
			end
		end)
	end
	local ConfigStore = {
		DEFAULT_NAME = "AZ AOTR v2 | Default",
		DEFAULT_LOOK = { Theme = "Blue", Accent = "Blue", UIBlur = false, Dropshadow = false, Keybind = "B" },
	}
	do
		local DEFAULT_CONFIG = ConfigStore.DEFAULT_NAME
		local DEFAULT_LOOK = ConfigStore.DEFAULT_LOOK
		local CONFIGS_FILE = DATA_DIR .. "/AZ_AOTR_v2_Configs_" .. tostring(LocalPlayer.UserId) .. ".json"
		local ConfigIndex = { Autoload = nil, Active = nil, AutoSync = true, List = {} }
		local cur = {}
		local defaultConfig = nil
		local function saveConfigs()
			if not hasFileIO then
				return false
			end
			return (
				pcall(function()
					if type(makefolder) == "function" and type(isfolder) == "function" and not isfolder(DATA_DIR) then
						makefolder(DATA_DIR)
					end
					writefile(CONFIGS_FILE, HttpService2:JSONEncode(ConfigIndex))
				end)
			)
		end
		local function normalizeList(key6)
			if type(key6) == "table" then
				local val = {}
				for i, v in ipairs(key6) do
					if type(v) == "string" then
						val[#val + 1] = v
					end
				end
				return val
			end
			return key6
		end
		function ConfigStore.Reload()
			ConfigIndex = { Autoload = nil, Active = nil, AutoSync = true, List = {} }
			cur = {}
			if defaultConfig then
				ConfigIndex.List[DEFAULT_CONFIG] = defaultConfig
			end
			if not hasFileIO then
				return
			end
			local ok, res = pcall(function()
				if not isfile(CONFIGS_FILE) then
					return nil
				end
				return HttpService2:JSONDecode(readfile(CONFIGS_FILE))
			end)
			if ok and type(res) == "table" then
				if type(res.List) == "table" then
					for i, v in pairs(res.List) do
						if type(i) == "string" and type(v) == "table" and i ~= DEFAULT_CONFIG then
							ConfigIndex.List[i] = v
						end
					end
				end
				if type(res.Autoload) == "string" and ConfigIndex.List[res.Autoload] then
					ConfigIndex.Autoload = res.Autoload
				end
				if type(res.Active) == "string" and ConfigIndex.List[res.Active] then
					ConfigIndex.Active = res.Active
				end
				if res.AutoSync == false then
					ConfigIndex.AutoSync = false
				end
			end
		end
		function ConfigStore.Names()
			local val = {}
			for i in pairs(ConfigIndex.List) do
				val[#val + 1] = i
			end
			table.sort(val, function(flag, key)
				if flag == DEFAULT_CONFIG then
					return key ~= DEFAULT_CONFIG
				end
				if key == DEFAULT_CONFIG then
					return false
				end
				return flag:lower() < key:lower()
			end)
			return val
		end
		function ConfigStore.IsDefault(flag2)
			return flag2 == DEFAULT_CONFIG
		end
		function ConfigStore.Exists(key5)
			return ConfigIndex.List[key5] ~= nil
		end
		function ConfigStore.Get(key4)
			return ConfigIndex.List[key4]
		end
		function ConfigStore.Autoload()
			return ConfigIndex.Autoload
		end
		function ConfigStore.Active()
			return ConfigIndex.Active
		end
		function ConfigStore.AutoloadSnapshot()
			return ConfigIndex.Autoload and ConfigIndex.List[ConfigIndex.Autoload] or nil
		end
		function ConfigStore.Snapshot(key3)
			local tbl = { Cfg = {}, Hub = {} }
			for k, item in pairs(Settings) do
				tbl.Cfg[k] = normalizeList(item)
			end
			if key3 then
				for i, v in pairs(key3) do
					local res = type(v)
					if res == "boolean" or res == "number" or res == "string" then
						tbl.Hub[i] = v
					end
				end
			end
			if ConfigStore.GetUI then
				local ok, err = pcall(ConfigStore.GetUI)
				if ok and type(err) == "table" then
					tbl.UI = err
				end
			end
			return tbl
		end
		function ConfigStore.Put(e, key2)
			if e == DEFAULT_CONFIG then
				return false
			end
			ConfigIndex.List[e] = key2
			cur[e] = nil
			return saveConfigs()
		end
		function ConfigStore.Delete(d)
			if d == DEFAULT_CONFIG then
				return false
			end
			ConfigIndex.List[d] = nil
			cur[d] = nil
			if ConfigIndex.Autoload == d then
				ConfigIndex.Autoload = nil
			end
			if ConfigIndex.Active == d then
				ConfigIndex.Active = nil
			end
			return saveConfigs()
		end
		function ConfigStore.SetAutoload(c)
			if c ~= nil and not ConfigIndex.List[c] then
				return false
			end
			ConfigIndex.Autoload = c
			return saveConfigs()
		end
		function ConfigStore.SetActive(b)
			if b ~= nil and not ConfigIndex.List[b] then
				return false
			end
			if ConfigIndex.Active == b then
				return true
			end
			ConfigIndex.Active = b
			return saveConfigs()
		end
		function ConfigStore.SyncActive(a)
			if ConfigIndex.AutoSync == false then
				return false
			end
			local active = ConfigIndex.Active
			if not active or not ConfigIndex.List[active] then
				return false
			end
			if active == DEFAULT_CONFIG then
				return false
			end
			local val = ConfigStore.Snapshot(a)
			local ok, res = pcall(function()
				return HttpService2:JSONEncode(val)
			end)
			if not ok or cur[active] == res then
				return false
			end
			ConfigIndex.List[active] = val
			if saveConfigs() then
				cur[active] = res
				return true
			end
			return false
		end
		function ConfigStore.AutoSync()
			return ConfigIndex.AutoSync ~= false
		end
		function ConfigStore.SetAutoSync(x)
			ConfigIndex.AutoSync = x and true or false
			return saveConfigs()
		end
		function ConfigStore.SaveActive(t)
			local active = ConfigIndex.Active
			if not active or not ConfigIndex.List[active] then
				return false, nil
			end
			if active == DEFAULT_CONFIG then
				return false, active
			end
			local tmp = ConfigStore.Snapshot(t)
			ConfigIndex.List[active] = tmp
			cur[active] = nil
			local val = saveConfigs()
			if val then
				local ok, res = pcall(function()
					return HttpService2:JSONEncode(tmp)
				end)
				if ok then
					cur[active] = res
				end
			end
			return val, active
		end
		local function helper(flag, fn)
			if type(flag) ~= type(fn) then
				return false
			end
			if type(flag) == "table" then
				if #flag ~= #fn then
					return false
				end
				for i = 1, #flag do
					if flag[i] ~= fn[i] then
						return false
					end
				end
				return true
			end
			return flag == fn
		end
		local function cb(opts, name)
			if type(name) ~= "table" then
				return true
			end
			for i, v in pairs(opts) do
				if name[i] ~= nil and not helper(v, name[i]) then
					return false
				end
			end
			return true
		end
		function ConfigStore.IsDirty(src)
			local active = ConfigIndex.Active
			local val = active and ConfigIndex.List[active]
			if not val then
				return false
			end
			local res = ConfigStore.Snapshot(src)
			return not (cb(res.Cfg, val.Cfg) and cb(res.Hub, val.Hub) and cb(res.UI or {}, val.UI))
		end
		function ConfigStore.ApplyCfg(arg)
			if type(arg) ~= "table" or type(arg.Cfg) ~= "table" then
				return
			end
			local jOCfg = arg.Cfg
			for i, v in pairs(jOCfg) do
				local val = Settings[i]
				if val ~= nil and type(val) == type(v) then
					if type(v) == "table" then
						Settings[i] = normalizeList(v)
					elseif
						i == "JoinDelay"
						or i == "MissionJoinDelay"
						or i == "AdvMissionJoinDelay"
						or i == "RaidJoinDelay"
						or i == "WaveJoinDelay"
					then
						Settings[i] = clampDelay(v)
					elseif i == "Slot" then
						Settings[i] = math.clamp(math.floor(v), 1, 3)
					elseif i == "SpinDelay" and v == v then
						Settings[i] = math.clamp(math.floor(v * 2 + 0.5) / 2, 0.5, 10)
					elseif SliderLimits[i] and v == v then
						Settings[i] = math.clamp(math.floor(v + 0.5), SliderLimits[i][1], SliderLimits[i][2])
					else
						Settings[i] = v
					end
				end
			end
			if jOCfg.AutoCreateMission == nil and type(jOCfg.RememberAutoCreate) == "boolean" then
				Settings.AutoCreateMission = jOCfg.RememberAutoCreate
			end
			if jOCfg.AutoStartMission == nil and type(jOCfg.RememberAutoStart) == "boolean" then
				Settings.AutoStartMission = jOCfg.RememberAutoStart
			end
		end
		function ConfigStore.ApplyHub(obj, input)
			if type(input) ~= "table" or type(input.Hub) ~= "table" then
				return
			end
			for i, v in pairs(input.Hub) do
				if i ~= "AutoExecute" and obj[i] ~= nil and type(obj[i]) == type(v) then
					obj[i] = v
				end
			end
		end
		function ConfigStore.ApplyUI(val)
			if type(val) ~= "table" or type(val.UI) ~= "table" then
				return
			end
			if ConfigStore.UIApplier then
				pcall(ConfigStore.UIApplier, val.UI)
			end
		end
		function ConfigStore.BuildDefault(key)
			local tbl = { Cfg = {}, Hub = {}, UI = {} }
			for k, item in pairs(Widgets.Defaults.Cfg) do
				tbl.Cfg[k] = normalizeList(item)
			end
			if key then
				for i, v in pairs(key) do
					local res = type(v)
					if res == "boolean" or res == "number" or res == "string" then
						tbl.Hub[i] = v
					end
				end
			end
			for i, v in pairs(DEFAULT_LOOK) do
				tbl.UI[i] = v
			end
			defaultConfig = tbl
			ConfigIndex.List[DEFAULT_CONFIG] = tbl
			cur[DEFAULT_CONFIG] = nil
		end
		ConfigStore.BuildDefault()
		ConfigStore.Reload()
	end
	Hub.say("Loading interface...")
	function Hub.Fetch(src11, src12, opts2)
		local out = (type(syn) == "table" and syn.request)
			or (type(http_request) == "function" and http_request)
			or (type(request) == "function" and request)
			or (type(fluxus) == "table" and fluxus.request)
		local cur, prev = nil, false
		task.spawn(function()
			local val, tmp
			if type(out) == "function" then
				val, tmp = pcall(function()
					local tbl = { Url = src11, Method = "GET" }
					if type(opts2) == "table" then
						tbl.Headers = opts2
					end
					local res = out(tbl)
					if type(res) == "table" then
						return res.Body or res.Response
					end
					return res
				end)
			else
				val, tmp = pcall(function()
					return game:HttpGet(src11)
				end)
			end
			cur = (val and type(tmp) == "string") and tmp or nil
			prev = true
		end)
		local now = os.clock()
		while not prev and os.clock() - now < (tonumber(src12) or 10) do
			task.wait(0.05)
		end
		return type(cur) == "string" and cur or nil
	end
	local ok3, MacLib = pcall(function()
		return loadstring(game:HttpGet("https://raw.githubusercontent.com/Ernsci/mccleb/refs/heads/main/maclib.txt"))()
	end)
	if not ok3 then
		local reason = "UI library failed to load: " .. tostring(MacLib)
		Hub.LastError = reason
		warn("[AZ AOTR v2] " .. reason)
		pcall(writeLog, reason)
		showError(reason)
		return
	end
	local MacUI = MacLib -- compat alias
	Hub.prof("MacLib loaded")

	-- === MacLib compatibility adapter (old builder API -> MacLib) ===
	local function _noop() end
	local function _toList(opts)
		local out = {}
		for i, v in ipairs(opts or {}) do
			out[i] = (type(v) == "table") and (v.Text or v.Title or v.Name or tostring(v)) or tostring(v)
		end
		return out
	end
	local function _indexOf(list, val)
		for i, v in ipairs(list) do if v == val then return i end end
		return nil
	end
	local function stylePullDown(_) return _ end
	local function copyToClipboard(obj6)
		pcall(function()
			if setclipboard then setclipboard(obj6)
			elseif toclipboard then toclipboard(obj6)
			elseif syn and syn.write_clipboard then syn.write_clipboard(obj6)
			elseif Clipboard and Clipboard.set then Clipboard.set(obj6)
			end
		end)
	end
	local function handler12(...)
		return "" -- MacLib uses its own icons; keep call-sites safe
	end

	local function makeControlWrapper(kind, obj, getVal, setVal, labelObj)
		local w = { __el = obj, __kind = kind, __labelObj = labelObj }
		setmetatable(w, {
			__index = function(t,k)
				if k == "Value" or k == "Text" then
					return getVal and getVal() or rawget(t,"_v")
				end
				if k == "Label" then return rawget(t,"_label") end
				if k == "Options" then return rawget(t,"_opts") end
				if k == "__instance" then return rawget(t,"__el") end
				return rawget(t,k)
			end,
			__newindex = function(t,k,v)
				if k == "Value" or k == "Text" then
					rawset(t,"_v", v)
					if setVal then pcall(setVal, v) end
					return
				end
				if k == "Label" then rawset(t,"_label", v); if labelObj and labelObj.UpdateName then pcall(function() labelObj:UpdateName(v) end) end return end
				if k == "Options" then rawset(t,"_opts", v); return end
				rawset(t,k,v)
			end
		})
		return w
	end

	local function makeSectionAdapter(sec, sideName)
		local A = { __section = sec, __side = sideName }
		function A:Header(text) pcall(function() sec:Header({Name = tostring(text)}) end) return A end
		function A:Paragraph(title, body) pcall(function() sec:Paragraph({Header=tostring(title), Body=tostring(body or "")}) end) return A end
		function A:PageSection(opts)
			opts = opts or {}
			local P = { __sec = sec, __title = opts.Title or "Section", __sub = opts.Subtitle or "" }
			function P:Form()
				local F = { __sec = sec, __title = P.__title, __sub = P.__sub, __rows = 0 }
				-- add a header for the section title once per form
				pcall(function() sec:Header({Name = P.__title .. (P.__sub ~= "" and "" or "")}) end)
				if P.__sub and P.__sub ~= "" then
					pcall(function() sec:Paragraph({Header = P.__title, Body = P.__sub}) end)
				end
				function F:Row()
					local pending = {title = P.__title, sub = P.__sub}
					local R = {}
					function R:Left()
						local L = {}
						function L:TitleStack(o)
							o = o or {}
							pending.title = o.Title or pending.title
							pending.sub = o.Subtitle or pending.sub
							-- return a mutable title object some code mutates (res.Title = ...)
							local t = {Title = pending.title, Subtitle = pending.sub}
							return t
						end
						return L
					end
					function R:Right()
						local C = {}
						local function name() return tostring(pending.title or "Option") end
						local function desc() return tostring(pending.sub or "") end
						function C:Toggle(opts)
							opts = opts or {}
							local val = opts.Value and true or false
							local w
							local obj = sec:Toggle({
								Name = name(),
								Default = val,
								Callback = function(v)
									if w then w._v = v and true or false end
									if opts.ValueChanged then pcall(opts.ValueChanged, w, v and true or false) end
								end,
							}, name().."__toggle")
							w = makeControlWrapper("toggle", obj, function() return w and w._v end, function(v)
								w._v = v and true or false
								pcall(function() if obj.Set then obj:Set(w._v) end end)
							end)
							w._v = val
							return w
						end
						function C:Slider(opts)
							opts = opts or {}
							local val = tonumber(opts.Value) or tonumber(opts.Minimum) or 0
							local w
							local obj = sec:Slider({
								Name = name(),
								Default = val,
								Minimum = opts.Minimum or 0,
								Maximum = opts.Maximum or 100,
								DisplayMethod = opts.DisplayMethod or "Value",
								Precision = opts.Precision or 0,
								Callback = function(v)
									if w then w._v = v end
									if opts.ValueChanged then pcall(opts.ValueChanged, w, v) end
								end,
							}, name().."__slider")
							w = makeControlWrapper("slider", obj, function() return w and w._v end, function(v)
								w._v = v; pcall(function() if obj.Set then obj:Set(v) end end)
							end)
							w._v = val
							return w
						end
						function C:Button(opts)
							opts = opts or {}
							local label = opts.Label or opts.Name or "Run"
							local cb = opts.Callback
							local btnObj
							btnObj = sec:Button({Name = name() .. " - " .. tostring(label), Callback = function(...)
								if cb then pcall(cb, ...) end
							end})
							local w = makeControlWrapper("button", btnObj, function() return label end, function(v) end)
							w.Label = label
							w._v = label
							function w:SetCallback(fn) cb = fn end
							return w
						end
						function C:PullDownButton(opts)
							opts = opts or {}
							local list = _toList(opts.Options)
							local def = opts.Value
							local defName = list[def] or list[1] or opts.Label or ""
							local multi = opts.Multi and true or false
							local w
							local obj = sec:Dropdown({
								Name = name(),
								Search = opts.Searchable and true or false,
								Multi = multi,
								Required = not multi,
								Options = list,
								Default = multi and (opts.Value or {}) or defName,
								Callback = function(v)
									if multi then
										if w then w._v = v end
										if opts.ValueChanged then pcall(opts.ValueChanged, w, v) end
									else
										local idx = _indexOf(list, v) or 1
										if w then w._v = idx; w._label = v end
										if opts.ValueChanged then pcall(opts.ValueChanged, w, idx) end
									end
								end,
							}, name().."__dd")
							w = makeControlWrapper("dropdown", obj, function() return w and w._v end, function(v)
								if multi then w._v = v; pcall(function() if obj.Set then obj:Set(v) end end)
								else local idx = tonumber(v) or _indexOf(list, tostring(v)) or 1; w._v = idx; w._label = list[idx]; pcall(function() if obj.Set then obj:Set(list[idx]) end end) end
							end)
							w._opts = list
							if multi then w._v = opts.Value or {} else w._v = def or 1; w._label = defName end
							return w
						end
						C.Dropdown = C.PullDownButton
						C.ComboBox = C.PullDownButton
						C.Segmented = C.PullDownButton
						C.PopUpButton = C.PullDownButton
						function C:Label(opts)
							opts = opts or {}
							local txt = tostring(opts.Text or opts.Value or "")
							local w
							local obj = sec:Paragraph({Header = name(), Body = txt})
							w = makeControlWrapper("label", obj, function() return w and w._text end, function(v)
								w._text = tostring(v or "")
								pcall(function() if obj.UpdateBody then obj:UpdateBody(w._text) end end)
							end)
							w._text = txt
							w.Text = txt
							setmetatable(w, {
								__index = function(t,k)
									if k=="Text" or k=="Value" then return rawget(t,"_text") end
									return rawget(t,k)
								end,
								__newindex = function(t,k,v)
									if k=="Text" or k=="Value" then rawset(t,"_text", tostring(v)); pcall(function() if obj and obj.UpdateBody then obj:UpdateBody(rawget(t,"_text")) end end) return end
									rawset(t,k,v)
								end
							})
							return w
						end
						function C:TextField(opts)
							opts = opts or {}
							local val = tostring(opts.Value or opts.Text or "")
							local w
							local obj = sec:Input({
								Name = name(),
								Placeholder = opts.Placeholder or "",
								AcceptedCharacters = "All",
								Callback = function(input)
									if w then w._v = input end
									if opts.ValueChanged then pcall(opts.ValueChanged, w, input) end
									if opts.TextChanged then pcall(opts.TextChanged, w, input) end
								end,
								onChanged = function(input)
									if w then w._v = input end
									if opts.TextChanged then pcall(opts.TextChanged, w, input) end
								end,
							}, name().."__input")
							w = makeControlWrapper("input", obj, function() return w and w._v end, function(v)
								w._v = tostring(v or ""); pcall(function() if obj.Set then obj:Set(w._v) end end)
							end)
							w._v = val
							return w
						end
						C.Input = C.TextField
						C.TextBox = C.TextField
						function C:Keybind(opts)
							opts = opts or {}
							local obj = sec:Keybind({Name=name(), Default=opts.Value or opts.Default or Enum.KeyCode.RightShift, Callback=function(v) if opts.ValueChanged then pcall(opts.ValueChanged, nil, v) end end}, name().."__keybind")
							return makeControlWrapper("keybind", obj, function() return nil end, function() end)
						end
						function C:Colorpicker(opts)
							opts = opts or {}
							local obj = sec:Colorpicker({Name=name(), Default=opts.Value or opts.Color or Color3.fromRGB(255,255,255), Callback=function(v) if opts.ValueChanged then pcall(opts.ValueChanged, nil, v) end end}, name().."__color")
							return makeControlWrapper("color", obj, function() return nil end, function() end)
						end
						return C
					end
					return R
				end
				function F:Toggle(opts) -- some code may call directly
					local r = F:Row(); r:Left():TitleStack({Title=opts.Name or P.__title, Subtitle=opts.Description or P.__sub}); return r:Right():Toggle(opts)
				end
				return F
			end
			function P:Tab(_) return P end
			return P
		end
		function A:Tab(_) return A end
		function A:Selected() end
		return A
	end

	local function MakeTab(tabObj, defaultSide)
		local left = tabObj:Section({Side="Left"})
		local right = tabObj:Section({Side="Right"})
		local sideToggle = 0
		local t = {}
		function t:PageSection(opts)
			-- alternate left/right for balance, but keep deterministic by title hash
			sideToggle = sideToggle + 1
			local sec = (sideToggle % 2 == 1) and left or right
			-- some pages should be forced? we'll handle via overrides
			return makeSectionAdapter(sec, (sideToggle % 2 == 1) and "Left" or "Right"):PageSection(opts)
		end
		function t:Section(opts) return t:PageSection(opts) end
		t.__left = left; t.__right = right
		return t
	end
		-- MacLib window (replaces MacUI window)
		local data3 = UDim2.fromOffset(850, 530)
		local _window = MacLib:Window({
			Title = "AZ AOTR v2",
			Subtitle = "Attack on Titan Revolution - rebuilt UI",
			Size = UDim2.fromOffset(980, 620),
			DragStyle = 1,
			DisabledWindowControls = {},
			ShowUserInfo = true,
			Keybind = Enum.KeyCode.RightShift,
			AcrylicBlur = true,
		})

		-- shim: old code expects Window.Minimized / Window.__instance / Window.Dropshadow
		Window = setmetatable({ __mac = _window, Minimized = false, Dropshadow = false, __instance = nil }, {
			__index = function(t,k)
				if k == "Minimized" then return rawget(t,"Minimized") end
				return _window[k]
			end,
			__newindex = function(t,k,v)
				if k == "Minimized" then
					rawset(t,"Minimized", v)
					pcall(function()
						if v then _window:Hide() else _window:Show() end
					end)
					return
				end
				rawset(t,k,v)
			end
		})

		Widgets.Defaults.UIBlur = false
		Widgets.Defaults.Dropshadow = false
		UI = UI or setmetatable({}, {__index=function(_,k)
			if k == "SetTheme" then return function(_,v) pcall(function() MacLib:SetTheme(v) end) end end
			if k == "SetAccent" then return function(_,v) pcall(function() MacLib:SetAccent(v) end) end
			if k == "Notify" then return function(_,opts) pcall(function() _window:Notify(opts) end) end
			return function() end
		end})
		Hub.MenuTouched = false
		Hub.MenuEarlyHidden = false
		do
			local res = type(Profile) == "table" and Profile.Hub
			if type(res) == "table" and res.AutoHideMenu == true then
				local ok = pcall(function() Window.Minimized = true end)
				Hub.MenuEarlyHidden = ok
			end
		end
		Hub.prof("window created")

		-- debounce helper (used by some buttons)
		if not debounce then
			function debounce(btn, fn)
				if not btn then return end
				local busy = false
				-- preferred: our wrapper supports SetCallback
				if type(btn.SetCallback) == "function" then
					btn:SetCallback(function(...)
						if busy then return end
						busy = true
						task.spawn(function()
							pcall(fn, ...)
							task.wait(0.3)
							busy = false
						end)
					end)
					return
				end
				-- fallback: hook internal button if present
				pcall(function()
					local el = btn.__el
					local b = el and (el.Button or el.button or el.MainButton)
					if b and b.MouseButton1Click then
						b.MouseButton1Click:Connect(function()
							if busy then return end
							busy = true
							task.spawn(function() pcall(fn) task.wait(0.3) busy=false end)
						end)
					end
				end)
			end
		end

		-- MacUI.Components.Section shim -> MacLib TabGroup + Tabs (approved mapping)
		MacUI = MacUI or {}
		MacUI.Components = MacUI.Components or {}

		local _tabGroups = {}
		local _tabByName = {}
		local function _mkTab(group, name, icon)
			local tab = group:Tab({ Name = name, Image = icon or "rbxassetid://10723407389" })
			local wrapped = MakeTab(tab)
			wrapped.__macTab = tab
			wrapped.__name = name
			_tabByName[name] = wrapped
			return wrapped
		end

		-- Approved tab structure
		local _gMain = _window:TabGroup()
		local _gMode = _window:TabGroup()
		local _gOther = _window:TabGroup()
		local TAB_HOME = _mkTab(_gMain, "Home", "rbxassetid://10723407389")
		local TAB_FARM = _mkTab(_gMain, "Auto Farm", "rbxassetid://10734950309")
		local TAB_MISSIONS = _mkTab(_gMode, "Missions", "rbxassetid://10734923549")
		local TAB_RAID = _mkTab(_gMode, "Raid", "rbxassetid://10734949856")
		local TAB_WAVE = _mkTab(_gMode, "Wave", "rbxassetid://10734950309")
		local TAB_QS = _mkTab(_gMode, "Quest & Skills", "rbxassetid://10734950309")
		local TAB_LOBBY = _mkTab(_gMain, "Lobby/Progression", "rbxassetid://10723407389")
		local TAB_MARKET = _mkTab(_gOther, "Market", "rbxassetid://10734949856")
		local TAB_WEBHOOK = _mkTab(_gOther, "Webhook", "rbxassetid://10734950309")
		local TAB_SETTINGS = _mkTab(_gOther, "Settings", "rbxassetid://10734950309")

		-- Global UI settings (requested)
		do
			local uiSec = TAB_SETTINGS.__left
			local g = makeSectionAdapter(uiSec, "Left")
			local f = g:PageSection({Title="UI Settings", Subtitle="Global interface options"}):Form()
			local r1 = f:Row(); r1:Left():TitleStack({Title="Acrylic Blur", Subtitle="Toggle window blur effect"})
			r1:Right():Toggle({Value=true, ValueChanged=function(_,v)
				pcall(function() _window:SetAcrylicBlur(v and true or false) end)
			end})
			local r2 = f:Row(); r2:Left():TitleStack({Title="Notifications", Subtitle="Enable/disable window notifications"})
			Hub._notifEnabled = true
			r2:Right():Toggle({Value=true, ValueChanged=function(_,v) Hub._notifEnabled = v and true or false end})
			local r3 = f:Row(); r3:Left():TitleStack({Title="Show User Info", Subtitle="Show account info in the title bar"})
			r3:Right():Toggle({Value=true, ValueChanged=function(_,v)
				pcall(function() _window:SetUserInfoState(v and true or false) end)
			end})
			local r4 = f:Row(); r4:Left():TitleStack({Title="Minimize Keybind", Subtitle="RightShift toggles the window"})
			r4:Right():Keybind({Value=Enum.KeyCode.RightShift, ValueChanged=function(_,v)
				pcall(function() _window:SetKeybind(v) end)
			end})
				Hub._notifEnabled = true
		end

		local _titleMap = {
			["Menu Lobby"] = TAB_LOBBY,
			["Account"] = TAB_HOME,
			["Auto Farm"] = TAB_FARM,
			["Auto Quest"] = TAB_QS,
			["Auto Skill"] = TAB_QS,
			["Lobby"] = TAB_LOBBY,
			["Progression"] = TAB_LOBBY,
			["Skill Trees"] = TAB_QS,
			["Perks"] = TAB_QS,
			["Missions"] = TAB_MISSIONS,
			["Wave Mode"] = TAB_WAVE,
			["Raid Mode"] = TAB_RAID,
			["Market"] = TAB_MARKET,
			["Webhook"] = TAB_WEBHOOK,
			["Advanced"] = TAB_SETTINGS,
			["Server"] = TAB_SETTINGS,
			["Windows"] = TAB_SETTINGS,
			["Cursor"] = TAB_SETTINGS,
			["Language"] = TAB_SETTINGS,
			["Config"] = TAB_SETTINGS,
			["Menu"] = TAB_HOME,
			["Settings"] = TAB_SETTINGS,
		}

		function MacUI.Components.Section(win, opts)
			opts = opts or {}
			local section = { __name = opts.Title or "Menu" }
			function section:Tab(topts)
				topts = topts or {}
				local name = topts.Title or topts.Name or "Tab"
				local mapped = _titleMap[name]
				if mapped then return mapped end
				-- fallback: create in settings group
				return _mkTab(_gOther, name)
			end
			function section:PageSection(opts)
				local tab = section:Tab({Title = opts and opts.Title or section.__name})
				return tab:PageSection(opts)
			end
			_tabGroups[#_tabGroups+1] = section
			return section
		end

		-- notification helper used by old code
		local function notify(title, content, duration)
			if Hub._notifEnabled == false then return end
			pcall(function() _window:Notify({Title=tostring(title or "AZ AOTR"), Description=tostring(content or ""), Lifetime=tonumber(duration) or 4}) end)
		end
		Hub.Notify = notify

		local menuSection = MacUI.Components.Section(Window, { Title = "Menu", Disclosure = false })
		task.wait()
		data6 = menuSection:Tab({ Title = "Menu Lobby", Icon = handler12("houseDoorFill", "houseFill", "personCircleFill") })
		local data2 = data6:PageSection({
			Title = "Status",
			Subtitle = InLobby and "You are in the menu place." or "Not in the menu place - menu features are idle.",
		})
		local out12 = data2:Form()
		data7 = out12:Row()
		data7:Left():TitleStack({ Title = "Status", Subtitle = "What the script is doing right now." })
		data8 = data7:Right():Label({ Text = InLobby and "Idle" or "N/A" })
		function setStatusText(obj5)
			pcall(function()
				data8.Text = tostring(obj5)
			end)
		end
		local out11 = { "A", "B", "C" }
		local out10 = { "Slot A", "Slot B", "Slot C" }
		function stripRichText(text2)
			local xKText = text2.Text or ""
			xKText = xKText:gsub("<[^>]->", "")
			xKText = xKText:gsub("^%s+", ""):gsub("%s+$", "")
			return xKText:upper()
		end
		function isTextWidget(inst6)
			return inst6:IsA("TextLabel") or inst6:IsA("TextButton")
		end
		function findGuiAncestor(inst5)
			local val = inst5
			while val and val ~= PlayerGui do
				if val:IsA("GuiObject") and not val.Visible then
					return false
				end
				if val:IsA("ScreenGui") and not val.Enabled then
					return false
				end
				val = val.Parent
			end
			return inst5:IsA("GuiObject") and inst5.AbsoluteSize.X > 0 and inst5.AbsoluteSize.Y > 0
		end
		function findGuiButton(inst4)
			if inst4:IsA("GuiButton") then
				return inst4
			end
			local val = inst4.Parent
			for i = 1, 3 do
				if not val then
					break
				end
				if val:IsA("GuiButton") then
					return val
				end
				val = val.Parent
			end
			local parent = inst4.Parent
			if parent then
				return parent:FindFirstChildWhichIsA("GuiButton", true)
			end
			return nil
		end
		local function walkDescendants3(model)
			for i, v in ipairs(model:GetDescendants()) do
				if isTextWidget(v) and stripRichText(v) == "SELECT" and findGuiAncestor(v) then
					local res = findGuiButton(v)
					if res then
						return res
					end
				end
			end
			return nil
		end
		local function walkDescendants2(obj3)
			local val = "SLOT " .. obj3
			for i, v in ipairs(PlayerGui:GetDescendants()) do
				if isTextWidget(v) and stripRichText(v) == val and findGuiAncestor(v) then
					local parent = v.Parent
					for i = 1, 6 do
						if not parent or parent == PlayerGui then
							break
						end
						local res = walkDescendants3(parent)
						if res then
							return res
						end
						parent = parent.Parent
					end
				end
			end
			return nil
		end
		local function isWalkDescendants2()
			for i, v in ipairs(PlayerGui:GetDescendants()) do
				if isTextWidget(v) and stripRichText(v) == "SLOT A" and findGuiAncestor(v) then
					return true
				end
			end
			return false
		end
		function selectGuiObject(inst3)
			pcall(function()
				GuiService2.SelectedObject = inst3
			end)
			task.wait(0.15)
			pcall(function()
				VirtualInputManager2:SendKeyEvent(true, Enum.KeyCode.Return, false, game)
				task.wait(0.05)
				VirtualInputManager2:SendKeyEvent(false, Enum.KeyCode.Return, false, game)
			end)
			task.wait(1.0)
			if inst3.Parent and findGuiAncestor(inst3) then
				pcall(function()
					if type(firesignal) == "function" then
						firesignal(inst3.MouseButton1Click)
						firesignal(inst3.Activated)
					end
				end)
			end
			pcall(function()
				if GuiService2.SelectedObject == inst3 then
					GuiService2.SelectedObject = nil
				end
			end)
		end
		data9 = false
		Hub.Slot = { seen = false, selected = false, vis = false, goneSince = nil, at = -10 }
		function Hub.Slot.Sample()
			local slot, now = Hub.Slot, os.clock()
			if now - slot.at < 0.75 then
				return slot
			end
			slot.at = now
			local val = false
			pcall(function()
				val = isWalkDescendants2()
			end)
			if val then
				slot.seen = true
				slot.goneSince = nil
			elseif slot.vis or not slot.goneSince then
				slot.goneSince = now
			end
			slot.vis = val
			return slot
		end
		function Hub.Slot.Busy()
			if not Settings.AutoSelect then
				return nil
			end
			if data9 then
				return "Selecting character..."
			end
			local res = Hub.Slot.Sample()
			if res.vis then
				return "Waiting for character select"
			end
			local now = os.clock()
			if not res.seen then
				if now - Hub.T0 < 30 then
					return "Waiting for character select screen"
				end
				return nil
			end
			if res.goneSince and now - res.goneSince < 3 then
				return "Character selected, loading..."
			end
			return nil
		end
		function Hub.Slot.Key(size3)
			local ypAbsolutePosition, ypAbsoluteSize = size3.AbsolutePosition, size3.AbsoluteSize
			return math.floor(ypAbsolutePosition.X + 0.5)
				.. ","
				.. math.floor(ypAbsolutePosition.Y + 0.5)
				.. ","
				.. math.floor(ypAbsoluteSize.X + 0.5)
				.. ","
				.. math.floor(ypAbsoluteSize.Y + 0.5)
		end
		function Hub.Slot.Click(size2)
			pcall(function()
				local ysAbsolutePosition = size2.AbsolutePosition + size2.AbsoluteSize / 2
				local gui = size2:FindFirstAncestorOfClass("ScreenGui")
				if not (gui and gui.IgnoreGuiInset) then
					ysAbsolutePosition = ysAbsolutePosition + GuiService2:GetGuiInset()
				end
				VirtualInputManager2:SendMouseButtonEvent(ysAbsolutePosition.X, ysAbsolutePosition.Y, 0, true, game, 0)
				task.wait(0.05)
				VirtualInputManager2:SendMouseButtonEvent(ysAbsolutePosition.X, ysAbsolutePosition.Y, 0, false, game, 0)
			end)
		end
		local function isSlot()
			if data9 then
				return false
			end
			if not InLobby then
				setStatusText("N/A")
				return false
			end
			data9 = true
			local out = out11[Settings.Slot] or "A"
			local prev = false
			local ok, err = pcall(function()
				local cur = walkDescendants2(out)
				if not cur then
					setStatusText(Hub.Slot.selected and ("Selected Slot " .. out) or ("Slot " .. out .. " UI not found"))
					return
				end
				Hub.Slot.seen = true
				setStatusText("Waiting for slot screen to load...")
				local val, tmp = Hub.Slot.Key(cur), 0
				for j = 1, 20 do
					task.wait(0.2)
					if not isAlive() then
						return
					end
					if not (cur.Parent and findGuiAncestor(cur)) then
						cur = walkDescendants2(out)
						if not cur then
							return
						end
						val, tmp = Hub.Slot.Key(cur), 0
					else
						local res = Hub.Slot.Key(cur)
						if res == val then
							tmp += 1
							if tmp >= 3 then
								break
							end
						else
							val, tmp = res, 0
						end
					end
				end
				for i = 1, 3 do
					if not isAlive() then
						return
					end
					cur = walkDescendants2(out)
					if not cur then
						if not isWalkDescendants2() then
							prev = true
						end
						break
					end
					setStatusText(("Selecting Slot %s... (try %d/3)"):format(out, i))
					if i == 2 then
						Hub.Slot.Click(cur)
					else
						selectGuiObject(cur)
					end
					for i = 1, 12 do
						task.wait(0.25)
						if not isWalkDescendants2() then
							prev = true
							break
						end
					end
					if prev then
						break
					end
				end
			end)
			if not ok then
				setStatusText("Select error: " .. tostring(err))
			end
			if prev then
				Hub.Slot.selected = true
				Hub.Slot.seen = true
				Hub.Slot.vis = false
				Hub.Slot.goneSince = os.clock()
				setStatusText("Selected Slot " .. out)
			elseif ok then
				setStatusText("Could not select Slot " .. out .. " - retrying")
			end
			data9 = false
			return prev
		end
		local out9 =
			data6:PageSection({ Title = "Character Selection", Subtitle = "Pick one slot. SELECT is pressed for you." })
		local out8 = out9:Form()
		local out7 = out8:Row()
		out7:Left():TitleStack({ Title = "Slot", Subtitle = "Choose which character slot to use (one at a time)." })
		Widgets.Slot = out7:Right():PullDownButton({
			Label = out10[Settings.Slot],
			Options = out10,
			Value = Settings.Slot,
			ValueChanged = function(key, target)
				if type(target) == "table" then
					target = target[1]
				end
				if type(target) ~= "number" or not out10[target] then
					return
				end
				Settings.Slot = target
				key.Label = out10[target]
				scheduleRefresh()
			end,
		})
		Widgets.Add(function()
			local val = out10[Settings.Slot] and Settings.Slot or 1
			Widgets.Slot.Value = val
			Widgets.Slot.Label = out10[val]
		end)
		local out6 = out8:Row()
		out6:Left()
			:TitleStack({ Title = "Select Character", Subtitle = "Presses SELECT on your slot when the screen appears." })
		Widgets.Link(
			out6:Right():Toggle({
				Value = Settings.AutoSelect,
				ValueChanged = function(key, val)
					Settings.AutoSelect = val and true or false
					scheduleRefresh()
				end,
			}),
			Settings,
			"AutoSelect"
		)
		local out5 = out8:Row()
		out5:Left():TitleStack({ Title = "Select Now", Subtitle = "Press SELECT on the chosen slot once." })
		local out4 = out5:Right():Button({ Label = "Select", Callback = function() end })
		debounce(out4, isSlot)
		function selectCharacter()
			local ok, res = pcall(function()
				local assets = ReplicatedStorage2:WaitForChild("Assets", 5)
				local remotes = assets and assets:WaitForChild("Remotes", 5)
				return remotes and remotes:WaitForChild("GET", 5)
			end)
			return ok and res or nil
		end
		local out3 = nil
		local out2 = 0
		local function cb3()
			if not InLobby then
				setStatusText("N/A")
				return
			end
			if data9 then
				setStatusText("Waiting: selecting character...")
				return
			end
			if os.clock() - out2 < 3 then
				return
			end
			out2 = os.clock()
			task.spawn(function()
				local val = out3
				if not val or not val.Parent then
					val = selectCharacter()
					out3 = val
				end
				if not val then
					setStatusText("Lobby remote not found")
					return
				end
				setStatusText("Joining lobby...")
				local ok, res = pcall(function()
					return Hub.Net.Invoke(val, "Functions", "Teleport", "Lobby", nil)
				end)
				setStatusText(ok and "Join request sent" or ("Join failed: " .. tostring(res)))
			end)
		end
		local prev12 = data6:PageSection({
			Title = "Auto Join Lobby",
			Subtitle = "Repeatedly requests the lobby. Delay is " .. MIN_DELAY .. " - " .. MAX_DELAY .. " seconds.",
		})
		local prev11 = prev12:Form()
		local prev10 = prev11:Row()
		prev10:Left()
			:TitleStack({ Title = "Auto Join Lobby", Subtitle = "Send the join-lobby request every Join Delay seconds." })
		Widgets.Link(
			prev10:Right():Toggle({
				Value = Settings.AutoJoin,
				ValueChanged = function(key, val)
					Settings.AutoJoin = val and true or false
					scheduleRefresh()
				end,
			}),
			Settings,
			"AutoJoin"
		)
		local prev9 = prev11:Row()
		prev9:Left():TitleStack({
			Title = "Join Delay",
			Subtitle = "Seconds between requests ("
				.. MIN_DELAY
				.. " - "
				.. MAX_DELAY
				.. "). Minimum is "
				.. MIN_DELAY
				.. "s so it can't spam by accident.",
		})
		local prev8 = prev9:Right()
		local prev7 = prev8:Label({ Text = Settings.JoinDelay .. "s" })
		Widgets.Link(
			prev8:Slider({
				Minimum = MIN_DELAY,
				Maximum = MAX_DELAY,
				Value = Settings.JoinDelay,
				ValueChanged = function(key, val)
					Settings.JoinDelay = clampDelay(val)
					pcall(function()
						prev7.Text = Settings.JoinDelay .. "s"
					end)
					scheduleRefresh()
				end,
			}),
			Settings,
			"JoinDelay",
			function(obj3, obj4)
				pcall(function()
					prev7.Text = obj4 .. "s"
				end)
			end
		)
		local prev6 = prev11:Row()
		prev6:Left():TitleStack({ Title = "Next Join", Subtitle = "Countdown until the next join-lobby request." })
		local prev5 = prev6:Right():Label({ Text = "Off" })
		local prev4 = nil
		local function cb2(flag2)
			if flag2 == prev4 then
				return
			end
			prev4 = flag2
			pcall(function()
				prev5.Text = flag2
			end)
		end
		local prev3 = prev11:Row()
		prev3:Left():TitleStack({ Title = "Join Now", Subtitle = "Send the join-lobby request once." })
		local prev2 = prev3:Right():Button({ Label = "Join", Callback = function() end })
		debounce(prev2, cb3)
		do
			local cur12 =
				{ COMMON = 1, UNCOMMON = 2, RARE = 3, EPIC = 4, LEGENDARY = 5, MYTHIC = 6, SECRET = 7, EXCLUSIVE = 8 }
			local cur11 = { "Rare", "Epic", "Legendary", "Mythic", "Off" }
			if not table.find(cur11, Settings.SpinStopRarity) then
				Settings.SpinStopRarity = "Epic"
			end
			local cur10 = { "Stop", "Store", "Ask" }
			local cur9 = { "Stop spinning", "Store & keep spinning", "Ask me" }
			if not table.find(cur10, Settings.SpinOnKeep) then
				Settings.SpinOnKeep = "Stop"
			end
			local tbl3 = {
				HELOS = "MYTHIC",
				FRITZ = "MYTHIC",
				YEAGER = "LEGENDARY",
				ACKERMAN = "LEGENDARY",
				REISS = "LEGENDARY",
				GALLIARD = "EPIC",
				ZOE = "EPIC",
				LEONHART = "EPIC",
				TYBUR = "EPIC",
				KSAVER = "EPIC",
				BRAUN = "EPIC",
				FINGER = "EPIC",
				ARLERT = "EPIC",
				BRAUS = "RARE",
				KRUGER = "RARE",
				AZUMABITO = "RARE",
				SMITH = "RARE",
				GRICE = "RARE",
				SPRINGER = "RARE",
				KIRSTEIN = "RARE",
			}
			local function pick(item12)
				return (tostring(item12):lower():gsub("^%l", string.upper))
			end
			local function probe(item11)
				return (
					tostring(item11):lower():gsub("(%a)([%w_']*)", function(key, val)
						return key:upper() .. val
					end)
				)
			end
			local cur7, cur8 = {}, {}
			for rec, i2 in pairs(tbl3) do
				cur7[#cur7 + 1] = { key = rec, rarity = i2 }
			end
			table.sort(cur7, function(item9, item10)
				if cur12[item9.rarity] ~= cur12[item10.rarity] then
					return cur12[item9.rarity] > cur12[item10.rarity]
				end
				return item9.key < item10.key
			end)
			for child, value in ipairs(cur7) do
				cur8[child] = probe(value.key) .. " (" .. pick(value.rarity) .. ")"
			end
			local cur5, cur6 = nil, {}
			local function schedule()
				if cur5 ~= Settings.SpinFamilyRules then
					cur5 = Settings.SpinFamilyRules
					cur6 = {}
					for i, v in tostring(cur5):gmatch("([^=;]+)=(%a+)") do
						if v == "Keep" or v == "Skip" or v == "Ask" then
							cur6[i:upper()] = v
						end
					end
				end
				return cur6
			end
			local function flush(item8)
				local val = {}
				for i, v in pairs(item8) do
					val[#val + 1] = i .. "=" .. v
				end
				table.sort(val)
				Settings.SpinFamilyRules = table.concat(val, ";")
				scheduleRefresh()
			end
			local function queue(item6, item7)
				local val = {}
				for i, v in pairs(schedule()) do
					val[i] = v
				end
				val[tostring(item6):upper()] = item7
				flush(val)
			end
			local function stop()
				local tmp, cur, prev = {}, {}, {}
				for i, v in pairs(schedule()) do
					local val = (v == "Keep" and tmp) or (v == "Skip" and cur) or prev
					val[#val + 1] = probe(i)
				end
				local function cb(key)
					table.sort(key)
					return #key > 0 and table.concat(key, ", ") or "-"
				end
				return ("Always keep: %s | Never keep: %s | Always ask: %s"):format(cb(tmp), cb(cur), cb(prev))
			end
			local function isSpinStopRarity(item4, item5)
				local res = schedule()[tostring(item4):upper()]
				if res == "Skip" then
					return "roll"
				end
				if res == "Ask" then
					return "ask"
				end
				local val = Settings.SpinStopRarity == "Off" and math.huge or (cur12[Settings.SpinStopRarity:upper()] or cur12.EPIC)
				local key = res == "Keep" or (cur12[tostring(item5):upper()] or 0) >= val
				if not key then
					return "roll"
				end
				if Settings.SpinOnKeep == "Store" then
					return "store"
				end
				if Settings.SpinOnKeep == "Ask" then
					return "ask"
				end
				return "stop"
			end
			Hub.Spin = Hub.Spin or {}
			Hub.Spin.Decide = isSpinStopRarity
			Hub.Spin.SetRule = queue
			local cur4 = data6:PageSection({ Title = "Roll Family", Subtitle = "Auto roll your family." }):Form()
			local cur3 = data6:PageSection({ Title = "Settings Roll", Subtitle = "Choose which families to keep." }):Form()
			local cur2 = data6:PageSection({ Title = "Show Roll", Subtitle = "Your roll history." }):Form()
			local tmp12
			local tmp11 = cur4:Row()
			tmp11:Left():TitleStack({ Title = "Auto Spin [ Lucky999+ ]", Subtitle = "Keeps pressing ROLL for you." })
			tmp12 = Widgets.Link(
				tmp11:Right():Toggle({
					Value = Settings.AutoSpin,
					ValueChanged = function(key, val)
						Settings.AutoSpin = val and true or false
						scheduleRefresh()
					end,
				}),
				Settings,
				"AutoSpin"
			)
			local tmp10 = cur4:Row()
			tmp10:Left():TitleStack({ Title = "Spin Status", Subtitle = "What Auto Spin is doing now." })
			local tmp9 = tmp10:Right():Label({ Text = "Off" })
			local tmp8 = nil
			local function start(target2)
				target2 = tostring(target2)
				if target2 == tmp8 then
					return
				end
				tmp8 = target2
				pcall(function()
					tmp9.Text = target2
				end)
			end
			local tmp7 = cur4:Row()
			local tmp6 = tmp7:Left():TitleStack({ Title = "Last Roll", Subtitle = "No rolls yet." })
			local tmp5 = tmp7:Right():Label({ Text = "-" })
			local res12 = cur3:Row()
			res12:Left()
				:TitleStack({ Title = "Keep Rarity", Subtitle = "Keep this rarity or higher. Off = ignore rarity." })
			local function refresh()
				return table.find(cur11, Settings.SpinStopRarity) or 2
			end
			local res11 = res12:Right():PullDownButton({
				Label = cur11[refresh()],
				Options = cur11,
				Value = refresh(),
				ValueChanged = function(key, target)
					if type(target) == "table" then
						target = target[1]
					end
					if type(target) ~= "number" or not cur11[target] then
						return
					end
					Settings.SpinStopRarity = cur11[target]
					key.Label = cur11[target]
					scheduleRefresh()
				end,
			})
			Widgets.Add(function()
				local res = refresh()
				res11.Value = res
				res11.Label = cur11[res]
			end)
			local res10 = cur3:Row()
			res10:Left()
				:TitleStack({ Title = "When I Get A Keeper", Subtitle = "Stop, store it and keep rolling, or ask me." })
			local function applySetting()
				return table.find(cur10, Settings.SpinOnKeep) or 1
			end
			local res9 = res10:Right():PullDownButton({
				Label = cur9[applySetting()],
				Options = cur9,
				Value = applySetting(),
				ValueChanged = function(key, target)
					if type(target) == "table" then
						target = target[1]
					end
					if type(target) ~= "number" or not cur10[target] then
						return
					end
					Settings.SpinOnKeep = cur10[target]
					key.Label = cur9[target]
					scheduleRefresh()
				end,
			})
			local tmp2, tmp3, tmp4 = {}, false, nil
			local function draw(item3)
				local val = {}
				for i, v in ipairs(cur7) do
					if schedule()[v.key] == item3 then
						val[#val + 1] = i
					end
				end
				return val
			end
			local function parse()
				if tmp4 then
					pcall(function()
						tmp4.Subtitle = stop()
					end)
				end
				tmp3 = true
				for i, v in pairs(tmp2) do
					if v.multi then
						pcall(function()
							v.btn.Value = draw(i)
						end)
					end
				end
				tmp3 = false
			end
			local function build(val12, item2)
				local tmp = {}
				for item, row in ipairs(uiKey.ValidIndexes(item2, #cur7)) do
					tmp[cur7[row].key] = true
				end
				local val = {}
				for i, k in pairs(schedule()) do
					val[i] = k
				end
				for i, v in ipairs(cur7) do
					if tmp[v.key] then
						val[v.key] = val12
					elseif val[v.key] == val12 then
						val[v.key] = nil
					end
				end
				flush(val)
				parse()
			end
			local function send(val5, val10, val11)
				local tmp = cur3:Row()
				tmp:Left():TitleStack({ Title = val5, Subtitle = val10 })
				local ok, err = pcall(function()
					return tmp:Right():PopUpButton({
						Options = cur8,
						Maximum = #cur8,
						Value = draw(val11),
						ValueChanged = function(key, val)
							if tmp3 then
								return
							end
							build(val11, type(val) == "table" and val or { val })
						end,
					})
				end)
				if ok and err then
					tmp2[val11] = { btn = err, multi = true }
				else
					err = tmp:Right():PullDownButton({
						Label = "Tap a family to add / remove",
						Options = cur8,
						Value = 1,
						ValueChanged = function(key, target)
							if tmp3 then
								return
							end
							if type(target) == "table" then
								target = target[1]
							end
							if type(target) ~= "number" or not cur7[target] then
								return
							end
							local val = draw(val11)
							local res = table.find(val, target)
							if res then
								table.remove(val, res)
							else
								val[#val + 1] = target
							end
							build(val11, val)
							key.Label = (res and "Removed " or "Added ") .. cur8[target]
						end,
					})
					tmp2[val11] = { btn = err, multi = false }
				end
				stylePullDown(err)
			end
			send("Always Keep Families", "Always keep these, even below Keep Rarity.", "Keep")
			send("Always Ask Families", "Ask me every time these roll.", "Ask")
			send("Never Keep Families", "Never keep these, even above Keep Rarity.", "Skip")
			local res8 = cur3:Row()
			tmp4 = res8:Left():TitleStack({ Title = "Saved Rules", Subtitle = stop() })
			Widgets.Add(function()
				local res = applySetting()
				res9.Value = res
				res9.Label = cur9[res]
				parse()
			end)
			local res7 = cur4:Row()
			res7:Left()
				:TitleStack({ Title = "Use Spin Delay", Subtitle = "On: wait after every roll. Off: continue right away." })
			Widgets.Link(
				res7:Right():Toggle({
					Value = Settings.SpinUseDelay ~= false,
					ValueChanged = function(key, val)
						Settings.SpinUseDelay = val and true or false
						scheduleRefresh()
					end,
				}),
				Settings,
				"SpinUseDelay"
			)
			local res6 = cur4:Row()
			res6:Left():TitleStack({ Title = "Spin Delay", Subtitle = "Seconds to wait after each roll (0.5 - 10)." })
			local res5 = res6:Right()
			local res4 = res5:Label({ Text = Settings.SpinDelay .. "s" })
			Widgets.Link(
				res5:Slider({
					Minimum = 0.5,
					Maximum = 10,
					Value = Settings.SpinDelay,
					ValueChanged = function(key, val)
						Settings.SpinDelay = math.clamp(math.floor((tonumber(val) or 3) * 2 + 0.5) / 2, 0.5, 10)
						pcall(function()
							res4.Text = Settings.SpinDelay .. "s"
						end)
						scheduleRefresh()
					end,
				}),
				Settings,
				"SpinDelay",
				function(val5, val9)
					pcall(function()
						res4.Text = val9 .. "s"
					end)
				end
			)
			local val8, tbl2 = {}, { rolls = 0, byRarity = {} }
			Hub.Spin.History = val8
			local val7 = { "EXCLUSIVE", "SECRET", "MYTHIC", "LEGENDARY", "EPIC", "UNCOMMON", "RARE", "COMMON" }
			local isSpinShowList = function() end
			local res3 = cur2:Row()
			res3:Left():TitleStack({ Title = "Show Rolled Families", Subtitle = "Show or hide the list." })
			Widgets.Link(
				res3:Right():Toggle({
					Value = Settings.SpinShowList == true,
					ValueChanged = function(key, val)
						Settings.SpinShowList = val and true or false
						scheduleRefresh()
						isSpinShowList()
					end,
				}),
				Settings,
				"SpinShowList",
				function()
					isSpinShowList()
				end
			)
			local res2 = cur2:Row()
			res2:Left():TitleStack({ Title = "List Size", Subtitle = "Recent rolls to show (5 - 100)." })
			local acc = res2:Right()
			local t0 = acc:Label({ Text = tostring(Settings.SpinListSize) })
			Widgets.Link(
				acc:Slider({
					Minimum = 5,
					Maximum = 100,
					Value = Settings.SpinListSize,
					ValueChanged = function(key, val)
						Settings.SpinListSize = math.clamp(math.floor((tonumber(val) or 15) + 0.5), 5, 100)
						pcall(function()
							t0.Text = tostring(Settings.SpinListSize)
						end)
						scheduleRefresh()
						isSpinShowList()
					end,
				}),
				Settings,
				"SpinListSize",
				function(val5, val6)
					pcall(function()
						t0.Text = tostring(val6)
					end)
					isSpinShowList()
				end
			)
			local sorted = cur2:Row()
			local obj2 = sorted:Left():TitleStack({ Title = "Rolled Families", Subtitle = "Nothing rolled yet." })
			local function isSpinListSize()
				local tmp = {}
				for i = #val8, math.max(1, #val8 - (math.clamp(tonumber(Settings.SpinListSize) or 15, 5, 100) - 1)), -1 do
					local val = val8[i]
					tmp[#tmp + 1] = (val.n == 0 and "Start" or ("#" .. val.n))
						.. "   "
						.. val.name
						.. " ("
						.. val.rarity
						.. ")"
				end
				return #tmp > 0 and table.concat(tmp, "\n") or "Nothing rolled yet."
			end
			local function save()
				local val = {}
				for i, v in ipairs(val7) do
					local bPByRarity = tbl2.byRarity[v]
					if bPByRarity and bPByRarity > 0 then
						val[#val + 1] = pick(v) .. " " .. bPByRarity
					end
				end
				return ("%d rolls%s"):format(tbl2.rolls, #val > 0 and (" | " .. table.concat(val, " · ")) or "")
			end
			isSpinShowList = function()
				pcall(function()
					if Settings.SpinShowList then
						obj2.Subtitle = isSpinListSize()
					elseif #val8 > 0 then
						obj2.Subtitle = "Hidden | " .. save()
					else
						obj2.Subtitle = "Hidden. Turn on 'Show Rolled Families'."
					end
				end)
			end
			isSpinShowList()
			local function collect(val2, val3, val4)
				if not val4 then
					tbl2.rolls += 1
					tbl2.byRarity[val3] = (tbl2.byRarity[val3] or 0) + 1
				end
				local val = ""
				pcall(function()
					val = os.date("%H:%M:%S")
				end)
				local tbl = { n = val4 and 0 or tbl2.rolls, name = probe(val2), rarity = pick(val3), time = val }
				val8[#val8 + 1] = tbl
				if #val8 > 300 then
					table.remove(val8, 1)
				end
				Hub.dbg(
					("[AZ AOTR v2] Spin %s: %s (%s)"):format(val4 and "(start)" or ("#" .. tbl.n), tbl.name, tbl.rarity)
				)
				pcall(function()
					tmp5.Text = tbl.name .. " (" .. tbl.rarity .. ")"
					tmp6.Subtitle = (val4 and "Current family when you started" or ("Roll #" .. tbl.n)) .. " | " .. save()
				end)
				isSpinShowList()
			end
			local function scan()
				local val = {}
				for i, v in ipairs(val8) do
					val[#val + 1] = ("%s  %s  %s (%s)"):format(
						v.n == 0 and "start" or ("#" .. v.n),
						v.time,
						v.name,
						v.rarity
					)
				end
				val[#val + 1] = "--- " .. save()
				return table.concat(val, "\n")
			end
			function Hub.Spin.PrintHistory()
				Hub.dbg(scan())
			end
			function Hub.Spin.Clear()
				for i = #val8, 1, -1 do
					val8[i] = nil
				end
				tbl2.rolls, tbl2.byRarity = 0, {}
				pcall(function()
					tmp5.Text = "-"
					tmp6.Subtitle = "No rolls yet."
				end)
				isSpinShowList()
			end
			local dst = cur2:Row()
			dst:Left():TitleStack({ Title = "Spin Log", Subtitle = "Copy all rolls to the clipboard." })
			local panel = dst:Right():Button({ Label = "Copy", Callback = function() end })
			debounce(panel, function()
				local res = scan()
				pcall(function()
					if type(setclipboard) == "function" then
						setclipboard(res)
					elseif type(toclipboard) == "function" then
						toclipboard(res)
					end
				end)
				Hub.dbg(res)
			end)
			local set, part = nil, 0
			local function check()
				if set and set.Parent and findGuiAncestor(set) then
					return set
				end
				set = nil
				if os.clock() - part < 1 then
					return nil
				end
				part = os.clock()
				local val = 0
				for i, v in ipairs(PlayerGui:GetDescendants()) do
					val += 1
					if val % 800 == 0 then
						task.wait()
					end
					if isTextWidget(v) and stripRichText(v):match("^ROLL") and findGuiAncestor(v) then
						set = v
						return v
					end
				end
				return nil
			end
			local function wrap(key12)
				return tonumber(stripRichText(key12):match("%((%d+)%)"))
			end
			local count, map = nil, 0
			local function loop(key11)
				local res, val = stripRichText(key11):match("^(.-)%s*%((%a+)%)$")
				if res and cur12[val] then
					return res, val
				end
				return nil
			end
			local function retry()
				if count and count.Parent and findGuiAncestor(count) then
					local res, val = loop(count)
					if res then
						return res, val
					end
				end
				count = nil
				if os.clock() - map < 0.4 then
					return nil
				end
				map = os.clock()
				local tmp = 0
				for i, v in ipairs(PlayerGui:GetDescendants()) do
					tmp += 1
					if tmp % 800 == 0 then
						task.wait()
					end
					if isTextWidget(v) and findGuiAncestor(v) then
						local res, val = loop(v)
						if res then
							count = v
							return res, val
						end
					end
				end
				return nil
			end
			local state
			local function resolve(key8, key9, key10)
				local now = os.clock()
				local cur, prev = nil, 0
				while os.clock() - now < key10 do
					if not isAlive() or not Settings.AutoSpin then
						return false
					end
					if state then
						state()
					end
					local res, tmp = retry()
					if res and (res ~= key8 or tmp ~= key9) then
						local val = res .. "|" .. tmp
						if val ~= cur then
							cur, prev = val, os.clock()
						elseif os.clock() - prev >= 0.3 then
							return true
						end
					else
						cur = nil
					end
					task.wait(0.05)
				end
				return false
			end
			task.spawn(function()
				local prev, out, data = nil, 0, false
				while isAlive() do
					task.wait(0.15)
					local tmp, cur
					if count and count.Parent and findGuiAncestor(count) then
						tmp, cur = loop(count)
					elseif InLobby and os.clock() - out >= 3 then
						out = os.clock()
						tmp, cur = retry()
					end
					if tmp then
						data = false
						local val = tmp .. "|" .. cur
						if val ~= prev then
							prev = val
							pcall(function()
								tmp5.Text = probe(tmp) .. " (" .. pick(cur) .. ")"
								tmp6.Subtitle = "Live - your current family | " .. save()
							end)
						end
					elseif not data and prev == nil and #val8 == 0 then
						data = true
						pcall(function()
							tmp6.Subtitle = "Open the Family page to see your current family live."
						end)
					end
				end
			end)
			local slot = 1
			local ref = {
				{
					name = "Enter",
					run = function(key)
						pcall(function()
							GuiService2.SelectedObject = key
						end)
						task.wait(0.1)
						pcall(function()
							VirtualInputManager2:SendKeyEvent(true, Enum.KeyCode.Return, false, game)
							task.wait(0.05)
							VirtualInputManager2:SendKeyEvent(false, Enum.KeyCode.Return, false, game)
						end)
						return true
					end,
				},
				{
					name = "Activated signal",
					run = function(key)
						if type(firesignal) ~= "function" then
							return false
						end
						return (pcall(firesignal, key.Activated))
					end,
				},
				{
					name = "Click signal",
					run = function(key)
						if type(firesignal) ~= "function" then
							return false
						end
						return (pcall(firesignal, key.MouseButton1Click))
					end,
				},
				{
					name = "Mouse click",
					run = function(size)
						local gui = size:FindFirstAncestorOfClass("ScreenGui")
						local guiInset = (gui and gui.IgnoreGuiInset) and Vector2.zero or GuiService2:GetGuiInset()
						local dsAbsolutePosition = size.AbsolutePosition + size.AbsoluteSize / 2 + guiInset
						return (
							pcall(function()
								VirtualInputManager2:SendMouseButtonEvent(dsAbsolutePosition.X, dsAbsolutePosition.Y, 0, true, game, 0)
								task.wait(0.05)
								VirtualInputManager2:SendMouseButtonEvent(dsAbsolutePosition.X, dsAbsolutePosition.Y, 0, false, game, 0)
							end)
						)
					end,
				},
				{
					name = "Gamepad A",
					run = function(key)
						pcall(function()
							GuiService2.SelectedObject = key
						end)
						task.wait(0.1)
						return (
							pcall(function()
								VirtualInputManager2:SendKeyEvent(true, Enum.KeyCode.ButtonA, false, game)
								task.wait(0.05)
								VirtualInputManager2:SendKeyEvent(false, Enum.KeyCode.ButtonA, false, game)
							end)
						)
					end,
				},
			}
			local function apply(key6, key7)
				local res = findGuiButton(key6)
				if not res then
					return nil
				end
				local cur = #ref
				for i = 0, cur - 1 do
					local tmp = ((slot - 1 + (key7 or 0) + i) % cur) + 1
					local val = ref[tmp]
					if val.run(res) then
						return tmp, val.name
					end
				end
				return nil
			end
			local function callback(inst2, key2, key3, key4, key5)
				local now = os.clock()
				while os.clock() - now < key3 do
					if not inst2.Parent then
						return true
					end
					if state then
						state()
					end
					local tmp = wrap(inst2)
					if tmp ~= nil and tmp < key2 then
						return true
					end
					if key4 and count and count.Parent then
						local res, val = loop(count)
						if res and (res ~= key4 or val ~= key5) then
							return true
						end
					end
					task.wait(0.1)
				end
				return false
			end
			local function run(e)
				pcall(function()
					GuiService2.SelectedObject = e
				end)
				task.wait(0.1)
				pcall(function()
					VirtualInputManager2:SendKeyEvent(true, Enum.KeyCode.Return, false, game)
					task.wait(0.05)
					VirtualInputManager2:SendKeyEvent(false, Enum.KeyCode.Return, false, game)
				end)
			end
			local function update(d)
				local val = 0
				for i, v in ipairs(PlayerGui:GetDescendants()) do
					val += 1
					if val % 800 == 0 then
						task.wait()
					end
					if v:IsA("GuiButton") and findGuiAncestor(v) and d(v) then
						return v
					end
				end
				return nil
			end
			local function isWalkDescendants()
				local currentCamera = workspace.CurrentCamera
				local obj = currentCamera and currentCamera.ViewportSize or Vector2.new(1920, 1080)
				local tmp, cur = {}, 0
				for i, v in ipairs(PlayerGui:GetDescendants()) do
					cur += 1
					if cur % 800 == 0 then
						task.wait()
					end
					if v:IsA("GuiButton") and findGuiAncestor(v) then
						local edAbsoluteSize = v.AbsoluteSize
						if
							edAbsoluteSize.X >= 40
							and edAbsoluteSize.X <= 220
							and edAbsoluteSize.Y >= 40
							and edAbsoluteSize.Y <= 220
							and math.abs(edAbsoluteSize.X / edAbsoluteSize.Y - 1) <= 0.2
						then
							local edAbsolutePosition = v.AbsolutePosition + edAbsoluteSize / 2
							if edAbsolutePosition.X < obj.X * 0.3 then
								tmp[#tmp + 1] = { btn = v, y = edAbsolutePosition.Y }
							end
						end
					end
				end
				if #tmp < 4 then
					return nil
				end
				table.sort(tmp, function(key, val)
					return key.y > val.y
				end)
				return tmp[1].btn
			end
			local function step(c)
				if c:IsA("GuiButton") then
					return c
				end
				local parent = c.Parent
				for i = 1, 3 do
					if not parent or parent == PlayerGui then
						break
					end
					if parent:IsA("GuiButton") then
						return parent
					end
					parent = parent.Parent
				end
				local ejAbsolutePosition = c.AbsolutePosition + c.AbsoluteSize / 2
				local val, huge = nil, math.huge
				for i, v in ipairs(PlayerGui:GetDescendants()) do
					if v:IsA("GuiButton") and findGuiAncestor(v) then
						local eqAbsolutePosition, eqAbsoluteSize = v.AbsolutePosition, v.AbsoluteSize
						if ejAbsolutePosition.X >= eqAbsolutePosition.X and ejAbsolutePosition.X <= eqAbsolutePosition.X + eqAbsoluteSize.X and ejAbsolutePosition.Y >= eqAbsolutePosition.Y and ejAbsolutePosition.Y <= eqAbsolutePosition.Y + eqAbsoluteSize.Y then
							local esX = eqAbsoluteSize.X * eqAbsoluteSize.Y
							if esX < huge then
								val, huge = v, esX
							end
						end
					end
				end
				return val
			end
			local row, btn = 0, 0
			state = function()
				if os.clock() - row < 0.5 then
					return false
				end
				row = os.clock()
				local tmp, cur = nil, 0
				for i, k in ipairs(PlayerGui:GetDescendants()) do
					cur += 1
					if cur % 800 == 0 then
						task.wait()
					end
					if isTextWidget(k) and findGuiAncestor(k) then
						local res = stripRichText(k)
						if res:find("ARE YOU SURE", 1, true) and res:find("ROLL", 1, true) then
							tmp = k
							break
						end
					end
				end
				if not tmp then
					btn = 0
					return false
				end
				local val = nil
				local parent = tmp.Parent
				for i = 1, 6 do
					if not parent or parent == PlayerGui then
						break
					end
					for i, v in ipairs(parent:GetDescendants()) do
						if isTextWidget(v) and findGuiAncestor(v) then
							local res = stripRichText(v)
							if res == "YES" or res == "CONFIRM" then
								val = v
								break
							end
						end
					end
					if val then
						break
					end
					parent = parent.Parent
				end
				if not val then
					return false
				end
				local res = step(val)
				if not res then
					return false
				end
				start("Confirming reroll (Yes)...")
				apply(res, btn)
				btn += 1
				return true
			end
			local function walkDescendants()
				local tmp, cur, prev = nil, false, false
				local val = 0
				for i, v in ipairs(PlayerGui:GetDescendants()) do
					val += 1
					if val % 800 == 0 then
						task.wait()
					end
					if isTextWidget(v) and findGuiAncestor(v) then
						local res = stripRichText(v)
						if res == "CUSTOMIZATION" then
							tmp = v
						elseif res == "PLAY" then
							cur = true
						elseif res == "CODES" then
							prev = true
						end
					end
				end
				if tmp and cur and prev then
					return step(tmp)
				end
				return nil
			end
			local mode, kind = 0, 0
			local function isA()
				if os.clock() - mode < 2.5 then
					return
				end
				mode = os.clock()
				if kind >= 8 then
					start("Couldn't open the Family page - open it once yourself")
					return
				end
				local tmp = update(function(name)
					if not name.Name:lower():find("family", 1, true) then
						return false
					end
					local button = name:IsA("TextButton") and stripRichText(name) or ""
					return not button:find("X2", 1, true) and button ~= "BACK"
				end)
				if tmp then
					kind += 1
					start("Opening the Family page...")
					run(tmp)
					return
				end
				local val = isWalkDescendants()
				if val then
					kind += 1
					start("Opening the Family page (F icon)...")
					run(val)
					return
				end
				local res = walkDescendants()
				if res then
					kind += 1
					start("Opening Customization...")
					run(res)
					return
				end
				start("Open the Family page (menu buttons not found)")
			end
			Hub.Spin = Hub.Spin or {}
			function Hub.Spin.DumpButtons()
				local val = { "=== visible buttons (path | class | text | image) ===" }
				for i, v in ipairs(PlayerGui:GetDescendants()) do
					if v:IsA("GuiButton") and findGuiAncestor(v) then
						local playersPlayerGui = v:GetFullName():gsub("^Players%.[^%.]+%.PlayerGui%.", "")
						local button = v:IsA("TextButton") and (v.Text or "") or ""
						local imageBtn = v:IsA("ImageButton") and tostring(v.Image) or ""
						val[#val + 1] = playersPlayerGui .. " | " .. v.ClassName .. " | " .. button .. " | " .. imageBtn
					end
				end
				local joined = table.concat(val, "\n")
				pcall(function()
					if type(setclipboard) == "function" then
						setclipboard(joined)
					elseif type(toclipboard) == "function" then
						toclipboard(joined)
					end
				end)
				pcall(function()
					if type(writefile) == "function" then
						writefile("AZ_AOTR_v2_buttons.txt", joined)
					end
				end)
				Hub.dbg(joined)
				return #val - 1
			end
			local function service(b)
				pcall(function()
					game:GetService("StarterGui")
						:SetCore("SendNotification", { Title = "AZ AOTR v2 - Auto Spin", Text = b, Duration = 8 })
				end)
			end
			local flag = nil
			local function handler(...)
				if not flag or not flag.Parent then
					flag = selectCharacter()
				end
				if not flag then
					return false, "remote not found"
				end
				local prev, packed = flag, table.pack(...)
				local val, tmp, cur = false, false, nil
				task.spawn(function()
					tmp, cur = pcall(function()
						return Hub.Net.Invoke(prev, table.unpack(packed, 1, packed.n))
					end)
					val = true
				end)
				local now = os.clock()
				while not val and os.clock() - now < 8 do
					task.wait(0.05)
				end
				if not val then
					return false, "timeout"
				end
				return tmp, cur
			end
			local function helper(x, a)
				start(("Storing %s..."):format(probe(x)))
				local tmp, cur = handler("Family", "Store")
				Hub.dbg("[AZ AOTR v2] Auto Spin: Store ->", tmp, cur)
				if not tmp then
					return false, tostring(cur)
				end
				local now = os.clock()
				while os.clock() - now < 4 do
					task.wait(0.4)
					if not isAlive() or not Settings.AutoSpin then
						return false, "stopped"
					end
					local res, val = retry()
					if res == nil or res ~= x or val ~= a then
						return true
					end
				end
				return false, "your family didn't change after Store"
			end
			local function isAutoSpin(k, t)
				local gui = Instance.new("ScreenGui")
				gui.Name = "AZ_AOTR_v2SpinAsk"
				gui.ResetOnSpawn = false
				gui.DisplayOrder = 10000
				gui.IgnoreGuiInset = true
				local prev = false
				for i, v in ipairs({
					function()
						return type(gethui) == "function" and gethui() or nil
					end,
					function()
						return game:GetService("CoreGui")
					end,
					function()
						return PlayerGui
					end,
				}) do
					local ok, err = pcall(v)
					if ok and err and pcall(function()
						gui.Parent = err
					end) and gui.Parent then
						prev = true
						break
					end
				end
				if not prev then
					gui:Destroy()
					return nil
				end
				local frame = Instance.new("Frame")
				frame.AnchorPoint = Vector2.new(0.5, 0.5)
				frame.Position = UDim2.fromScale(0.5, 0.35)
				frame.Size = UDim2.fromOffset(400, 200)
				frame.BackgroundColor3 = Color3.fromRGB(24, 24, 28)
				frame.Parent = gui
				local cur = Instance.new("UICorner")
				cur.CornerRadius = UDim.new(0, 12)
				cur.Parent = frame
				local uIStroke = Instance.new("UIStroke")
				uIStroke.Color = Color3.fromRGB(70, 70, 80)
				uIStroke.Thickness = 1
				uIStroke.Parent = frame
				local function cb(arg, src, size, opts, name, fn)
					local label = Instance.new("TextLabel")
					label.BackgroundTransparency = 1
					label.Position = UDim2.fromOffset(16, src)
					label.Size = UDim2.new(1, -32, 0, size)
					label.Font = fn and Enum.Font.GothamBold or Enum.Font.Gotham
					label.TextSize = opts
					label.TextColor3 = name
					label.Text = Hub.T(arg)
					label.TextXAlignment = Enum.TextXAlignment.Left
					label.Parent = frame
					return label
				end
				cb("You rolled a family", 14, 20, 14, Color3.fromRGB(160, 160, 170), false)
				cb(probe(k) .. "  -  " .. pick(t), 36, 34, 24, Color3.fromRGB(255, 255, 255), true)
				cb("Do you want to keep it?", 76, 20, 14, Color3.fromRGB(200, 200, 210), false)
				local tmp = nil
				local function watch(key, val, item, obj, input)
					local button = Instance.new("TextButton")
					button.Position = UDim2.fromOffset(val, 118)
					button.Size = UDim2.fromOffset(item, 52)
					button.BackgroundColor3 = obj
					button.AutoButtonColor = true
					button.Font = Enum.Font.GothamBold
					button.TextSize = 13
					button.TextColor3 = Color3.fromRGB(255, 255, 255)
					button.TextWrapped = true
					button.Text = Hub.T(key)
					button.Parent = frame
					local uICorner = Instance.new("UICorner")
					uICorner.CornerRadius = UDim.new(0, 8)
					uICorner.Parent = button
					button.MouseButton1Click:Connect(function()
						tmp = input
					end)
				end
				watch("Keep it and stop", 16, 116, Color3.fromRGB(46, 125, 80), "stop")
				watch("Store it and keep spinning", 142, 116, Color3.fromRGB(45, 95, 170), "store")
				watch("Discard and roll again", 268, 116, Color3.fromRGB(150, 60, 60), "roll")
				while tmp == nil and isAlive() and Settings.AutoSpin do
					task.wait(0.1)
				end
				gui:Destroy()
				return tmp
			end
			local function setValue(key)
				Settings.AutoSpin = false
				scheduleRefresh()
				pcall(function()
					tmp12.Value = false
				end)
				start(key)
				Hub.dbg("[AZ AOTR v2] Auto Spin:", key)
				pcall(function()
					game:GetService("StarterGui")
						:SetCore("SendNotification", { Title = "AZ AOTR v2 - Auto Spin", Text = key, Duration = 10 })
				end)
			end
			task.spawn(function()
				local buf = 0
				local cfg, list = false, false
				local entry, copy = false, 0
				while isAlive() do
					task.wait(0.4)
					if not Settings.AutoSpin then
						buf, cfg, list, entry, copy = 0, false, false, false, 0
						start("Off")
					else
						local node = check()
						if not node then
							isA()
						else
							kind = 0
							local inst = wrap(node)
							local out, data = retry()
							if out then
								if not list then
									list = true
									collect(out, data, true)
								elseif cfg then
									cfg = false
									collect(out, data, false)
								end
							end
							local prev = false
							if not out then
								if entry then
									prev = true
								else
									start("Can't read your current family yet...")
								end
							else
								entry = false
								local text = ("%s (%s)"):format(probe(out), pick(data))
								local tmp = isSpinStopRarity(out, data)
								if tmp == "ask" then
									start("Waiting for your choice: " .. text)
									service("You rolled " .. text .. " - keep it? Answer in the box on screen.")
									local res = isAutoSpin(out, data)
									tmp = res or "wait"
									if res == nil and Settings.AutoSpin then
										setValue("Stopped: couldn't show the question box, so you keep " .. text)
										tmp = "wait"
									end
								end
								if tmp == "stop" then
									setValue("Stopped: you have " .. text)
								elseif tmp == "store" then
									if copy >= 2 then
										setValue("Stopped: Store doesn't clear your family slot, so you keep " .. text)
									else
										local res, val = helper(out, data)
										if res then
											copy += 1
											entry = true
											Hub.dbg("[AZ AOTR v2] Auto Spin: stored " .. text)
											service("Stored " .. text)
										elseif val ~= "stopped" then
											setValue(("Stopped: couldn't store %s (%s)"):format(text, val))
										end
									end
								elseif tmp == "roll" then
									prev = true
								end
							end
							if prev then
								if inst ~= nil and inst <= 0 then
									setValue("Stopped: no rolls left")
								else
									start(("Rolling... (%s left)"):format(inst ~= nil and tostring(inst) or "?"))
									local cur = inst
									local res, tmp = apply(node, buf)
									local val = true
									if res == nil then
										val, tmp = false, "no usable press method"
									elseif cur ~= nil then
										val = callback(node, cur, 4, out, data)
									end
									if not val then
										buf += 1
										Hub.dbg(
											("[AZ AOTR v2] Auto Spin: roll didn't register (%d/%d) via %s"):format(
												buf,
												#ref,
												tostring(tmp)
											)
										)
										start(("Roll didn't register (%d/%d) via %s"):format(buf, #ref, tostring(tmp)))
										if buf >= #ref then
											setValue("Stopped: ROLL button doesn't respond (tried every press method)")
										end
									else
										if res then
											slot = res
										end
										buf = 0
										cfg = true
										entry, copy = false, 0
										if Settings.SpinUseDelay ~= false then
											for i = 1, math.floor(Settings.SpinDelay * 10) do
												if not isAlive() or not Settings.AutoSpin then
													break
												end
												if state then
													state()
												end
												task.wait(0.1)
											end
										else
											resolve(out, data, 2.5)
										end
									end
								end
							end
						end
					end
				end
			end)
		end
		local ReplicatedStorage = game:GetService("ReplicatedStorage")
		local statusSection = MacUI.Components.Section(Window, { Title = "Status", Disclosure = false })
		task.wait()
		accountTab = statusSection:Tab({ Title = "Account", Icon = handler12("bookmarkFill", "bookmark"), Selected = true })
		local part = accountTab
		Hub.Guard("warning-ui", function()
			local count = Hub.Warn
			local cb = "AZ AOTR v2 | v27"
			local state = part:PageSection({
				Title = "⚠️ Warning",
				Subtitle = "In-game warnings last 60 minutes each. 5/5 = Shadow Ban.",
			})
			local slot = state:Form()
			local ref = slot:Row()
			ref:Left()
				:TitleStack({
					Title = "Warnings (60 min each)",
					Subtitle = "Counted from warning messages shown in the game.",
				})
			local btn = ref:Right():Label({ Text = "Warning 0/5" })
			local row = slot:Row()
			row:Left()
				:TitleStack({ Title = "Shadow Ban Status", Subtitle = "Turns to Shadow Ban when warnings reach 5/5." })
			local frame = row:Right():Label({ Text = "Clear" })
			local label = slot:Row()
			label:Left()
				:TitleStack({ Title = "Next Warning Expires", Subtitle = "Time left before the oldest warning is removed." })
			local kind = label:Right():Label({ Text = "-" })
			local gzPause = count.Pause
			local mode = slot:Row()
			mode:Left():TitleStack({
				Title = "Pause When Warned",
				Subtitle = "At the chosen warning count, stops all farm features and waits in the lobby until a warning expires (up to 60 min).",
			})
			mode:Right():Toggle({
				Value = gzPause.Enabled,
				ValueChanged = function(key, val)
					gzPause.Enabled = val and true or false
					gzPause.Save()
				end,
			})
			local flag = slot:Row()
			flag:Left():TitleStack({
				Title = "Warnings Before Pause",
				Subtitle = "Pause when the warning count reaches this number (1-4).",
			})
			flag:Right():Slider({
				Minimum = 1,
				Maximum = 4,
				Value = gzPause.Limit,
				ValueChanged = function(key, val)
					gzPause.Limit = math.clamp(math.floor(val + 0.5), 1, 4)
					gzPause.Save()
				end,
			})
			local buf = slot:Row()
			buf:Left():TitleStack({ Title = "Warning Pause Status", Subtitle = "What the warning pause is doing." })
			local list = buf:Right():Label({ Text = "Off" })
			local cfg = slot:Row()
			cfg:Left():TitleStack({
				Title = "Show Warning When Minimized",
				Subtitle = "When the menu is minimized, the island at the top shows the warning count and time left. Long-press the island to switch views.",
			})
			cfg:Right():Toggle({
				Value = gzPause.Island == true,
				ValueChanged = function(key, val)
					gzPause.Island = val and true or false
					gzPause.Save()
				end,
			})
			local copy
			local data, inst, node, entry
			task.spawn(function()
				while isAlive() do
					local out = count.Count()
					local prev = ("Warning %d/%d"):format(out, count.MAX)
					local cur = (out >= count.MAX) and "SHADOW BAN" or (out > 0 and "Warning" or "Clear")
					local tmp = count.NextExpiry()
					local text = tmp and ("%d:%02d"):format(math.floor(tmp / 60), math.floor(tmp % 60)) or "-"
					if prev ~= data then
						data = prev
						pcall(function()
							btn.Text = prev
						end)
					end
					if cur ~= inst then
						inst = cur
						pcall(function()
							frame.Text = cur
						end)
					end
					if text ~= node then
						node = text
						pcall(function()
							kind.Text = text
						end)
					end
					local res = (gzPause.StatusText and gzPause.StatusText()) or "Off"
					if res ~= copy then
						copy = res
						pcall(function()
							list.Text = res
						end)
					end
					local val = (out > 0) and (cb .. "  |  ⚠ " .. out .. "/" .. count.MAX) or cb
					if val ~= entry then
						entry = val
						pcall(function()
							Window.Subtitle = val
						end)
					end
					task.wait(1)
				end
			end)
		end)
		local set =
			part:PageSection({ Title = "📊 Account Overview", Subtitle = "Read from your data. N/A = not found." })
		local map = set:Form()
		do
			local state, count = nil, nil
			local ref = 0
			pcall(function()
				local hiInstance = map.__instance
				if hiInstance then
					state = hiInstance.Parent
					count = hiInstance
					ref = (hiInstance.LayoutOrder or 0) - 1
				end
			end)
			if state and count then
				local mac = Hub.Mac or {}
				local mode, kind, label, frame, btn = nil, nil, nil, nil, nil
				pcall(function()
					frame = count.BackgroundColor3
					label = mac.hair and mac.hair() or nil
					mode = mac.ink and mac.ink() or nil
					kind = (mac.dim and mac.dim() or mode)
					btn = mac.face and mac.face() or nil
				end)
				local function helper(class, input, arg)
					local obj = Instance.new(class)
					for i, v in pairs(input or {}) do
						if v ~= nil then
							pcall(function()
								obj[i] = v
							end)
						end
					end
					obj.Parent = arg
					return obj
				end
				local function cb(obj)
					if btn then
						return { FontFace = btn }
					end
					return { Font = obj and Enum.Font.GothamBold or Enum.Font.GothamMedium }
				end
				local flag = helper(
					"Frame",
					{
						Name = "SH_PlayerCard",
						BackgroundColor3 = frame,
						BorderSizePixel = 0,
						Size = UDim2.new(1, 0, 0, 124),
						LayoutOrder = ref,
						ZIndex = 2,
					},
					state
				)
				if mac.corner then
					mac.corner(flag, 10)
				else
					helper("UICorner", { CornerRadius = UDim.new(0, 10) }, flag)
				end
				if label then
					helper(
						"UIStroke",
						{ Thickness = 1, Color = label, Transparency = 0.25, ApplyStrokeMode = Enum.ApplyStrokeMode.Border },
						flag
					)
				end
				helper(
					"UIGradient",
					{
						Rotation = 90,
						Transparency = NumberSequence.new({
							NumberSequenceKeypoint.new(0, 0),
							NumberSequenceKeypoint.new(1, 0.22),
						}),
					},
					flag
				)
				local buf = helper(
					"Frame",
					{
						Name = "SH_Avatar",
						BackgroundColor3 = frame,
						BorderSizePixel = 0,
						Position = UDim2.new(0, 16, 0.5, -36),
						Size = UDim2.fromOffset(72, 72),
						ClipsDescendants = true,
						ZIndex = 3,
					},
					flag
				)
				helper("UICorner", { CornerRadius = UDim.new(0.5, 0) }, buf)
				if label then
					helper("UIStroke", { Thickness = 1, Color = label }, buf)
				end
				local list = helper(
					"ImageLabel",
					{
						Name = "SH_AvatarImage",
						BackgroundTransparency = 1,
						BorderSizePixel = 0,
						Size = UDim2.fromScale(1, 1),
						Image = "",
						Visible = false,
						ZIndex = 4,
					},
					buf
				)
				local cfg = helper(
					"TextLabel",
					{
						Name = "SH_AvatarFallback",
						BackgroundTransparency = 1,
						BorderSizePixel = 0,
						TextColor3 = mode,
						TextTransparency = 0.35,
						TextSize = 28,
						Text = "?",
						Size = UDim2.fromScale(1, 1),
						ZIndex = 4,
					},
					buf
				)
				for name, value in pairs(cb(true)) do
					pcall(function()
						cfg[name] = value
					end)
				end
				pcall(function()
					cfg.Text = tostring(LocalPlayer.Name):sub(1, 1):upper()
				end)
				pcall(function()
					local Players = game:GetService("Players")
					task.spawn(function()
						for i = 1, 3 do
							local ok, res = pcall(function()
								return Players:GetUserThumbnailAsync(
									LocalPlayer.UserId,
									Enum.ThumbnailType.HeadShot,
									Enum.ThumbnailSize.Size100x100
								)
							end)
							if ok and type(res) == "string" and res ~= "" then
								pcall(function()
									list.Image = res
									list.Visible = true
									cfg.Visible = false
								end)
								return
							end
							task.wait(2)
						end
					end)
				end)
				local copy = helper(
					"TextLabel",
					{
						Name = "SH_PlayerName",
						BackgroundTransparency = 1,
						BorderSizePixel = 0,
						TextColor3 = mode,
						TextSize = 17,
						TextXAlignment = Enum.TextXAlignment.Left,
						TextTruncate = Enum.TextTruncate.AtEnd,
						Text = tostring(LocalPlayer.Name),
						Position = UDim2.new(0, 104, 0, 16),
						Size = UDim2.new(1, -118, 0, 21),
						ZIndex = 3,
					},
					flag
				)
				for node, slot in pairs(cb(true)) do
					pcall(function()
						copy[node] = slot
					end)
				end
				local inst = helper(
					"TextLabel",
					{
						Name = "SH_PlayerMeta",
						BackgroundTransparency = 1,
						BorderSizePixel = 0,
						TextColor3 = kind,
						TextSize = 11,
						TextXAlignment = Enum.TextXAlignment.Left,
						TextTruncate = Enum.TextTruncate.AtEnd,
						Text = "loading profile...",
						Position = UDim2.new(0, 104, 0, 37),
						Size = UDim2.new(1, -118, 0, 14),
						ZIndex = 3,
					},
					flag
				)
				for key, child in pairs(cb(false)) do
					pcall(function()
						inst[key] = child
					end)
				end
				pcall(function()
					local displayName = LocalPlayer.DisplayName or LocalPlayer.Name
					inst.Text = ("%s  -  ID %s"):format(tostring(displayName), tostring(LocalPlayer.UserId))
				end)
				local data = {
					{ key = "ShadowBan", label = "WARNING" },
					{ key = "ShadowCheck", label = "SHADOW BAN" },
					{ key = "Level", label = "LEVEL" },
					{ key = "Gold", label = "GOLD" },
					{ key = "Gems", label = "GEMS" },
					{ key = "Prestige", label = "PRESTIGE" },
					{ key = "Family", label = "FAMILY" },
					{ key = "Shards", label = "SHARDS" },
				}
				local out = helper(
					"Frame",
					{
						Name = "SH_StatGrid",
						BackgroundTransparency = 1,
						BorderSizePixel = 0,
						Position = UDim2.new(0, 104, 0, 56),
						Size = UDim2.new(1, -118, 0, 62),
						ZIndex = 3,
					},
					flag
				)
				local prev = {}
				for row, entry in ipairs(data) do
					local cur, n = (row - 1) % 4, math.floor((row - 1) / 4)
					local tmp = helper(
						"Frame",
						{
							BackgroundTransparency = 1,
							BorderSizePixel = 0,
							Position = UDim2.new(cur * 0.25, 0, n * 0.5, 0),
							Size = UDim2.new(0.25, -8, 0.5, -4),
							ZIndex = 3,
						},
						out
					)
					local val = helper(
						"TextLabel",
						{
							BackgroundTransparency = 1,
							BorderSizePixel = 0,
							TextColor3 = kind,
							TextSize = 8,
							TextXAlignment = Enum.TextXAlignment.Left,
							TextTruncate = Enum.TextTruncate.AtEnd,
							Text = entry.label,
							Size = UDim2.new(1, 0, 0, 10),
							ZIndex = 3,
						},
						tmp
					)
					for k, item in pairs(cb(false)) do
						pcall(function()
							val[k] = item
						end)
					end
					local res = helper(
						"TextLabel",
						{
							BackgroundTransparency = 1,
							BorderSizePixel = 0,
							TextColor3 = mode,
							TextSize = 13,
							TextXAlignment = Enum.TextXAlignment.Left,
							TextTruncate = Enum.TextTruncate.AtEnd,
							Text = "...",
							Position = UDim2.new(0, 0, 0, 11),
							Size = UDim2.new(1, 0, 0, 15),
							ZIndex = 3,
						},
						tmp
					)
					for i, v in pairs(cb(true)) do
						pcall(function()
							res[i] = v
						end)
					end
					table.insert(prev, { key = entry.key, value = res, shown = nil, ink = mode })
				end
				Hub.UpdateProfileCard = function()
					for i, k in ipairs(prev) do
						local cur = nil
						for i, v in ipairs(data10) do
							if v.key == k.key then
								cur = v
								break
							end
						end
						local tmp = (cur and cur.last) or "N/A"
						if tmp ~= k.shown then
							k.shown = tmp
							k.value.Text = tmp
							local val = cur and cur.colors
							k.value.TextColor3 = (val and val[tmp]) or k.ink
						end
					end
				end
			end
		end
		function findByPath(a)
			local val = PlayerGui
			for i in a:gmatch("[^%.]+") do
				val = val and val:FindFirstChild(i)
				if not val then
					return nil
				end
			end
			return val
		end
		local function score()
			local res = findByPath("Interface.Inventory.Main.Holder.Items")
			if not res then
				return nil
			end
			local tmp = 0
			for i, v in ipairs(res:GetChildren()) do
				if v.Name:lower():find("shard", 1, true) then
					local val = 1
					local quantity = v:FindFirstChild("Quantity", true)
					if quantity and (quantity:IsA("TextLabel") or quantity:IsA("TextButton")) then
						val = tonumber((quantity.Text:gsub("[^%d]", ""))) or 1
					end
					tmp += val
				end
			end
			return tmp
		end
		local function walkChildren()
			local res = findByPath("Interface.Inventory.Main.Holder.Items")
			if not res then
				return nil
			end
			for i, v in ipairs(res:GetChildren()) do
				local found, tmp = v.Name:match("^(%d+)%s*%-%s*(.+)$")
				if found and tonumber(found) % 100 == 2 then
					local main = v:FindFirstChild("Main")
					local equipped = main and main:FindFirstChild("Equipped")
					if equipped and equipped:IsA("GuiObject") and equipped.Visible then
						local checkmark = equipped:FindFirstChild("Checkmark")
						local val = true
						if checkmark and checkmark:IsA("ImageLabel") and checkmark.ImageTransparency >= 1 then
							val = false
						end
						if val then
							return tmp
						end
					end
				end
			end
			return "None"
		end
		local function retry(x)
			if type(x) == "boolean" then
				return x
			end
			if type(x) == "number" then
				return x ~= 0
			end
			if type(x) == "string" then
				local key = x:lower()
				return key == "true" or key == "yes" or key == "1"
			end
			return false
		end
		local mode, kind = nil, 0
		local function resolve()
			if os.clock() - kind < 15 then
				return mode
			end
			kind = os.clock()
			mode = false
			local tmp = 0
			for i, v in ipairs(PlayerGui:GetDescendants()) do
				tmp += 1
				if tmp % 600 == 0 then
					task.wait()
				end
				if v:IsA("TextLabel") or v:IsA("TextButton") then
					local key = (v.Text or ""):lower()
					local val = false
					local gui = v:FindFirstAncestorOfClass("ScreenGui")
					if
						gui
						and (
							gui.Name:find("AZ AOTR v2", 1, true)
							or gui.Name:find("AZ_AOTR_v2", 1, true)
							or gui.Name:find("Cascade", 1, true)
						)
					then
						val = true
					end
					if
						not val
						and (
							key:find("exploiter", 1, true)
							or key:find("shadow ban", 1, true)
							or key:find("shadowban", 1, true)
							or key:find("suspended", 1, true)
							or key:find("ถูกแบน", 1, true)
						)
					then
						mode = v:GetFullName():gsub("^Players%.[^%.]+%.PlayerGui%.", "")
						break
					end
				end
			end
			return mode
		end
		local function apply()
			if Hub.Warn.IsBanned() then
				return "SHADOW BAN"
			end
			return Hub.Warn.Count() .. "/" .. Hub.Warn.MAX
		end
		local function getBlacklisted()
			if resolve() then
				return "✅ Banned"
			end
			if retry(LocalPlayer:GetAttribute("Exploiter")) or retry(LocalPlayer:GetAttribute("Blacklisted")) then
				return "✅ Banned"
			end
			return "❌ Not banned"
		end
		Hub.Warn.BanProbe = function()
			if resolve() then
				return true
			end
			return retry(LocalPlayer:GetAttribute("Exploiter")) or retry(LocalPlayer:GetAttribute("Blacklisted"))
		end
		local buf = { Gold = 2, Gems = 3, Pumpkins = 4, Shards = 5, Level = 6, XP = 7, Prestige = 8, Family = 10 }
		local copy, cfg, list = {}, -1, 0
		local function isReadAttr(t)
			local tmp = buf[t]
			if not tmp then
				return nil
			end
			local sHWallet = LocalPlayer:GetAttribute("SH_Wallet")
			if type(sHWallet) ~= "string" then
				return nil
			end
			local num = tonumber(sHWallet:match("^%d+")) or -1
			if num ~= cfg then
				cfg, list = num, os.clock()
				local val = {}
				for i in sHWallet:gmatch("[^|]+") do
					val[#val + 1] = i
				end
				copy = val
			end
			if os.clock() - list > 3 then
				return nil
			end
			local val = copy[tmp]
			if val == nil or val == "nil" then
				return nil
			end
			return tonumber(val) or val
		end
		local function callback(fn)
			return function()
				return isReadAttr(fn)
			end
		end
		data10 = {
			{
				key = "ShadowBan",
				title = "⚠️ Warnings",
				raw = true,
				aliases = {},
				calc = apply,
				colors = {
					["0/5"] = Color3.fromRGB(80, 200, 120),
					["1/5"] = Color3.fromRGB(255, 214, 10),
					["2/5"] = Color3.fromRGB(255, 214, 10),
					["3/5"] = Color3.fromRGB(255, 149, 0),
					["4/5"] = Color3.fromRGB(255, 149, 0),
					["SHADOW BAN"] = Color3.fromRGB(235, 87, 87),
				},
			},
			{
				key = "ShadowCheck",
				title = "🛠️ Shadow Ban",
				raw = true,
				aliases = {},
				calc = getBlacklisted,
				colors = { ["❌ Not banned"] = Color3.fromRGB(80, 200, 120), ["✅ Banned"] = Color3.fromRGB(
					235,
					87,
					87
				) },
			},
			{ key = "Blacklisted", title = "🚫 Blacklisted", flag = true, aliases = { "blacklisted" } },
			{ key = "Exploiter", title = "⚠️ Exploiter Flag", flag = true, aliases = { "exploiter" } },
			{ key = "Level", title = "▶️ Level", aliases = { "level", "lvl", "playerlevel" }, calc = callback("Level") },
			{ key = "XP", title = "📈 XP", aliases = {}, strip = "^XP:%s*", calc = callback("XP"), gui = "Interface.Gear_Up.XP.Percentage" },
			{ key = "Prestige", title = "🔺 Prestige", aliases = { "prestige", "prestigelevel" }, calc = callback(
				"Prestige"
			) },
			{
				key = "Gold",
				title = "💰 Gold",
				aliases = { "gold", "coins", "money" },
				calc = callback("Gold"),
				gui = "Interface.Topbar.Main.Currencies.Gold.Amount",
			},
			{
				key = "Gems",
				title = "💎 Gems",
				aliases = { "gems", "gem" },
				calc = callback("Gems"),
				gui = "Interface.Topbar.Main.Currencies.Gems.Amount",
			},
			{
				key = "Family",
				title = "⚡ Family",
				aliases = { "family", "familyname", "clan" },
				calc = function()
					local res = walkChildren()
					if res ~= nil and tostring(res) ~= "N/A" and tostring(res) ~= "" then
						return res
					end
					return isReadAttr("Family")
				end,
			},
			{ key = "Title", title = "🏷️ Title", aliases = { "title" }, pretty = true },
			{
				key = "Shards",
				title = "✨ Shards",
				aliases = { "shards", "shard" },
				calc = function()
					local res = score()
					if res ~= nil and tostring(res) ~= "N/A" and tostring(res) ~= "" then
						return res
					end
					return isReadAttr("Shards")
				end,
			},
			{
				key = "Pumpkins",
				title = "🎃 Pumpkins",
				aliases = { "pumpkins", "pumpkin" },
				calc = callback("Pumpkins"),
				guis = {
					"Interface.Topbar.Main.Currencies.Pumpkin.Amount",
					"Interface.Topbar.Main.Currencies.Pumpkins.Amount",
					"Interface.HUD.Main.Top.2.Pumpkin.Title",
				},
			},
			{
				key = "Grade",
				title = "🅰️ Grade",
				raw = true,
				aliases = { "grade", "rank", "missiongrade" },
				guis = { "Interface.Rewards.Main.Info.Main.Grade.Title", "Interface.Rewards.Main.Info.Grade.Title" },
			},
			{
				key = "Scrolls",
				title = "📜 Memory Scrolls",
				aliases = { "memoryscrolls", "scrolls", "scroll" },
				guis = {
					"Interface.Topbar.Main.Currencies.Scroll.Amount",
					"Interface.Topbar.Main.Currencies.MemoryScroll.Amount",
					"Interface.Topbar.Main.Currencies.Memory_Scrolls.Amount",
				},
			},
			{
				key = "Perks",
				title = "🧩 Perks",
				aliases = { "perks", "perkcount", "ownedperks" },
				guis = { "Interface.Topbar.Main.Stats.Perks.Title", "Interface.Topbar.Main.Currencies.Perks.Amount" },
			},
		}
		for row, entry in ipairs(data10) do
			local res = map:Row()
			res:Left():TitleStack({ Title = entry.title })
			entry.label = res:Right():Label({ Text = "..." })
			entry.last = nil
		end
		local function run(name)
			return (tostring(name):lower():gsub("[^%w]", ""))
		end
		function formatNumber(opts)
			if type(opts) == "number" then
				if opts ~= math.floor(opts) then
					return string.format("%.2f", opts)
				end
				local text = tostring(math.floor(opts))
				local piece = text:sub(1, 1) == "-"
				if piece then
					text = text:sub(2)
				end
				text = text:reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
				return (piece and "-" or "") .. text
			end
			return tostring(opts)
		end
		local function update(flag)
			if type(flag) == "boolean" then
				return flag
			end
			if type(flag) == "number" then
				return flag ~= 0
			end
			if type(flag) == "string" then
				local key = flag:lower()
				return key == "true" or key == "yes" or key == "1"
			end
			return false
		end
		local node = { LocalPlayer }
		local data = 0
		local function walkDescendants(src)
			if not src and os.clock() - data < 15 then
				return
			end
			data = os.clock()
			local tmp = { LocalPlayer }
			local text = tostring(LocalPlayer.UserId)
			local val = 0
			for i, v in ipairs(ReplicatedStorage:GetDescendants()) do
				val += 1
				if val % 500 == 0 then
					task.wait()
				end
				if v.Name == LocalPlayer.Name or v.Name == text then
					table.insert(tmp, v)
				end
			end
			node = tmp
		end
		local tbl = { PlayerGui = true, PlayerScripts = true }
		local function step()
			local tmp = {}
			local function cb(val)
				local res = type(val)
				return res == "number" or res == "string" or res == "boolean"
			end
			local function isA(inst, key)
				pcall(function()
					for i, v in pairs(inst:GetAttributes()) do
						if cb(v) then
							tmp[#tmp + 1] = { name = i, value = v, path = inst:GetFullName() .. " @" .. i }
						end
					end
					if inst:IsA("ValueBase") then
						local ok, res = pcall(function()
							return inst.Value
						end)
						if ok and cb(res) then
							tmp[#tmp + 1] = { name = inst.Name, value = res, path = inst:GetFullName() }
						end
					end
				end)
				if key >= 6 then
					return
				end
				for i, v in ipairs(inst:GetChildren()) do
					if not tbl[v.Name] then
						isA(v, key + 1)
					end
				end
			end
			for i, v in ipairs(node) do
				if v and v.Parent then
					isA(v, 0)
				end
			end
			return tmp
		end
		local function handler(arg)
			return arg:find("%.Boosts") ~= nil or arg:find("%.Gamepasses") ~= nil
		end
		local function cb(obj, input)
			for i, k in ipairs(input.aliases) do
				for i, v in ipairs(obj) do
					if run(v.name) == k and not handler(v.path) then
						return v.value
					end
				end
			end
			return nil
		end
		function clickByPath(item)
			local res = findByPath(item)
			if res and (res:IsA("TextLabel") or res:IsA("TextButton")) then
				local out = (res.Text or ""):gsub("<[^>]->", "")
				out = out:gsub("^%s+", ""):gsub("%s+$", "")
				if out ~= "" then
					return out
				end
			end
			return nil
		end
		function invokeGuiButton(key)
			local val = key and key.__instance
			if not val then
				return nil
			end
			if val:IsA("TextLabel") then
				return val
			end
			return val:FindFirstChildWhichIsA("TextLabel", true)
		end
		local out = {}
		local function helper()
			walkDescendants(false)
			local prev = step()
			out = prev
			for i, k in ipairs(data10) do
				local tmp, cur
				if k.calc then
					local ok, err = pcall(k.calc)
					if ok then
						tmp = err
					end
				end
				if tmp ~= nil then
					cur = "calc"
				end
				if tmp == nil and k.gui then
					tmp = clickByPath(k.gui)
					if tmp ~= nil then
						cur = k.gui
					end
				end
				if tmp == nil and k.guis then
					for i, v in ipairs(k.guis) do
						tmp = clickByPath(v)
						if tmp ~= nil then
							cur = v
							break
						end
					end
				end
				if tmp == nil then
					tmp = cb(prev, k)
					if tmp ~= nil then
						cur = "attr"
					end
				end
				k.src = cur
				local val
				if tmp == nil then
					val = "N/A"
				elseif k.raw then
					val = tostring(tmp)
				elseif k.flag then
					val = update(tmp) and "⚠️ Yes" or "✅ No"
				elseif k.strip then
					val = (tostring(tmp):gsub(k.strip, ""))
				elseif k.pretty then
					val = (tostring(tmp):gsub("_", " "))
				else
					val = formatNumber(tmp)
				end
				if val ~= k.last then
					k.last = val
					pcall(function()
						k.label.Text = val
					end)
					if k.colors and k.colors[val] then
						pcall(function()
							local res = invokeGuiButton(k.label)
							if res then
								res.TextColor3 = k.colors[val]
							end
						end)
					end
				end
			end
		end
		task.spawn(function()
			while isAlive() do
				pcall(helper)
				pcall(function()
					if Hub.UpdateProfileCard then
						Hub.UpdateProfileCard()
					end
				end)
				for i = 1, 12 do
					if not isAlive() then
						return
					end
					task.wait(0.25)
				end
			end
		end)
		task.spawn(function()
			while isAlive() do
				if InLobby and Settings.AutoSelect and not data9 then
					if isSlot() then
						for i = 1, 16 do
							if not isAlive() then
								return
							end
							task.wait(0.25)
						end
					end
				end
				task.wait(1)
			end
		end)
		task.spawn(function()
			local cur = nil
			while isAlive() do
				if not InLobby then
					cur = nil
					cb2("N/A")
				elseif not Settings.AutoJoin then
					cur = nil
					cb2("Off")
				else
					local now = os.clock()
					local tmp = Hub.Slot.Busy()
					if tmp then
						cur = nil
						cb2(tmp)
					elseif Hub.Coord.Blocker(100) then
						cur = nil
						cb2("Waiting: " .. tostring(Hub.Coord.last))
					else
						local res = clampDelay(Settings.JoinDelay)
						if not cur then
							cur = now
						end
						local val = cur + res - now
						if val <= 0 then
							cb2("Joining now...")
							cur = os.clock()
							cb3()
						else
							cb2(("Next join in %ds"):format(math.ceil(val)))
						end
					end
				end
				task.wait(0.25)
			end
		end)
	end
	local inGameSection = MacUI.Components.Section(Window, { Title = "In-Game", Disclosure = false })
	task.wait()
	local autoFarmTab = inGameSection:Tab({ Title = "Auto Farm", Icon = handler12("boltFill") })
	local FarmModule = {}
	Hub.Farm = FarmModule
	function FarmModule.OnRetryAmount(src8) end
	function FarmModule.Fire(src7, ...)
		local val = FarmModule[src7]
		if type(val) == "function" then
			local ok, err = pcall(val, ...)
			if not ok then
				Hub.dbg("[AZ AOTR v2] Farm." .. tostring(src7) .. ":", err)
			end
		end
	end
	do
		if Settings.AutoLeave and Settings.AutoLeaveWhenRetryComplete then
			Settings.AutoLeave = false
		end
		local map = autoFarmTab:PageSection({ Title = "Auto Farm", Subtitle = "The essentials - turn these on and go" }):Form()
		local text = autoFarmTab
			:PageSection({ Title = "Reload & Refill", Subtitle = "Reload blades and refill supplies automatically" })
			:Form()
		local count = autoFarmTab:PageSection({ Title = "After the Match", Subtitle = "What to do when a mission ends" }):Form()
		local function resolve(key2, key3, key4, key5, key6)
			local res = key2:Row()
			res:Left():TitleStack({ Title = key3, Subtitle = key4 })
			FarmModule.Toggles = FarmModule.Toggles or {}
			FarmModule.Toggles[key5] = Widgets.Link(
				res:Right():Toggle({
					Value = Settings[key5],
					ValueChanged = function(key, val)
						Settings[key5] = val and true or false
						scheduleRefresh()
						FarmModule.Fire(key6, Settings[key5])
					end,
				}),
				Settings,
				key5
			)
		end
		local function apply(a, b, c, d, e)
			local cur = SliderLimits[d]
			local tmp = a:Row()
			local res = tmp:Left():TitleStack({ Title = b(Settings[d]), Subtitle = c })
			Widgets.Link(
				tmp:Right():Slider({
					Minimum = cur[1],
					Maximum = cur[2],
					Value = Settings[d],
					ValueChanged = function(key, val)
						local n = math.clamp(math.floor(val + 0.5), cur[1], cur[2])
						Settings[d] = n
						pcall(function()
							res.Title = b(n)
						end)
						scheduleRefresh()
						FarmModule.Fire(e, n)
					end,
				}),
				Settings,
				d,
				function(key, val)
					pcall(function()
						res.Title = b(val)
					end)
				end
			)
		end
		local function callback(k, t, x)
			local cur = k:Row()
			local tmp = cur:Left():TitleStack({ Title = t(0) })
			local val
			local res = cur:Right():Button({
				Label = "Refresh",
				Callback = function()
					if val then
						val()
					end
				end,
			})
			val = debounce(res, function()
				FarmModule.Fire(x)
			end)
			return function(key)
				pcall(function()
					tmp.Title = t(key)
				end)
			end
		end
		local state = { "Smart", "Blades", "Thunder Spears" }
		local btn, ref, slot = nil, nil, false
		local function isAutoFarmSmart()
			return Settings.AutoFarmSmart or Settings.AutoFarm or Settings.AutoFarmThunder
		end
		local function run()
			if Settings.AutoFarmSmart then
				return 1
			end
			if Settings.AutoFarm then
				return 2
			end
			if Settings.AutoFarmThunder then
				return 3
			end
			return table.find(state, Settings.FarmMode) or 1
		end
		local function update()
			local res = run()
			if isAutoFarmSmart() then
				Settings.FarmMode = state[res]
			end
			slot = true
			if ref then
				pcall(function()
					ref.Value = isAutoFarmSmart() and true or false
				end)
			end
			if btn then
				pcall(function()
					btn.Value = res
					btn.Label = state[res]
				end)
			end
			slot = false
		end
		local function step(fn)
			Hub.FarmWant = (fn > 0) and fn or nil
			Hub.FarmWantInit = true
			Settings.AutoFarmSmart = (fn == 1)
			if fn == 0 then
				Settings.AutoFarm, Settings.AutoFarmThunder = false, false
			elseif fn == 2 then
				Settings.AutoFarm, Settings.AutoFarmThunder = true, false
			elseif fn == 3 then
				Settings.AutoFarm, Settings.AutoFarmThunder = false, true
			end
			if fn > 0 then
				Settings.FarmMode = state[fn]
			end
			scheduleRefresh()
			if fn == 0 then
				FarmModule.Fire("OnAutoFarm", false)
				FarmModule.Fire("OnAutoFarmThunder", false)
			elseif Settings.AutoFarm then
				FarmModule.Fire("OnAutoFarm", true)
			elseif Settings.AutoFarmThunder then
				FarmModule.Fire("OnAutoFarmThunder", true)
			end
			FarmModule.Fire("OnAutoFarmSmart", Settings.AutoFarmSmart)
			update()
		end
		do
			local row = map:Row()
			row:Left():TitleStack({ Title = "Enable [ Auto Farm ]", Subtitle = "Turn Auto Farm on or off." })
			ref = row:Right():Toggle({
				Value = isAutoFarmSmart() and true or false,
				ValueChanged = function(key, item)
					if slot then
						return
					end
					local val = item and true or false
					if val == (isAutoFarmSmart() and true or false) then
						return
					end
					step(val and (table.find(state, Settings.FarmMode) or 1) or 0)
				end,
			})
			do
				local res = map:Row()
				res:Left()
					:TitleStack({ Title = "Enable [ Auto Farm Raid ]", Subtitle = "Turn Auto Farm Raid on or off." })
				Widgets.Link(
					res:Right():Toggle({
						Value = Settings.AutoFarmRaid,
						ValueChanged = function(key, val)
							Settings.AutoFarmRaid = val and true or false
							scheduleRefresh()
							if Settings.AutoFarmRaid and not isAutoFarmSmart() then
								step(table.find(state, Settings.FarmMode) or 1)
							end
						end,
					}),
					Settings,
					"AutoFarmRaid"
				)
			end
			do
				local cur = { "Attack Titan", "Armored Titan", "Female Titan", "Colossal Titan" }
				local tmp = map:Row()
				tmp:Left():TitleStack({
					Title = "Boss Only (Phase 2)",
					Subtitle = "Tick a boss: in phase 2 Auto Farm Raid hits only that boss, not the other titans.",
				})
				local function cb(item)
					local res = type(item) == "table" and item or { item }
					local val = {}
					for i, v in ipairs(uiKey.ValidIndexes(res, #cur)) do
						val[#val + 1] = cur[v]
					end
					Settings.RaidBossOnly = val
					scheduleRefresh()
				end
				local function applySetting()
					local val = {}
					for i, v in ipairs(cur) do
						if table.find(Settings.RaidBossOnly or {}, v) then
							val[#val + 1] = i
						end
					end
					return val
				end
				local ok, err = pcall(function()
					return tmp:Right():PopUpButton({
						Options = cur,
						Maximum = #cur,
						Value = applySetting(),
						Placeholder = "None",
						ValueChanged = function(key, val)
							cb(val)
						end,
					})
				end)
				if not ok or not err then
					err = tmp:Right():PullDownButton({
						Label = (Settings.RaidBossOnly or {})[1] or "None",
						Options = cur,
						Value = table.find(cur, (Settings.RaidBossOnly or {})[1]) or 1,
						ValueChanged = function(key, target)
							if type(target) == "table" then
								target = target[1]
							end
							cb(target)
							key.Label = cur[target] or "None"
						end,
					})
				end
				pcall(stylePullDown, err)
				Widgets.Add(function()
					if ok then
						err.Value = applySetting()
					else
						local res = table.find(cur, (Settings.RaidBossOnly or {})[1]) or 1
						err.Value = res
						err.Label = cur[res]
					end
				end)
			end
			local frame = map:Row()
			frame:Left():TitleStack({ Title = "Select Equip", Subtitle = "Blades, Spears, or Smart (auto-switch)." })
			btn = frame:Right():PullDownButton({
				Label = state[run()],
				Options = state,
				Value = run(),
				ValueChanged = function(key, target)
					if slot then
						return
					end
					if type(target) == "table" then
						target = target[1]
					end
					if type(target) ~= "number" or not state[target] then
						return
					end
					key.Label = state[target]
					if isAutoFarmSmart() then
						if target ~= run() then
							step(target)
						end
					else
						Settings.FarmMode = state[target]
						scheduleRefresh()
					end
				end,
			})
			pcall(stylePullDown, btn)
			local label = map:Row()
			label:Left():TitleStack({ Title = "Status" })
			local kind = label:Right():Label({ Text = "Off" })
			local mode = Color3.fromRGB(255, 214, 10)
			local buf = Color3.fromRGB(48, 209, 88)
			local list = nil
			local copy, cfg = nil, nil
			local function cb(flag)
				if flag == cfg then
					return
				end
				local ok = pcall(function()
					local res = invokeGuiButton(kind)
					if not res then
						error("label not ready")
					end
					if not list then
						list = res.TextColor3
					end
					if flag == "yellow" then
						res.TextColor3 = mode
					elseif flag == "green" then
						res.TextColor3 = buf
					else
						res.TextColor3 = list
					end
				end)
				if ok then
					cfg = flag
				end
			end
			local node, entry = {}, 0
			local out, data = nil, false
			local function isHum(inst)
				local hum = inst and inst.Parent and inst:FindFirstChildOfClass("Humanoid")
				return hum ~= nil and hum.Health > 0
			end
			local function getTitans()
				local titans = workspace:FindFirstChild("Titans")
				local val = 0
				if titans then
					for i, v in ipairs(titans:GetChildren()) do
						if v:IsA("Model") and isHum(v) then
							val += 1
							node[v] = true
						end
					end
				end
				for i in pairs(node) do
					if not isHum(i) then
						node[i] = nil
						entry += 1
					end
				end
				return val
			end
			task.spawn(function()
				while isAlive() do
					task.wait(0.3)
					local cur, prev = "Off", "default"
					pcall(function()
						local tmp = isAutoFarmSmart() or Settings.AutoClearWave
						if tmp and not data then
							entry = 0
							node = {}
						end
						data = tmp
						if not tmp then
							return
						end
						if not FarmModule.CanUseHere() then
							cur = "Not in a match"
							return
						end
						if FarmModule.CharSpawnAt ~= out then
							out = FarmModule.CharSpawnAt
							entry = 0
							node = {}
						end
						if FarmModule.CompleteScreenShown and FarmModule.CompleteScreenShown() then
							cur = ("Completed | Killed %d"):format(entry)
							prev = "green"
							return
						end
						local res = getTitans()
						local val
						if FarmModule.LootBusy then
							val = "Looting crate"
						elseif FarmModule.NpcBusy then
							val = FarmModule.NpcCurrent and ("NPC visit: " .. tostring(FarmModule.NpcCurrent)) or "NPC visit"
						elseif FarmModule.Refilling then
							val = "Refilling"
						elseif FarmModule.FailSafeActive then
							val = "Fail safe"
						elseif FarmModule.BladesBusy and FarmModule.BladesBusy() then
							val = "Reloading"
						elseif Settings.WaitForBoss and FarmModule.BossBlock and FarmModule.BossBlock() then
							val = tostring(FarmModule.BossStatus or "Waiting for boss")
						elseif Settings.AutoClearWave then
							val = tostring(FarmModule.ClearWaveStatus or "Clearing")
						else
							val = tostring((FarmModule.Blades and FarmModule.Blades.Status) or "Farming")
						end
						cur = ("%s | Left %d | Killed %d"):format(val, res, entry)
						prev = "yellow"
					end)
					Hub.FarmStatus = cur
					if cur ~= copy then
						copy = cur
						pcall(function()
							kind.Text = cur
						end)
						cfg = nil
					end
					cb(prev)
				end
			end)
			Widgets.Add(update)
		end
		do
			local function cb(input, arg)
				FarmModule.Toggles = FarmModule.Toggles or {}
				FarmModule.Toggles[input] = setmetatable({}, {
					__index = function(key, obj)
						if obj == "Value" then
							return Settings[input]
						end
					end,
					__newindex = function(key, val, item)
						if val ~= "Value" then
							return
						end
						Settings[input] = item and true or false
						scheduleRefresh()
						update()
						if arg then
							FarmModule.Fire(arg, Settings[input])
						end
					end,
				})
			end
			cb("AutoFarm", "OnAutoFarm")
			cb("AutoFarmThunder", "OnAutoFarmThunder")
			cb("AutoFarmSmart", "OnAutoFarmSmart")
		end
		resolve(
			map,
			"Bypass Farm (No Shadow Ban)",
			"Fires ODM hooks first, so it looks like normal play.",
			"SafeFarm",
			"OnSafeFarm"
		)
		do
			local data = {
				"AntiBan",
				"Stealth",
				"NetGuard",
				"Behavioral",
				"Fingerprint",
				"DamageGuard",
				"RemoteGuard",
				"MovementGuard",
				"DetectorSim",
			}
			local function helper(target)
				target = target and true or false
				for i, v in ipairs(data) do
					local val = Hub[v]
					if val and val.Config then
						val.Config.Enabled = target
					end
				end
				if Hub.AntiBan then
					if target then
						Hub.AntiBan.ForceReset()
						Hub.AntiBan.WarmupUntil = os.clock() + 30
						Hub.AntiBan.QuietScan = true
					else
						Hub.AntiBan.Paused = false
						Hub.AntiBan.Resting = false
						Hub.AntiBan.FocusPaused = false
						Hub.AntiBan.Stopped = false
						Hub.AntiBan.Score = 0
						Hub.AntiBan.PanicLevel = 0
					end
				end
				Settings.MasterAntiCheat = target
				scheduleRefresh()
				if Hub.say then
					Hub.say("[Master Anti-Cheat] " .. (target and "ON" or "OFF"))
				end
				if Widgets and Widgets.Refresh then
					pcall(Widgets.Refresh)
				end
			end
			local out = map:Row()
			out:Left():TitleStack({
				Title = "Master Anti-Cheat",
				Subtitle = "Turns all anti-ban protection on or off. Keep ON when farming.",
			})
			local prev = map:Row()
			prev:Left():TitleStack({ Title = "Anti-Cheat Status", Subtitle = "Which modules are active." })
			local res = prev:Right():Label({ Text = "..." })
			local function cb()
				local tmp, cur = 0, {}
				for i, v in ipairs(data) do
					local val = Hub[v]
					if val and val.Config and val.Config.Enabled then
						tmp = tmp + 1
					else
						cur[#cur + 1] = v
					end
				end
				local val
				if tmp == 0 then
					val = "OFF - no protection"
				elseif #cur == 0 then
					val = "PROTECTED - all layers active"
				elseif tmp >= 7 then
					val = "PROTECTED - but missing: " .. table.concat(cur, ", ")
				elseif tmp >= 4 then
					val = "WEAK - only "
						.. tmp
						.. "/"
						.. #data
						.. " layers active (missing: "
						.. table.concat(cur, ", ")
						.. ")"
				else
					val = "DANGEROUS - only " .. tmp .. "/" .. #data .. " layers active"
				end
				pcall(function()
					res.Text = val
				end)
			end
			if Settings.MasterAntiCheat == nil then
				Settings.MasterAntiCheat = true
			end
			Widgets.Link(
				out:Right():Toggle({
					Value = Settings.MasterAntiCheat,
					ValueChanged = function(key, val)
						helper(val)
						cb()
					end,
				}),
				Settings,
				"MasterAntiCheat",
				function(key, key)
					cb()
				end
			)
			cb()
			task.spawn(function()
				while isAlive() do
					task.wait(2)
					cb()
				end
			end)
		end
		resolve(map, "Slash Effects (Nape)", "Sparks and blood burst around you on each nape slash.", "SlashFx", nil)
		resolve(text, "Auto Reload", "Reloads your blades when they run out.", "AutoReload", "OnAutoReload")
		do
			local list = { "Smart", "Blade", "Thunder Spears" }
			local cfg = { "RefillSmart", "RefillPickBlade", "RefillPickThunder" }
			local copy = { "AutoRefillsBlade", "AutoRefillsThunder" }
			local entry = { "OnAutoRefillsBlade", "OnAutoRefillsThunder" }
			if not Settings.RefillEnabled and (Settings.AutoRefillsBlade or Settings.AutoRefillsThunder) then
				Settings.RefillEnabled = true
				Settings.RefillPickBlade = Settings.AutoRefillsBlade and true or false
				Settings.RefillPickThunder = Settings.AutoRefillsThunder and true or false
			end
			local function handler()
				if Settings.RefillEnabled and Settings.RefillSmart then
					return
				end
				for i, v in ipairs(copy) do
					local val = (Settings.RefillEnabled and Settings[cfg[i + 1]]) and true or false
					if Settings[v] ~= val then
						Settings[v] = val
						FarmModule.Fire(entry[i], val)
					end
				end
				scheduleRefresh()
			end
			handler()
			local function applySetting()
				local val = {}
				for i, v in ipairs(cfg) do
					if Settings[v] then
						val[#val + 1] = i
					end
				end
				return val
			end
			local node = false
			local out, data, inst = nil, nil, nil
			local prev = { "None", "Smart", "Blade", "Thunder Spears", "Both" }
			local function isRefillSmart()
				if Settings.RefillSmart then
					return 2
				end
				if Settings.RefillPickBlade and Settings.RefillPickThunder then
					return 5
				end
				if Settings.RefillPickBlade then
					return 3
				end
				if Settings.RefillPickThunder then
					return 4
				end
				return 1
			end
			local function helper()
				node = true
				if out then
					pcall(function()
						out.Value = Settings.RefillEnabled and true or false
					end)
				end
				if data then
					pcall(function()
						data.Value = applySetting()
					end)
				end
				if inst then
					pcall(function()
						inst.Value = isRefillSmart()
						inst.Label = prev[isRefillSmart()]
					end)
				end
				node = false
			end
			local function cb(item)
				local val = type(item) == "table" and item or { item }
				local res = uiKey.ValidIndexes(val, #list)
				for i, v in ipairs(cfg) do
					Settings[v] = table.find(res, i) ~= nil
				end
				handler()
			end
			local cur = text:Row()
			cur:Left():TitleStack({ Title = "Enable [ Auto Refill ]", Subtitle = "Turn Auto Refill on or off." })
			out = cur:Right():Toggle({
				Value = Settings.RefillEnabled and true or false,
				ValueChanged = function(key, val)
					if node then
						return
					end
					Settings.RefillEnabled = val and true or false
					handler()
				end,
			})
			local tmp = text:Row()
			tmp:Left():TitleStack({ Title = "Select Equip", Subtitle = "Smart refills the weapon you are holding." })
			local ok, res = pcall(function()
				return tmp:Right():PopUpButton({
					Options = list,
					Maximum = #list,
					Value = applySetting(),
					ValueChanged = function(key, val)
						if node then
							return
						end
						cb(val)
					end,
				})
			end)
			if ok and res then
				data = res
				pcall(stylePullDown, res)
			else
				local val = { {}, { 1 }, { 2 }, { 3 }, { 2, 3 } }
				inst = tmp:Right():PullDownButton({
					Label = prev[isRefillSmart()],
					Options = prev,
					Value = isRefillSmart(),
					ValueChanged = function(key, target)
						if node then
							return
						end
						if type(target) == "table" then
							target = target[1]
						end
						if type(target) ~= "number" or not val[target] then
							return
						end
						key.Label = prev[target]
						cb(val[target])
					end,
				})
				pcall(stylePullDown, inst)
			end
			resolve(text, "Long Range Refill", "Refills from anywhere. Uses the station if refused.", "RefillFar", nil)
			apply(
				text,
				function(key)
					return "Refill Distance ( " .. key .. " studs )"
				end,
				"How far to stay from the refill tank so you do not get stuck on it. 0 = go right onto it.",
				"RefillStandoff",
				nil
			)
			Widgets.Add(function()
				handler()
				helper()
			end)
		end
		do
			local prev = text:Row()
			prev:Left():TitleStack({ Title = "Status" })
			local cur = prev:Right():Label({ Text = "Off" })
			local tmp = nil
			task.spawn(function()
				while isAlive() do
					task.wait(0.5)
					local val
					pcall(function()
						if not (Settings.AutoReload or Settings.AutoRefillsBlade or Settings.AutoRefillsThunder) then
							val = "Off"
						elseif not FarmModule.CanUseHere() then
							val = "Not in a match"
						elseif FarmModule.Refilling then
							val = tostring((FarmModule.RefillStatus and FarmModule.RefillStatus()) or "Refilling")
						elseif Settings.AutoReload and FarmModule.BladesBusy and FarmModule.BladesBusy() then
							val = "Reloading"
						else
							local res = FarmModule.RefillStatus and FarmModule.RefillStatus()
							val = (res and res ~= "Idle") and tostring(res) or "Ready"
						end
					end)
					val = val or "Ready"
					if val ~= tmp then
						tmp = val
						pcall(function()
							cur.Text = val
						end)
					end
				end
			end)
		end
		resolve(map, "Damage Multiplier ( x10 )", "Deal 10x damage to Titans.", "DamageMultiplier", "OnDamageMultiplier")
		apply(map, function(name)
			return "Set Start Farm ( " .. name .. "s )"
		end, "Delay after spawn before farming. 0 = instant.", "StartDelay", "OnStartDelay")
		apply(map, function(opts)
			return "Fly Height ( " .. opts .. " studs )"
		end, "Flying height above the titan (150-500). Higher = safer.", "FlyHeight", "OnFlyHeight")
		apply(map, function(src)
			return "Network Rate Limit ( " .. src .. " req/s )"
		end, "Max requests per second (20-100). Lower = safer, slower.", "NetRate", nil)
		resolve(count, "Auto Retry", "Automatically Retry when completed.", "AutoRetry", "OnAutoRetry")
		resolve(count, "Auto Leave", "Leave to the lobby right when the match ends.", "AutoLeave", "OnAutoLeave")
		resolve(
			count,
			"Auto Leave After X Matches",
			"Retry up to the set amount, then leave. Needs Auto Retry.",
			"AutoLeaveWhenRetryComplete",
			"OnAutoLeaveWhenRetryComplete"
		)
		resolve(
			count,
			"Leave If Retry Bugs",
			"If retry is stuck, go to lobby and restart the mission.",
			"AutoLeaveOnRetryBug",
			"OnAutoLeaveOnRetryBug"
		)
		apply(count, function(arg)
			return "Retry Amount ( " .. arg .. " )"
		end, "Matches to retry before leaving.", "RetryAmount", "OnRetryAmount")
		FarmModule.SetRetry = callback(count, function(input)
			return "Current Retry ( " .. tostring(input) .. " )"
		end, "RefreshRetry")
		do
			local tmp = count:Row()
			tmp:Left():TitleStack({ Title = "Status" })
			local res = tmp:Right():Label({ Text = "Off" })
			local val = nil
			function FarmModule.SetRetryStatus(flag)
				if flag == val then
					return
				end
				val = flag
				pcall(function()
					res.Text = tostring(flag)
				end)
			end
		end
		local cur = autoFarmTab:PageSection({ Title = "Safety", Subtitle = "Slows mission end and breaks long win streaks." })
			:Form()
		apply(cur, function(obj)
			return "Safe Time ( " .. obj .. "s )"
		end, "A mission can't finish sooner than this. 0 = off.", "SafeTime", "OnSafeTime")
		resolve(
			cur,
			"Hold Last Titan",
			"ON: keeps the last titan alive until Safe Time ends.",
			"HoldLastTitan",
			"OnHoldLastTitan"
		)
		apply(cur, function(item)
			return "Fail Safe At [ " .. item .. " ]"
		end, "Lose on purpose after X wins in a row. 0 = off.", "FailSafeAt", "OnFailSafeAt")
		FarmModule.SetStreak = callback(cur, function(key)
			return "Current Streak ( " .. tostring(key) .. " )"
		end, "RefreshStreak")
		function FarmModule.RefreshStreak()
			if FarmModule.SetStreak then
				FarmModule.SetStreak(Settings.Streak)
			end
		end
		task.defer(FarmModule.RefreshStreak)
		resolve(
			cur,
			"Auto Fail Safe",
			"Loses the next match on purpose, then resets the streak.",
			"AutoFailSafe",
			"OnAutoFailSafe"
		)
		do
			local tmp = cur:Row()
			tmp:Left():TitleStack({ Title = "Fail Safe Status" })
			local res = tmp:Right():Label({ Text = "Off" })
			local val = nil
			function FarmModule.SetFailSafeStatus(flag)
				if flag == val then
					return
				end
				val = flag
				pcall(function()
					res.Text = tostring(flag)
				end)
			end
		end
	end
	FarmModule.Debug = false
	function FarmModule.CanUseHere()
		return not InLobby and game.PlaceId ~= 14916516914
	end
	do
		local UserInputService = game:GetService("UserInputService")
		local ContextActionService = game:GetService("ContextActionService")
		local row = 8
		local row, row = 1, 0.05
		FarmModule.ClickSeq, FarmModule.ClickAt = 0, 0
		function FarmModule.NoteClick()
			FarmModule.ClickSeq = FarmModule.ClickSeq + 1
			FarmModule.ClickAt = os.clock()
		end
		-- auto-slash cadence: every automatic slash (all emitters) shares this one clock
		FarmModule.AutoClickGap = 0.5
		FarmModule.LastAutoSlashAt = -999
		FarmModule.QuietUntil = 0
		function FarmModule.HoldClicks(sec)
			FarmModule.QuietUntil = math.max(FarmModule.QuietUntil, os.clock() + (sec or 0))
		end
		function FarmModule.ReleaseClicks()
			FarmModule.QuietUntil = 0
		end
		function FarmModule.AutoClickReady()
			local now = os.clock()
			if now < FarmModule.QuietUntil then
				return false
			end
			if now - FarmModule.LastAutoSlashAt < FarmModule.AutoClickGap then
				return false
			end
			FarmModule.LastAutoSlashAt = now
			return true
		end
		-- stop auto slashes, then wait (max maxWait) for the hit queue and the held click to drain
		function FarmModule.WaitQuiet(maxWait)
			maxWait = maxWait or 0.6
			FarmModule.HoldClicks(maxWait + 0.3)
			local t0 = os.clock()
			while os.clock() - t0 < maxWait do
				local pending = FarmModule.HitQueueLen and FarmModule.HitQueueLen() or 0
				local blades = FarmModule.Blades
				if pending <= 0 and not (blades and blades.RealClickBusy) then
					break
				end
				task.wait(0.05)
			end
		end
		function FarmModule.QuietForRemote(after)
			FarmModule.WaitQuiet(0.3)
			FarmModule.HoldClicks(after or 2.7)
		end
		-- ===== Hover refill: fly (not teleport) high above the station with the ODM hooks held, fire the remote every RefillFireGap, glide down slowly while it keeps failing =====
		-- UNCALIBRATED tuning values (not read from the game): change them if titans / raid boss skills still reach you, or if the server refuses
		FarmModule.RefillStartHeight = 500 -- studs above the station to start from (raised to your Fly Height if that is higher)
		FarmModule.RefillDescendSpeed = 40 -- studs per second glide down while the remote keeps failing
		FarmModule.RefillFloorHold = 2 -- seconds spent at the lowest point (inside the prompt distance) before giving up
		FarmModule.RefillFireGap = 0.1 -- seconds between remote fires
		FarmModule.RefillFlySpeed = nil -- studs per second to and from the station; nil = your Fly Speed setting
		FarmModule.RefillFlyAccel = 1500 -- studs per second squared (smooth start and stop)
		FarmModule.RefillUseHooks = true -- hold the ODM hooks (same Q+E press the Bypass Farm uses) while flying and hovering
		FarmModule.RefillRehookEvery = 2.5 -- seconds; release and press the hooks again, like a player re-hooking
		FarmModule.RefillHooks = false -- true while the refill owns the hooks (stops the farm watchdogs from releasing them)
		function FarmModule.HoverRefill(opts)
			local RunService = game:GetService("RunService")
			local log = opts.log or function() end
			local char = LocalPlayer.Character
			local hrp = char and char:FindFirstChild("HumanoidRootPart")
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			if not (hrp and hum and hum.Health > 0 and opts.stationPos and opts.remote and opts.isDone) then
				return false
			end
			local station = opts.stationPos
			-- lowest point = inside the prompt's own activation distance (read from the prompt; 10 if unreadable)
			local floorH = math.max(4, (tonumber(opts.maxAct) or 10) * 0.7)
			local startH = math.max(floorH, tonumber(FarmModule.RefillStartHeight) or 500, tonumber(Settings.FlyHeight) or 0)
			local descend = math.max(5, tonumber(FarmModule.RefillDescendSpeed) or 40)
			local gap = math.max(0.05, tonumber(FarmModule.RefillFireGap) or 0.1)
			local floorHold = math.max(0, tonumber(FarmModule.RefillFloorHold) or 2)
			local speed = math.max(100, tonumber(FarmModule.RefillFlySpeed) or tonumber(Settings.FlySpeed) or 600)
			local accel = math.max(200, tonumber(FarmModule.RefillFlyAccel) or 1500)
			-- ---- flight controller: constant-acceleration flight, velocity always matches the real displacement, small hover drift ----
			local goal, vNow, conn = nil, 0, nil
			local flightStart = os.clock()
			local function stopFlight()
				if conn then
					conn:Disconnect()
					conn = nil
				end
			end
			local function startFlight()
				stopFlight()
				vNow = 0
				conn = RunService.Heartbeat:Connect(function(dt)
					local c = LocalPlayer.Character
					local r = c and c:FindFirstChild("HumanoidRootPart")
					if not r or not goal then
						return
					end
					dt = math.clamp(dt, 0.001, 0.1)
					local t = os.clock() - flightStart
					local target = goal + Vector3.new(math.sin(t * 1.1) * 1.2, math.sin(t * 1.7) * 0.6, math.cos(t * 0.9) * 1.2)
					local cur = r.Position
					local d = target - cur
					local dist = d.Magnitude
					if dist < 0.02 then
						vNow = 0
						return
					end
					local want = math.min(speed, math.sqrt(2 * accel * dist))
					vNow = vNow + math.clamp(want - vNow, -accel * dt, accel * dt)
					local stepLen = math.min(vNow * dt, dist)
					vNow = math.min(vNow, dist / dt)
					local dir = d / dist
					pcall(function()
						r.CFrame = CFrame.new(cur + dir * stepLen) * (r.CFrame - r.CFrame.Position)
						r.AssemblyLinearVelocity = dir * (stepLen / dt)
					end)
				end)
			end
			local function legTime(a, b)
				return (a - b).Magnitude / speed + 2.5
			end
			local function flyTo(p, timeout)
				goal = p
				local t0 = os.clock()
				while os.clock() - t0 < timeout and isAlive() do
					local c = LocalPlayer.Character
					local r = c and c:FindFirstChild("HumanoidRootPart")
					if not r or hum.Health <= 0 then
						return false
					end
					if (r.Position - p).Magnitude <= 3 then
						return true
					end
					task.wait(0.03)
				end
				return false
			end
			-- ---- ODM hooks: the script's own HookPress / HookRelease (Q + E, camera aimed at the point) ----
			local hooksOn, lastHook = false, 0
			local function hookDown(aimAt)
				if not FarmModule.RefillUseHooks or not FarmModule.HookPress then
					return
				end
				FarmModule.RefillHooks = true
				pcall(FarmModule.HookPress, aimAt)
				hooksOn = true
				lastHook = os.clock()
			end
			local function hookUp()
				if FarmModule.HookRelease then
					pcall(FarmModule.HookRelease)
				end
				hooksOn = false
			end
			local function hookCycle(aimAt)
				if not hooksOn or os.clock() - lastHook < (FarmModule.RefillRehookEvery or 2.5) then
					return
				end
				hookUp()
				task.wait(0.12)
				hookDown(aimAt)
			end
			-- ---- the refill itself ----
			local fires, loggedErr = 0, false
			local function heightNow()
				local r = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
				return r and (r.Position.Y - station.Y) or 0
			end
			local function body()
				startFlight()
				hookDown(station)
				local top = station + Vector3.new(0, startH, 0)
				-- rise first so the approach stays above everything, then glide over the station
				local cur = hrp.Position
				local rise = Vector3.new(cur.X, math.max(cur.Y, top.Y), cur.Z)
				if rise.Y - cur.Y > 3 then
					flyTo(rise, legTime(cur, rise))
				end
				local here = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
				if not here then
					return false
				end
				if not flyTo(top, legTime(here.Position, top)) then
					log(("hover refill: did not reach %.0f studs above the station in time, firing from where I am"):format(startH))
				end
				-- fire every gap; while it keeps failing, glide down at descend studs/s until the lowest point, hold there, then give up
				local descStart, floorAt = os.clock(), nil
				while isAlive() do
					if hum.Health <= 0 or not hrp.Parent then
						return false
					end
					local h = math.max(floorH, startH - descend * (os.clock() - descStart))
					goal = station + Vector3.new(0, h, 0)
					if h <= floorH then
						floorAt = floorAt or os.clock()
						if os.clock() - floorAt > floorHold then
							log(("hover refill: nothing even at %.0f studs above the station after %d fires, giving up"):format(h, fires))
							return false
						end
					end
					hookCycle(station)
					fires = fires + 1
					local ok, e = pcall(function()
						opts.remote:FireServer(table.unpack(opts.args))
					end)
					if not ok and not loggedErr then
						loggedErr = true
						log("hover refill: fire error: " .. tostring(e))
					end
					task.wait(gap)
					if opts.isDone() then
						log(("hover refill ok | height=%.0f fires=%d"):format(heightNow(), fires))
						return true
					end
				end
				return false
			end
			local ok, res = pcall(body)
			-- no flight home: stop here and let the farm fly back to its target at its own speed
			stopFlight()
			pcall(function()
				local r3 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
				if r3 then
					r3.AssemblyLinearVelocity = Vector3.zero
				end
			end)
			hookUp()
			FarmModule.RefillHooks = false
			local blades = FarmModule.Blades
			if blades then
				blades.HookState = nil
				blades.HookTarget = nil
			end
			if not ok then
				log("hover refill error: " .. tostring(res))
				return false
			end
			return res == true
		end
		local cfg
		cfg = UserInputService.InputBegan:Connect(function(key2, key3)
			if not isAlive() then
				cfg:Disconnect()
				return
			end
			local oBUserInputType = key2.UserInputType
			if oBUserInputType == Enum.UserInputType.MouseButton1 then
				if not key3 then
					FarmModule.NoteClick()
				end
			elseif oBUserInputType == Enum.UserInputType.Touch and key3 then
				FarmModule.NoteClick()
			end
		end)
		local kind, frame = false, 0
		local buf, flag, mode = nil, 0, 0
		local list = nil
		local entry, copy, cfg = nil, 0, false
		local function wrap()
			local currentCamera = workspace.CurrentCamera
			local obj = currentCamera and currentCamera.ViewportSize or Vector2.new(800, 600)
			return obj.X / 2, obj.Y / 2
		end
		local function loop(e)
			local val = e
			while val and val ~= PlayerGui do
				if val:IsA("GuiObject") and not val.Visible then
					return false
				end
				if val:IsA("ScreenGui") and not val.Enabled then
					return false
				end
				val = val.Parent
			end
			return e:IsA("GuiObject") and e.AbsoluteSize.X > 0 and e.AbsoluteSize.Y > 0
		end
		local function firstAncestorWhichIsA(d)
			local oUAbsolutePosition = d.AbsolutePosition + d.AbsoluteSize / 2
			local gui = d:FindFirstAncestorWhichIsA("ScreenGui")
			if not (gui and gui.IgnoreGuiInset) then
				oUAbsolutePosition = oUAbsolutePosition + GuiService2:GetGuiInset()
			end
			return oUAbsolutePosition.X, oUAbsolutePosition.Y
		end
		local function retry(c)
			return tostring(c):lower():gsub("%s", "") == "m1"
		end
		local function resolve(b)
			local tmp, parent = b, b.Parent
			for i = 1, 4 do
				if not parent or parent == PlayerGui or not parent:IsA("GuiObject") then
					break
				end
				local pcAbsoluteSize, val = parent.AbsoluteSize.X, parent.AbsoluteSize.Y
				if pcAbsoluteSize >= 24 and pcAbsoluteSize <= 220 and math.abs(pcAbsoluteSize - val) <= pcAbsoluteSize * 0.25 then
					tmp = parent
				else
					break
				end
				parent = parent.Parent
			end
			return tmp
		end
		local function handler(a)
			if a == "m1" or a:match("^m1[^%d]") or a:match("[^%a]m1$") or a:match("[^%a]m1[^%d]") then
				return 10
			end
			if a:find("attack", 1, true) then
				return 6
			end
			if a:find("slash", 1, true) or a:find("swing", 1, true) then
				return 5
			end
			if a:find("click", 1, true) then
				return 3
			end
			return 0
		end
		local function isA(size)
			local path = size:GetFullName():lower()
			if path:find("title_screen", 1, true) or path:find("smooth", 1, true) or path:find("cascade", 1, true) then
				return 0
			end
			local pjAbsoluteSize = size.AbsoluteSize.X
			if pjAbsoluteSize < 24 or pjAbsoluteSize > 260 then
				return 0
			end
			local res = handler(size.Name:lower())
			if size:IsA("TextButton") then
				res = math.max(res, handler(tostring(size.Text):lower()))
			end
			local parent = size.Parent
			for i = 1, 2 do
				if not parent or parent == PlayerGui then
					break
				end
				res = math.max(res, handler(parent.Name:lower()) * 0.6)
				parent = parent.Parent
			end
			return res
		end
		local function apply()
			if entry and entry.Parent and loop(entry) then
				return entry
			end
			entry = nil
			if os.clock() < copy then
				return nil
			end
			copy = os.clock() + 1
			local val, tmp = nil, 0
			pcall(function()
				for i in pairs(ContextActionService:GetAllBoundActionInfo()) do
					if handler(tostring(i):lower()) > 0 then
						local button = ContextActionService:GetButton(i)
						if button and loop(button) then
							val, tmp = button, 20
							break
						end
					end
				end
			end)
			if not val then
				for i, v in ipairs(PlayerGui:GetDescendants()) do
					if (v:IsA("TextLabel") or v:IsA("TextButton")) and retry(v.Text) and loop(v) then
						local path = v:GetFullName():lower()
						if
							not path:find("title_screen", 1, true)
							and not path:find("smooth", 1, true)
							and not path:find("cascade", 1, true)
						then
							val, tmp = resolve(v), 30
							break
						end
					end
				end
			end
			if not val then
				for i, v in ipairs(PlayerGui:GetDescendants()) do
					if v:IsA("GuiButton") and loop(v) then
						local res = isA(v)
						if res > tmp then
							val, tmp = v, res
						end
					end
				end
			end
			entry = val
			return val
		end
		local function walkDescendants()
			Hub.out("[AZ AOTR v2] Auto Click (Hold): M1 button not found. Visible buttons (send this list to the dev):")
			local tmp = 0
			for v, k in ipairs(PlayerGui:GetDescendants()) do
				local label = (k:IsA("TextLabel") or k:IsA("TextButton"))
					and #tostring(k.Text) > 0
					and #tostring(k.Text) <= 6
				if
					(k:IsA("GuiButton") or label)
					and loop(k)
					and k.AbsoluteSize.X >= 24
					and k.AbsoluteSize.X <= 300
				then
					local path = k:GetFullName():lower()
					if
						not path:find("smooth", 1, true)
						and not path:find("cascade", 1, true)
						and not path:find("title_screen", 1, true)
					then
						tmp += 1
						if tmp <= 40 then
							Hub.out(
								string.format(
									"  %s | %s | pos=(%d,%d) size=(%d,%d)",
									k:GetFullName(),
									k.ClassName,
									math.floor(k.AbsolutePosition.X),
									math.floor(k.AbsolutePosition.Y),
									math.floor(k.AbsoluteSize.X),
									math.floor(k.AbsoluteSize.Y)
								)
							)
						end
					end
				end
			end
			pcall(function()
				local val = {}
				for i in pairs(ContextActionService:GetAllBoundActionInfo()) do
					val[#val + 1] = tostring(i)
				end
				Hub.out("  bound actions: " .. table.concat(val, ", "))
			end)
		end
		local function callback()
			if not UserInputService.TouchEnabled then
				return false
			end
			if not UserInputService.MouseEnabled then
				return true
			end
			return apply() ~= nil
		end
		FarmModule.TouchMode = callback
		local inst, node = false, 0
		local out, data = nil, 0
		local function run(k, t, x)
			return {
				UserInputType = Enum.UserInputType.Touch,
				UserInputState = k,
				KeyCode = Enum.KeyCode.Unknown,
				Position = Vector3.new(t or 0, x or 0, 0),
				Delta = Vector3.new(0, 0, 0),
			}
		end
		local function score(name, fn, ...)
			if typeof(getconnections) ~= "function" then
				return 0
			end
			local packed = table.pack(...)
			local ok2, res = pcall(function()
				return name[fn]
			end)
			if not ok2 or not res then
				return 0
			end
			local ok, err = pcall(getconnections, res)
			if not ok or type(err) ~= "table" then
				return 0
			end
			local val = 0
			for i, v in ipairs(err) do
				pcall(function()
					if v.Fire then
						v:Fire(table.unpack(packed, 1, packed.n))
					elseif v.Function then
						v.Function(table.unpack(packed, 1, packed.n))
					end
				end)
				val += 1
			end
			return val
		end
		local function update(arg, src, opts)
			out = arg
			local res = score(arg, "MouseButton1Down", src, opts)
			res += score(arg, "InputBegan", run(Enum.UserInputState.Begin, src, opts))
			data = res
		end
		local function step()
			local tmp = out
			if not tmp then
				return
			end
			out = nil
			local res, val = firstAncestorWhichIsA(tmp)
			score(tmp, "MouseButton1Up", res, val)
			score(tmp, "InputEnded", run(Enum.UserInputState.End, res, val))
			score(tmp, "MouseButton1Click")
			score(tmp, "Activated", run(Enum.UserInputState.End, res, val), 1)
		end
		local function handler(input)
			local res, val = firstAncestorWhichIsA(input)
			score(input, "MouseButton1Click")
			score(input, "Activated", run(Enum.UserInputState.End, res, val), 1)
		end
		local function fullName(obj)
			local cur = {}
			for i, v in ipairs({
				"MouseButton1Down",
				"MouseButton1Up",
				"MouseButton1Click",
				"Activated",
				"InputBegan",
				"InputEnded",
				"TouchTap",
			}) do
				local ok, res = pcall(function()
					return obj[v]
				end)
				local val, tmp = false, nil
				if ok and res and typeof(getconnections) == "function" then
					val, tmp = pcall(getconnections, res)
				end
				cur[#cur + 1] = v .. "=" .. ((val and type(tmp) == "table") and #tmp or "?")
			end
			Hub.out(
				"[AZ AOTR v2] Auto Click (Hold): touch did not reach M1 button, using signal fallback. "
					.. obj:GetFullName()
			)
			Hub.out("  connections: " .. table.concat(cur, " "))
		end
		local function watch(item)
			local val = false
			local ok, res = pcall(function()
				return item.InputBegan:Connect(function(key)
					if key.UserInputType == Enum.UserInputType.Touch then
						val = true
					end
				end)
			end)
			if not ok then
				return
			end
			task.delay(0.3, function()
				pcall(function()
					res:Disconnect()
				end)
				if val then
					node = 0
				else
					node += 1
					if node >= 2 and not inst then
						inst = true
						fullName(item)
					end
				end
			end)
		end
		local function helper()
			if callback() then
				local prev = apply()
				local tmp, cur
				if prev then
					tmp, cur = firstAncestorWhichIsA(prev)
				else
					tmp, cur = wrap()
				end
				buf = math.random(100000, 999999)
				flag, mode = tmp, cur
				local ok = pcall(function()
					VirtualInputManager2:SendTouchEvent(buf, 0, tmp, cur)
				end)
				if prev then
					if inst then
						update(prev, tmp, cur)
					elseif ok then
						watch(prev)
					end
				end
				if not ok and prev then
					buf = nil
					list = prev
					pcall(firesignal, prev.MouseButton1Down)
					pcall(firesignal, prev.MouseButton1Click)
				end
			else
				local res, val = wrap()
				pcall(function()
					VirtualInputManager2:SendMouseButtonEvent(res, val, 0, true, game, 0)
				end)
			end
		end
		local function cb()
			if not kind then
				return
			end
			kind = false
			if buf then
				pcall(function()
					VirtualInputManager2:SendTouchEvent(buf, 2, flag, mode)
				end)
				buf = nil
			elseif list then
				pcall(firesignal, list.MouseButton1Up)
				list = nil
			else
				local res, val = wrap()
				pcall(function()
					VirtualInputManager2:SendMouseButtonEvent(res, val, 0, false, game, 0)
				end)
			end
			step()
		end
		function FarmModule.OnAutoClickHold(key)
			if not key then
				cb()
			end
		end
		function FarmModule.ClickDown()
			if not FarmModule.CanUseHere() then
				return
			end
			frame = os.clock()
			helper()
			kind = true
		end
		function FarmModule.ClickUp()
			cb()
			frame = os.clock()
		end
	end
	do
		local RunService = game:GetService("RunService")
		local out2 = { [0] = 0.4, [1] = 0.8, [2] = 0.3, [3] = 0.2, [4] = 0.12, [5] = 0.08 }
		local prev12 = { "Eyes", "LeftArm", "RightArm", "LeftLeg", "RightLeg" }
		local prev11 = 12
		local prev10 = true
		local prev9 = true
		local prev8 = 14
		local prev7 = 1.6
		local prev6 = 5
		local prev5 = 10
		local prev4 = 10
		local prev3 = 10
		local prev2 = 10
		local cur12 = prev5 - 1
		local cur11 = true
		local cur10 = {}
		local cur9 = 0
		local cur8 = prev4
		local tbl2 = { full = prev4, other = prev2 }
		local function draw()
			return Settings.DamageMultiplier and tbl2.full or 1
		end
		local function isDamageMultiplier()
			return Settings.DamageMultiplier and math.min(tbl2.other, tbl2.full) or 1
		end
		local BladeState = { Target = nil, Hits = 0, Status = "Idle" }
		FarmModule.Blades = BladeState
		BladeState.Rotate = false
		BladeState.HitStamp = setmetatable({}, { __mode = "k" })
		function BladeState.StampTitans(key9)
			local titans = workspace:FindFirstChild("Titans")
			local now = os.clock()
			for i, v in ipairs(key9) do
				local val = v
				while val and val.Parent ~= titans do
					val = val.Parent
				end
				if val then
					BladeState.HitStamp[val] = now
				end
			end
		end
		local cur7 = nil
		local function getPOST()
			if not cur7 or not cur7.Parent then
				local ok, res = pcall(function()
					return game:GetService("ReplicatedStorage").Assets.Remotes:WaitForChild("POST", 5)
				end)
				cur7 = ok and res or nil
			end
			return cur7
		end
		local cur6 = false
		local cur5 = {}
		local cur3, cur4 = nil, 0
		local function parse()
			local now = os.clock()
			if cur3 and now - cur4 < 2 then
				local val = {}
				for i, v in ipairs(cur3) do
					if v.Parent and v.Visible and v.AbsoluteSize.X > 0 then
						val[#val + 1] = v
					end
				end
				if #val > 0 then
					return val
				end
			end
			local cur = {}
			local function isA(inst)
				if not (inst:IsA("GuiButton") and inst.Visible) then
					return false
				end
				local rGAbsoluteSize = inst.AbsoluteSize
				if rGAbsoluteSize.X < 25 or rGAbsoluteSize.Y < 25 or rGAbsoluteSize.X > 220 or rGAbsoluteSize.Y > 220 then
					return false
				end
				local key = inst.Name:lower()
				if key:find("jump", 1, true) then
					return false
				end
				local val = ""
				if inst:IsA("TextButton") then
					val = (inst.Text or ""):lower()
				end
				for i, v in ipairs({ "grapple", "hook", "odm", "left grapple", "right grapple", "grapplel", "grappler" }) do
					if key:find(v, 1, true) or val:find(v, 1, true) then
						return true
					end
				end
				return false
			end
			local touchGui = PlayerGui:FindFirstChild("TouchGui")
			local touchControlFrame = touchGui and touchGui:FindFirstChild("TouchControlFrame")
			if touchControlFrame then
				for i, v in ipairs(touchControlFrame:GetDescendants()) do
					if isA(v) then
						cur[#cur + 1] = v
					end
				end
			end
			if #cur == 0 then
				for i, v in ipairs(PlayerGui:GetDescendants()) do
					if isA(v) then
						cur[#cur + 1] = v
					end
				end
			end
			local val, tmp = {}, {}
			for i, v in ipairs(cur) do
				local path = v:GetFullName()
				if not tmp[path] then
					tmp[path] = true
					val[#val + 1] = v
				end
			end
			cur3 = val
			cur4 = now
			if #val > 0 then
				Hub.dbg("[AZ AOTR v2] SafeFarm mobile: found " .. #val .. " grapple button(s)")
			end
			return val
		end
		function FarmModule.HookPress(key8)
			local currentCamera = workspace.CurrentCamera
			if currentCamera and key8 then
				pcall(function()
					currentCamera.CFrame = CFrame.lookAt(currentCamera.CFrame.Position, key8)
				end)
				task.wait(0.05)
			end
			local VirtualInputManager = game:GetService("VirtualInputManager")
			local UserInputService = game:GetService("UserInputService")
			if not cur6 then
				cur6 = true
				pcall(function()
					VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Q, false, game)
				end)
				task.wait(0.02)
				pcall(function()
					VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.E, false, game)
				end)
				if UserInputService.TouchEnabled then
					for i, v in ipairs(parse()) do
						local scAbsolutePosition = v.AbsolutePosition + v.AbsoluteSize / 2
						local pick = math.random(100000, 999999)
						pcall(function()
							VirtualInputManager:SendTouchEvent(pick, 0, scAbsolutePosition.X, scAbsolutePosition.Y)
						end)
						cur5[pick] = { x = scAbsolutePosition.X, y = scAbsolutePosition.Y }
					end
				end
			end
			Hub.dbg("[AZ AOTR v2] SafeFarm: hooks HELD")
			return true
		end
		function FarmModule.HookRelease()
			local VirtualInputManager = game:GetService("VirtualInputManager")
			if cur6 then
				cur6 = false
				pcall(function()
					VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Q, false, game)
				end)
				pcall(function()
					VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.E, false, game)
				end)
				for i, v in pairs(cur5) do
					pcall(function()
						VirtualInputManager:SendTouchEvent(i, 2, v.x, v.y)
					end)
				end
				cur5 = {}
			end
			Hub.dbg("[AZ AOTR v2] SafeFarm: hooks RELEASED")
		end
		task.spawn(function()
			while isAlive() do
				task.wait(0.3)
				if cur6 and ((FarmModule.Refilling and not FarmModule.RefillHooks) or FarmModule.NpcBusy or FarmModule.LootBusy) then
					if FarmModule.HookRelease then
						pcall(FarmModule.HookRelease)
					end
				end
			end
		end)
		local function getHrp()
			local char = LocalPlayer.Character
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			local hrp = char and char:FindFirstChild("HumanoidRootPart")
			if char and hum and hrp and hum.Health > 0 then
				return hrp, char
			end
			return nil
		end
		local function isHit(parent4)
			local hitboxes = parent4:FindFirstChild("Hitboxes")
			return hitboxes and hitboxes:FindFirstChild("Hit")
		end
		local function getNape(key7)
			local res = isHit(key7)
			local nape = res and res:FindFirstChild("Nape")
			if nape and nape:IsA("BasePart") then
				return nape
			end
			return nil
		end
		local function isHum(inst2)
			local hum = inst2 and inst2.Parent and inst2:FindFirstChildOfClass("Humanoid")
			return hum ~= nil and hum.Health > 0
		end
		local cur2 = { "^colossal", "^armored", "^female", "^attack" }
		local tmp12 = 120
		local obj3 = setmetatable({}, { __mode = "k" })
		FarmModule.BossStatus = "Off"
		local function build(target2)
			target2 = tostring(target2):lower()
			if not target2:find("titan", 1, true) then
				return false
			end
			for i, v in ipairs(cur2) do
				if target2:find(v) then
					return true
				end
			end
			return false
		end
		function FarmModule.FindBoss()
			local titans = workspace:FindFirstChild("Titans")
			for i, v in ipairs(titans and titans:GetChildren() or {}) do
				if v:IsA("Model") and build(v.Name) then
					return v
				end
			end
			return nil
		end
		local function animations(parent3)
			local val, tmp = {}, 0
			local ok2, err = pcall(function()
				return parent3:FindFirstChildWhichIsA("Animator", true)
			end)
			if ok2 and err then
				local ok, res = pcall(function()
					return err:GetPlayingAnimationTracks()
				end)
				if ok and res then
					for i, v in ipairs(res) do
						local sPAnimation = v.Animation and v.Animation.AnimationId
						if sPAnimation and sPAnimation ~= "" then
							val[sPAnimation] = true
							tmp += 1
						end
					end
				end
			end
			return val, tmp
		end
		function FarmModule.BossReadiness(parent2)
			local now = os.clock()
			local hum = parent2:FindFirstChildOfClass("Humanoid")
			local hrp = parent2.PrimaryPart or parent2:FindFirstChild("HumanoidRootPart")
			if not hum then
				return "loading", "no Humanoid"
			end
			if hum.Health <= 0 then
				return "dead", "defeated"
			end
			if not hrp then
				return "loading", "no root part"
			end
			if not getNape(parent2) then
				return "loading", "no nape hitbox"
			end
			if hum.MaxHealth <= 0 then
				return "loading", "no health yet"
			end
			if hrp.Anchored then
				return "loading", "root still anchored"
			end
			local tmp = obj3[parent2]
			if not tmp then
				local res = animations(parent2)
				tmp = { seen = now, pos = hrp.Position, hp = hum.Health, ids = res, active = false }
				obj3[parent2] = tmp
			end
			if not tmp.active then
				if (hrp.Position - tmp.pos).Magnitude > 2 or hum.Health < tmp.hp - 0.5 then
					tmp.active = true
				else
					local res = animations(parent2)
					for i in pairs(res) do
						if not tmp.ids[i] then
							tmp.active = true
							break
						end
					end
				end
			end
			local val = now - tmp.seen
			local bossSettle = Settings.BossSettle or 5
			if val < bossSettle then
				return "settling", math.ceil(bossSettle - val)
			end
			return "ready", tmp.active and "active" or "idle", val
		end
		local tmp9, tmp10, tmp11 = 0, false, nil
		function FarmModule.BossBlock()
			if not Settings.WaitForBoss then
				FarmModule.BossStatus = "Off"
				return false
			end
			local now = os.clock()
			if now - tmp9 < 0.25 then
				return tmp10
			end
			tmp9 = now
			local bossSettle = Settings.BossSettle or 5
			local boss = FarmModule.FindBoss()
			local cur = false
			if not boss then
				tmp11 = nil
				local tmp = now - (FarmModule.CharSpawnAt or now)
				if tmp < bossSettle then
					FarmModule.BossStatus = ("Waiting for boss to spawn (%ds)"):format(math.ceil(bossSettle - tmp))
					cur = true
				else
					FarmModule.BossStatus = "No boss in this match"
				end
			else
				tmp11 = tmp11 or now
				local res, val = FarmModule.BossReadiness(boss)
				if res == "loading" then
					if now - tmp11 > tmp12 then
						FarmModule.BossStatus = "Boss not loading (" .. tostring(val) .. ") - farming anyway"
					else
						FarmModule.BossStatus = "Boss loading: " .. tostring(val)
						cur = true
					end
				elseif res == "settling" then
					FarmModule.BossStatus = ("Boss spawned, settling (%ds)"):format(tonumber(val) or 0)
					cur = true
				elseif res == "dead" then
					FarmModule.BossStatus = "Boss defeated"
				else
					FarmModule.BossStatus = (val == "active") and "Boss ready (active)" or "Boss ready (idle - not moving yet)"
				end
			end
			tmp10 = cur
			return cur
		end
		local tmp8 = 45
		local tmp6, tmp7 = 0, false
		FarmModule.MapBlocked = false
		FarmModule.MapStatus = "Ready"
		function FarmModule.MapBlock()
			local now = os.clock()
			if now - tmp6 < 0.25 then
				return tmp7
			end
			tmp6 = now
			local cur, prev = false, nil
			local tmp = now - (FarmModule.CharSpawnAt or now)
			if tmp < tmp8 then
				local char = LocalPlayer.Character
				local hrp = char and char:FindFirstChild("HumanoidRootPart")
				if not game:IsLoaded() then
					cur, prev = true, "game loading"
				elseif not hrp then
					cur, prev = true, "character loading"
				elseif hrp.Anchored then
					cur, prev = true, "character frozen"
				elseif not workspace:FindFirstChild("Titans") then
					cur, prev = true, "titans not spawned"
				else
					local boss = FarmModule.FindBoss()
					if boss then
						local res, val = FarmModule.BossReadiness(boss)
						if res == "loading" then
							cur, prev = true, "boss " .. tostring(val)
						end
					end
				end
			end
			FarmModule.MapBlocked = cur
			FarmModule.MapStatus = cur and ("Waiting for map to load (" .. tostring(prev) .. ")") or "Ready"
			tmp7 = cur
			return cur
		end
		function FarmModule.BossDump()
			local titans = workspace:FindFirstChild("Titans")
			local out = {}
			for item, row in ipairs(titans and titans:GetChildren() or {}) do
				out[#out + 1] = row.Name
			end
			Hub.out("[AZ AOTR v2][Boss] Titans in folder (" .. #out .. "): " .. table.concat(out, ", "))
			local boss = FarmModule.FindBoss()
			if not boss then
				Hub.out("[AZ AOTR v2][Boss] no boss model matched " .. table.concat(cur2, " "))
				return
			end
			local hum = boss:FindFirstChildOfClass("Humanoid")
			local hrp = boss.PrimaryPart or boss:FindFirstChild("HumanoidRootPart")
			local cur, prev = animations(boss)
			local tmp = {}
			for k in pairs(cur) do
				tmp[#tmp + 1] = k
			end
			local res, val = FarmModule.BossReadiness(boss)
			Hub.out(
				("[AZ AOTR v2][Boss] %s | state=%s (%s) | health=%s/%s | anchored=%s | nape=%s | tracks=%d"):format(
					boss:GetFullName(),
					tostring(res),
					tostring(val),
					hum and tostring(math.floor(hum.Health)) or "?",
					hum and tostring(math.floor(hum.MaxHealth)) or "?",
					hrp and tostring(hrp.Anchored) or "?",
					tostring(getNape(boss) ~= nil),
					prev
				)
			)
			if #tmp > 0 then
				Hub.out("[AZ AOTR v2][Boss] playing animations: " .. table.concat(tmp, ", "))
			end
			for i, v in pairs(boss:GetAttributes()) do
				Hub.out(("[AZ AOTR v2][Boss] attribute %s = %s"):format(tostring(i), tostring(v)))
			end
		end
		FarmModule.DefendErenActive = false
		function FarmModule.ErenRoot()
			local erenCache = FarmModule.ErenCache
			if erenCache and erenCache.Parent then
				return erenCache
			end
			FarmModule.ErenCache = nil
			FarmModule.ErenModel = nil
			if os.clock() < (FarmModule.ErenSearchAt or 0) then
				return nil
			end
			FarmModule.ErenMisses = FarmModule.ErenMisses or 0
			FarmModule.ErenSearchAt = os.clock() + math.min(3 + FarmModule.ErenMisses * 3, 20)
			local characters = workspace:FindFirstChild("Characters")
			local titans = workspace:FindFirstChild("Titans")
			local tmp, cur = nil, nil
			for i, v in ipairs(workspace:GetDescendants()) do
				if
					v:IsA("Model")
					and not (characters and v:IsDescendantOf(characters))
					and not (titans and v:IsDescendantOf(titans))
				then
					local key = v.Name:lower()
					if key:find("eren", 1, true) then
						if key == "eren" or key == "eren_yeager" or key == "eren yeager" or key == "erenyeager" then
							tmp = tmp or v
						else
							cur = cur or v
						end
					end
				end
			end
			local val = tmp or cur
			if not val then
				FarmModule.ErenMisses += 1
				return nil
			end
			FarmModule.ErenMisses = 0
			local primary = val.PrimaryPart
				or val:FindFirstChild("HumanoidRootPart")
				or val:FindFirstChildWhichIsA("BasePart", true)
			if not primary then
				return nil
			end
			FarmModule.ErenCache = primary
			FarmModule.ErenModel = val
			return primary
		end
		function FarmModule.ErenThreats()
			local tmp = FarmModule.ErenRoot()
			if not tmp then
				return 0, nil
			end
			local titans = workspace:FindFirstChild("Titans")
			local defendErenRadius = Settings.DefendErenRadius or 400
			local val = 0
			for i, v in ipairs(titans and titans:GetChildren() or {}) do
				if v:IsA("Model") and v.Name ~= "Colossal_Titan" and isHum(v) then
					local res = getNape(v)
					if res and (res.Position - tmp.Position).Magnitude <= defendErenRadius then
						val = val + 1
					end
				end
			end
			return val, tmp
		end
		local function send(part2)
			local titans = workspace:FindFirstChild("Titans")
			if not titans then
				return nil
			end
			if Settings.AutoFarmRaid then
				for i, v in ipairs(titans:GetChildren()) do
					if v:IsA("Model") and build(v.Name) and isHum(v) and getNape(v) then
						return v
					end
				end
			end
			local cur = FarmModule.DefendErenActive and FarmModule.ErenRoot() or nil
			local defendErenRadius = Settings.DefendErenRadius or 400
			local tmp, huge = nil, math.huge
			for i, v in ipairs(titans:GetChildren()) do
				if v:IsA("Model") and isHum(v) and not (cur and v.Name == "Colossal_Titan") then
					local res = getNape(v)
					if res then
						local val
						if cur then
							val = (res.Position - cur.Position).Magnitude
							if val > defendErenRadius then
								val = nil
							end
						elseif FarmModule.TargetAnchor and FarmModule.TargetRadius then
							val = (res.Position - FarmModule.TargetAnchor).Magnitude
							if val > FarmModule.TargetRadius then
								val = nil
							end
						else
							val = (res.Position - part2.Position).Magnitude
						end
						if val and val < huge then
							tmp, huge = v, val
						end
					end
				end
			end
			return tmp
		end
		local function save()
			if not (Settings.AutoFarm or Settings.AutoFarmThunder) or not FarmModule.CanUseHere() then
				return false
			end
			if FarmModule.Refilling then
				return false
			end
			if FarmModule.FailSafeActive then
				return false
			end
			if FarmModule.PauseUntil and FarmModule.PauseUntil > os.clock() then
				return false
			end
			if FarmModule.MapBlock and FarmModule.MapBlock() then
				return false
			end
			return true
		end
		local tmp5 = 150
		local now2, tmp4 = os.clock(), 0
		local function collect(key6)
			local res = draw()
			if tmp5 <= 0 or res <= 1 then
				return res
			end
			local now = os.clock()
			if now - now2 >= 1 then
				now2, tmp4 = now, 0
			end
			local tmp = math.max(key6, 1)
			local val = tmp5 * math.max(1, res / prev4)
			local n = math.max(1, math.min(res, math.floor((val - tmp4) / tmp)))
			tmp4 = tmp4 + n * tmp
			return n
		end
		local tmp3 = math.huge
		local tmp2 = math.huge
		local val10, val11, val12 = {}, 1, 0
		local function scan()
			return val12 - val11 + 1
		end
		FarmModule.HitQueueLen = scan
		local function check(key5, ...)
			val12 = val12 + 1
			val10[val12] = { remote = key5, args = table.pack(...) }
		end
		local val9
		val9 = RunService.Heartbeat:Connect(function()
			if not isAlive() then
				if val9 then
					val9:Disconnect()
				end
				return
			end
			local tmp = 0
			while val11 <= val12 and tmp < tmp3 do
				local val = val10[val11]
				val10[val11] = nil
				val11 = val11 + 1
				tmp = tmp + 1
				if val.remote and val.remote.Parent then
					pcall(val.remote.FireServer, val.remote, table.unpack(val.args, 1, val.args.n))
				end
			end
			if val11 > val12 then
				val11, val12 = 1, 0
			end
		end)
		local function wrap(key3, key4)
			if Hub.AntiBan and Hub.AntiBan.IsBlocked() then
				return false
			end
			local res = getPOST()
			if not res then
				return false
			end
			if typeof(key3) == "Instance" then
				key3 = { key3 }
			end
			if scan() > tmp2 then
				return false
			end
			local tmp = key4 and collect(#key3) or 1
			local val = 0
			for j = 1, tmp do
				for i, v in ipairs(key3) do
					if v and v.Parent and (j == 1 or cur10[v] or j <= isDamageMultiplier()) then
						check(res, "Attacks", "Slash", true)
						check(res, "Hitboxes", "Register", v, math.random(700, 900))
						val = val + 1
					end
				end
			end
			BladeState.Hits = BladeState.Hits + val
			return true
		end
		local function loop()
			return math.huge
		end
		local function retry()
			return math.huge
		end
		local val8 = {
			["Attack Titan"] = "^attack",
			["Armored Titan"] = "^armored",
			["Female Titan"] = "^female",
			["Colossal Titan"] = "^colossal",
		}
		local function resolve()
			if not Settings.AutoFarmRaid then
				return nil
			end
			local raidBossOnly = Settings.RaidBossOnly
			if type(raidBossOnly) ~= "table" or #raidBossOnly == 0 then
				return nil
			end
			local titans = workspace:FindFirstChild("Titans")
			for i, k in ipairs(titans and titans:GetChildren() or {}) do
				if k:IsA("Model") and build(k.Name) and isHum(k) and getNape(k) then
					local key = k.Name:lower()
					for i, v in ipairs(raidBossOnly) do
						local val = val8[v]
						if val and key:find(val) then
							if val == "^colossal" and FarmModule.ColossalPhase2 and not FarmModule.ColossalPhase2() then
								return nil
							end
							return k
						end
					end
				end
			end
			return nil
		end
		FarmModule.BossOnlyTitan = resolve
		local function isThunderRange(flag2, key2, flag3)
			local entry = getNape(flag2)
			if not entry then
				return {}
			end
			do
				local res = resolve()
				local val = res and getNape(res)
				if val then
					cur10 = { [val] = true }
					local hum = res:FindFirstChildOfClass("Humanoid")
					local n = hum and (hum.Health / math.max(hum.MaxHealth, 1)) or 1
					if n <= cur9 then
						tbl2.full, tbl2.other = 1, 1
					else
						tbl2.full, tbl2.other = prev3, cur8
					end
					return { val }
				end
			end
			local node = key2 and loop() or retry()
			local inst, thunderRange = nil, Settings.ThunderRange or 10000
			if key2 then
				local res = getHrp()
				inst = res and res.Position or entry.Position
			end
			local data = key2 or flag3 ~= nil
			if flag3 then
				local res = getHrp()
				inst, thunderRange = res and res.Position or entry.Position, flag3
			end
			local titans = workspace:FindFirstChild("Titans")
			local prev, out = nil, nil
			if cur11 and titans then
				local colossalTitan = titans:FindFirstChild("Colossal_Titan")
				if colossalTitan and colossalTitan:IsA("Model") and isHum(colossalTitan) then
					out = getNape(colossalTitan)
					if out then
						prev = colossalTitan
					end
				end
			end
			local cur = {}
			local rotate = BladeState.Rotate and not key2
			for v, row in ipairs(titans and titans:GetChildren() or {}) do
				if (row ~= flag2 or rotate) and row ~= prev and row:IsA("Model") and isHum(row) then
					local res = getNape(row)
					if res then
						cur[#cur + 1] = { part = res, d = (res.Position - entry.Position).Magnitude, s = BladeState.HitStamp[row]
							or 0 }
					end
				end
			end
			if rotate then
				table.sort(cur, function(item, obj)
					if item.s ~= obj.s then
						return item.s < obj.s
					end
					return item.d < obj.d
				end)
			else
				table.sort(cur, function(key, val)
					return key.d < val.d
				end)
			end
			local tmp = {}
			if prev then
				cur10 = { [out] = true }
				tmp[1] = out
				local hum = prev:FindFirstChildOfClass("Humanoid")
				local n = hum and (hum.Health / math.max(hum.MaxHealth, 1)) or 1
				if n <= cur9 then
					tbl2.full, tbl2.other = 1, 1
				else
					tbl2.full, tbl2.other = prev3, cur8
				end
				local val = key2 and (node - 1) or retry() - 1
				if flag2 ~= prev and val > 0 and not rotate then
					tmp[#tmp + 1] = entry
					val = val - 1
				end
				for k = 1, math.min(val, #cur) do
					tmp[#tmp + 1] = cur[k].part
				end
			else
				tbl2.full, tbl2.other = prev4, prev2
				cur10 = { [entry] = true }
				if rotate then
					for j = 1, math.min(node, #cur) do
						tmp[#tmp + 1] = cur[j].part
					end
				else
					tmp[1] = entry
					for i = 1, math.min(node - 1, #cur) do
						tmp[#tmp + 1] = cur[i].part
					end
				end
			end
			return tmp
		end
		local function applySetting(e)
			if Settings[e] then
				Settings[e] = false
				scheduleRefresh()
				local toggles = FarmModule.Toggles and FarmModule.Toggles[e]
				if toggles then
					pcall(function()
						toggles.Value = false
					end)
				end
			end
		end
		local function apply()
			if Settings.AutoFarm or Settings.AutoFarmThunder then
				return
			end
			BladeState.Target = nil
			BladeState.Status = "Idle"
			if FarmModule.HookRelease then
				pcall(FarmModule.HookRelease)
			end
			BladeState.HookState = nil
			BladeState.HookTarget = nil
			local res = getHrp()
			if res then
				pcall(function()
					res.AssemblyLinearVelocity = Vector3.zero
				end)
			end
		end
		function FarmModule.OnAutoFarm(d)
			if d then
				applySetting("AutoFarmThunder")
				applySetting("AutoClearWave")
			end
			apply()
		end
		function FarmModule.OnAutoFarmThunder(c)
			if c then
				applySetting("AutoFarm")
				applySetting("AutoClearWave")
			end
			apply()
		end
		function FarmModule.OnSafeFarm(b)
			if b and not (Settings.AutoFarm or Settings.AutoFarmThunder or Settings.AutoClearWave) then
				Settings.AutoFarm = true
				scheduleRefresh()
				local toggles = FarmModule.Toggles and FarmModule.Toggles.AutoFarm
				if toggles then
					pcall(function()
						toggles.Value = true
					end)
				end
				FarmModule.Fire("OnAutoFarm", true)
			elseif not b then
				if FarmModule.HookRelease then
					pcall(FarmModule.HookRelease)
				end
				BladeState.HookState = nil
				BladeState.HookTarget = nil
			end
		end
		local function getSpears()
			local char = LocalPlayer.Character
			if not char then
				return nil
			end
			if type(char:GetAttribute("Spears")) == "number" then
				return "thunder"
			end
			return "blade"
		end
		local function callback(a)
			local val, tmp = "AutoFarm", "AutoFarmThunder"
			if a then
				val, tmp = tmp, val
			end
			if Settings[val] and not Settings[tmp] then
				return
			end
			Settings[tmp] = false
			Settings[val] = true
			scheduleRefresh()
			local toggles = FarmModule.Toggles
			if toggles and toggles[tmp] then
				pcall(function()
					toggles[tmp].Value = false
				end)
			end
			if toggles and toggles[val] then
				pcall(function()
					toggles[val].Value = true
				end)
			end
			FarmModule.Fire(a and "OnAutoFarmThunder" or "OnAutoFarm", true)
			Hub.say("Smart Auto Farm: " .. (a and "Thunder Spears" or "Blades"))
		end
		function FarmModule.OnAutoFarmSmart(a) end
		task.spawn(function()
			local val, tmp = nil, 0
			while isAlive() do
				task.wait(1)
				if Settings.AutoFarmSmart and FarmModule.CanUseHere() and not Settings.AutoClearWave and not Hub.QuestHold then
					local res = getSpears()
					if res == nil then
						val, tmp = nil, 0
					elseif res == val then
						tmp += 1
					else
						val, tmp = res, 1
					end
					if tmp >= 2 then
						callback(res == "thunder")
					end
				else
					val, tmp = nil, 0
				end
			end
		end)
		task.spawn(function()
			local out, data = nil, 0
			while isAlive() do
				task.wait(1)
				if Settings.RefillEnabled and Settings.RefillSmart and FarmModule.CanUseHere() then
					local prev = getSpears()
					if prev == nil then
						out, data = nil, 0
					elseif prev == out then
						data += 1
					else
						out, data = prev, 1
					end
					if data >= 2 then
						local spears = LocalPlayer.Character and LocalPlayer.Character:GetAttribute("Spears")
						local cur = (type(spears) == "number" and spears > 0)
							or (spears == nil and FarmModule.SpearStuckFor ~= nil and FarmModule.SpearStuckFor() >= 4)
						local res = (prev == "thunder") or (cur and not FarmModule.BladeNeed())
						local tmp = res and "AutoRefillsThunder" or "AutoRefillsBlade"
						local val = res and "AutoRefillsBlade" or "AutoRefillsThunder"
						if not (Settings[tmp] and not Settings[val]) then
							Settings[val] = false
							Settings[tmp] = true
							scheduleRefresh()
							Hub.say("Smart Refill: " .. (res and "Thunder Spears" or "Blades"))
						end
					end
				else
					out, data = nil, 0
				end
			end
		end)
		local val7 = nil
		local function getGET()
			if not val7 or not val7.Parent then
				local ok, res = pcall(function()
					return game:GetService("ReplicatedStorage").Assets.Remotes:WaitForChild("GET", 5)
				end)
				val7 = ok and res or nil
			end
			return val7
		end
		local val6 = { "Spears", "Spear", "SpearCount", "TSpears", "ThunderSpears", "TS_Count" }
		local function readAttr()
			local char = LocalPlayer.Character
			if not char then
				return nil
			end
			for i, v in ipairs(val6) do
				local child = char:GetAttribute(v)
				if type(child) == "number" then
					return child
				end
			end
			return nil
		end
		FarmModule.SpearsLeft = readAttr
		local val4, val5 = 8, nil
		local val3 = {}
		local t, x, val2 = 0, nil, nil
		local acc = 0
		local dst, obj2, sorted, t0 = 0, 0, 0, 0
		local panel = 0.25
		local function run()
			local char = LocalPlayer.Character
			local rig = char and char:FindFirstChild("Rig_" .. LocalPlayer.Name)
			local val, tmp, cur = {}, {}, 0
			for i, k in ipairs({ "RightLowerArm", "LeftLowerArm" }) do
				local child = rig and rig:FindFirstChild(k)
				local spears = child and child:FindFirstChild("Spears")
				for i, v in ipairs(spears and spears:GetChildren() or {}) do
					local num = tonumber(v.Name)
					if num and not tmp[num] then
						tmp[num] = true
						cur += 1
						if v:GetAttribute("Used") then
							val[num] = true
						end
					end
				end
			end
			if cur == 0 then
				return nil, 0
			end
			return val, cur
		end
		local function score()
			local res, tmp = run()
			if not res then
				return nil
			end
			local val = 0
			for i = 1, tmp do
				if not res[i] then
					val += 1
				end
			end
			return val
		end
		local function update(fn)
			local res, out = run()
			if res then
				local tmp, cur, prev = {}, {}, {}
				for i = 1, out do
					prev[#prev + 1] = i
					if not res[i] then
						cur[#cur + 1] = i
						if not val3[i] then
							tmp[#tmp + 1] = i
						end
					end
				end
				local val = (#tmp > 0 and tmp) or (#cur > 0 and cur) or (#prev > 0 and prev) or nil
				if not val then
					return nil
				end
				local pick = val[math.random(1, #val)]
				val3[pick] = true
				return pick
			end
			if val5 ~= nil and fn ~= nil and fn > val5 then
				val3 = {}
			end
			val5 = fn
			if fn == nil or fn > 8 then
				val3 = {}
				val4 = (val4 == 8) and 7 or 8
				return val4
			end
			local val = {}
			for j = 1, 8 do
				if not val3[j] then
					val[#val + 1] = j
				end
			end
			if #val == 0 then
				for i = 1, 8 do
					val[#val + 1] = i
				end
				val3 = {}
			end
			local pick = val[math.random(1, #val)]
			val3[pick] = true
			return pick
		end
		function FarmModule.SpearStuck()
			local res = readAttr()
			if not FarmModule.LastSpearTry or os.clock() - FarmModule.LastSpearTry > 3 then
				return false
			end
			if res ~= x then
				return false
			end
			return t >= 6 or (val2 ~= nil and os.clock() - val2 >= 25)
		end
		function FarmModule.SpearStuckFor()
			if not val2 then
				return 0
			end
			return os.clock() - val2
		end
		local set, part = false, 0
		local function step(opts)
			if Hub.AntiBan and Hub.AntiBan.IsBlocked() then
				return false
			end
			local inst, node = getGET(), getPOST()
			if not inst or not node then
				return false
			end
			local data = readAttr()
			if data ~= nil and data <= 0 then
				return false
			end
			if data == nil then
				if os.clock() - obj2 > 10 then
					obj2, sorted = os.clock(), 0
				end
				sorted += 1
				if sorted > 8 then
					return false
				end
			else
				obj2, sorted = os.clock(), 0
			end
			if t > 0 and data ~= x then
				t, val2 = 0, nil
			end
			if FarmModule.SpearStuck() then
				local val = 6
				if data ~= nil and data > 0 and os.clock() - acc > val then
					t, val3 = 0, {}
				else
					return false
				end
			end
			if set and os.clock() - part < 10 then
				return false
			end
			if os.clock() - dst < panel then
				return false
			end
			FarmModule.LastSpearTry = os.clock()
			local out = update(data)
			if out == nil then
				t, x, acc = t + 1, data, os.clock()
				val2 = val2 or os.clock()
				return false
			end
			local prev = false
			set, part, dst = true, os.clock(), os.clock()
			task.spawn(function()
				pcall(function()
					Hub.Net.Invoke(inst, "Spears", "S_Fire", tostring(out))
				end)
				prev = true
				set = false
			end)
			local cur = os.clock()
			while not prev and os.clock() - cur < 1.5 do
				task.wait()
			end
			local tmp = readAttr()
			if tmp == nil then
				task.wait(0.1)
			end
			local now = os.clock()
			while data ~= nil and tmp ~= nil and tmp >= data and os.clock() - now < 1.0 do
				task.wait()
				tmp = readAttr()
			end
			if data ~= nil and tmp ~= nil and tmp >= data then
				val3[out] = nil
				t, x, acc = t + 1, data, os.clock()
				val2 = val2 or os.clock()
				if os.clock() - t0 >= 5 then
					t0 = os.clock()
					Hub.out(
						("[AZ AOTR v2][Thunder] shot refused | counter=%s marksFree=%s id=%s stuck=%d noFire=%.1fs"):format(
							tostring(readAttr()),
							tostring(score()),
							tostring(out),
							t,
							os.clock() - (val2 or os.clock())
						)
					)
				end
				return false
			end
			t, val2 = 0, nil
			local res = collect(#opts)
			local val = 0
			if scan() <= tmp2 then
				for j = 1, res do
					for i, v in ipairs(opts) do
						if v and v.Parent and (cur10[v] or j <= isDamageMultiplier()) then
							check(node, "Spears", "S_Explode", v.Position, 0.10 + math.random() * 0.09)
							val += 1
						end
					end
				end
			end
			if val == 0 and os.clock() - t0 >= 5 then
				t0 = os.clock()
				Hub.out(
					("[AZ AOTR v2][Thunder] spear spent but nothing exploded | pending=%d parts=%d reps=%d"):format(
						scan(),
						#opts,
						res
					)
				)
			end
			for i, v in ipairs(opts) do
				if v and v.Parent then
					BladeState.Hits = BladeState.Hits + 1
				end
			end
			return true
		end
		local tbl = { start = nil, zeroSince = nil, n = 0, lastLog = 0 }
		local function handler()
			local safeTime = Settings.SafeTime or 0
			if safeTime <= 0 or not Settings.HoldLastTitan or not FarmModule.CanUseHere() then
				return 0
			end
			if not tbl.start then
				return safeTime
			end
			return math.max(0, safeTime - (os.clock() - tbl.start))
		end
		FarmModule.SafeLeft = handler
		task.spawn(function()
			while isAlive() do
				task.wait(0.5)
				local now = os.clock()
				if not Settings.HoldLastTitan or (Settings.SafeTime or 0) <= 0 or not FarmModule.CanUseHere() then
					tbl.start, tbl.zeroSince, tbl.n = nil, nil, 0
				else
					local titans = workspace:FindFirstChild("Titans")
					local val = 0
					for i, v in ipairs(titans and titans:GetChildren() or {}) do
						if v:IsA("Model") and isHum(v) then
							val = val + 1
						end
					end
					tbl.n = val
					if val == 0 then
						tbl.zeroSince = tbl.zeroSince or now
					else
						if not tbl.start or (tbl.zeroSince and now - tbl.zeroSince > 20) then
							tbl.start = now
						end
						tbl.zeroSince = nil
					end
				end
			end
		end)
		local function helper(src)
			local res = handler()
			if res <= 0 then
				return src
			end
			local titans = workspace:FindFirstChild("Titans")
			if not titans then
				return src
			end
			local xUN = tbl.n - 1
			local tmp, cur, prev = {}, {}, 0
			for i, v in ipairs(src) do
				local val = v
				while val and val.Parent ~= titans do
					val = val.Parent
				end
				if val then
					if cur[val] then
						tmp[#tmp + 1] = v
					elseif prev < xUN then
						cur[val] = true
						prev = prev + 1
						tmp[#tmp + 1] = v
					end
				end
			end
			if #tmp < #src and os.clock() - tbl.lastLog > 5 then
				tbl.lastLog = os.clock()
				Hub.out(
					string.format(
						"[AZ AOTR v2][SafeTime] holding the last titan, %ds left (alive=%d)",
						math.ceil(res),
						tbl.n
					)
				)
			end
			return tmp
		end
		local text, map = nil, 0
		task.spawn(function()
			local cfg = 0
			local copy = 0
			while isAlive() do
				local elapsed = RunService.Heartbeat:Wait()
				copy = (copy + prev7 * elapsed) % (math.pi * 2)
				local res, entry = getHrp()
				if entry ~= text then
					text = entry
					FarmModule.CharSpawnAt = os.clock()
					map = os.clock() + (Settings.StartDelay or 0)
				end
				if Settings.AutoFarm and save() and FarmModule.BladesBusy and FarmModule.BladesBusy() then
					BladeState.Status = "Reloading"
					if res then
						pcall(function()
							res.AssemblyLinearVelocity = Vector3.zero
						end)
					end
				elseif not save() then
					BladeState.Target = nil
					if (FarmModule.Refilling and not FarmModule.RefillHooks) or FarmModule.NpcBusy or FarmModule.LootBusy then
						if FarmModule.HookRelease then
							pcall(FarmModule.HookRelease)
						end
						BladeState.HookState = nil
						BladeState.HookTarget = nil
					end
					if FarmModule.MapBlocked and (Settings.AutoFarm or Settings.AutoFarmThunder) then
						BladeState.Status = FarmModule.MapStatus
					elseif Settings.AutoFarm or Settings.AutoFarmThunder then
						BladeState.Status = "Paused"
					else
						BladeState.Status = "Idle"
					end
				elseif not res then
					BladeState.Target = nil
					BladeState.Status = "Waiting for character"
				elseif os.clock() < map then
					BladeState.Status = "Start delay"
				elseif FarmModule.TanksScanned and not FarmModule.TanksScanned() then
					BladeState.Target = nil
					BladeState.Status = "Scanning refill tanks"
				elseif FarmModule.BossBlock() then
					BladeState.Target = nil
					BladeState.Status = "Waiting for boss"
					pcall(function()
						res.AssemblyLinearVelocity = Vector3.zero
					end)
				elseif Settings.AutoFarm and not Settings.AutoFarmThunder then
					if BladeState.HookState then
						if FarmModule.HookRelease then
							pcall(FarmModule.HookRelease)
						end
						BladeState.HookState = nil
						BladeState.HookTarget = nil
					end
					if BladeState.Target and not isHum(BladeState.Target) then
						BladeState.Target = nil
					end
					if not BladeState.Target and os.clock() - cfg > 0.4 then
						cfg = os.clock()
						BladeState.Target = send(res)
					end
					local node = BladeState.Target and getNape(BladeState.Target)
					if node then
						BladeState.Status = "Attacking"
						if not BladeState.RealClickBusy and FarmModule.AutoClickReady() then
							BladeState.LastAutoClick = os.clock()
							BladeState.LastRealClick = os.clock()
							FarmModule.NoteClick()
							BladeState.RealClickBusy = true
							task.spawn(function()
								pcall(function()
									if FarmModule.ClickDown then
										FarmModule.ClickDown()
									end
								end)
								task.wait(0.04)
								pcall(function()
									if FarmModule.ClickUp then
										FarmModule.ClickUp()
									end
								end)
								BladeState.RealClickBusy = false
							end)
						end
					else
						BladeState.Target = nil
						BladeState.Status = "Searching for titans"
					end
				else
					if BladeState.Target and not isHum(BladeState.Target) then
						BladeState.Target = nil
						pcall(function()
							res.AssemblyLinearVelocity = Vector3.zero
						end)
					end
					if not BladeState.Target and os.clock() - cfg > 0.4 then
						cfg = os.clock()
						BladeState.Target = send(res)
					end
					local target = BladeState.Target and getNape(BladeState.Target)
					if target then
						local inst = (target.Position - res.Position).Magnitude
						local data = 350
						local out = 25
						local prev = 0.5
						if Settings.SafeFarm then
							if BladeState.HookTarget ~= BladeState.Target then
								if BladeState.HookState and BladeState.HookState ~= "approaching" then
									if FarmModule.HookRelease then
										pcall(FarmModule.HookRelease)
									end
									BladeState.HookState = "cooldown"
									BladeState.HookCooldownAt = os.clock()
								else
									BladeState.HookState = nil
								end
								BladeState.HookTarget = BladeState.Target
							end
							if BladeState.HookState == "cooldown" then
								if os.clock() - BladeState.HookCooldownAt >= prev then
									BladeState.HookState = nil
								end
							end
							if BladeState.HookState == nil and BladeState.Target then
								if inst > data then
									BladeState.HookState = "approaching"
								elseif inst < out then
									BladeState.HookState = "hooked"
								else
									BladeState.HookState = "shooting"
									BladeState.HookStart = os.clock()
									if FarmModule.HookPress then
										pcall(FarmModule.HookPress, target.Position)
									end
								end
							elseif BladeState.HookState == "approaching" then
								if inst <= data then
									if inst < out then
										BladeState.HookState = "hooked"
									else
										BladeState.HookState = "shooting"
										BladeState.HookStart = os.clock()
										if FarmModule.HookPress then
											pcall(FarmModule.HookPress, target.Position)
										end
									end
								end
							elseif BladeState.HookState == "shooting" then
								if os.clock() - BladeState.HookStart >= (Settings.SafeFarmHookDelay or 0.8) then
									BladeState.HookState = "hooked"
								end
							end
						else
							if BladeState.HookState then
								if FarmModule.HookRelease then
									pcall(FarmModule.HookRelease)
								end
								BladeState.HookState = nil
								BladeState.HookTarget = nil
							end
						end
						local vec = Vector3.new(0, math.max(Settings.FlyHeight or 150, 0), 0)
						if prev9 then
							vec = vec + Vector3.new(math.cos(copy) * prev8, math.sin(copy * 2) * prev6, math.sin(copy) * prev8)
						end
						local autoFarm = Settings.AutoFarm and not Settings.AutoFarmThunder
						if autoFarm then
							vec = Vector3.new(0, math.max(Settings.FlyHeight or 150, 0), 0)
						end
						local cur = target.Position + vec
						local tmp = cur - res.Position
						local yDMagnitude = tmp.Magnitude
						local val = (not Settings.SafeFarm) or BladeState.HookState ~= "shooting"
						if autoFarm then
							pcall(function()
								if val and yDMagnitude > 1 then
									res.AssemblyLinearVelocity = tmp.Unit * (Settings.FlySpeed or 350)
								else
									res.AssemblyLinearVelocity = Vector3.zero
								end
							end)
						else
							pcall(function()
								res.AssemblyLinearVelocity = Vector3.zero
							end)
							if val and yDMagnitude > 1 then
								local n = math.min((Settings.FlySpeed or 600) * elapsed, yDMagnitude)
								local pos = res.Position + tmp.Unit * n
								if prev9 and yDMagnitude <= prev11 then
									res.CFrame = CFrame.lookAt(pos, Vector3.new(target.Position.X, pos.Y, target.Position.Z))
								else
									res.CFrame = CFrame.new(pos)
								end
							end
						end
						if Settings.SafeFarm then
							if BladeState.HookState == "approaching" then
								BladeState.Status = "Approaching titan (out of range)..."
							elseif BladeState.HookState == "shooting" then
								BladeState.Status = "Hooks HELD, flying..."
							elseif BladeState.HookState == "hooked" then
								BladeState.Status = "Hooked - attacking until titan dies..."
							elseif BladeState.HookState == "cooldown" then
								BladeState.Status = "Killed! Releasing hooks..."
							else
								BladeState.Status = "Preparing hook..."
							end
						else
							BladeState.Status = (yDMagnitude <= prev11) and "Attacking" or "Flying to titan"
						end
						if
							Settings.SafeFarm
							and not Settings.AutoClickHold
							and (BladeState.HookState == "hooked" or BladeState.HookState == "shooting")
						then
							if FarmModule.AutoClickReady() then
								BladeState.LastAutoClick = os.clock()
								FarmModule.NoteClick()
							end
						end
						if
							FarmModule.TouchMode
							and FarmModule.TouchMode()
							and not Settings.AutoClickHold
							and (BladeState.Status == "Attacking" or BladeState.HookState == "hooked" or BladeState.HookState == "shooting")
						then
							if FarmModule.AutoClickReady() then
								BladeState.LastAutoClick = os.clock()
								FarmModule.NoteClick()
							end
						end
					else
						BladeState.Target = nil
						BladeState.Status = "Searching for titans"
						if BladeState.HookState then
							if FarmModule.HookRelease then
								pcall(FarmModule.HookRelease)
							end
							BladeState.HookState = nil
							BladeState.HookTarget = nil
						end
						pcall(function()
							res.AssemblyLinearVelocity = Vector3.zero
						end)
					end
				end
			end
		end)
		FarmModule.StayHeight = 200
		FarmModule.StayTime = 0.55
		FarmModule.SafeLift = 280
		task.spawn(function()
			local function isAutoFarm()
				return Settings.AutoFarm
					and not Settings.AutoFarmThunder
					and save()
					and BladeState.Status == "Attacking"
					and not (FarmModule.BladesBusy and FarmModule.BladesBusy())
			end
			local function cb(y, key, item)
				local tmp = (key.Y > y.Y) and 1 or -1
				local n = math.abs(key.Y - y.Y) / math.max(item, 0.05)
				local now = os.clock()
				while isAlive() do
					local res = getHrp()
					if not (res and isAutoFarm()) then
						if res then
							pcall(function()
								res.AssemblyLinearVelocity = Vector3.zero
							end)
						end
						return false
					end
					local val = (key.Y - res.Position.Y) * tmp
					if val <= 1.5 or os.clock() - now > item * 3 then
						pcall(function()
							res.AssemblyLinearVelocity = Vector3.zero
						end)
						return true
					end
					pcall(function()
						res.AssemblyLinearVelocity = Vector3.new(0, tmp * n, 0)
					end)
					RunService.Heartbeat:Wait()
				end
				return false
			end
			local cur, prev = nil, nil
			while isAlive() do
				task.wait(0.03)
				local res, tmp = getHrp()
				if tmp ~= prev then
					prev, cur = tmp, nil
				end
				if res and isAutoFarm() then
					local pos = res.Position
					local stayHeight = FarmModule.StayHeight or 200
					local stayTime = FarmModule.StayTime or 0.8
					local n = math.max(FarmModule.SafeLift or 0, 0)
					if not cur or pos.Y < cur - 8 or pos.Y > cur + n + stayHeight + 30 then
						cur = pos.Y
					end
					local val = cur + n
					local vec = Vector3.new(pos.X, val, pos.Z)
					if pos.Y < val - 3 then
						cb(pos, vec, stayTime)
					elseif pos.Y > val + 3 then
						cb(pos, vec, stayTime)
						if FarmModule.AutoClickReady() then
							FarmModule.NoteClick()
							pcall(function()
								if FarmModule.ClickDown then
									FarmModule.ClickDown()
								end
							end)
							task.wait(0.05)
							pcall(function()
								if FarmModule.ClickUp then
									FarmModule.ClickUp()
								end
							end)
						end
					else
						local obj = vec + Vector3.new(0, stayHeight, 0)
						if cb(vec, obj, stayTime) then
							cb(obj, vec, stayTime)
							if FarmModule.AutoClickReady() then
								FarmModule.NoteClick()
								pcall(function()
									if FarmModule.ClickDown then
										FarmModule.ClickDown()
									end
								end)
								task.wait(0.05)
								pcall(function()
									if FarmModule.ClickUp then
										FarmModule.ClickUp()
									end
								end)
							end
						end
					end
				elseif
					res
					and cur
					and (FarmModule.SafeLift or 0) > 0
					and Settings.AutoFarm
					and not Settings.AutoFarmThunder
					and save()
				then
					pcall(function()
						res.AssemblyLinearVelocity = Vector3.zero
					end)
				end
			end
		end)
		task.spawn(function()
			local function isInsideOf(arg)
				local char = LocalPlayer.Character
				return char ~= nil and arg:IsDescendantOf(char)
			end
			local function cb(input)
				local lastHit = FarmModule.LastHit
				if not lastHit or os.clock() - lastHit.t > 1.5 then
					return false
				end
				for i, v in ipairs(lastHit.parts) do
					if v.Parent and (v.Position - input).Magnitude <= 25 then
						return true
					end
				end
				return false
			end
			local function findChild(item)
				if not (Settings.HitFxOnMe and Settings.AutoFarm and not Settings.AutoFarmThunder and isAlive()) then
					return
				end
				local lastHit = FarmModule.LastHit
				if not lastHit or os.clock() - lastHit.t > 1.5 then
					return
				end
				task.defer(function()
					pcall(function()
						if not item.Parent or isInsideOf(item) then
							return
						end
						local res = getHrp()
						if not res then
							return
						end
						local titans = workspace:FindFirstChild("Titans")
						if titans and item:IsDescendantOf(titans) then
							return
						end
						local obj = res.Position + Vector3.new(
							math.random(-6, 6),
							math.random(-2, 4),
							math.random(-6, 6)
						)
						if item:IsA("BasePart") then
							local model = item:FindFirstAncestorOfClass("Model")
							if model and model:FindFirstChildOfClass("Humanoid") then
								return
							end
							local size = item.Size
							if math.max(size.X, size.Y, size.Z) > 12 then
								return
							end
							if cb(item.Position) then
								item.CFrame = CFrame.new(obj)
							end
						elseif item:IsA("BillboardGui") then
							local zmAdornee = item.Adornee or item.Parent
							if
								typeof(zmAdornee) == "Instance"
								and zmAdornee:IsA("BasePart")
								and not isInsideOf(zmAdornee)
								and cb(zmAdornee.Position)
							then
								item.Adornee = res
								item.StudsOffsetWorldSpace = obj - res.Position
							end
						end
					end)
				end)
			end
			local val, tmp
			val = workspace.DescendantAdded:Connect(function(key)
				if not isAlive() then
					val:Disconnect()
					return
				end
				if key:IsA("BasePart") or key:IsA("BillboardGui") then
					findChild(key)
				end
			end)
			tmp = PlayerGui.DescendantAdded:Connect(function(inst)
				if not isAlive() then
					tmp:Disconnect()
					return
				end
				if inst:IsA("BillboardGui") then
					findChild(inst)
				end
			end)
		end)
		FarmModule.SlashFxInit = function()
			local Debris = game:GetService("Debris")
			local rng = Random.new()
			local entry = 6
			local node = 60
			local data = 11
			local prev, out = 0, 0
			local function cb()
				local now = os.clock()
				if now - prev >= 1 then
					prev, out = now, 0
				end
				if out >= entry then
					return false
				end
				out = out + 1
				return true
			end
			local function cloneOf(inst)
				local cur = getHrp()
				if not (cur and inst.Parent) then
					return
				end
				if (inst.Position - cur.Position).Magnitude < node then
					return
				end
				if not cb() then
					return
				end
				local ok, res = pcall(function()
					return inst:Clone()
				end)
				if not (ok and res) then
					return
				end
				local currentCamera = workspace.CurrentCamera
				local tmp = currentCamera and currentCamera.CFrame.LookVector or cur.CFrame.LookVector
				local pos = cur.Position
					+ tmp * 6
					+ Vector3.new(rng:NextNumber(-1, 1), rng:NextNumber(-0.3, 1), rng:NextNumber(-1, 1)) * data
				pcall(function()
					res.Anchored = true
					res.CanCollide = false
					res.CanQuery = false
					res.CanTouch = false
					res.Transparency = 1
					res.CFrame = CFrame.new(pos)
				end)
				res.Name = "SH_SlashFx"
				res.Parent = workspace
				Debris:AddItem(res, 3)
				for i, v in ipairs(res:GetDescendants()) do
					if v:IsA("ParticleEmitter") then
						local val = tonumber(v:GetAttribute("EmitCount")) or v.Rate
						val = math.clamp(math.floor(val + 0.5), 1, 16)
						local num = tonumber(v:GetAttribute("EmitDelay"))
						if num and num > 0 then
							task.delay(num, function()
								if v.Parent then
									pcall(v.Emit, v, val)
								end
							end)
						else
							pcall(v.Emit, v, val)
						end
					end
				end
			end
			local tmp
			tmp = workspace.DescendantAdded:Connect(function(name)
				if not isAlive() then
					tmp:Disconnect()
					return
				end
				if not (Settings.SlashFx and Settings.AutoFarm and not Settings.AutoFarmThunder) then
					return
				end
				if name.Name ~= "Main" or not name:IsA("BasePart") then
					return
				end
				local val = name.Parent
				if not val or (val.Name ~= "Hit" and val.Name ~= "Blood") then
					return
				end
				local parent = val.Parent
				if not parent or parent.Name ~= "Nape" then
					return
				end
				task.defer(function()
					pcall(cloneOf, name)
				end)
			end)
		end
		FarmModule.SlashFxInit()
		local count = false
		local state = 10
		local slot = 0.1
		local ref = 10
		local btn = 0
		local row = false
		local frame = 30
		local label = 0
		local function isFindChild()
			if not row then
				return nil
			end
			local titans = workspace:FindFirstChild("Titans")
			local colossalTitan = titans and titans:FindFirstChild("Colossal_Titan")
			if not (colossalTitan and colossalTitan:IsA("Model") and isHum(colossalTitan)) then
				return nil
			end
			local fake = colossalTitan:FindFirstChild("Fake")
			if not fake then
				return nil
			end
			local val = {}
			if fake:IsA("BasePart") then
				val[1] = fake
			end
			for i, v in ipairs(fake:GetDescendants()) do
				if v:IsA("BasePart") and v.Parent then
					val[#val + 1] = v
					if #val >= frame then
						break
					end
				end
			end
			return #val > 0 and val or nil
		end
		local function cb(input)
			local res = getPOST()
			if not res or scan() > tmp2 then
				return false
			end
			local tmp = 0
			for i, v in ipairs(input) do
				local val = state
				if cur10[v] and tbl2.full > prev4 then
					val = math.floor(state * tbl2.full / prev4)
				end
				for i = 1, val do
					check(res, "Attacks", "Slash", true)
					check(res, "Hitboxes", "Register", v, math.random(700, 900))
				end
				tmp = tmp + val
			end
			BladeState.Hits = BladeState.Hits + tmp
			return true
		end
		FarmModule.PullNape = false
		FarmModule.PullSpread = 7
		FarmModule.PullHeight = 4
		function FarmModule.PullNapes(key, item)
			if not (FarmModule.PullNape and item and item.Parent) then
				return
			end
			local cf = item.CFrame
			local pullSpread, pullHeight = FarmModule.PullSpread, FarmModule.PullHeight
			for i, v in ipairs(key) do
				if typeof(v) == "Instance" and v:IsA("BasePart") and v.Parent then
					local vec = Vector3.new(
						(math.random() * 2 - 1) * pullSpread,
						(math.random() * 2 - 1) * pullHeight,
						(math.random() * 2 - 1) * pullSpread
					)
					pcall(function()
						v.CFrame = CFrame.new(cf.Position + vec)
					end)
				end
			end
		end
		local Stats = game:GetService("Stats")
		local kind = true
		local mode = 350
		local flag = 0.6
		local function isValue()
			local ok, res = pcall(function()
				return Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
			end)
			return (ok and tonumber(res)) or 0
		end
		task.spawn(function()
			local obj = setmetatable({}, { __mode = "k" })
			local buf = 0
			local cfg, list = FarmModule.ClickSeq, 0
			while isAlive() do
				task.wait(0.03)
				local copy = false
				local clickSeq = FarmModule.ClickSeq
				if clickSeq ~= cfg then
					if os.clock() - FarmModule.ClickAt > flag then
						cfg = clickSeq
					else
						local val = 0.08
						if os.clock() - list >= val then
							cfg, list = clickSeq, os.clock()
							copy = true
						end
					end
				end
				local entry = copy and BladeState.Target
				local node = copy and getHrp()
				local inst = copy and FarmModule.BladesBusy and FarmModule.BladesBusy()
				local data = (BladeState.Status == "Attacking")
				if copy and Settings.AutoFarm and save() and node and entry and isHum(entry) and not inst and data then
					local out = getNape(entry)
					if out then
						local prev = helper(isThunderRange(entry))
						if #prev > 0 then
							FarmModule.LastHit = { t = os.clock(), parts = prev }
						end
						if os.clock() - buf >= 3 then
							buf = os.clock()
							local titans = workspace:FindFirstChild("Titans")
							local val, tmp, cur = 0, 0, 0
							for i, v in ipairs(titans and titans:GetChildren() or {}) do
								if v:IsA("Model") then
									val = val + 1
									if isHum(v) then
										tmp = tmp + 1
										if getNape(v) then
											cur = cur + 1
										end
									end
								end
							end
							Hub.out(
								("[AZ AOTR v2][Blades] titans=%d alive=%d withNape=%d picked=%d afterSafe=%d"):format(
									val,
									tmp,
									cur,
									#isThunderRange(entry),
									#prev
								)
							)
						end
						if #prev > 0 then
							FarmModule.PullNapes(prev, node)
						end
						local tmp = count and Settings.DamageMultiplier
						if tmp then
							if #prev > 0 and os.clock() - btn >= slot then
								btn = os.clock()
								local val = {}
								for i = 1, math.min(ref, #prev) do
									val[i] = prev[i]
								end
								cb(val)
							end
						elseif #prev > 0 then
							wrap(prev, true)
						end
						if #prev > 0 then
							BladeState.StampTitans(prev)
						end
						if #prev > 0 then
							local res = isFindChild()
							if res then
								if tmp then
									if BladeState.Status == "Attacking" and os.clock() - label >= slot then
										label = os.clock()
										wrap(res)
									end
								else
									wrap(res)
								end
							end
						end
						if
							Settings.HitAllParts
							and #prev > 0
							and handler() <= 0
							and not (tmp and BladeState.Status ~= "Attacking")
						then
							local res = isHit(entry)
							local n = math.max(Settings.PartCooldown or 7, 4)
							for i, v in ipairs(prev12) do
								local child = res and res:FindFirstChild(v)
								if child and child:IsA("BasePart") and os.clock() - (obj[child] or 0) >= n then
									obj[child] = os.clock()
									wrap(child)
								end
							end
						end
					end
				end
			end
		end)
		task.spawn(function()
			local out = true
			local prev = 0
			while isAlive() do
				task.wait(out and 0 or math.max(out2[Settings.AttackSpeed or 0] or 0.4, 0.6))
				local target = BladeState.Target
				local cur = getHrp()
				local tmp
				if Settings.SafeFarm then
					tmp = (BladeState.HookState == "hooked" or BladeState.HookState == "shooting")
				else
					tmp = (BladeState.Status == "Attacking" or (prev10 and BladeState.Status == "Flying to titan"))
				end
				if
					Settings.AutoFarmThunder
					and save()
					and cur
					and target
					and isHum(target)
					and tmp
					and (not out or os.clock() - prev >= 0.03)
				then
					local res = helper(isThunderRange(target, true))
					if #res > 0 then
						if out then
							prev = os.clock()
							local val = {}
							for i = 1, math.min(loop(), #res) do
								val[i] = res[i]
							end
							res = val
						end
						step(res)
					end
				end
			end
		end)
		local cur, prev, out, data = {}, nil, nil, nil
		data = RunService.Stepped:Connect(function()
			if not isAlive() then
				if out then
					out:Disconnect()
					out = nil
				end
				if data then
					data:Disconnect()
				end
				return
			end
			if not (Settings.AutoFarm or Settings.AutoFarmThunder) or not save() then
				return
			end
			local res, tmp = getHrp()
			if not tmp then
				return
			end
			if tmp ~= prev then
				prev = tmp
				if out then
					out:Disconnect()
				end
				cur = {}
				for i, v in ipairs(tmp:GetDescendants()) do
					if v:IsA("BasePart") then
						cur[#cur + 1] = v
					end
				end
				out = tmp.DescendantAdded:Connect(function(inst)
					if inst:IsA("BasePart") then
						cur[#cur + 1] = inst
					end
				end)
			end
			for i = #cur, 1, -1 do
				local val = cur[i]
				if val.Parent then
					if val.CanCollide then
						val.CanCollide = false
					end
				else
					table.remove(cur, i)
				end
			end
		end)
	end
	do
		function FarmModule.ActorActive()
			return false
		end
		function FarmModule.ActorSegments()
			return nil
		end
		function FarmModule.ActorReloads()
			return nil
		end
	end
	do
		local entry = 1.5
		local node = 3
		local inst = nil
		FarmModule.LastReload = nil
		local function getRig()
			local char = LocalPlayer.Character
			local rig = char and char:FindFirstChild("Rig_" .. LocalPlayer.Name)
			local val = {}
			for i, k in ipairs({ "RightHand", "LeftHand" }) do
				local child = rig and rig:FindFirstChild(k)
				for i, v in ipairs(child and child:GetChildren() or {}) do
					if v.Name:match("^Blade_%d+$") then
						val[#val + 1] = v
					end
				end
			end
			return val
		end
		local function isBroken()
			local res = getRig()
			if #res == 0 then
				return false
			end
			for i, v in ipairs(res) do
				if not v:GetAttribute("Broken") then
					return false
				end
			end
			return true
		end
		FarmModule.BladesEmpty = function()
			if isBroken() then
				return true
			end
			local res = FarmModule.ActorSegments and FarmModule.ActorSegments()
			return res ~= nil and res <= 0
		end
		FarmModule.BladeNeed = function()
			if not (FarmModule.BladesEmpty and FarmModule.BladesEmpty()) then
				return false
			end
			local res = FarmModule.BladeSpare and FarmModule.BladeSpare()
			if res == 0 then
				return true
			end
			if res == nil then
				return (FarmModule.ReloadRejects or 0) >= 2 or (FarmModule.BladesEmptyFor and FarmModule.BladesEmptyFor() or 0) >= 5
			end
			return false
		end
		task.spawn(function()
			local val = 0
			while isAlive() do
				task.wait(5)
				if Settings.AutoFarm and not Settings.AutoFarmThunder and FarmModule.CanUseHere() and #getRig() == 0 then
					if os.clock() - val >= 60 then
						val = os.clock()
						Hub.out(
							"[AZ AOTR v2][Blades] no Blade parts on the character - auto refill stays off until it can read them"
						)
					end
				end
			end
		end)
		local data = 8
		local out = nil
		task.spawn(function()
			local val = false
			while isAlive() do
				task.wait(0.1)
				local res = FarmModule.BladesEmpty() == true
				if res then
					out = out or os.clock()
				else
					out = nil
				end
				if val and not res then
					FarmModule.ReloadSettleUntil = os.clock() + 0.6
				end
				val = res
			end
		end)
		function FarmModule.BladesEmptyFor()
			return out and (os.clock() - out) or 0
		end
		function FarmModule.BladesBusy()
			if os.clock() < (FarmModule.ReloadSettleUntil or 0) then
				return true
			end
			return out ~= nil and os.clock() - out < data
		end
		task.spawn(function()
			local cur, prev = nil, 0
			local tmp = 0
			while isAlive() do
				task.wait(0.25)
				local val = FarmModule.ActorReloads and FarmModule.ActorReloads()
				if not FarmModule.BladesEmpty() then
					tmp = 0
					FarmModule.ReloadRejects = 0
				end
				if
					Settings.AutoReload
					and FarmModule.CanUseHere()
					and FarmModule.BladesEmpty()
					and (val == nil or val > 0)
					and tmp < 2
					and os.clock() - (FarmModule.RefillDoneAt or -999) > 1.5
				then
					cur = cur or os.clock()
					if os.clock() - cur >= entry and os.clock() - prev >= node then
						prev = os.clock()
						if not inst or not inst.Parent then
							local ok, res = pcall(function()
								return game:GetService("ReplicatedStorage").Assets.Remotes:WaitForChild("GET", 5)
							end)
							inst = ok and res or nil
						end
						if inst then
							FarmModule.WaitQuiet(0.6)
							local ok, res = pcall(function()
								return inst:InvokeServer("Blades", "Reload")
							end)
							FarmModule.HoldClicks(0.6)
							FarmModule.LastReload = ok and res or ("error: " .. tostring(res))
							if ok and res then
								tmp = 0
							else
								tmp = tmp + 1
							end
							FarmModule.ReloadRejects = tmp
							Hub.out(
								"[AZ AOTR v2][Reload] fire | result="
									.. tostring(FarmModule.LastReload)
									.. " | Segments="
									.. tostring(LocalPlayer:GetAttribute("SH_Segments"))
									.. " Reloads="
									.. tostring(LocalPlayer:GetAttribute("SH_Reloads"))
									.. " AllBroken="
									.. tostring(isBroken())
							)
						end
					end
				else
					cur = nil
				end
			end
		end)
	end
	do
		local val4 = {
			[13379349730] = { "Unclimbable", "Props", "HQ" },
			[14012874501] = { "Unclimbable", "Props", "HQ" },
			[13904207646] = { "Climbable", "_Walls", "Gate" },
			[14638336319] = { "Unclimbable", "Camps", "Camp" },
			[15220308770] = { "Climbable", "Utgard" },
			[17688739434] = { "Unclimbable", "World", "Buildings", "Hanger" },
			[15824912319] = { "Unclimbable", "Props", "HQ" },
			[126678335159530] = { "Unclimbable", "Reloads" },
		}
		local val3 = 1.5
		local val2 = 3
		local acc = 150
		local tbl = { fails = 0, MAX_FAILS = 2, blockedUntil = 0 }
		local function scan()
			return Settings.RefillFar == true and os.clock() >= tbl.blockedUntil
		end
		local function check(key4)
			if key4 then
				tbl.fails = 0
			else
				tbl.fails += 1
				if tbl.fails >= tbl.MAX_FAILS then
					tbl.fails = 0
					tbl.blockedUntil = os.clock() + 120
					print("[AZ AOTR v2][Refill] long range refused by the server, using the station for 2 minutes")
				end
			end
		end
		local t0 = 3
		local sorted = 15
		local obj2 = 6
		local dst = -999
		local function wrap(...)
			print("[AZ AOTR v2][Refill]", ...)
		end
		local panel = "Idle"
		FarmModule.RefillStatus = function()
			return panel
		end
		local count, map, set = nil, nil, 0
		local function unwatch()
			count = nil
			if map then
				local val = map
				map = nil
				pcall(function()
					val:Disconnect()
				end)
			end
		end
		local function watch(key2, key3)
			if not key2 then
				return
			end
			count = key2
			set = os.clock() + (key3 or 12)
			if map then
				return
			end
			map = RunService2.RenderStepped:Connect(function()
				if not isAlive() or not count or os.clock() > set then
					unwatch()
					return
				end
				pcall(function()
					local currentCamera = workspace.CurrentCamera
					if currentCamera then
						currentCamera.CFrame = CFrame.lookAt(currentCamera.CFrame.Position, count)
					end
				end)
			end)
		end
		local state = nil
		local slot = 0
		local function loop()
			return Settings.AutoRefillsBlade or Settings.AutoRefillsThunder or Settings.AutoRefillWave
		end
		function FarmModule.TanksScanned()
			if not loop() then
				return true
			end
			return state == game.JobId
		end
		local ref = nil
		local function walkDescendants(model)
			local val = {}
			for i, v in ipairs(model:GetDescendants()) do
				if v.Name == "Refill" then
					val[#val + 1] = v
				end
			end
			return val
		end
		local function isPart(e)
			local ok, res = pcall(function()
				if e:IsA("BasePart") then
					return e.Position
				end
				if e:IsA("Model") then
					return e:GetPivot().Position
				end
				local part = e:FindFirstChildWhichIsA("BasePart", true)
				return part and part.Position or nil
			end)
			return ok and res or nil
		end
		local btn = {}
		local row = nil
		local function retry(d)
			if row ~= game.JobId then
				row = game.JobId
				btn = {}
			end
			for i, k in ipairs(d) do
				local parent = k.Parent and isPart(k)
				if parent then
					local val = false
					for i, v in ipairs(btn) do
						if (v - parent).Magnitude < 4 then
							val = true
							break
						end
					end
					if not val then
						btn[#btn + 1] = parent
					end
				end
			end
		end
		local function resolve(c)
			if row ~= game.JobId then
				return nil
			end
			local tmp, huge = nil, math.huge
			for i, v in ipairs(btn) do
				local val = (v - c).Magnitude
				if val < huge then
					tmp, huge = v, val
				end
			end
			return tmp
		end
		local function apply(b)
			local prev = ref and #ref > 0
			if prev then
				for i, v in ipairs(ref) do
					if not v.Parent then
						prev = false
						break
					end
				end
			end
			if not prev then
				ref = {}
				local unclimbable = workspace:FindFirstChild("Unclimbable")
				local objective = unclimbable and unclimbable:FindFirstChild("Objective")
				local waves = objective and objective:FindFirstChild("Waves")
				if waves then
					ref = walkDescendants(waves)
				end
				if #ref == 0 then
					local cur = workspace
					local tmp = val4[game.PlaceId]
					if tmp then
						local val = workspace
						for i, v in ipairs(tmp) do
							val = val and val:FindFirstChild(v)
						end
						if val then
							cur = val
						end
					end
					ref = walkDescendants(cur)
					if #ref == 0 and cur ~= workspace then
						ref = walkDescendants(workspace)
					end
				end
			end
			retry(ref)
			local tmp, huge = nil, math.huge
			for i, v in ipairs(ref) do
				local res = isPart(v)
				if res then
					local val = (res - b.Position).Magnitude
					if val < huge then
						tmp, huge = v, val
					end
				end
			end
			return tmp
		end
		local function isHrp()
			local char = LocalPlayer.Character
			local hrp = char and char:FindFirstChild("HumanoidRootPart")
			if not hrp then
				return false
			end
			ref = nil
			pcall(apply, hrp)
			state = game.JobId
			return true
		end
		task.spawn(function()
			while isAlive() do
				task.wait(0.5)
				if loop() and state ~= game.JobId and FarmModule.CanUseHere() then
					if slot == 0 then
						slot = os.clock()
					end
					if isHrp() or os.clock() - slot >= 6 then
						state = game.JobId
					end
				else
					slot = 0
				end
			end
		end)
		local function isRig()
			local char = LocalPlayer.Character
			return char and char:FindFirstChild("Rig_" .. LocalPlayer.Name)
		end
		local function findChild()
			local cur = FarmModule.ActorReloads and FarmModule.ActorReloads()
			if cur ~= nil then
				return cur
			end
			local res = isRig()
			local lowerTorso = res and res:FindFirstChild("LowerTorso")
			if not lowerTorso then
				return nil
			end
			local val, tmp = 0, 0
			for i, v in ipairs(lowerTorso:GetChildren()) do
				if v.Name:match("^Left_%d+$") then
					val = val + 1
					if not v:GetAttribute("Used") then
						tmp = tmp + 1
					end
				end
			end
			if val == 0 then
				return nil
			end
			return tmp
		end
		FarmModule.BladeSpare = findChild
		local function callback()
			if not (FarmModule.BladesEmpty and FarmModule.BladesEmpty()) then
				return false
			end
			local res = findChild()
			if res == 0 then
				return true
			end
			if res == nil then
				return (FarmModule.ReloadRejects or 0) >= 2 or (FarmModule.BladesEmptyFor and FarmModule.BladesEmptyFor() or 0) >= 5
			end
			return false
		end
		local function isAutoRefillsBlade()
			return Settings.AutoRefillsBlade and callback()
		end
		local function run()
			local res = FarmModule.SpearsLeft and FarmModule.SpearsLeft()
			if res ~= nil and res <= 0 then
				return true
			end
			return FarmModule.SpearStuck ~= nil and FarmModule.SpearStuck() == true
		end
		local function isAutoRefillsThunder()
			return Settings.AutoRefillsThunder and run()
		end
		local function getRefills()
			local refills = LocalPlayer:GetAttribute("Refills")
			if type(refills) == "number" then
				return refills
			end
			return nil
		end
		local function isRefillStandoff(x, t, a)
			local out = x + Vector3.new(0, 3, 0)
			local num = tonumber(Settings.RefillStandoff) or 0
			if num <= 0 then
				return out
			end
			local prev = a and tonumber(a.MaxActivationDistance) or 10
			num = math.clamp(num, 2, math.max(3, prev * 0.7))
			local obj = t and Vector3.new(t.X - x.X, 0, t.Z - x.Z) or Vector3.zero
			if obj.Magnitude < 1 then
				obj = Vector3.new(0, 0, 1)
			end
			obj = obj.Unit
			local oparams = OverlapParams.new()
			oparams.FilterType = Enum.RaycastFilterType.Exclude
			oparams.FilterDescendantsInstances = { LocalPlayer.Character }
			local cur
			for i, k in ipairs({ 0, 45, -45, 90, -90, 135, -135, 180 }) do
				local tmp = x + (CFrame.Angles(0, math.rad(k), 0) * obj) * num + Vector3.new(0, 3, 0)
				cur = cur or tmp
				local ok, res = pcall(function()
					return workspace:GetPartBoundsInRadius(tmp, 3, oparams)
				end)
				local val = false
				if ok and res then
					for i, v in ipairs(res) do
						if v.CanCollide then
							val = true
							break
						end
					end
				end
				if not val then
					return tmp
				end
			end
			return cur or out
		end
		local function update()
			local ok2, err = pcall(function()
				return game:GetService("ReplicatedStorage").Assets.Remotes:WaitForChild("POST", 5)
			end)
			if not ok2 or not err then
				panel = "POST remote not found"
				return false
			end
			local function step(opts)
				if type(fireproximityprompt) == "function" and pcall(fireproximityprompt, opts) then
					return true
				end
				return pcall(function()
					opts:InputHoldBegin()
					task.wait((opts.HoldDuration or 0) + 0.15)
					opts:InputHoldEnd()
				end)
			end
			local function handler(src)
				local val = (src and src.HoldDuration or 0) + 0.2
				local VirtualInputManager = game:GetService("VirtualInputManager")
				pcall(function()
					VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.R, false, game)
				end)
				task.wait(val)
				pcall(function()
					VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.R, false, game)
				end)
			end
			local function getPrompt(parent)
				local prompt = parent:FindFirstChildWhichIsA("ProximityPrompt", true)
				if not prompt and parent.Parent then
					prompt = parent.Parent:FindFirstChildWhichIsA("ProximityPrompt", true)
				end
				return prompt
			end
			local function isA(input, arg)
				local val = input and input.Parent
				if val and val:IsA("BasePart") then
					return val.Position
				end
				if val and val:IsA("Attachment") then
					return val.WorldPosition
				end
				return isPart(arg)
			end
			local buf = 800
			local list = 450
			local cfg = 2.0
			local copy = 0.5
			local function service(item, pos, obj)
				if Settings.RefillFar then
					pcall(function()
						item.AssemblyLinearVelocity = Vector3.zero
						item.CFrame = CFrame.new(pos)
					end)
					task.wait(0.1)
					return
				end
				local val = (item.Position - pos).Magnitude
				local n = math.clamp(val / (obj or buf), 0.1, 6)
				local ok, res = pcall(function()
					return game:GetService("TweenService")
						:Create(item, TweenInfo.new(n, Enum.EasingStyle.Linear), { CFrame = CFrame.new(pos) })
				end)
				if not ok or not res then
					pcall(function()
						item.CFrame = CFrame.new(pos)
					end)
					return
				end
				local RunService = game:GetService("RunService").Heartbeat:Connect(function()
					pcall(function()
						item.AssemblyLinearVelocity = Vector3.zero
					end)
				end)
				res:Play()
				local now = os.clock()
				while os.clock() - now < n + 0.3 and res.PlaybackState == Enum.PlaybackState.Playing and isAlive() do
					task.wait()
				end
				pcall(function()
					res:Cancel()
				end)
				RunService:Disconnect()
			end
			local UserInputService = game:GetService("UserInputService").TouchEnabled
			local entry = getRefills()
			local function helper()
				if not (isAutoRefillsBlade() or isAutoRefillsThunder()) then
					return true
				end
				local res = getRefills()
				return entry ~= nil and res ~= nil and res < entry
			end
			local function cb(key)
				local now = os.clock()
				while os.clock() - now < key do
					if helper() then
						return true
					end
					task.wait(0.2)
				end
				return helper()
			end
			local function streamAround(part)
				local prev = apply(part)
				if prev then
					local cur = isPart(prev)
					local tmp = resolve(part.Position)
					if
						cur
						and tmp
						and (tmp - cur).Magnitude > 15
						and (tmp - part.Position).Magnitude + 30 < (cur - part.Position).Magnitude
					then
						panel = "Loading nearer refill station"
						pcall(function()
							LocalPlayer:RequestStreamAroundAsync(tmp)
						end)
						for i = 1, 12 do
							task.wait(0.25)
							ref = nil
							local res = apply(part)
							local val = res and isPart(res)
							if val and (val - tmp).Magnitude <= 15 then
								return res
							end
						end
					end
					return prev
				end
				local res = resolve(part.Position)
				if not res then
					return nil
				end
				panel = "Loading refill station"
				pcall(function()
					LocalPlayer:RequestStreamAroundAsync(res)
				end)
				for i = 1, 24 do
					task.wait(0.25)
					prev = apply(part)
					if prev then
						return prev
					end
				end
				return nil
			end
			local STATION_FALLBACK = false
			for i = 1, val2 do
				local char = LocalPlayer.Character
				local hum = char and char:FindFirstChildOfClass("Humanoid")
				local node = char and char:FindFirstChild("HumanoidRootPart")
				if not (node and hum and hum.Health > 0) then
					break
				end
				local cf = node.CFrame
				local inst = streamAround(node)
				if not inst then
					panel = "Refill station not found"
					break
				end
				wrap(
					string.format(
						"reason | spears=%s stuck=%s bladeNeed=%s refills=%s mobile=%s station=%s",
						tostring(FarmModule.SpearsLeft and FarmModule.SpearsLeft()),
						tostring(FarmModule.SpearStuck and FarmModule.SpearStuck()),
						tostring(callback()),
						tostring(getRefills()),
						tostring(UserInputService),
						inst:GetFullName()
					)
				)
				local data = isA(getPrompt(inst), inst)
				local out = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
				local prev = out ~= nil and data ~= nil and (out.Position - data).Magnitude > acc
				if out and data then
					panel = ("Refilling (%d/%d) flying over the station"):format(i, val2)
					FarmModule.Refilling = true
					watch(data, 25)
					FarmModule.QuietForRemote(40)
					local stationPrompt = getPrompt(inst)
					local hoverDone = FarmModule.HoverRefill({
						remote = err,
						args = { "Attacks", "Reload", inst },
						stationPos = data,
						maxAct = stationPrompt and stationPrompt.MaxActivationDistance or nil,
						isDone = helper,
						log = wrap,
					})
					FarmModule.ReleaseClicks()
					if hoverDone then
						FarmModule.RefillDoneAt = os.clock()
						panel = "Refilled"
						wrap("ok | remote (hover)")
						FarmModule.Refilling = false
						unwatch()
						return true
					end
					unwatch()
				end
				if not STATION_FALLBACK then
					panel = "Remote refill failed, retrying"
					wrap(
						("remote refill failed attempt %d | far=%s refills=%s need=%s"):format(
							i,
							tostring(prev),
							tostring(getRefills()),
							tostring(isAutoRefillsBlade() or isAutoRefillsThunder())
						)
					)
					task.wait(0.3)
				else
				panel = ("Refilling (%d/%d) at station"):format(i, val2)
				local cur = getPrompt(inst)
				local tmp = cf
				local val = isA(cur, inst)
				FarmModule.Refilling = true
				watch(val, 14)
				if val then
					pcall(function()
						LocalPlayer:RequestStreamAroundAsync(val)
					end)
					for i = 1, 3 do
						local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
						if not hrp then
							break
						end
						service(hrp, isRefillStandoff(val, tmp.Position, cur))
						task.wait(0.3)
						if (hrp.Position - val).Magnitude <= 12 then
							break
						end
					end
					cur = getPrompt(inst) or cur
				end
				task.wait(1)
				if cur then
					step(cur)
				else
					handler(nil)
				end
				task.wait(0.4)
				pcall(function()
					Hub.Net.Fire(err, "Attacks", "Reload", inst)
				end)
				local res = cb(t0)
				if res then
					task.wait(cfg)
					res = helper()
				end
				if res then
					unwatch()
				end
				local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
				if hrp then
					service(hrp, tmp.Position, list)
				end
				task.wait(Settings.RefillFar and 0.15 or copy)
				FarmModule.Refilling = false
				if res then
					panel = "Refilled"
					wrap("ok | at station | prompt=" .. tostring(cur ~= nil))
					return true
				end
				unwatch()
				panel = "Refill failed, retrying"
				wrap(
					("failed attempt %d | prompt=%s refills=%s need=%s"):format(
						i,
						tostring(cur ~= nil),
						tostring(getRefills()),
						tostring(isAutoRefillsBlade() or isAutoRefillsThunder())
					)
				)
				end
			end
			unwatch()
			FarmModule.Refilling = false
			return false
		end
		local frame = "Off"
		FarmModule.WaveRefillStatus = function()
			return frame
		end
		local label = 10
		local kind = -999
		local function isWaves()
			local unclimbable = workspace:FindFirstChild("Unclimbable")
			local objective = unclimbable and unclimbable:FindFirstChild("Objective")
			return objective and objective:FindFirstChild("Waves")
		end
		local function applySetting()
			if Settings.AutoFarmThunder or Settings.UseThunderSpears then
				return run()
			end
			return callback()
		end
		local function getPrompt(fn)
			local prompt = fn:FindFirstChildWhichIsA("ProximityPrompt", true)
			if not prompt and fn.Parent then
				prompt = fn.Parent:FindFirstChildWhichIsA("ProximityPrompt", true)
			end
			return prompt
		end
		local function isA(opts, name)
			local val = opts and opts.Parent
			if val and val:IsA("BasePart") then
				return val.Position
			end
			if val and val:IsA("Attachment") then
				return val.WorldPosition
			end
			return isPart(name)
		end
		local mode = 1000
		local flag = 500
		local buf = 1.0
		local list = 0.5
		local function step(input, arg, src)
			if Settings.RefillFar then
				pcall(function()
					input.AssemblyLinearVelocity = Vector3.zero
					input.CFrame = arg
				end)
				task.wait(0.1)
				return
			end
			local val = (input.Position - arg.Position).Magnitude
			local n = math.clamp(val / (src or mode), 0.15, 8)
			local ok, res = pcall(function()
				return game:GetService("TweenService")
					:Create(input, TweenInfo.new(n, Enum.EasingStyle.Linear), { CFrame = arg })
			end)
			if not ok or not res then
				pcall(function()
					input.CFrame = arg
				end)
				return
			end
			local RunService = game:GetService("RunService").Heartbeat:Connect(function()
				pcall(function()
					input.AssemblyLinearVelocity = Vector3.zero
				end)
			end)
			res:Play()
			local now = os.clock()
			while os.clock() - now < n + 0.3 and res.PlaybackState == Enum.PlaybackState.Playing and isAlive() do
				task.wait()
			end
			pcall(function()
				res:Cancel()
			end)
			RunService:Disconnect()
		end
		local function handler(obj)
			if not obj then
				return nil
			end
			local text = tostring(obj.ObjectText or "") .. " " .. tostring(obj.ActionText or "")
			local found = text:match("(%d+)%s*/%s*%d+")
			return found and tonumber(found) or nil
		end
		local function helper(item)
			if type(fireproximityprompt) == "function" then
				if pcall(fireproximityprompt, item) then
					return
				end
			end
			pcall(function()
				item:InputHoldBegin()
				task.wait((item.HoldDuration or 0) + 0.15)
				item:InputHoldEnd()
			end)
		end
		local function service(key)
			local val = (key and key.HoldDuration or 0) + 0.2
			local VirtualInputManager = game:GetService("VirtualInputManager")
			pcall(function()
				VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.R, false, game)
			end)
			task.wait(val)
			pcall(function()
				VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.R, false, game)
			end)
		end
		local function isRefillFar()
			local cfg = isWaves()
			if not cfg then
				frame = "Not in wave mode"
				return false
			end
			local copy = walkDescendants(cfg)
			retry(copy)
			local function cb(part)
				local tmp, huge = nil, math.huge
				for i, v in ipairs(copy) do
					local parent = v.Parent and isPart(v)
					if parent then
						local val = (parent - part.Position).Magnitude
						if val < huge then
							tmp, huge = v, val
						end
					end
				end
				return tmp
			end
			local entry = nil
			pcall(function()
				entry = game:GetService("ReplicatedStorage").Assets.Remotes:FindFirstChild("POST")
			end)
			local node = false
			for j = 1, 3 do
				local char = LocalPlayer.Character
				local hum = char and char:FindFirstChildOfClass("Humanoid")
				local inst = char and char:FindFirstChild("HumanoidRootPart")
				if not (inst and hum and hum.Health > 0) then
					break
				end
				local cf = inst.CFrame
				copy = walkDescendants(isWaves() or cfg)
				retry(copy)
				local data = cb(inst)
				if not data then
					local res = resolve(inst.Position)
					if res and scan() then
						frame = "Loading refill station"
						pcall(function()
							LocalPlayer:RequestStreamAroundAsync(res)
						end)
						for i = 1, 12 do
							task.wait(0.25)
							copy = walkDescendants(isWaves() or cfg)
							data = cb(inst)
							if data then
								break
							end
						end
					end
					if res and not data then
						frame = "Going to refill area"
						FarmModule.Refilling = true
						watch(res, 10)
						pcall(function()
							LocalPlayer:RequestStreamAroundAsync(res)
						end)
						step(inst, CFrame.new(res + Vector3.new(0, 6, 0)))
						for i = 1, 12 do
							task.wait(0.25)
							copy = walkDescendants(isWaves() or cfg)
							data = cb(inst)
							if data then
								break
							end
						end
					end
				end
				if not data then
					frame = "Wave refill station not found"
					break
				end
				if j == 1 and entry then
					local res = isPart(data)
					local val = res ~= nil and (inst.Position - res).Magnitude > acc
					if not val or scan() then
						frame = val and "Refilling remote (far)" or "Refilling remote"
						watch(res, 25)
						FarmModule.Refilling = true
						FarmModule.QuietForRemote(40)
						if res then
							local wavePrompt = getPrompt(data)
							FarmModule.HoverRefill({
								remote = entry,
								args = { "Attacks", "Reload", data },
								stationPos = res,
								maxAct = wavePrompt and wavePrompt.MaxActivationDistance or nil,
								isDone = function()
									return not applySetting()
								end,
								log = wrap,
							})
						end
						FarmModule.ReleaseClicks()
						if not applySetting() then
							if val then
								check(true)
							end
							frame = "Refilled"
							wrap("wave refill ok | remote" .. (val and " (far)" or ""))
							unwatch()
							node = true
							break
						end
						unwatch()
						if val then
							check(false)
						end
					end
				end
				local out = getPrompt(data)
				local prev = isA(out, data)
				if not prev then
					frame = "Refill position not found"
					break
				end
				frame = ("Going to refill (%d/3)"):format(j)
				local cur = cf
				FarmModule.Refilling = true
				watch(prev, 14)
				pcall(function()
					LocalPlayer:RequestStreamAroundAsync(prev)
				end)
				for i = 1, 3 do
					local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
					if not hrp then
						break
					end
					step(hrp, CFrame.new(isRefillStandoff(prev, cur.Position, out)))
					task.wait(0.2)
					if (hrp.Position - prev).Magnitude <= 12 then
						break
					end
				end
				out = getPrompt(data) or out
				task.wait(1)
				frame = ("Refilling (%d/3)"):format(j)
				watch(prev, 14)
				local tmp = handler(out)
				wrap(
					string.format(
						"wave refill #%d via %s | prompt=%s Refills=%s | %s",
						j,
						j == 1 and "prompt" or (j == 2 and "key R" or "remote"),
						tostring(out ~= nil),
						tostring(LocalPlayer:GetAttribute("Refills")),
						data:GetFullName()
					)
				)
				if j == 1 then
					if out then
						helper(out)
					else
						service(nil)
					end
				elseif j == 2 then
					service(out)
				elseif entry then
					FarmModule.QuietForRemote(5.2)
					pcall(function()
						Hub.Net.Fire(entry, "Attacks", "Reload", data)
					end)
				end
				local now = os.clock()
				while os.clock() - now < 5 and applySetting() do
					task.wait(0.2)
				end
				local val = applySetting()
				local res = handler(out)
				if val and tmp ~= nil and res ~= nil and res < tmp then
					task.wait(2)
					val = applySetting()
				end
				if not val then
					task.wait(Settings.RefillFar and 0.3 or buf)
					val = applySetting()
				end
				if not val then
					unwatch()
				end
				local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
				if hrp then
					step(hrp, cur, flag)
				end
				task.wait(Settings.RefillFar and 0.15 or list)
				FarmModule.Refilling = false
				if not val then
					frame = "Refilled"
					node = true
					break
				end
				frame = "Refill failed, retrying"
			end
			unwatch()
			FarmModule.Refilling = false
			return node
		end
		task.spawn(function()
			local cur = nil
			local tmp = 0
			local val = nil
			while isAlive() do
				task.wait(0.4)
				if FarmModule.NpcBusy then
					val = val or os.clock()
					if os.clock() - val > 90 and Settings.AutoRefillWave and Hub.PlayOn() and applySetting() then
						wrap("wave refill: NpcBusy stuck on " .. tostring(FarmModule.NpcCurrent) .. " for 90s, releasing")
						pcall(function()
							FarmModule.NpcRelease()
						end)
						val = nil
					end
				else
					val = nil
				end
				local ok, err = pcall(function()
					if not (Settings.AutoRefillWave and Hub.PlayOn()) then
						frame = "Off"
						cur = nil
						tmp = 0
					elseif not FarmModule.CanUseHere() or not isWaves() then
						frame = "Waiting for wave mode"
						cur = nil
					elseif applySetting() then
						cur = cur or os.clock()
						if os.clock() - cur >= val3 and os.clock() - kind >= label and not FarmModule.NpcBusy then
							local res = isRefillFar()
							if res then
								tmp = 0
								kind = os.clock()
								cur = nil
							else
								tmp += 1
								if tmp >= 3 then
									kind = os.clock() - label + 30
									frame = ("Refill failed x%d (Refills=%s), retry in 30s"):format(
										tmp,
										tostring(LocalPlayer:GetAttribute("Refills"))
									)
									wrap(
										"wave refill failed x"
											.. tmp
											.. " Refills="
											.. tostring(LocalPlayer:GetAttribute("Refills"))
									)
								else
									kind = os.clock() - label + 3
								end
								cur = os.clock() - val3
							end
						end
					else
						cur = nil
						tmp = 0
						if frame ~= "Refilled" then
							frame = "Ready"
						end
					end
				end)
				if not ok then
					FarmModule.Refilling = false
					frame = "Error, retrying"
					kind = os.clock() - label + 3
					wrap("wave refill error: " .. tostring(err))
					task.wait(1)
				end
			end
		end)
		task.spawn(function()
			local tmp = 0
			while isAlive() do
				task.wait(1)
				if Settings.AutoRefillsBlade and os.clock() - tmp >= 3 then
					local val = FarmModule.BladesEmpty and FarmModule.BladesEmpty()
					local res = findChild()
					if val or res == 0 then
						tmp = os.clock()
						print(
							string.format(
								"[AZ AOTR v2][RefillCheck] empty=%s spare=%s need=%s refills=%s actorFresh=%s seg=%s rel=%s canUse=%s status=%s",
								tostring(val),
								tostring(res),
								tostring(isAutoRefillsBlade()),
								tostring(LocalPlayer:GetAttribute("Refills")),
								tostring(FarmModule.ActorActive and FarmModule.ActorActive()),
								tostring(LocalPlayer:GetAttribute("SH_Segments")),
								tostring(LocalPlayer:GetAttribute("SH_Reloads")),
								tostring(FarmModule.CanUseHere()),
								tostring(panel)
							)
						)
					end
				end
			end
		end)
		task.spawn(function()
			local tmp = nil
			while isAlive() do
				task.wait(0.4)
				if FarmModule.CanUseHere() and not (Settings.AutoRefillWave and Hub.PlayOn() and isWaves()) and (isAutoRefillsBlade() or isAutoRefillsThunder()) then
					tmp = tmp or os.clock()
					if os.clock() - tmp >= 0.5 and os.clock() - dst >= sorted then
						local val = getRefills()
						if val ~= nil and val <= 0 then
							panel = "No Refills left"
							tmp = os.clock() + 30
						else
							local okU, res = pcall(update)
							if not okU then
								wrap("refill error: " .. tostring(res))
								FarmModule.Refilling = false
								FarmModule.ReleaseClicks()
								FarmModule.RefillHooks = false
								unwatch()
								res = false
							end
							dst = os.clock() - (res and (sorted - 4) or (sorted - obj2))
							tmp = nil
						end
					end
				else
					tmp = nil
					if panel ~= "Idle" and not FarmModule.Refilling then
						panel = "Idle"
					end
				end
			end
		end)
		task.spawn(function()
			while isAlive() do
				task.wait(10)
				if
					(Settings.AutoRefillsBlade or Settings.AutoRefillsThunder or Settings.AutoRefillWave)
					and FarmModule.CanUseHere()
					and not FarmModule.Refilling
				then
					local char = LocalPlayer.Character
					local hrp = char and char:FindFirstChild("HumanoidRootPart")
					if hrp then
						ref = nil
						pcall(apply, hrp)
					end
				end
			end
		end)
	end
	do
		local obj2 = 14916516914
		local dst = 1.0
		local panel = 2.0
		local part = 1.5
		local set = 3.0
		local map = 4
		local count = 3
		local state = 12
		local slot = 2
		local ref = 12
		local btn = 20
		local row = 30
		local frame = 8
		local function apply(c)
			if FarmModule.SetRetryStatus then
				FarmModule.SetRetryStatus(c)
			end
		end
		local function callback()
			return not InLobby and game.PlaceId ~= obj2
		end
		local function run(text)
			local out = (text.Text or ""):gsub("<[^>]->", "")
			out = out:gsub("^%s+", ""):gsub("%s+$", "")
			return out
		end
		local function update(b)
			local val = b
			while val and val ~= PlayerGui do
				if val:IsA("GuiObject") and not val.Visible then
					return false
				end
				if val:IsA("ScreenGui") and not val.Enabled then
					return false
				end
				val = val.Parent
			end
			return b:IsA("GuiObject") and b.AbsoluteSize.X > 0 and b.AbsoluteSize.Y > 0
		end
		local kind, label = nil, 0
		local function isWalkDescendants()
			if kind and kind.Parent then
				return update(kind) and kind or nil
			end
			kind = nil
			if os.clock() - label < panel then
				return nil
			end
			label = os.clock()
			local val = 0
			for i, v in ipairs(PlayerGui:GetDescendants()) do
				val += 1
				if val % 800 == 0 then
					task.wait()
				end
				if (v:IsA("TextLabel") or v:IsA("TextButton")) and run(v):upper() == "MISSION COMPLETED" then
					kind = v
					return update(v) and v or nil
				end
			end
			return nil
		end
		FarmModule.CompleteScreenShown = function()
			return isWalkDescendants() ~= nil
		end
		local function walkDescendants(x, a)
			local parent = x.Parent
			for i = 1, 8 do
				if not parent or parent == PlayerGui then
					break
				end
				for i, v in ipairs(parent:GetDescendants()) do
					if
						(v:IsA("TextLabel") or v:IsA("TextButton"))
						and run(v):upper():match(a)
						and update(v)
					then
						return v
					end
				end
				parent = parent.Parent
			end
			return nil
		end
		local function isA(t)
			if t:IsA("GuiButton") then
				return t
			end
			local parent = t.Parent
			for i = 1, 3 do
				if not parent or parent == PlayerGui then
					break
				end
				if parent:IsA("GuiButton") then
					return parent
				end
				parent = parent.Parent
			end
			local bhXAbsolutePosition = t.AbsolutePosition + t.AbsoluteSize / 2
			local val, huge = nil, math.huge
			for i, v in ipairs(PlayerGui:GetDescendants()) do
				if v:IsA("GuiButton") and update(v) then
					local bieAbsolutePosition, bieAbsoluteSize = v.AbsolutePosition, v.AbsoluteSize
					if
						bhXAbsolutePosition.X >= bieAbsolutePosition.X
						and bhXAbsolutePosition.X <= bieAbsolutePosition.X + bieAbsoluteSize.X
						and bhXAbsolutePosition.Y >= bieAbsolutePosition.Y
						and bhXAbsolutePosition.Y <= bieAbsolutePosition.Y + bieAbsoluteSize.Y
					then
						local bigX = bieAbsoluteSize.X * bieAbsoluteSize.Y
						if bigX < huge then
							val, huge = v, bigX
						end
					end
				end
			end
			return val
		end
		local function isFirstAncestorOfClass(fn, k)
			local res = isA(fn)
			if not res then
				return false, "clickable not found"
			end
			local val = (k - 1) % 3 + 1
			if val == 1 and type(firesignal) ~= "function" then
				val = 2
			end
			if val == 1 then
				pcall(firesignal, res.Activated)
				pcall(firesignal, res.MouseButton1Click)
			elseif val == 2 then
				local gui = res:FindFirstAncestorOfClass("ScreenGui")
				local guiInset = (gui and gui.IgnoreGuiInset) and Vector2.zero or GuiService2:GetGuiInset()
				local bilAbsolutePosition = res.AbsolutePosition + res.AbsoluteSize / 2 + guiInset
				pcall(function()
					VirtualInputManager2:SendMouseMoveEvent(bilAbsolutePosition.X, bilAbsolutePosition.Y, game)
					task.wait(0.05)
					VirtualInputManager2:SendMouseButtonEvent(bilAbsolutePosition.X, bilAbsolutePosition.Y, 0, true, game, 0)
					task.wait(0.06)
					VirtualInputManager2:SendMouseButtonEvent(bilAbsolutePosition.X, bilAbsolutePosition.Y, 0, false, game, 0)
				end)
			else
				pcall(function()
					GuiService2.SelectedObject = res
				end)
				task.wait(0.1)
				pcall(function()
					VirtualInputManager2:SendKeyEvent(true, Enum.KeyCode.Return, false, game)
					task.wait(0.05)
					VirtualInputManager2:SendKeyEvent(false, Enum.KeyCode.Return, false, game)
				end)
				task.wait(0.1)
				pcall(function()
					GuiService2.SelectedObject = nil
				end)
			end
			return true, "method " .. val
		end
		local mode = nil
		local function isPOST()
			if not mode or not mode.Parent then
				local ok, res = pcall(function()
					return game:GetService("ReplicatedStorage").Assets.Remotes:WaitForChild("POST", 5)
				end)
				mode = ok and res or nil
			end
			if not mode then
				return false, "remote not found"
			end
			return pcall(function()
				Hub.Net.Fire(mode, "Functions", "Teleport")
			end)
		end
		function FarmModule.RefreshRetry()
			if FarmModule.SetRetry then
				FarmModule.SetRetry(Settings.RetryDone)
			end
		end
		function FarmModule.ResetRetry()
			Settings.RetryDone = 0
			scheduleRefresh()
			FarmModule.RefreshRetry()
		end
		function FarmModule.OnAutoRetry(name)
			if not name and Settings.RetryDone ~= 0 then
				FarmModule.ResetRetry()
			end
		end
		local function step(opts)
			if Settings[opts] then
				Settings[opts] = false
				scheduleRefresh()
				local toggles = FarmModule.Toggles and FarmModule.Toggles[opts]
				if toggles then
					pcall(function()
						toggles.Value = false
					end)
				end
			end
		end
		function FarmModule.OnAutoLeave(src)
			if src then
				step("AutoLeaveWhenRetryComplete")
			end
		end
		function FarmModule.OnAutoLeaveWhenRetryComplete(arg)
			if arg then
				step("AutoLeave")
			end
		end
		if not callback() and Settings.RetryDone ~= 0 then
			Settings.RetryDone = 0
			scheduleRefresh()
		end
		FarmModule.RefreshRetry()
		task.spawn(function()
			local buf, flag = nil, nil
			local copy, cfg, list = 0, 0, false
			local node, entry = 0, 0
			local inst = nil
			local function handler()
				buf, flag = nil, nil
				copy, cfg, list = 0, 0, false
				node, entry = 0, 0
				inst = nil
			end
			local function helper(obj, input)
				inst = "leave"
				if node >= slot and entry > 0 and os.clock() - entry >= btn then
					node = 0
				end
				if node >= slot or (node > 0 and os.clock() - entry < ref) then
					apply("Leave sent - waiting for the game")
					return
				end
				if not walkDescendants(obj, "^LEAVE") then
					apply("Leave button not found")
					return
				end
				node += 1
				entry = os.clock()
				apply("Leaving... (" .. input .. ")")
				local val, tmp = isPOST()
				if FarmModule.Debug then
					Hub.dbg("[AZ AOTR v2] Leave fired:", val, tmp)
				end
				if node >= 2 then
					local res = walkDescendants(obj, "^LEAVE")
					if res then
						pcall(isFirstAncestorOfClass, res, node)
					end
				end
				if val then
					apply("Leave sent (" .. input .. ")")
					if Settings.RetryDone ~= 0 then
						FarmModule.ResetRetry()
					end
				else
					apply("Leave failed: " .. tostring(tmp))
				end
			end
			local function applySetting(item)
				if Settings.AutoLeaveWhenRetryComplete then
					return ("%d/%d"):format(item, Settings.RetryAmount)
				end
				return tostring(item) .. " / endless"
			end
			local function azFindRetryButton(guiRoot)
				-- My (AOTR_GUI) retry finder: explicit path first, then fallback scan
				local okP, p = pcall(function()
					return Players.LocalPlayer.PlayerGui.Interface.Rewards.Main.Info.Main.Buttons.Retry
				end)
				if okP and p then return p end
				local roots = {}
				if guiRoot then roots[#roots+1] = guiRoot end
				local lp = Players.LocalPlayer
				local pg = lp and lp:FindFirstChild("PlayerGui")
				if pg then roots[#roots+1] = pg end
				for _, root in ipairs(roots) do
					for _, d in ipairs(root:GetDescendants()) do
						if d:IsA("TextButton") then
							local n = string.lower(d.Name)
							local t = string.lower((d.Text or ""))
							if n == "retry" or t == "retry" or t == "retornar" or t:find("retry",1,true) then
								return d
							end
						end
					end
				end
				-- final fallback: old scan by text pattern
				return walkDescendants(guiRoot or (Players.LocalPlayer and Players.LocalPlayer:FindFirstChild("PlayerGui")), "^RETRY")
			end

			local function azClickGui(btn)
				if not btn then return false end
				local clicked = false
				pcall(function()
					if typeof(firesignal) == "function" and btn.Activated then
						firesignal(btn.Activated)
						clicked = true
					end
				end)
				if not clicked then
					pcall(function()
						if typeof(getconnections) == "function" and btn.Activated then
							for _, c in ipairs(getconnections(btn.Activated)) do
								if c.Fire then c:Fire() clicked = true end
							end
						end
					end)
				end
				pcall(function()
					local cam = workspace.CurrentCamera
					local inset = game:GetService("GuiService"):GetGuiInset()
					local pos = btn.AbsolutePosition + (btn.AbsoluteSize / 2) + inset
					local vim = game:GetService("VirtualInputManager")
					vim:SendMouseButtonEvent(pos.X, pos.Y, 0, true, game, 0)
					task.wait(0.03)
					vim:SendMouseButtonEvent(pos.X, pos.Y, 0, false, game, 0)
					clicked = true
				end)
				return clicked
			end

			local function cb(key)
				if copy >= map and cfg > 0 and os.clock() - cfg >= state then
					copy = 0
				end
				if copy >= map or (copy > 0 and os.clock() - cfg < count) then
					apply("Retry sent - waiting for the game")
					return
				end
				local data = azFindRetryButton(key)
				if not data then
					apply("Retry button not found")
					return
				end
				local prev, out = run(data):match("(%d+)%s*/%s*(%d+)")
				prev, out = tonumber(prev), tonumber(out)
				if prev and out and prev >= out then
					apply("Retry vote already in")
					copy = map
					if cfg == 0 then
						cfg = os.clock()
					end
					return
				end
				copy += 1
				cfg = os.clock()
				apply("Clicking Retry... (" .. applySetting(Settings.RetryDone + (list and 0 or 1)) .. ")")
				local tmp = azClickGui(data)
				if FarmModule.Debug then
					Hub.dbg("[AZ AOTR v2] Retry click:", tmp, data and data:GetFullName())
				end
				-- also fire retry remote (my AOTR_GUI behavior)
				pcall(function()
					local rem = getRemote or postRemote
					if rem then callRemote(rem, "Functions", "Retry", "Add") end
				end)
				if not tmp then
					apply("Retry click failed: no click method")
					return
				end
				task.wait(1)
				local res = azFindRetryButton(key)
				local found = res and tonumber((tostring(run(res)):match("(%d+)%s*/%s*%d+")))
				local val = (not res) or (found and prev and found > prev)
				if val then
					copy = map
					if not list then
						list = true
						Settings.RetryDone += 1
						scheduleRefresh()
						FarmModule.RefreshRetry()
					end
					apply("Retry clicked (" .. applySetting(Settings.RetryDone) .. ")")
				else
					apply("Click not registered - trying another method")
				end
			end
			while isAlive() do
				task.wait(dst)
				if not (Settings.AutoRetry or Settings.AutoLeave or Settings.AutoLeaveWhenRetryComplete) then
					handler()
					apply("Off")
				elseif not callback() then
					handler()
					apply("Not available in the lobby / menu")
				else
					local res = isWalkDescendants()
					if not res then
						flag = flag or os.clock()
						if os.clock() - flag >= set then
							handler()
						end
						if not buf then
							if Settings.AutoRetry then
								apply("Waiting for the mission to finish (" .. applySetting(Settings.RetryDone) .. ")")
							else
								apply("Waiting for the mission to finish")
							end
						end
					else
						flag = nil
						buf = buf or os.clock()
						if os.clock() - buf < part then
							apply("Mission completed - preparing")
						elseif inst == "leave" or Settings.AutoLeave then
							helper(res, "Auto Leave")
						elseif Settings.AutoRetry then
							if Settings.AutoLeaveWhenRetryComplete and Settings.RetryDone >= Settings.RetryAmount then
								helper(res, ("after %d matches"):format(Settings.RetryAmount))
							elseif Settings.AutoLeaveOnRetryBug and os.clock() - buf >= row then
								helper(res, "Retry stuck")
							else
								cb(res)
							end
						else
							apply("Auto Leave After X Matches needs Auto Retry")
						end
					end
				end
			end
		end)
	end
	do
		local entry = 0.5
		local node = 1.0
		local inst = 3.0
		local prev, out, data = nil, nil, false
		local tmp, cur = nil, nil
		FarmModule.FailSafeActive = false
		local function isFailSafeAt()
			local failSafeAt = Settings.FailSafeAt or 0
			return Settings.AutoFailSafe and failSafeAt > 0 and (Settings.Streak or 0) >= failSafeAt
		end
		local function cb(obj)
			if FarmModule.SetFailSafeStatus then
				FarmModule.SetFailSafeStatus(obj)
			end
		end
		local function applySetting(item)
			Settings.Streak = 0
			scheduleRefresh()
			FarmModule.RefreshStreak()
			FarmModule.FailSafeActive = false
			data = false
			cb("Streak reset (" .. item .. ")")
			if FarmModule.Debug then
				Hub.dbg("[AZ AOTR v2] Fail Safe: streak reset -", item)
			end
		end
		local function walkDescendants()
			local val = {}
			for i, v in ipairs(PlayerGui:GetDescendants()) do
				if v:IsA("TextLabel") and v.Visible and v.AbsoluteSize.X > 0 then
					local text = tostring(v.Text or ""):gsub("<[^>]->", ""):gsub("^%s+", ""):gsub("%s+$", "")
					if #text >= 4 and #text <= 40 and text:upper() == text and text:match("%a%a%a") then
						val[#val + 1] = text
					end
				end
			end
			Hub.out("[AZ AOTR v2][FailSafe] visible titles after death: " .. table.concat(val, " | "))
		end
		function FarmModule.OnFailSafeAt()
			FarmModule.RefreshStreak()
		end
		function FarmModule.OnAutoFailSafe(key)
			if not key then
				FarmModule.FailSafeActive = false
				cb("Off")
			end
		end
		local function getHum()
			local char = LocalPlayer.Character
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			if hum == tmp then
				return
			end
			if cur then
				pcall(function()
					cur:Disconnect()
				end)
				cur = nil
			end
			tmp = hum
			if hum then
				cur = hum.Died:Connect(function()
					if FarmModule.FailSafeActive then
						task.defer(walkDescendants)
						applySetting("lost on purpose")
					end
				end)
			end
		end
		task.spawn(function()
			while isAlive() do
				task.wait(entry)
				if not Settings.AutoFailSafe or (Settings.FailSafeAt or 0) <= 0 then
					FarmModule.FailSafeActive = false
					prev, out, data = nil, nil, false
					cb(Settings.AutoFailSafe and "Off (Fail Safe At = 0)" or "Off")
				elseif not FarmModule.CanUseHere() then
					FarmModule.FailSafeActive = false
					prev, out, data = nil, nil, false
					cb("Waiting for a match")
				else
					getHum()
					local val = FarmModule.CompleteScreenShown and FarmModule.CompleteScreenShown() or false
					if val then
						out = nil
						prev = prev or os.clock()
						FarmModule.FailSafeActive = false
						if not data and os.clock() - prev >= node then
							data = true
							Settings.Streak = (Settings.Streak or 0) + 1
							scheduleRefresh()
							FarmModule.RefreshStreak()
							if FarmModule.Debug then
								Hub.dbg("[AZ AOTR v2] Fail Safe: win counted, streak", Settings.Streak)
							end
						end
						cb(("Win streak %d / %d"):format(Settings.Streak or 0, Settings.FailSafeAt))
					else
						prev = nil
						out = out or os.clock()
						if os.clock() - out >= inst then
							data = false
						end
						local res = isFailSafeAt()
						FarmModule.FailSafeActive = res
						if res then
							cb("LOSING ON PURPOSE - standing still, waiting for a titan")
						else
							cb(("Win streak %d / %d"):format(Settings.Streak or 0, Settings.FailSafeAt))
						end
					end
				end
			end
			FarmModule.FailSafeActive = false
		end)
	end
	Hub.Guard("afk-farm-watchdog", function()
		local inst = { "Smart", "Blades", "Thunder Spears" }
		local data = 3
		local out = 120
		local prev = 60
		local tmp, cur = nil, {}
		local function cb(item, obj, input)
			if not obj then
				cur[item] = nil
				return false
			end
			cur[item] = cur[item] or os.clock()
			if os.clock() - cur[item] > input then
				cur[item] = nil
				return true
			end
			return false
		end
		task.spawn(function()
			while isAlive() do
				task.wait(1)
				pcall(function()
					if not Hub.FarmWantInit then
						Hub.FarmWantInit = true
						if Settings.AutoFarmSmart then
							Hub.FarmWant = 1
						elseif Settings.AutoFarm then
							Hub.FarmWant = 2
						elseif Settings.AutoFarmThunder then
							Hub.FarmWant = 3
						end
					end
					if not FarmModule.CanUseHere() then
						tmp = nil
						return
					end
					if cb("npc", FarmModule.NpcBusy == true, out) then
						Hub.say("Watchdog: NPC visit stuck, releasing")
						pcall(function()
							FarmModule.NpcRelease()
						end)
					end
					if cb("loot", FarmModule.LootBusy == true, prev) then
						Hub.say("Watchdog: crate looting stuck, releasing")
						FarmModule.LootBusy = false
					end
					if cb("refill", FarmModule.Refilling == true, prev) then
						Hub.say("Watchdog: refill stuck, releasing")
						FarmModule.Refilling = false
					end
					if FarmModule.PauseUntil and FarmModule.PauseUntil > os.clock() + 10 then
						FarmModule.PauseUntil = 0
					end
					local farmWant = Hub.FarmWant
					if not farmWant or Settings.AutoClearWave or Hub.QuestHold or FarmModule.FailSafeActive then
						tmp = nil
						return
					end
					if Settings.AutoFarm or Settings.AutoFarmThunder then
						tmp = nil
						return
					end
					if FarmModule.NpcBusy or FarmModule.LootBusy or FarmModule.Refilling then
						tmp = nil
						return
					end
					tmp = tmp or os.clock()
					if os.clock() - tmp < data then
						return
					end
					tmp = nil
					local function applySetting(key, val)
						Settings[key] = true
						local toggles = FarmModule.Toggles and FarmModule.Toggles[key]
						if toggles then
							pcall(function()
								toggles.Value = true
							end)
						end
						FarmModule.Fire(val, true)
					end
					if farmWant == 3 then
						applySetting("AutoFarmThunder", "OnAutoFarmThunder")
					else
						applySetting("AutoFarm", "OnAutoFarm")
					end
					scheduleRefresh()
					Hub.say("Watchdog: Auto Farm was off - turned back on (" .. tostring(inst[farmWant]) .. ")")
				end)
			end
		end)
	end)
	task.wait()
	local autoQuestTab = inGameSection:Tab({ Title = "Auto Quest", Icon = handler12("scrollFill", "checklist") })
	local data5 = autoQuestTab:PageSection({ Title = "Auto Quest [ Thunder Spear ]", Subtitle = "Core features and settings" })
	Hub.Guard("auto-quest-thunder", function()
		local res2 = data5:Form()
		local function refresh(val10, val11, val12)
			local res = res2:Row()
			res:Left():TitleStack({ Title = val10, Subtitle = val11 })
			Widgets.Link(
				res:Right():Toggle({
					Value = Settings[val12],
					ValueChanged = function(key, val)
						Settings[val12] = val and true or false
						scheduleRefresh()
					end,
				}),
				Settings,
				val12
			)
		end
		refresh("Enable", nil, "AutoQuestThunder")
		refresh(
			"Auto Quest [ Thunder Spear ] Round ( 1 )",
			"Round 1: stand on 3 watchtowers. Needs Prestige 1+, Lv 80+.",
			"AutoQuestThunderR1"
		)
		refresh(
			"Auto Quest [ Thunder Spear ] Round ( 2 )",
			"Round 2: carry 3 supply crates. Needs Prestige 1+, Lv 80+.",
			"AutoQuestThunderR2"
		)
		refresh(
			"Auto Quest [ Thunder Spear ] Round ( 3 )",
			"Round 3: plays 3 games, then stops. Needs Prestige 1+, Lv 80+.",
			"AutoQuestThunderR3"
		)
		local tbl2 = { text = nil, color = "yellow", where = nil }
		local function setQuestStatus(val8, val9)
			tbl2.text = val8
			tbl2.color = val9 or "yellow"
			tbl2.where = FarmModule.CanUseHere() and "match" or "lobby"
		end
		local RunService = game:GetService("RunService")
		local val7 = 300
		local val6 = 3
		local val5 = 14
		local val4 = 90
		local acc = 1.5
		local t0 = "AutoFarm"
		local sorted = 30
		local function isAutoQuestThunderR1()
			return isAlive() and Settings.AutoQuestThunderR1
		end
		local function getHum()
			local char = LocalPlayer.Character
			local hrp = char and char:FindFirstChild("HumanoidRootPart")
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			if hrp and hum and hum.Health > 0 then
				return hrp
			end
			return nil
		end
		local function draw(val2, val3)
			Settings[val2] = val3
			local toggles = FarmModule.Toggles and FarmModule.Toggles[val2]
			if toggles then
				pcall(function()
					toggles.Value = val3
				end)
			end
		end
		local function streamAround(pos2, target, key12)
			target = target or isAutoQuestThunderR1
			local val = getHum()
			if not val then
				return
			end
			pcall(function()
				LocalPlayer:RequestStreamAroundAsync(pos2, 0.5)
			end)
			local cf = CFrame.new(pos2) * val.CFrame.Rotation
			if key12 then
				task.wait(0.1)
				val = getHum()
				if not val then
					return
				end
				pcall(function()
					val.CFrame = cf
					val.AssemblyLinearVelocity = Vector3.zero
				end)
				return
			end
			local n = math.max((val.Position - pos2).Magnitude / val7, 0.1)
			local ok, res = pcall(function()
				return TweenService2:Create(val, TweenInfo.new(n, Enum.EasingStyle.Linear), { CFrame = cf })
			end)
			if not ok or not res then
				pcall(function()
					val.CFrame = cf
				end)
				return
			end
			local conn = RunService.Heartbeat:Connect(function()
				pcall(function()
					val.AssemblyLinearVelocity = Vector3.zero
				end)
			end)
			res:Play()
			local now = os.clock()
			while os.clock() - now < n + 0.3 and res.PlaybackState == Enum.PlaybackState.Playing and target() do
				task.wait()
			end
			pcall(function()
				res:Cancel()
			end)
			conn:Disconnect()
			if target() then
				pcall(function()
					val.CFrame = cf
				end)
			end
		end
		local function getPivot(model)
			local primary = model.PrimaryPart
			local pivot = primary and primary.Position or model:GetPivot().Position
			return pivot + Vector3.new(0, val5, 0)
		end
		local function getWatchTower(key11)
			return workspace:FindFirstChild("WatchTower_" .. key11, true)
		end
		local obj2 = { [1] = nil, [2] = nil, [3] = nil }
		local dst = "AZ_AOTR_v2/quest_towers.json"
		local panel = {}
		pcall(function()
			if type(isfile) == "function" and isfile(dst) then
				local data = HttpService2:JSONDecode(readfile(dst))
				for i = 1, val6 do
					local val = data[tostring(i)]
					if type(val) == "table" and tonumber(val[1]) and tonumber(val[2]) and tonumber(val[3]) then
						panel[i] = Vector3.new(val[1], val[2], val[3])
					end
				end
			end
		end)
		local function parse(key10)
			return obj2[key10] or panel[key10]
		end
		local function build(key8, key9)
			local ok, err = pcall(getPivot, key9)
			if not ok or not err then
				return
			end
			local cur = panel[key8]
			if cur and (cur - err).Magnitude < 2 then
				return
			end
			panel[key8] = err
			Hub.say(("Quest tower %d position: %.1f, %.1f, %.1f"):format(key8, err.X, err.Y, err.Z))
			pcall(function()
				if type(writefile) ~= "function" then
					return
				end
				if type(makefolder) == "function" and type(isfolder) == "function" and not isfolder("AZ_AOTR_v2") then
					makefolder("AZ_AOTR_v2")
				end
				local tmp = {}
				for i = 1, val6 do
					local val = panel[i]
					if val then
						tmp[tostring(i)] = { val.X, val.Y, val.Z }
					end
				end
				writefile(dst, HttpService2:JSONEncode(tmp))
			end)
		end
		local function send(key7)
			local now, tmp = os.clock(), false
			while isAutoQuestThunderR1() and FarmModule.CanUseHere() do
				for i = val6, key7 + 1, -1 do
					local res = getWatchTower(i)
					if res then
						build(i, res)
						return i, res
					end
				end
				local val = getWatchTower(key7)
				if val then
					build(key7, val)
					return key7, val
				end
				local res = parse(key7)
				if not res and not (getWatchTower(1) or getWatchTower(2) or getWatchTower(3)) then
					return nil
				end
				if res and (not tmp or os.clock() - now > 6) then
					tmp, now = true, os.clock()
					setQuestStatus(("Tower %d/%d: traveling to the hut"):format(key7, val6))
					streamAround(res, isAutoQuestThunderR1, true)
				else
					setQuestStatus(("Waiting for tower %d/%d"):format(key7, val6))
				end
				task.wait(0.5)
			end
			return nil
		end
		local function save(key6)
			local val = key6
			while val and val ~= PlayerGui do
				if val:IsA("GuiObject") and not val.Visible then
					return false
				end
				if val:IsA("ScreenGui") and not val.Enabled then
					return false
				end
				val = val.Parent
			end
			return true
		end
		local function isWalkDescendants()
			local ok, res = pcall(function()
				for i, v in ipairs(PlayerGui:GetDescendants()) do
					if v:IsA("TextLabel") and v.Text ~= "" then
						local key = v.Text:lower()
						if
							(key:find("escort supplies", 1, true) or key:find("mortal convoy", 1, true)) and save(
								v
							)
						then
							return true
						end
					end
				end
				return false
			end)
			return ok and res
		end
		local map, set = -math.huge, false
		local function collect(key5, inst3)
			if not inst3.Parent then
				return true
			end
			if key5 < val6 then
				return getWatchTower(key5 + 1) ~= nil
			end
			if os.clock() - map >= 1 then
				map = os.clock()
				set = isWalkDescendants()
			end
			return set
		end
		local text = false
		local function isGetPivot(part2, key4)
			local titans = workspace:FindFirstChild("Titans")
			if not (titans and part2) then
				return false
			end
			for i, v in ipairs(titans:GetChildren()) do
				if v:IsA("Model") then
					local hum = v:FindFirstChildOfClass("Humanoid")
					if hum and hum.Health > 0 then
						local val
						local hitboxes = v:FindFirstChild("Hitboxes")
						local hit = hitboxes and hitboxes:FindFirstChild("Hit")
						local nape = hit and hit:FindFirstChild("Nape")
						if nape and nape:IsA("BasePart") then
							val = nape.Position
						else
							local ok, res = pcall(function()
								return v:GetPivot().Position
							end)
							val = ok and res or nil
						end
						if val and (val - (key4 or part2.Position)).Magnitude <= val4 then
							return true
						end
					end
				end
			end
			return false
		end
		local function scan()
			FarmModule.TargetAnchor, FarmModule.TargetRadius = nil, nil
			if text then
				text = false
				draw("AutoFarm", false)
				local res = getHum()
				if res then
					pcall(function()
						res.AssemblyLinearVelocity = Vector3.zero
					end)
				end
			end
		end
		local function watch(key3, inst2)
			local conn = RunService.Heartbeat:Connect(function()
				if text then
					return
				end
				local res = getHum()
				if res then
					pcall(function()
						res.AssemblyLinearVelocity = Vector3.zero
					end)
				end
			end)
			map, set = -math.huge, false
			local cur = getPivot(inst2)
			while isAutoQuestThunderR1() and not collect(key3, inst2) do
				local tmp = getHum()
				if tmp and inst2.Parent and isGetPivot(tmp, cur) then
					setQuestStatus(("Tower %d/%d: titan close - killing it first"):format(key3, val6))
					text = true
					FarmModule.TargetAnchor, FarmModule.TargetRadius = cur, val4
					draw("AutoFarmThunder", false)
					draw("AutoFarm", true)
					local now, val = os.clock(), nil
					while isAutoQuestThunderR1() and text and not collect(key3, inst2) and os.clock() - now < sorted do
						local res = getHum()
						if res and isGetPivot(res, cur) then
							val = nil
						else
							val = val or os.clock()
						end
						if val and os.clock() - val >= acc then
							break
						end
						task.wait(0.2)
					end
					scan()
					if isAutoQuestThunderR1() and inst2.Parent and not collect(key3, inst2) then
						task.wait(0.1)
						streamAround(getPivot(inst2), isAutoQuestThunderR1, true)
						setQuestStatus(("Tower %d/%d: holding position"):format(key3, val6))
					end
				elseif tmp and inst2.Parent then
					local res = getPivot(inst2)
					local pos = tmp.Position - res
					if Vector3.new(pos.X, 0, pos.Z).Magnitude > 12 or math.abs(pos.Y) > 10 then
						streamAround(res, isAutoQuestThunderR1, true)
					end
				end
				task.wait(0.25)
			end
			scan()
			conn:Disconnect()
		end
		local function check()
			Hub.QuestHold = true
			local prev =
				{ AutoFarm = Settings.AutoFarm, AutoFarmThunder = Settings.AutoFarmThunder, AutoClearWave = Settings.AutoClearWave }
			for k, row in pairs(prev) do
				if row then
					draw(k, false)
				end
			end
			local cur = false
			local ok, err = pcall(function()
				local tmp = 1
				while tmp <= val6 do
					local res, val = send(tmp)
					if not (isAutoQuestThunderR1() and val and res) then
						return
					end
					tmp = res
					setQuestStatus(("Tower %d/%d: moving"):format(tmp, val6))
					streamAround(getPivot(val), isAutoQuestThunderR1, true)
					setQuestStatus(("Tower %d/%d: holding position"):format(tmp, val6))
					watch(tmp, val)
					if not isAutoQuestThunderR1() then
						return
					end
					tmp = tmp + 1
				end
				cur = true
				setQuestStatus("All towers done - escort started", "green")
			end)
			if not ok then
				Hub.dbg("[AZ AOTR v2][Quest R1]", err)
			end
			scan()
			local val = false
			for k, item in pairs(prev) do
				if item then
					val = true
				end
			end
			for i, v in pairs(prev) do
				if v then
					draw(i, true)
				end
			end
			if cur and not val and isAutoQuestThunderR1() then
				draw(t0, true)
				setQuestStatus("Escort: Auto Farm switched on", "green")
			end
			Hub.QuestHold = false
			return cur
		end
		local count = nil
		task.spawn(function()
			while isAlive() do
				task.wait(1)
				local res = FarmModule.CanUseHere()
				if not res then
					count = nil
				end
				if
					Settings.AutoQuestThunderR1
					and res
					and count ~= game.JobId
					and (getWatchTower(1) or getWatchTower(2) or getWatchTower(3) or parse(1))
				then
					local ok, err = pcall(check)
					if ok and err then
						count = game.JobId
						while isAutoQuestThunderR1() and FarmModule.CanUseHere() and getWatchTower(1) do
							task.wait(1)
						end
						if not parse(1) then
							count = nil
						end
					end
				end
			end
		end)
		local function isAutoQuestThunderR2()
			return isAlive() and Settings.AutoQuestThunderR2
		end
		local state = 3
		local slot = 3
		local vec = Vector3.new(92.71, 24.14, -306.95)
		local tbl = { spawnPos = nil, dropPos = nil, forcedRetry = false }
		Hub.QuestR2 = tbl
		local function getThunderSpearSupplies(key2)
			return workspace:FindFirstChild("ThunderSpear_Supplies" .. key2, true)
		end
		local function isPart(e)
			if not e then
				return nil
			end
			if e:IsA("BasePart") then
				return e.Position
			end
			if e:IsA("Attachment") then
				return e.WorldPosition
			end
			if e:IsA("Model") then
				local ok, res = pcall(function()
					return e:GetPivot()
				end)
				if ok and res then
					return res.Position
				end
			end
			local part = e:FindFirstChildWhichIsA("BasePart", true)
			return part and part.Position or nil
		end
		local function wrap(d)
			local val = d and d.Parent
			return isPart(val)
		end
		local function service(c)
			local val = false
			if type(fireproximityprompt) == "function" then
				val = pcall(fireproximityprompt, c)
			end
			if not val then
				pcall(function()
					c:InputHoldBegin()
					task.wait((c.HoldDuration or 0) + 0.15)
					c:InputHoldEnd()
				end)
			end
			local keyCode = Enum.KeyCode.E
			pcall(function()
				if c.KeyboardKeyCode ~= Enum.KeyCode.Unknown then
					keyCode = c.KeyboardKeyCode
				end
			end)
			local VirtualInputManager = game:GetService("VirtualInputManager")
			pcall(function()
				VirtualInputManager:SendKeyEvent(true, keyCode, false, game)
			end)
			task.wait((c.HoldDuration or 0) + 0.2)
			pcall(function()
				VirtualInputManager:SendKeyEvent(false, keyCode, false, game)
			end)
		end
		local function getPrompt(parent)
			if not parent then
				return nil
			end
			local prompt = parent:FindFirstChildWhichIsA("ProximityPrompt", true)
			if not prompt and parent.Parent then
				prompt = parent.Parent:FindFirstChildWhichIsA("ProximityPrompt", true)
			end
			return prompt
		end
		local ref = 12
		local btn = {}
		local function loop(b)
			if not btn[b] then
				local res = isPart(getThunderSpearSupplies(b))
				if res then
					btn[b] = res
				end
			end
			return btn[b]
		end
		local function retry(x, a)
			local function isA(inst)
				if inst:IsA("JointInstance") or inst:IsA("WeldConstraint") then
					local bnaPart0, bnaPart1 = inst.Part0, inst.Part1
					if bnaPart0 and bnaPart1 then
						return (bnaPart0:IsDescendantOf(x) and bnaPart1:IsDescendantOf(a))
							or (bnaPart1:IsDescendantOf(x) and bnaPart0:IsDescendantOf(a))
					end
				end
				return false
			end
			for i, k in ipairs(x:GetDescendants()) do
				if isA(k) then
					return true
				end
			end
			for i, v in ipairs(a:GetDescendants()) do
				if isA(v) then
					return true
				end
			end
			return false
		end
		local function isInsideOf(t)
			local char, cur = LocalPlayer.Character, getHum()
			local tmp = getThunderSpearSupplies(t)
			if not (char and cur and tmp and tmp.Parent) then
				return false
			end
			if tmp:IsDescendantOf(char) then
				return true
			end
			if retry(tmp, char) then
				return true
			end
			local res, val = isPart(tmp), btn[t]
			if res and val and (res - val).Magnitude > 4 and (res - cur.Position).Magnitude <= ref then
				return true
			end
			return false
		end
		local function walkDescendants(name, fn)
			local tmp, cur = nil, fn
			for i, v in ipairs(workspace:GetDescendants()) do
				if v:IsA("ProximityPrompt") and v.Enabled then
					local res = wrap(v)
					if res then
						local val = (res - name).Magnitude
						if val < cur then
							tmp, cur = v, val
						end
					end
				end
			end
			return tmp
		end
		local function resolve(opts)
			local prev = getThunderSpearSupplies(opts)
			if not prev then
				return false
			end
			local cur = loop(opts) or isPart(prev)
			if not cur then
				return false
			end
			streamAround(cur + Vector3.new(0, slot, 0), isAutoQuestThunderR2, true)
			for i = 1, 4 do
				if not isAutoQuestThunderR2() then
					return false
				end
				if isInsideOf(opts) then
					return true
				end
				prev = getThunderSpearSupplies(opts)
				if not prev then
					return false
				end
				local tmp = getPrompt(prev)
				if tmp then
					service(tmp)
				end
				local now = os.clock()
				while isAutoQuestThunderR2() and os.clock() - now < 2 do
					if isInsideOf(opts) then
						return true
					end
					task.wait(0.15)
				end
				local val = getHum()
				local res = isPart(getThunderSpearSupplies(opts))
				if val and res and (val.Position - res).Magnitude > 8 then
					streamAround(res + Vector3.new(0, slot, 0), isAutoQuestThunderR2, true)
				end
			end
			return false
		end
		local function apply(src)
			return src.R > 0.75 and src.G > 0.65 and src.B < 0.6
		end
		local function callback(arg)
			for i = 1, state do
				local val = btn[i]
				if val and (val - arg).Magnitude < 25 then
					return true
				end
			end
			return false
		end
		local function run(part)
			return part.Position - Vector3.new(0, part.Size.Y / 2, 0) + Vector3.new(0, slot, 0)
		end
		local function findChild()
			local char = LocalPlayer.Character
			local suppliesCircle = workspace:FindFirstChild("Supplies_Circle", true)
			if suppliesCircle then
				local val = {}
				if suppliesCircle:IsA("BasePart") then
					val[1] = suppliesCircle
				end
				for i, k in ipairs(suppliesCircle:GetDescendants()) do
					if k:IsA("BasePart") then
						val[#val + 1] = k
					end
				end
				for i, v in ipairs(val) do
					if not callback(v.Position) then
						return run(v), "Supplies_Circle"
					end
				end
			end
			for i, v in ipairs(workspace:GetDescendants()) do
				if
					v:IsA("BasePart")
					and v.Transparency < 1
					and (v.Size.X >= 15 or v.Size.Z >= 15)
					and apply(v.Color)
					and not (char and v:IsDescendantOf(char))
					and not callback(v.Position)
				then
					return run(v), "yellow:" .. v:GetFullName()
				end
			end
			return nil
		end
		function tbl.Dump()
			local val = {}
			local suppliesCircle = workspace:FindFirstChild("Supplies_Circle", true)
			val[#val + 1] = "Supplies_Circle: " .. (suppliesCircle and suppliesCircle:GetFullName() or "not found")
			if suppliesCircle then
				for i, v in ipairs(suppliesCircle:GetDescendants()) do
					if v:IsA("BasePart") then
						val[#val + 1] = ("  %s [%s] pos=%s size=%s color=%s transp=%.2f"):format(
							v:GetFullName(),
							v.ClassName,
							tostring(v.Position),
							tostring(v.Size),
							tostring(v.Color),
							v.Transparency
						)
					end
				end
			end
			for i, v in ipairs(workspace:GetDescendants()) do
				if
					v:IsA("BasePart")
					and v.Transparency < 1
					and (v.Size.X >= 15 or v.Size.Z >= 15)
					and apply(v.Color)
				then
					val[#val + 1] = ("yellow: %s pos=%s size=%s"):format(
						v:GetFullName(),
						tostring(v.Position),
						tostring(v.Size)
					)
				end
			end
			local joined = table.concat(val, "\n")
			Hub.out("[AZ AOTR v2][R2 dump]\n" .. joined)
			pcall(function()
				if setclipboard then
					setclipboard(joined)
				end
			end)
			return joined
		end
		local function update(input)
			local tmp = getThunderSpearSupplies(input)
			if not (tmp and tmp.Parent) then
				return true
			end
			local res, val = getHum(), isPart(tmp)
			if not (res and val) then
				return false
			end
			return (val - res.Position).Magnitude > ref + 3
		end
		local function step(obj)
			local val = vec
			if not val then
				return false
			end
			for i = 1, 3 do
				if not isAutoQuestThunderR2() then
					return false
				end
				streamAround(val, isAutoQuestThunderR2, true)
				local res = walkDescendants(val, 40)
				if res then
					service(res)
				end
				task.wait(1)
				streamAround(val + Vector3.new(30, 0, 0), isAutoQuestThunderR2, true)
				task.wait(0.3)
				if update(obj) then
					return true
				end
			end
			return false
		end
		local function handler()
			Hub.QuestHold = true
			local cur =
				{ AutoFarm = Settings.AutoFarm, AutoFarmThunder = Settings.AutoFarmThunder, AutoClearWave = Settings.AutoClearWave }
			for k, row in pairs(cur) do
				if row then
					draw(k, false)
				end
			end
			local tmp = false
			local ok, err = pcall(function()
				if not tbl.spawnPos then
					local res = getHum()
					if res then
						tbl.spawnPos = res.Position
					end
				end
				for j = 1, state do
					loop(j)
				end
				for i = 1, state do
					if not isAutoQuestThunderR2() then
						return
					end
					if getThunderSpearSupplies(i) then
						setQuestStatus(("Crate %d/%d: picking up"):format(i, state))
						local res = resolve(i)
						if not isAutoQuestThunderR2() then
							return
						end
						if res then
							setQuestStatus(("Crate %d/%d: delivering"):format(i, state))
							step(i)
						else
							Hub.say("Auto Quest Round (2): crate " .. i .. " pickup failed, skipping")
						end
					end
				end
				tmp = true
				setQuestStatus("All crates delivered", "green")
			end)
			if not ok then
				Hub.dbg("[AZ AOTR v2][Quest R2]", err)
			end
			local val = false
			for k, item in pairs(cur) do
				if item then
					val = true
				end
			end
			for i, v in pairs(cur) do
				if v then
					draw(i, true)
				end
			end
			if not val and isAutoQuestThunderR2() then
				draw("AutoFarm", true)
			end
			Hub.QuestHold = false
			return tmp
		end
		task.spawn(function()
			while isAlive() do
				task.wait(1)
				if Settings.AutoQuestThunderR2 then
					if not Settings.AutoRetry then
						tbl.forcedRetry = true
						draw("AutoRetry", true)
					end
				elseif tbl.forcedRetry then
					tbl.forcedRetry = false
					draw("AutoRetry", false)
				end
				if Settings.AutoQuestThunderR2 and FarmModule.CanUseHere() then
					if getThunderSpearSupplies(1) then
						local ok, err = pcall(handler)
						if ok and err then
							while isAutoQuestThunderR2() and getThunderSpearSupplies(1) do
								task.wait(1)
							end
							tbl.spawnPos, tbl.dropPos = nil, nil
							btn = {}
						end
					else
						tbl.spawnPos, tbl.dropPos = nil, nil
						btn = {}
						local res = getHum()
						if res then
							tbl.spawnPos = res.Position
						end
					end
				end
			end
		end)
		local row = 14916516914
		if game.PlaceId == row then
			local cfg, list, buf = "Outskirts", "Aberrant", "Skirmish"
			local entry, copy = 1, 80
			local node = 5
			local function helper(...)
				local res = selectCharacter()
				if not res then
					return false, "remote not found"
				end
				local packed = table.pack(...)
				local val, tmp, cur = false, false, nil
				task.spawn(function()
					tmp, cur = pcall(function()
						return Hub.Net.Invoke(res, table.unpack(packed, 1, packed.n))
					end)
					val = true
				end)
				local now = os.clock()
				while not val and os.clock() - now < 8 do
					task.wait(0.1)
				end
				if not val then
					return false, "timeout"
				end
				return tmp, cur
			end
			local function getLeader()
				local missions = ReplicatedStorage2:FindFirstChild("Missions")
				if not missions then
					return nil
				end
				for i, v in ipairs(missions:GetChildren()) do
					local leader = v:FindFirstChild("Leader")
					if leader and leader:IsA("ValueBase") and leader.Value == LocalPlayer.Name then
						return v
					end
				end
				return nil
			end
			local function cb(key)
				local ok, res = pcall(function()
					return key.Value
				end)
				if ok and type(res) == "string" then
					return (res:match("^%s*(%a+)") or ""):lower()
				end
				return nil
			end
			local function isPrestige()
				local val = tonumber(LocalPlayer:GetAttribute("Level"))
				local num = tonumber(LocalPlayer:GetAttribute("Prestige")) or 0
				return val ~= nil and val >= copy and num >= entry
			end
			task.spawn(function()
				local inst = nil
				local prev, out, data = nil, -math.huge, -math.huge
				local cur = false
				task.wait(4)
				while isAlive() do
					task.wait(0.5)
					if not Settings.AutoQuestThunderR1 or Settings.AutoQuestThunderR2 or Settings.AutoQuestThunderR3 then
						prev, cur = nil, false
					elseif not isPrestige() then
						prev = nil
						if not cur then
							cur = true
							Hub.say("Auto Quest Round (1): needs Prestige 1+ and Level 80+")
						end
					elseif Hub.Coord.Blocker(100) then
						prev = nil
						setQuestStatus("Waiting: " .. tostring(Hub.Coord.last))
					else
						cur = false
						local tmp = getLeader() or ((inst and inst.Parent) and inst or nil)
						if tmp and (tmp.Name ~= cfg or cb(tmp) ~= list:lower()) then
							helper("S_Missions", "Leave")
							inst, prev = nil, nil
							task.wait(0.8)
						elseif not tmp then
							if os.clock() - data >= 8 then
								data = os.clock()
								local res, val = helper(
									"S_Missions",
									"Create",
									{ Difficulty = list, Type = "Missions", Objective = buf, Name = cfg }
								)
								if res and val then
									inst = (typeof(val) == "Instance") and val or nil
									prev = os.clock() + node
									setQuestStatus("Room created - starting soon")
									Hub.say(
										"Auto Quest Round (1): room created ("
											.. cfg
											.. " / "
											.. list
											.. "), starting in "
											.. node
											.. "s"
									)
								else
									setQuestStatus("Create room failed - retrying")
									Hub.say("Auto Quest Round (1): create failed - " .. tostring(val))
								end
							end
						else
							if not prev then
								prev = os.clock() + node
							end
							if os.clock() >= prev and os.clock() - out >= 15 then
								out = os.clock()
								local res, val = helper("S_Missions", "Start")
								Hub.say(
									res and "Auto Quest Round (1): start sent"
										or ("Auto Quest Round (1): start failed - " .. tostring(val))
								)
								setQuestStatus(res and "Start sent - joining match" or "Start failed - retrying")
							end
						end
					end
				end
			end)
		end
		if game.PlaceId == 14916516914 then
			local cfg, list, buf = "Forest", "Aberrant", "Skirmish"
			local entry, copy = 1, 80
			local node = 5
			local function helper(...)
				local res = selectCharacter()
				if not res then
					return false, "remote not found"
				end
				local packed = table.pack(...)
				local val, tmp, cur = false, false, nil
				task.spawn(function()
					tmp, cur = pcall(function()
						return Hub.Net.Invoke(res, table.unpack(packed, 1, packed.n))
					end)
					val = true
				end)
				local now = os.clock()
				while not val and os.clock() - now < 8 do
					task.wait(0.1)
				end
				if not val then
					return false, "timeout"
				end
				return tmp, cur
			end
			local function getLeader()
				local missions = ReplicatedStorage2:FindFirstChild("Missions")
				if not missions then
					return nil
				end
				for i, v in ipairs(missions:GetChildren()) do
					local leader = v:FindFirstChild("Leader")
					if leader and leader:IsA("ValueBase") and leader.Value == LocalPlayer.Name then
						return v
					end
				end
				return nil
			end
			local function cb(key)
				local ok, res = pcall(function()
					return key.Value
				end)
				if ok and type(res) == "string" then
					return (res:match("^%s*(%a+)") or ""):lower()
				end
				return nil
			end
			local function isPrestige()
				local val = tonumber(LocalPlayer:GetAttribute("Level"))
				local num = tonumber(LocalPlayer:GetAttribute("Prestige")) or 0
				return val ~= nil and val >= copy and num >= entry
			end
			task.spawn(function()
				local inst = nil
				local prev, out, data = nil, -math.huge, -math.huge
				local cur = false
				task.wait(4)
				while isAlive() do
					task.wait(0.5)
					if not Settings.AutoQuestThunderR2 or Settings.AutoQuestThunderR3 then
						prev, cur = nil, false
					elseif not isPrestige() then
						prev = nil
						if not cur then
							cur = true
							Hub.say("Auto Quest Round (2): needs Prestige 1+ and Level 80+")
						end
					elseif Hub.Coord.Blocker(100) then
						prev = nil
						setQuestStatus("Waiting: " .. tostring(Hub.Coord.last))
					else
						cur = false
						local tmp = getLeader() or ((inst and inst.Parent) and inst or nil)
						if tmp and (tmp.Name ~= cfg or cb(tmp) ~= list:lower()) then
							helper("S_Missions", "Leave")
							inst, prev = nil, nil
							task.wait(0.8)
						elseif not tmp then
							if os.clock() - data >= 8 then
								data = os.clock()
								local res, val = helper(
									"S_Missions",
									"Create",
									{ Difficulty = list, Type = "Missions", Objective = buf, Name = cfg }
								)
								if res and val then
									inst = (typeof(val) == "Instance") and val or nil
									prev = os.clock() + node
									setQuestStatus("Room created - starting soon")
									Hub.say(
										"Auto Quest Round (2): room created ("
											.. cfg
											.. " / "
											.. list
											.. "), starting in "
											.. node
											.. "s"
									)
								else
									setQuestStatus("Create room failed - retrying")
									Hub.say("Auto Quest Round (2): create failed - " .. tostring(val))
								end
							end
						else
							if not prev then
								prev = os.clock() + node
							end
							if os.clock() >= prev and os.clock() - out >= 15 then
								out = os.clock()
								local res, val = helper("S_Missions", "Start")
								Hub.say(
									res and "Auto Quest Round (2): start sent"
										or ("Auto Quest Round (2): start failed - " .. tostring(val))
								)
								setQuestStatus(res and "Start sent - joining match" or "Start failed - retrying")
							end
						end
					end
				end
			end)
		end
		if game.PlaceId == 14916516914 then
			local mode, kind, label = "Utgard", "Aberrant", "Skirmish"
			local flag = "Nightmare"
			local list, buf = 1, 80
			local cfg = 5
			local function helper(...)
				local res = selectCharacter()
				if not res then
					return false, "remote not found"
				end
				local packed = table.pack(...)
				local val, tmp, cur = false, false, nil
				task.spawn(function()
					tmp, cur = pcall(function()
						return Hub.Net.Invoke(res, table.unpack(packed, 1, packed.n))
					end)
					val = true
				end)
				local now = os.clock()
				while not val and os.clock() - now < 8 do
					task.wait(0.1)
				end
				if not val then
					return false, "timeout"
				end
				return tmp, cur
			end
			local function getLeader()
				local missions = ReplicatedStorage2:FindFirstChild("Missions")
				if not missions then
					return nil
				end
				for i, v in ipairs(missions:GetChildren()) do
					local leader = v:FindFirstChild("Leader")
					if leader and leader:IsA("ValueBase") and leader.Value == LocalPlayer.Name then
						return v
					end
				end
				return nil
			end
			local function cb(key)
				local ok, res = pcall(function()
					return key.Value
				end)
				if ok and type(res) == "string" then
					return (res:match("^%s*(%a+)") or ""):lower()
				end
				return nil
			end
			local function isPrestige()
				local val = tonumber(LocalPlayer:GetAttribute("Level"))
				local num = tonumber(LocalPlayer:GetAttribute("Prestige")) or 0
				return val ~= nil and val >= buf and num >= list
			end
			task.spawn(function()
				local copy = nil
				local inst, node, entry = nil, -math.huge, -math.huge
				local data = false
				local out = false
				task.wait(4)
				while isAlive() do
					task.wait(0.5)
					if not Settings.AutoQuestThunderR3 then
						inst, data, out = nil, false, false
						if (Settings.QuestR3Played or 0) ~= 0 then
							Settings.QuestR3Played = 0
							scheduleRefresh()
						end
					elseif not isPrestige() then
						inst, out = nil, false
						if not data then
							data = true
							Hub.say("Auto Quest Round (3): needs Prestige 1+ and Level 80+")
						end
					elseif Hub.Coord.Blocker(100) then
						inst = nil
						setQuestStatus("Waiting: " .. tostring(Hub.Coord.last))
					else
						data = false
						local prev = getLeader() or ((copy and copy.Parent) and copy or nil)
						if prev and (prev.Name ~= mode or cb(prev) ~= kind:lower() or not out) then
							helper("S_Missions", "Leave")
							copy, inst, out = nil, nil, false
							task.wait(0.8)
						elseif not prev then
							if os.clock() - entry >= 8 then
								entry = os.clock()
								local tmp, cur = helper(
									"S_Missions",
									"Create",
									{ Difficulty = kind, Type = "Missions", Objective = label, Name = mode }
								)
								if tmp and cur then
									copy = (typeof(cur) == "Instance") and cur or nil
									task.wait(0.8)
									local res, val = helper("S_Missions", "Modify", flag)
									if res then
										out = true
										inst = os.clock() + cfg
										setQuestStatus("Room created - starting soon")
										Hub.say(
											"Auto Quest Round (3): room created ("
												.. mode
												.. " / "
												.. kind
												.. " / "
												.. flag
												.. "), starting in "
												.. cfg
												.. "s"
										)
									else
										Hub.say("Auto Quest Round (3): modifier failed - " .. tostring(val))
									end
								else
									setQuestStatus("Create room failed - retrying")
									Hub.say("Auto Quest Round (3): create failed - " .. tostring(cur))
								end
							end
						else
							if not inst then
								inst = os.clock() + cfg
							end
							if os.clock() >= inst and os.clock() - node >= 15 then
								node = os.clock()
								local res, val = helper("S_Missions", "Start")
								Hub.say(
									res and "Auto Quest Round (3): start sent"
										or ("Auto Quest Round (3): start failed - " .. tostring(val))
								)
								setQuestStatus(res and "Start sent - joining match" or "Start failed - retrying")
							end
						end
					end
				end
			end)
		end
		local frame = 3
		local label = false
		task.spawn(function()
			local val = nil
			while isAlive() do
				task.wait(1)
				if Settings.AutoQuestThunderR3 then
					if FarmModule.CanUseHere() then
						if not Settings.AutoRetry then
							label = true
							draw("AutoRetry", true)
						end
						if getHum() then
							local charSpawnAt = FarmModule.CharSpawnAt or 0
							if val == nil or charSpawnAt - val > 90 then
								val = charSpawnAt
								task.wait(3)
								if not (Settings.AutoFarm or Settings.AutoFarmThunder or Settings.AutoClearWave) then
									draw("AutoFarm", true)
								end
								Settings.QuestR3Played = (Settings.QuestR3Played or 0) + 1
								Hub.say("Auto Quest Round (3): game " .. Settings.QuestR3Played .. "/" .. frame)
								if Settings.QuestR3Played >= frame then
									Settings.QuestR3Played = 0
									Settings.AutoQuestThunderR3 = false
									Hub.say("Auto Quest Round (3): last game, Round 3 switched off")
									setQuestStatus("Round 3 done (3/3 games)", "green")
								end
								scheduleRefresh()
								pcall(Widgets.Refresh)
							end
						end
					end
				elseif label then
					label = false
					draw("AutoRetry", false)
				end
			end
		end)
		do
			local mode, kind = 80, 1
			local buf = Color3.fromRGB(255, 214, 10)
			local list = Color3.fromRGB(48, 209, 88)
			local cfg = res2:Row()
			cfg:Left():TitleStack({ Title = "Status" })
			local copy = cfg:Right():Label({ Text = "Off" })
			local data, inst, node, entry = nil, nil, nil, nil
			local function cb(flag)
				if flag == node then
					return
				end
				local ok = pcall(function()
					local res = invokeGuiButton(copy)
					if not res then
						error("label not ready")
					end
					if not data then
						data = res.TextColor3
					end
					if flag == "yellow" then
						res.TextColor3 = buf
					elseif flag == "green" then
						res.TextColor3 = list
					else
						res.TextColor3 = data
					end
				end)
				if ok then
					node = flag
				end
			end
			local function applySetting()
				if Settings.AutoQuestThunderR3 then
					return 3
				end
				if Settings.AutoQuestThunderR2 then
					return 2
				end
				if Settings.AutoQuestThunderR1 then
					return 1
				end
				return nil
			end
			task.spawn(function()
				while isAlive() do
					task.wait(0.4)
					local prev, out = "Off", "default"
					pcall(function()
						local cur = applySetting()
						if cur ~= entry then
							if cur then
								tbl2.text = nil
							end
							entry = cur
						end
						if not cur then
							if tbl2.color == "green" and tbl2.text then
								prev, out = tbl2.text, "green"
							end
							return
						end
						local res = FarmModule.CanUseHere()
						local tmp = nil
						if tbl2.text and tbl2.where == (res and "match" or "lobby") then
							tmp = tbl2.text
						end
						local questR3Played = Settings.QuestR3Played or 0
						if not tmp then
							if res then
								if cur == 3 then
									tmp = (questR3Played > 0) and ("Game %d/%d in progress"):format(questR3Played, frame)
										or "Starting game 1"
								elseif cur == 2 then
									tmp = "Waiting for supply crates"
								else
									tmp = "Waiting for watchtowers"
								end
							else
								local val = tonumber(LocalPlayer:GetAttribute("Level"))
								local num = tonumber(LocalPlayer:GetAttribute("Prestige")) or 0
								if not (val and val >= mode and num >= kind) then
									tmp = ("Needs Prestige %d+ and Level %d+ (you: Prestige %d, Level %s)"):format(
										kind,
										mode,
										num,
										tostring(val or "?")
									)
								else
									tmp = "Setting up room"
								end
							end
						end
						prev = ("Round %d | %s"):format(cur, tmp)
						if cur == 3 then
							prev = prev .. (" | Games %d/%d"):format(questR3Played, frame)
						end
						out = (tbl2.color == "green" and tmp == tbl2.text) and "green" or "yellow"
					end)
					if prev ~= inst then
						inst = prev
						pcall(function()
							copy.Text = prev
						end)
						node = nil
					end
					cb(out)
				end
			end)
		end
	end)
	task.wait()
	local autoSkillTab = inGameSection:Tab({ Title = "Auto Skill", Icon = handler12("sparklesFill", "starFill", "boltFill") })
	Hub.Guard("auto-skill", function()
		local UserInputService = game:GetService("UserInputService")
		local buf = { "Instant", "Hold" }
		local list = { Enum.KeyCode.One, Enum.KeyCode.Two, Enum.KeyCode.Three, Enum.KeyCode.Four, Enum.KeyCode.Five }
		for idx = 1, 5 do
			if not table.find(buf, Settings["AutoSkillMode" .. idx]) then
				Settings["AutoSkillMode" .. idx] = "Instant"
			end
		end
		local cfg = autoSkillTab:PageSection({
			Title = "Auto Skill",
			Subtitle = "Turn on Use Auto Skill, then pick slots 1-5. Instant = tap, Hold = hold.",
		})
		local copy = cfg:Form()
		local entry = copy:Row()
		entry:Left():TitleStack({ Title = "Skill Status", Subtitle = "Current action..." })
		local node = entry:Right():Label({ Text = "Off" })
		local inst = nil
		local function callback(flag)
			if flag == inst then
				return
			end
			inst = flag
			pcall(function()
				node.Text = tostring(flag)
			end)
		end
		local data = copy:Row()
		data:Left()
			:TitleStack({ Title = "Use Auto Skill", Subtitle = "Turn this ON first, then pick which slots to press below." })
		Widgets.Link(
			data:Right():Toggle({
				Value = Settings.AutoSkillOn and true or false,
				ValueChanged = function(key, val)
					Settings.AutoSkillOn = val and true or false
					scheduleRefresh()
				end,
			}),
			Settings,
			"AutoSkillOn"
		)
		local out = { "Slot 1", "Slot 2", "Slot 3", "Slot 4", "Slot 5" }
		local function run(e, key2, cb2, cb3)
			local cur = copy:Row()
			cur:Left():TitleStack({ Title = e, Subtitle = key2 })
			local function helper()
				local val = {}
				for i = 1, 5 do
					if cb2(i) then
						val[#val + 1] = i
					end
				end
				return val
			end
			local function cb(key)
				local res = type(key) == "table" and key or { key }
				local val = {}
				for v, k in ipairs(uiKey.ValidIndexes(res, 5)) do
					val[k] = true
				end
				for i = 1, 5 do
					cb3(i, val[i] and true or false)
				end
				scheduleRefresh()
			end
			local ok, err = pcall(function()
				return cur:Right():PopUpButton({
					Options = out,
					Maximum = 5,
					Value = helper(),
					ValueChanged = function(key, val)
						cb(val)
					end,
				})
			end)
			if ok and err then
				pcall(stylePullDown, err)
				Widgets.Add(function()
					pcall(function()
						err.Value = helper()
					end)
				end)
			else
				for i = 1, 5 do
					local tmp = copy:Row()
					tmp:Left():TitleStack({ Title = e .. " [ " .. i .. " ]", Subtitle = key2 })
					local res = tmp:Right():Toggle({
						Value = cb2(i) and true or false,
						ValueChanged = function(key, val)
							cb3(i, val and true or false)
							scheduleRefresh()
						end,
					})
					Widgets.Add(function()
						pcall(function()
							res.Value = cb2(i) and true or false
						end)
					end)
				end
			end
		end
		run("Enabled Slots", "Tick the skill slots (keys 1-5) to auto press.", function(d)
			return Settings["AutoSkill" .. d]
		end, function(b, c)
			Settings["AutoSkill" .. b] = c
		end)
		run("Hold Slots", "Tick slots to hold the key. Unticked slots are tapped (Instant).", function(a)
			return Settings["AutoSkillMode" .. a] == "Hold"
		end, function(t, x)
			Settings["AutoSkillMode" .. t] = x and "Hold" or "Instant"
		end)
		local function update(opts, fn, k)
			local cur = SliderLimits[k]
			local tmp = copy:Row()
			local res = tmp:Left():TitleStack({ Title = opts(Settings[k]), Subtitle = fn })
			Widgets.Link(
				tmp:Right():Slider({
					Minimum = cur[1],
					Maximum = cur[2],
					Value = Settings[k],
					ValueChanged = function(key, val)
						local n = math.clamp(math.floor(val + 0.5), cur[1], cur[2])
						Settings[k] = n
						pcall(function()
							res.Title = opts(n)
						end)
						scheduleRefresh()
					end,
				}),
				Settings,
				k,
				function(key, val)
					pcall(function()
						res.Title = opts(val)
					end)
				end
			)
		end
		update(function(src)
			return "Hold Time ( " .. src .. "s )"
		end, "How long the key is held in Hold mode.", "AutoSkillHoldTime")
		update(function(arg)
			return "Press Delay ( " .. arg .. "s )"
		end, "Wait before pressing the same slot again.", "AutoSkillDelay")
		local function step()
			if not Settings.AutoSkillOn then
				return false
			end
			for i = 1, 5 do
				if Settings["AutoSkill" .. i] then
					return true
				end
			end
			return false
		end
		local function isHum()
			if not FarmModule.CanUseHere() then
				return false, "Not available in the lobby / menu"
			end
			if UserInputService:GetFocusedTextBox() then
				return false, "Typing in chat - paused"
			end
			local char = LocalPlayer.Character
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			if not hum or hum.Health <= 0 then
				return false, "Waiting for your character"
			end
			if FarmModule.CompleteScreenShown and FarmModule.CompleteScreenShown() then
				return false, "Mission completed - paused"
			end
			return true
		end
		local function isA(input)
			local val = input
			while val and val ~= PlayerGui do
				if val:IsA("ScreenGui") then
					local name = val.Name
					return name:find("Smooth", 1, true) ~= nil or name:find("Cascade", 1, true) ~= nil
				end
				val = val.Parent
			end
			return false
		end
		local function walkDescendants(obj)
			for i, v in ipairs(PlayerGui:GetDescendants()) do
				if
					v:IsA("GuiButton")
					and v.Visible
					and v.AbsoluteSize.X > 0
					and v.AbsoluteSize.Y > 0
					and not isA(v)
				then
					local key = v.Name:lower()
					local res = key:find("skill") or key:find("ability") or key:find("slot")
					if res and key:find(tostring(obj), 1, true) then
						return v
					end
				end
			end
			return nil
		end
		local function handler(size, secs)
			local bsOAbsolutePosition = size.AbsolutePosition + size.AbsoluteSize / 2
			local pick = math.random(100000, 999999)
			pcall(function()
				VirtualInputManager2:SendTouchEvent(pick, 0, bsOAbsolutePosition.X, bsOAbsolutePosition.Y)
			end)
			if secs then
				task.wait(secs)
			else
				task.wait(0.06)
			end
			pcall(function()
				VirtualInputManager2:SendTouchEvent(pick, 2, bsOAbsolutePosition.X, bsOAbsolutePosition.Y)
			end)
		end
		local function helper(item, cb)
			local val = list[item]
			if Settings["AutoSkillMode" .. item] == "Hold" then
				pcall(function()
					VirtualInputManager2:SendKeyEvent(true, val, false, game)
				end)
				local now = os.clock()
				while os.clock() - now < Settings.AutoSkillHoldTime and isAlive() and cb() and isHum() do
					task.wait(0.1)
				end
				pcall(function()
					VirtualInputManager2:SendKeyEvent(false, val, false, game)
				end)
			else
				pcall(function()
					VirtualInputManager2:SendKeyEvent(true, val, false, game)
					task.wait(0.06)
					VirtualInputManager2:SendKeyEvent(false, val, false, game)
				end)
			end
		end
		local function isAutoSkillOn(key, target)
			target = target or function()
				return Settings.AutoSkillOn and Settings["AutoSkill" .. key]
			end
			local brqTouchEnabled = UserInputService.TouchEnabled and not UserInputService.MouseEnabled
			if brqTouchEnabled then
				local res = walkDescendants(key)
				if res then
					handler(res, Settings["AutoSkillMode" .. key] == "Hold" and Settings.AutoSkillHoldTime or nil)
					return
				end
			end
			helper(key, target)
		end
		local prev = copy:Row()
		prev:Left()
			:TitleStack({
				Title = "Use Skill",
				Subtitle = "Press the ticked slots once now (test). Needs Use Auto Skill ON.",
			})
		local cur = false
		prev:Right():Button({
			Label = "Use Skill",
			Callback = function()
				if cur then
					return
				end
				if not Settings.AutoSkillOn then
					callback("Turn on Use Auto Skill first")
					return
				end
				local tmp = false
				for j = 1, 5 do
					if Settings["AutoSkill" .. j] then
						tmp = true
						break
					end
				end
				if not tmp then
					callback("Pick a slot in Enabled Slots first")
					return
				end
				local res, val = isHum()
				if not res then
					callback(val)
					return
				end
				cur = true
				task.spawn(function()
					for i = 1, 5 do
						if Settings["AutoSkill" .. i] and isAlive() and isHum() then
							callback("Use Skill: slot " .. i)
							pcall(isAutoSkillOn, i, function()
								return Settings.AutoSkillOn
							end)
							task.wait(0.15)
						end
					end
					cur = false
				end)
			end,
		})
		local tmp = { 0, 0, 0, 0, 0 }
		task.spawn(function()
			while isAlive() do
				task.wait(0.25)
				if not Settings.AutoSkillOn then
					callback("Off - turn on Use Auto Skill")
				elseif not step() then
					callback("On - pick a slot in Enabled Slots")
				else
					local res, val = isHum()
					if not res then
						callback(val)
					else
						callback("Waiting for next press...")
						for i = 1, 5 do
							if Settings.AutoSkillOn and Settings["AutoSkill" .. i] and os.clock() >= tmp[i] then
								callback("Using slot " .. i .. " (" .. Settings["AutoSkillMode" .. i] .. ")")
								pcall(isAutoSkillOn, i)
								tmp[i] = os.clock() + Settings.AutoSkillDelay
								task.wait(0.15)
								if not isHum() then
									break
								end
							end
						end
					end
				end
			end
		end)
	end)
	local lobbySection = MacUI.Components.Section(Window, { Title = "Lobby", Disclosure = false })
	task.wait()
	local lobbyTab = lobbySection:Tab({ Title = "Lobby", Icon = handler12("cubeFill", "shippingboxFill", "cube") })
	do
		local part = lobbyTab:PageSection({
			Title = "Auto Claim",
			Subtitle = "Claims ready rewards. Open Quests / Achievements to refresh.",
		})
		local set = part:Form()
		local map = set:Row()
		map:Left():TitleStack({ Title = "Claim Status", Subtitle = "Rewards claimed since the script started." })
		local text = map:Right():Label({ Text = "Idle" })
		local function parse(key3)
			pcall(function()
				text.Text = tostring(key3)
			end)
		end
		local function build(d, e, key2)
			local res = set:Row()
			res:Left():TitleStack({ Title = d, Subtitle = e })
			Widgets.Link(
				res:Right():Toggle({
					Value = Settings[key2],
					ValueChanged = function(key, val)
						Settings[key2] = val and true or false
						scheduleRefresh()
					end,
				}),
				Settings,
				key2
			)
		end
		build("Auto Claim Main Quests", "Automatically claim the main quests.", "AutoClaimMain")
		build("Auto Claim Side Quests", "Automatically claim the side quests.", "AutoClaimSide")
		build("Auto Claim Achievements", "Automatically claim achievements.", "AutoClaimAchievements")
		build("Auto Claim Weekly Quests", "Automatically claim the weekly quests.", "AutoClaimWeekly")
		build("Auto Claim Daily Quests", "Automatically claim the daily quests.", "AutoClaimDaily")
		build("Auto Open Pages", "Opens Achievements when the red ! shows, claims, then closes.", "AutoOpenPages")
		build("Auto Close Daily Rewards", "Closes the Daily Rewards popup in the lobby.", "AutoCloseDailyReward")
		do
			local tbl = { tries = 0, blockedUntil = 0, logged = false }
			function tbl.Title()
				for i, v in ipairs(PlayerGui:GetDescendants()) do
					if isTextWidget(v) and stripRichText(v):find("^DAILY REWARDS") and findGuiAncestor(v) then
						return v
					end
				end
				return nil
			end
			function tbl.LooksLikeClose(name)
				local key = name.Name:lower()
				if
					key:find("close", 1, true)
					or key:find("exit", 1, true)
					or key:find("cancel", 1, true)
					or key == "x"
				then
					return true
				end
				if isTextWidget(name) then
					local res = stripRichText(name)
					if res == "X" or res == "×" then
						return true
					end
				end
				return false
			end
			function tbl.FindClose(inst)
				local parent = inst.Parent
				for i = 1, 8 do
					if not parent or parent == PlayerGui then
						break
					end
					for i, v in ipairs(parent:GetDescendants()) do
						if v:IsA("GuiButton") and findGuiAncestor(v) and tbl.LooksLikeClose(v) then
							return v
						end
						if
							v:IsA("GuiObject")
							and not v:IsA("GuiButton")
							and v.Name:lower():find("close", 1, true)
							and findGuiAncestor(v)
						then
							local guiButton = v:FindFirstChildWhichIsA("GuiButton", true)
							if guiButton and findGuiAncestor(guiButton) then
								return guiButton
							end
						end
					end
					parent = parent.Parent
				end
				local cur = inst
				while cur.Parent and cur.Parent ~= PlayerGui and not cur.Parent:IsA("ScreenGui") do
					cur = cur.Parent
				end
				local currentCamera = workspace.CurrentCamera
				local obj = currentCamera and currentCamera.ViewportSize or Vector2.new(1920, 1080)
				local val, tmp = nil, -1
				for i, v in ipairs(cur:GetDescendants()) do
					if v:IsA("GuiButton") and findGuiAncestor(v) then
						local btUAbsolutePosition, btUAbsoluteSize = v.AbsolutePosition, v.AbsoluteSize
						if
							btUAbsoluteSize.X <= 130
							and btUAbsoluteSize.Y <= 130
							and btUAbsolutePosition.Y < obj.Y * 0.25
							and btUAbsolutePosition.X > obj.X * 0.5
							and btUAbsolutePosition.X > tmp
						then
							val, tmp = v, btUAbsolutePosition.X
						end
					end
				end
				return val
			end
			function tbl.Press(size)
				pcall(function()
					GuiService2.SelectedObject = size
				end)
				task.wait(0.15)
				pcall(function()
					VirtualInputManager2:SendKeyEvent(true, Enum.KeyCode.Return, false, game)
					task.wait(0.05)
					VirtualInputManager2:SendKeyEvent(false, Enum.KeyCode.Return, false, game)
				end)
				task.wait(0.6)
				if not tbl.Title() then
					return true
				end
				pcall(function()
					if type(firesignal) == "function" then
						firesignal(size.MouseButton1Click)
						firesignal(size.Activated)
					end
				end)
				task.wait(0.6)
				if not tbl.Title() then
					return true
				end
				pcall(function()
					local gui = size:FindFirstAncestorOfClass("ScreenGui")
					local guiInset = (gui and gui.IgnoreGuiInset) and Vector2.zero or GuiService2:GetGuiInset()
					local btXAbsolutePosition = size.AbsolutePosition + size.AbsoluteSize / 2 + guiInset
					VirtualInputManager2:SendMouseButtonEvent(btXAbsolutePosition.X, btXAbsolutePosition.Y, 0, true, game, 0)
					task.wait(0.05)
					VirtualInputManager2:SendMouseButtonEvent(btXAbsolutePosition.X, btXAbsolutePosition.Y, 0, false, game, 0)
				end)
				task.wait(0.6)
				pcall(function()
					if GuiService2.SelectedObject == size then
						GuiService2.SelectedObject = nil
					end
				end)
				return tbl.Title() == nil
			end
			task.spawn(function()
				while isAlive() do
					task.wait(1.2)
					if Settings.AutoCloseDailyReward and InLobby and os.clock() >= tbl.blockedUntil and not data9 then
						local ok, err = pcall(function()
							local res = tbl.Title()
							if not res then
								tbl.tries = 0
								tbl.logged = false
								return
							end
							local close = tbl.FindClose(res)
							if not close then
								if not tbl.logged then
									tbl.logged = true
									Hub.say(
										"Daily Rewards is open but its close (X) button was not found: "
											.. res:GetFullName()
									)
								end
								return
							end
							Hub.say("Closing Daily Rewards via " .. close:GetFullName())
							parse("Closing Daily Rewards popup...")
							if tbl.Press(close) then
								tbl.tries = 0
								parse("Daily Rewards popup closed")
							else
								tbl.tries += 1
								if tbl.tries >= 3 then
									tbl.tries = 0
									tbl.blockedUntil = os.clock() + 15
									parse("Could not close Daily Rewards, retrying in 15s")
								end
							end
						end)
						if not ok then
							Hub.out("[AZ AOTR v2] auto close daily rewards: " .. tostring(err))
						end
					end
				end
			end)
		end
		local count = 5
		local state = 300
		local slot = 1.2
		local ref = 25
		local btn = 300
		local row = nil
		local function send()
			if row and row.Parent then
				return row
			end
			row = selectCharacter()
			return row
		end
		local frame =
			{ Main = "AutoClaimMain", Side = "AutoClaimSide", Weekly = "AutoClaimWeekly", Daily = "AutoClaimDaily" }
		local function getInterface()
			return PlayerGui:FindFirstChild("Interface")
		end
		local function save()
			local tmp = {}
			local val = getInterface() and getInterface():FindFirstChild("Quests")
			if not val then
				return tmp
			end
			for i, v in ipairs(val:GetDescendants()) do
				if v.Name == "Button" and v:IsA("GuiObject") then
					local ok, res = pcall(function()
						local parent = v.Parent
						if not (parent and parent.Name == "Claim" and parent.Visible) then
							return nil
						end
						local tag, category = v:GetAttribute("Tag"), v:GetAttribute("Category")
						if tag == nil or category == nil then
							return nil
						end
						return { tag = tostring(tag), category = tostring(category), inst = v }
					end)
					if ok and res then
						tmp[#tmp + 1] = res
					end
				end
			end
			return tmp
		end
		local function isFindChild()
			local tmp = {}
			local val = getInterface()
			local achievements = val and val:FindFirstChild("Achievements")
			local list = achievements and achievements:FindFirstChild("List")
			list = list and list:FindFirstChild("Inner")
			if not list then
				return tmp
			end
			for i, v in ipairs(list:GetChildren()) do
				local ok, res = pcall(function()
					local num = tonumber(v.Name)
					if not num or num == 99 then
						return nil
					end
					local inner = v:FindFirstChild("Inner")
					local aState = inner and inner:FindFirstChild("A_State")
					local title = aState and aState:FindFirstChild("Title")
					if aState and aState.Visible and title and title.Text == "CLAIM" then
						return { id = num, inst = v }
					end
					return nil
				end)
				if ok and res then
					tmp[#tmp + 1] = res
				end
			end
			return tmp
		end
		local label = setmetatable({}, { __mode = "k" })
		local function collect(c)
			return os.clock() - (label[c] or -math.huge) >= state
		end
		local function scan(b, ...)
			label[b] = os.clock()
			local val = send()
			if not val then
				return false
			end
			local packed = table.pack(...)
			local ok, res = pcall(function()
				return Hub.Net.Invoke(val, table.unpack(packed, 1, packed.n))
			end)
			return ok and res ~= nil
		end
		local kind = { Main = 0, Side = 0, Weekly = 0, Daily = 0, Ach = 0 }
		local function check()
			parse(
				("Main %d · Side %d · Weekly %d · Daily %d · Ach %d"):format(
					kind.Main,
					kind.Side,
					kind.Weekly,
					kind.Daily,
					kind.Ach
				)
			)
		end
		local function wrap()
			if not getInterface() then
				parse("Waiting for the game UI...")
				return
			end
			local tmp, cur = 0, 0
			local autoClaimMain = Settings.AutoClaimMain or Settings.AutoClaimSide or Settings.AutoClaimWeekly or Settings.AutoClaimDaily
			if autoClaimMain then
				for i, v in ipairs(save()) do
					local val = frame[v.category]
					if val and Settings[val] and isAlive() and cur < ref and collect(v.inst) then
						cur += 1
						if scan(v.inst, "Functions", "Quest", v.tag, v.category) then
							kind[v.category] += 1
							tmp += 1
						end
						task.wait(slot)
					end
				end
			end
			if Settings.AutoClaimAchievements then
				for i, v in ipairs(isFindChild()) do
					if Settings.AutoClaimAchievements and isAlive() and cur < ref and collect(v.inst) then
						cur += 1
						if scan(v.inst, "S_Achievements", "Claim", v.id) then
							kind.Ach += 1
							tmp += 1
						end
						task.wait(slot)
					end
				end
			end
			if tmp > 0 or cur > 0 then
				check()
			end
		end
		local mode = -math.huge
		local function loop()
			if not Settings.AutoClaimDaily then
				return
			end
			if os.clock() - mode < btn then
				return
			end
			mode = os.clock()
			local val = send()
			if not val then
				return
			end
			for i = 1, 3 do
				if not (isAlive() and Settings.AutoClaimDaily) then
					return
				end
				local ok, res = pcall(function()
					return Hub.Net.Invoke(val, "Functions", "Quest", "Daily " .. i, "Daily")
				end)
				if ok and res ~= nil then
					kind.Daily += 1
				end
				task.wait(slot)
			end
			check()
		end
		local flag = 60
		local buf = false
		local copy, cfg = -math.huge, -math.huge
		local entry = {}
		local node = {}
		local tbl = { Q_1 = "Main", Q_2 = "Side" }
		local function isAutoClaimMain()
			return Settings.AutoClaimMain or Settings.AutoClaimSide or Settings.AutoClaimWeekly or Settings.AutoClaimDaily
		end
		local function retry(size)
			local currentCamera = workspace.CurrentCamera
			if not currentCamera then
				return true
			end
			local bvuAbsolutePosition = size.AbsolutePosition + size.AbsoluteSize / 2
			local bvvViewportSize = currentCamera.ViewportSize
			return bvuAbsolutePosition.X >= 0 and bvuAbsolutePosition.Y >= 0 and bvuAbsolutePosition.X <= bvvViewportSize.X and bvuAbsolutePosition.Y <= bvvViewportSize.Y
		end
		local function resolve(a)
			if not a then
				return false
			end
			local ok, res = pcall(function()
				if not findGuiAncestor(a) then
					return false
				end
				if a:IsA("CanvasGroup") and a.GroupTransparency >= 0.95 then
					return false
				end
				return retry(a)
			end)
			return ok and res or false
		end
		local function isAchievements()
			local res = getInterface()
			return res and res:FindFirstChild("Achievements")
		end
		local function isQuests()
			local res = getInterface()
			return res and res:FindFirstChild("Quests")
		end
		local function apply()
			return resolve(isAchievements())
		end
		local function callback()
			return resolve(isQuests())
		end
		local function run()
			local res = findByPath("Interface.Topbar.Main.Icons.Achievements.New")
			return res ~= nil and res:IsA("GuiObject") and res.Visible
		end
		local function findChild()
			local tmp = {}
			local val = isQuests()
			local main = val and val:FindFirstChild("Main")
			local quests = main and main:FindFirstChild("Quests")
			if not quests then
				return tmp
			end
			for i, v in ipairs(quests:GetChildren()) do
				if v:IsA("CanvasGroup") then
					local ok, res = pcall(function()
						local inner = v:FindFirstChild("Inner")
						local title = inner and inner:FindFirstChild("Title")
						local new = title and title:FindFirstChild("New")
						return {
							name = v.Name,
							new = (new ~= nil and new:IsA("GuiObject") and new.Visible) and true or false,
							interact = inner and inner:FindFirstChild("Interact"),
						}
					end)
					if ok and res then
						tmp[#tmp + 1] = res
					end
				end
			end
			return tmp
		end
		local function getQuests()
			local res = isQuests()
			local main = res and res:FindFirstChild("Main")
			local details = main and main:FindFirstChild("Details")
			local quests = details and details:FindFirstChild("Quests")
			local val, tmp = 0, nil
			if quests then
				for i, v in ipairs(quests:GetChildren()) do
					if v:IsA("CanvasGroup") then
						val += 1
						tmp = tmp or v
					end
				end
			end
			return val, tmp
		end
		local function getGuiButton()
			local res = isQuests()
			local close = res and res:FindFirstChild("Close")
			if not close then
				return nil
			end
			if close:IsA("GuiButton") then
				return close
			end
			return close:FindFirstChildWhichIsA("GuiButton", true)
		end
		local function update(fn, t, x)
			pcall(function()
				GuiService2.SelectedObject = fn
			end)
			task.wait(0.15)
			pcall(function()
				VirtualInputManager2:SendKeyEvent(true, Enum.KeyCode.Return, false, game)
				task.wait(0.05)
				VirtualInputManager2:SendKeyEvent(false, Enum.KeyCode.Return, false, game)
			end)
			local now = os.clock()
			local val = false
			while os.clock() - now < (x or 3) do
				task.wait(0.25)
				if t() then
					break
				end
				if not val and os.clock() - now > 1.2 then
					val = true
					pcall(function()
						if type(firesignal) == "function" then
							firesignal(fn.MouseButton1Click)
							firesignal(fn.Activated)
						end
					end)
				end
			end
			pcall(function()
				if GuiService2.SelectedObject == fn then
					GuiService2.SelectedObject = nil
				end
			end)
			return t()
		end
		local function isInner()
			local res = isAchievements()
			local list = res and res:FindFirstChild("List")
			return list and list:FindFirstChild("Inner")
		end
		local function isWalkChildren()
			local res = isInner()
			if not res then
				return false
			end
			for i, v in ipairs(res:GetChildren()) do
				if tonumber(v.Name) then
					return true
				end
			end
			return false
		end
		local function step()
			local val = {}
			local res = isInner()
			if not res then
				return val
			end
			for i, v in ipairs(res:GetChildren()) do
				if v:IsA("GuiObject") and not tonumber(v.Name) then
					local inner = v:FindFirstChild("Inner")
					local icon = inner and inner:FindFirstChild("Icon")
					local new = icon and icon:FindFirstChild("New")
					local interact = v:FindFirstChild("Interact")
					if inner and icon and interact and interact:IsA("GuiButton") then
						val[#val + 1] = {
							name = v.Name,
							new = (new ~= nil and new:IsA("GuiObject") and new.Visible) and true or false,
							interact = interact,
						}
					end
				end
			end
			return val
		end
		local function isA(name)
			local res = findByPath("Interface.Achievements.Top.Achievements_Close")
			if not (res and res:IsA("GuiButton")) then
				return false
			end
			update(res, name, 3)
			return true
		end
		local function handler()
			return (not apply()) or (not isWalkChildren())
		end
		local function helper()
			if buf then
				return
			end
			if not (Settings.AutoOpenPages and Settings.AutoClaimAchievements) then
				return
			end
			if not run() then
				entry = {}
				return
			end
			if apply() and isWalkChildren() then
				return
			end
			local cur = 0
			for i, k in ipairs(step()) do
				if k.new then
					if not entry[k.name] then
						cur += 1
					end
				else
					entry[k.name] = nil
				end
			end
			if cur == 0 then
				return
			end
			if os.clock() - copy < flag then
				return
			end
			local tmp = findByPath("Interface.Topbar.Main.Icons.Achievements")
			if not (tmp and tmp:IsA("GuiButton") and findGuiAncestor(tmp)) then
				return
			end
			buf = true
			copy = os.clock()
			local ok, err = pcall(function()
				local res = apply()
				parse("Achievement badge! Opening page...")
				local function cb()
					if not apply() then
						update(tmp, apply, 3)
					end
					local now = os.clock()
					while os.clock() - now < 3 and #step() == 0 and not isWalkChildren() do
						task.wait(0.3)
					end
					return apply()
				end
				if not cb() then
					parse("Achievements page did not open")
					return
				end
				for i = 1, 5 do
					if not (isAlive() and Settings.AutoOpenPages and Settings.AutoClaimAchievements) then
						break
					end
					if isWalkChildren() then
						isA(handler)
						task.wait(0.4)
					end
					if not cb() then
						break
					end
					local val = nil
					for i, v in ipairs(step()) do
						if v.new and not entry[v.name] then
							val = v
							break
						end
					end
					if not val then
						break
					end
					entry[val.name] = true
					update(val.interact, isWalkChildren, 3)
					task.wait(0.6)
					wrap()
					isA(handler)
					task.wait(0.4)
				end
				if not res and apply() then
					if isWalkChildren() then
						isA(handler)
						task.wait(0.4)
					end
					if apply() then
						isA(function()
							return not apply()
						end)
					end
				end
			end)
			buf = false
			if not ok then
				parse("Auto open failed: " .. tostring(err))
			end
		end
		local function isAutoOpenPages()
			if buf then
				return
			end
			if not (Settings.AutoOpenPages and isAutoClaimMain()) then
				return
			end
			local data = {}
			for i, k in ipairs(findChild()) do
				if k.new then
					local tmp = tbl[k.name]
					local val
					if tmp then
						val = Settings[frame[tmp]]
					else
						val = isAutoClaimMain()
					end
					if val and not node[k.name] then
						data[#data + 1] = k
					end
				else
					node[k.name] = nil
				end
			end
			if #data == 0 then
				return
			end
			if os.clock() - cfg < flag then
				return
			end
			local out = findByPath("Interface.Topbar.Main.Categories.Quests.Interact")
			if not (out and out:IsA("GuiButton") and findGuiAncestor(out)) then
				return
			end
			buf = true
			cfg = os.clock()
			local ok, err = pcall(function()
				local prev = callback()
				parse("Quest badge! Opening page...")
				if not prev then
					update(out, callback, 3)
				end
				if not callback() then
					parse("Quests page did not open")
					return
				end
				task.wait(0.5)
				for i, v in ipairs(data) do
					if not (isAlive() and Settings.AutoOpenPages) then
						break
					end
					node[v.name] = true
					if v.interact and v.interact.Parent then
						local tmp, cur = getQuests()
						update(v.interact, function()
							local res, val = getQuests()
							return res > 0 and (res ~= tmp or val ~= cur)
						end, 3)
						task.wait(0.6)
						wrap()
					end
				end
				if not prev and callback() then
					local res = getGuiButton()
					if res then
						update(res, function()
							return not callback()
						end, 3)
					else
						parse("Quests page left open (close button not found)")
					end
				end
			end)
			buf = false
			if not ok then
				parse("Auto open failed: " .. tostring(err))
			end
		end
		task.spawn(function()
			while isAlive() do
				pcall(wrap)
				pcall(helper)
				pcall(isAutoOpenPages)
				pcall(loop)
				task.wait(count)
			end
		end)
		local dEV = Hub.DEV
		if dEV then
			local inst = set:Row()
			inst:Left():TitleStack({
				Title = "Copy Claim Debug",
				Subtitle = "Open Quests, click each category, then Achievements, then Copy.",
			})
			local data = inst:Right():Button({ Label = "Copy", Callback = function() end })
			debounce(data, function()
				local out = {}
				local function walkTowers(opts)
					out[#out + 1] = tostring(opts)
				end
				local function cb(arg, src)
					local tmp = {}
					if arg then
						for i, v in ipairs(arg:GetChildren()) do
							tmp[#tmp + 1] = v.Name .. ":" .. v.ClassName
						end
					end
					table.sort(tmp)
					if src and #tmp > src then
						local val = #tmp
						tmp = { table.unpack(tmp, 1, src) }
						tmp[#tmp + 1] = ("...(+%d)"):format(val - src)
					end
					return table.concat(tmp, ", ")
				end
				local prev = getInterface()
				walkTowers("Interface found: " .. tostring(prev ~= nil))
				if prev then
					walkTowers("Interface children: " .. cb(prev, 60))
					local cur = prev:FindFirstChild("Quests")
					walkTowers("Interface.Quests found: " .. tostring(cur ~= nil))
					if cur then
						walkTowers("Quests children: " .. cb(cur, 30))
						local main = cur:FindFirstChild("Main")
						walkTowers("Quests.Main children: " .. cb(main, 30))
						local tmp = main and main:FindFirstChild("Quests")
						if tmp then
							for i, v in ipairs(tmp:GetChildren()) do
								if v:IsA("CanvasGroup") then
									local val = "?"
									pcall(function()
										val = tostring(v.Inner.Title.New.Visible)
									end)
									local inner = v:FindFirstChild("Inner") and v.Inner:FindFirstChild("Interact")
									walkTowers(
										("  category card %s | New(claimable)=%s | Interact=%s"):format(
											v.Name,
											val,
											inner and inner.ClassName or "none"
										)
									)
								end
							end
						end
						local details = main and main:FindFirstChild("Details")
						local quests = details and details:FindFirstChild("Quests")
						local val = 0
						if quests then
							for i, v in ipairs(quests:GetChildren()) do
								if v:IsA("CanvasGroup") then
									val += 1
								end
							end
						end
						walkTowers("Quest cards currently built: " .. val)
						local res = save()
						walkTowers("Claim buttons showing in Quests: " .. #res)
						for i, v in ipairs(res) do
							walkTowers(("  tag=%s category=%s"):format(v.tag, v.category))
						end
					end
					local achievements = prev:FindFirstChild("Achievements")
					walkTowers("Interface.Achievements found: " .. tostring(achievements ~= nil))
					if achievements then
						walkTowers("Achievements children: " .. cb(achievements, 30))
						local list = achievements:FindFirstChild("List") and achievements.List:FindFirstChild("Inner")
						walkTowers("Achievement items built: " .. (list and #list:GetChildren() or 0))
						local res = isFindChild()
						walkTowers("CLAIM items showing in Achievements: " .. #res)
						for i = 1, math.min(#res, 15) do
							walkTowers("  id " .. res[i].id)
						end
					end
					local res = findByPath("Interface.Topbar.Main.Icons.Achievements.New")
					walkTowers("Topbar Achievements 'New' flag: " .. (res and tostring(res.Visible) or "n/a"))
					local topbar = prev:FindFirstChild("Topbar")
					if topbar then
						walkTowers("Topbar children: " .. cb(topbar, 20))
						local main = topbar:FindFirstChild("Main")
						walkTowers("Topbar.Main children: " .. cb(main, 40))
						local icons = main and main:FindFirstChild("Icons")
						walkTowers("Topbar.Main.Icons children: " .. cb(icons, 40))
						for i, v in ipairs(topbar:GetDescendants()) do
							if v.Name == "New" and v:IsA("GuiObject") then
								walkTowers(
									("  badge %s | Visible=%s"):format(
										v:GetFullName():gsub("^.-Interface%.", ""),
										tostring(v.Visible)
									)
								)
							end
						end
					end
					local function walkChildren(model, key, item, obj, input)
						if key > item or #obj >= input then
							return
						end
						for i, v in ipairs(model:GetChildren()) do
							if #obj >= input then
								return
							end
							obj[#obj + 1] = string.rep("  ", key) .. v.Name .. ":" .. v.ClassName
							walkChildren(v, key + 1, item, obj, input)
						end
					end
					if achievements and achievements:FindFirstChild("Top") then
						local val = {}
						walkChildren(achievements.Top, 1, 3, val, 60)
						walkTowers("Achievements.Top tree:")
						for i, v in ipairs(val) do
							walkTowers(v)
						end
					end
				end
				do
					local res = getInterface()
					if res then
						walkTowers("Achievements page open (script's view): " .. tostring(apply()))
						local achievements = res:FindFirstChild("Achievements")
						if achievements and achievements:IsA("CanvasGroup") then
							walkTowers(
								("Achievements.Visible=%s GroupTransparency=%.2f"):format(
									tostring(achievements.Visible),
									achievements.GroupTransparency
								)
							)
						end
						local topbar = res:FindFirstChild("Topbar")
						if topbar then
							walkTowers("Topbar buttons:")
							for i, k in ipairs(topbar:GetDescendants()) do
								if k:IsA("GuiButton") then
									walkTowers(
										("  %s | %s | shown=%s"):format(
											k:GetFullName():gsub("^.-Interface%.", ""),
											k.ClassName,
											tostring(findGuiAncestor(k))
										)
									)
								end
							end
							local main = topbar:FindFirstChild("Main") and topbar.Main:FindFirstChild("Categories")
							if main then
								walkTowers("Topbar.Main.Categories tree:")
								local val = {}
								local function walkChildren(model, key)
									if key > 3 or #val >= 60 then
										return
									end
									for i, v in ipairs(model:GetChildren()) do
										if #val >= 60 then
											return
										end
										val[#val + 1] = string.rep("  ", key) .. v.Name .. ":" .. v.ClassName
										walkChildren(v, key + 1)
									end
								end
								walkChildren(main, 1)
								for i, v in ipairs(val) do
									walkTowers(v)
								end
							end
						end
						walkTowers("Visible 'New' badges in Interface:")
						local val = 0
						for i, v in ipairs(res:GetDescendants()) do
							if v.Name == "New" and v:IsA("GuiObject") and v.Visible and val < 40 then
								val += 1
								walkTowers("  " .. v:GetFullName():gsub("^.-Interface%.", ""))
							end
						end
						if val == 0 then
							walkTowers("  (none)")
						end
					end
				end
				do
					local res = getInterface()
					local achievements = res and res:FindFirstChild("Achievements")
					local list = achievements and achievements:FindFirstChild("List")
					local tmp = list and list:FindFirstChild("Inner")
					if tmp then
						walkTowers("Achievement items (name | A_State.Visible | A_State.Title | Icon.New):")
						local val = 0
						for i, v in ipairs(tmp:GetChildren()) do
							if val >= 25 then
								break
							end
							val += 1
							local inner = v:FindFirstChild("Inner")
							local aState = inner and inner:FindFirstChild("A_State")
							local title = aState and aState:FindFirstChild("Title")
							local icon = inner and inner:FindFirstChild("Icon")
							local new = icon and icon:FindFirstChild("New")
							walkTowers(
								("  %s | state=%s | text=%s | new=%s"):format(
									v.Name,
									aState and tostring(aState.Visible) or "n/a",
									title and tostring(title.Text) or "n/a",
									new and tostring(new.Visible) or "n/a"
								)
							)
						end
					end
					local quests = res and res:FindFirstChild("Quests")
					if quests then
						walkTowers("Quests page open (script's view): " .. tostring(callback()))
						walkTowers("Quests.Close tree:")
						local val = {}
						local function walkChildren(model, key)
							if key > 3 or #val >= 30 then
								return
							end
							for i, v in ipairs(model:GetChildren()) do
								if #val >= 30 then
									return
								end
								val[#val + 1] = string.rep("  ", key) .. v.Name .. ":" .. v.ClassName
								walkChildren(v, key + 1)
							end
						end
						local close = quests:FindFirstChild("Close")
						if close then
							walkChildren(close, 1)
						end
						for i, v in ipairs(val) do
							walkTowers(v)
						end
					end
				end
				pcall(function()
					local res = getInterface()
					local achievements = res and res:FindFirstChild("Achievements")
					if not achievements then
						return
					end
					local top = achievements:FindFirstChild("Top")
					walkTowers("Achievements view (script's view): " .. (isWalkChildren() and "inside a category" or "category list"))
					for i, item in ipairs({ "Category", "Title" }) do
						local child = top and top:FindFirstChild(item)
						if child and child:IsA("TextLabel") then
							walkTowers(("Achievements.Top.%s text: %s"):format(item, child.Text))
						end
					end
					local list = achievements:FindFirstChild("List")
					local cur = list and list:FindFirstChild("Inner")
					if not cur then
						return
					end
					local tmp = 0
					for i, k in ipairs(cur:GetChildren()) do
						local inner = k:FindFirstChild("Inner")
						local icon = inner and inner:FindFirstChild("Icon")
						local new = icon and icon:FindFirstChild("New")
						if new and new:IsA("GuiObject") and new.Visible and tmp < 2 then
							tmp += 1
							walkTowers("Flagged achievement category tree: " .. k.Name)
							local val = {}
							local function walkChildren(model, key)
								if key > 3 or #val >= 40 then
									return
								end
								for i, v in ipairs(model:GetChildren()) do
									if #val >= 40 then
										return
									end
									val[#val + 1] = string.rep("  ", key)
										.. v.Name
										.. ":"
										.. v.ClassName
										.. (v:IsA("GuiButton") and " [BUTTON]" or "")
									walkChildren(v, key + 1)
								end
							end
							walkChildren(k, 1)
							for i, v in ipairs(val) do
								walkTowers(v)
							end
						end
					end
				end)
				local joined = table.concat(out, "\n")
				local tmp = false
				if type(setclipboard) == "function" then
					tmp = pcall(setclipboard, joined)
				elseif type(toclipboard) == "function" then
					tmp = pcall(toclipboard, joined)
				end
				local val = false
				if type(writefile) == "function" then
					val = pcall(writefile, "AZ_AOTR_v2_claimdebug.txt", joined)
				end
				parse(tmp and "Debug copied" or (val and "Debug saved to file" or "Copy/save not supported"))
			end)
		end
	end
	do
		local flag = {
			"Blade_Durability",
			"ODM_Gas",
			"Crit_Damage",
			"ODM_Control",
			"ODM_Speed",
			"Crit_Chance",
			"ODM_Range",
			"ODM_Damage",
		}
		local buf = {
			"Blast_Radius",
			"TS_Damage",
			"TS_Gas",
			"TS_Range",
			"TS_Control",
			"Crit_Chance",
			"Crit_Damage",
			"TS_Speed",
		}
		local list = 10
		local cfg = 1.5
		local copy = 3
		local entry = 8
		local node =
			lobbyTab:PageSection({ Title = "Equipment", Subtitle = "Auto upgrades and equips Blade, ODM gear and Spears." })
		local inst = node:Form()
		local data = inst:Row()
		data:Left():TitleStack({ Title = "Equipment Status", Subtitle = "Result of the last request." })
		local out = data:Right():Label({ Text = "Idle" })
		local function callback(t)
			pcall(function()
				out.Text = tostring(t)
			end)
		end
		local prev = nil
		local function run()
			if prev and prev.Parent then
				return prev
			end
			prev = selectCharacter()
			return prev
		end
		local function update(...)
			local res = run()
			if not res then
				return false, "remote not found"
			end
			local packed = table.pack(...)
			local val, tmp, cur = false, false, nil
			task.spawn(function()
				tmp, cur = pcall(function()
					return Hub.Net.Invoke(res, table.unpack(packed, 1, packed.n))
				end)
				val = true
			end)
			local now = os.clock()
			while not val and os.clock() - now < entry do
				task.wait(0.1)
			end
			if not val then
				return false, "timeout"
			end
			return tmp, cur
		end
		local function step(fn, k)
			local res, val = update("S_Equipment", "Upgrade", table.clone(fn))
			callback(res and (k .. " upgrade sent") or (k .. " upgrade failed: " .. tostring(val)))
			return res
		end
		local function handler(opts, name)
			local res, val = update("S_Equipment", "Weapon", opts)
			callback(res and (name .. " equip sent") or (name .. " equip failed: " .. tostring(val)))
			return res
		end
		local cur = {}
		local function helper(input, arg, src, cb)
			local res = inst:Row()
			res:Left():TitleStack({ Title = input, Subtitle = arg })
			cur[src] = Widgets.Link(
				res:Right():Toggle({
					Value = Settings[src],
					ValueChanged = function(key, val)
						Settings[src] = val and true or false
						scheduleRefresh()
						if cb then
							cb(Settings[src])
						end
					end,
				}),
				Settings,
				src
			)
		end
		local function applySetting(obj)
			if Settings[obj] then
				Settings[obj] = false
				scheduleRefresh()
				pcall(function()
					cur[obj].Value = false
				end)
			end
		end
		helper("Auto Upgrade Gear ( Blade )", "Automatically upgrade BLADE & ODM.", "AutoUpgradeBlade", nil)
		helper("Auto Upgrade Gear ( Thunder Spears )", "Automatically upgrade thunder spears.", "AutoUpgradeThunder", nil)
		helper("Auto Equip Blade", "Automatically equip blades.", "AutoEquipBlade", function(item)
			if item then
				applySetting("AutoEquipThunder")
				task.spawn(handler, "Blades", "Blade")
			end
		end)
		helper("Auto Equip Thunder Spears", "Automatically equip thunder spears.", "AutoEquipThunder", function(key)
			if key then
				applySetting("AutoEquipBlade")
				task.spawn(handler, "Spears", "Thunder Spears")
			end
		end)
		task.spawn(function()
			local val, tmp = 0, 0
			while isAlive() do
				if Settings.AutoUpgradeBlade and os.clock() - val >= list then
					val = os.clock()
					step(flag, "Blade")
					task.wait(cfg)
				end
				if isAlive() and Settings.AutoUpgradeThunder and os.clock() - tmp >= list then
					tmp = os.clock()
					step(buf, "Thunder Spears")
					task.wait(cfg)
				end
				task.wait(1)
			end
		end)
		local val
		val = LocalPlayer.CharacterAdded:Connect(function()
			if not isAlive() then
				val:Disconnect()
				return
			end
			task.delay(copy, function()
				if not isAlive() then
					return
				end
				if Settings.AutoEquipThunder then
					handler("Spears", "Thunder Spears")
				elseif Settings.AutoEquipBlade then
					handler("Blades", "Blade")
				end
			end)
		end)
	end
	task.wait()
	local progressionTab =
		lobbySection:Tab({ Title = "Progression", Icon = handler12("chartBarFill", "chartBarXaxis", "chartLineUptrendXyaxis") })
	do
		local kind = { "Luck", "Gold", "EXP" }
		local function parse(val6, val7, val8, val9)
			local res = val6:Row()
			res:Left():TitleStack({ Title = val7, Subtitle = val8 })
			Widgets.Link(
				res:Right():Toggle({
					Value = Settings[val9],
					ValueChanged = function(key, val)
						Settings[val9] = val and true or false
						scheduleRefresh()
					end,
				}),
				Settings,
				val9
			)
		end
		local function build(val2, val3, val4, val5)
			local cur = SliderLimits[val5]
			local tmp = val2:Row()
			local function cb(key)
				return val3 .. " ( " .. key .. " )"
			end
			local res = tmp:Left():TitleStack({ Title = cb(Settings[val5]), Subtitle = val4 })
			Widgets.Link(
				tmp:Right():Slider({
					Minimum = cur[1],
					Maximum = cur[2],
					Value = Settings[val5],
					ValueChanged = function(key, val)
						local n = math.clamp(math.floor(val + 0.5), cur[1], cur[2])
						Settings[val5] = n
						pcall(function()
							res.Title = cb(n)
						end)
						scheduleRefresh()
					end,
				}),
				Settings,
				val5,
				function(key, val)
					pcall(function()
						res.Title = cb(val)
					end)
				end
			)
		end
		local function send(key9, key10, key11, key12)
			local cur = key9:Row()
			cur:Left():TitleStack({ Title = key10 })
			local tmp = cur:Right():PullDownButton({
				Label = Settings[key12],
				Options = key11,
				Value = table.find(key11, Settings[key12]) or 1,
				ValueChanged = function(key, val)
					if key11[val] then
						Settings[key12] = key11[val]
						key.Label = key11[val]
						scheduleRefresh()
					end
				end,
			})
			stylePullDown(tmp)
			Widgets.Add(function()
				local res = table.find(key11, Settings[key12]) or 1
				tmp.Value = res
				tmp.Label = key11[res]
			end)
		end
		local mode = progressionTab:PageSection({
			Title = "Prestige Section",
			Subtitle = "Automatically prestige and choose your boosts.",
		})
		local flag = mode:Form()
		parse(flag, "Auto Prestige", "Automatically prestige.", "AutoPrestige")
		for j = 1, 5 do
			send(flag, "Prestige " .. j .. " Boost", kind, "PrestigeBoost" .. j)
		end
		build(flag, "Prestige Stop At", nil, "PrestigeStopAt")
		local buf = flag:Row()
		local list = buf:Left():TitleStack({ Title = "Prestige Status", Subtitle = "Idle" })
		local cfg =
			progressionTab:PageSection({ Title = "Memories Priority", Subtitle = "Set a priority for each memory (0 - 10)." })
		local copy = cfg:Form()
		for row, child in ipairs(Hub.Memories) do
			build(copy, child.Name .. "  " .. string.rep("★", child.Stars), child.Desc, child.Key)
		end
		do
			local entry = { Busy = false, Pending = false }
			FarmModule.Prestige = entry
			Hub.Coord.Register("Auto Prestige", 10, function()
				return entry.Pending
			end, function()
				return entry.Busy
			end, 240)
			local function save(key8)
				pcall(function()
					list.Subtitle = tostring(key8)
				end)
			end
			local function collect(target2)
				target2 = tostring(target2 or ""):gsub("<[^>]->", ""):lower():gsub("[^%w]", "")
				return target2
			end
			local function findChild(...)
				local val = PlayerGui
				for i, v in ipairs({ ... }) do
					val = val and val:FindFirstChild(v)
				end
				return val
			end
			local function wrap(inst3, key7)
				local res = collect(key7)
				if inst3:IsA("TextButton") and collect(inst3.Text) == res then
					return true
				end
				for i, v in ipairs(inst3:GetDescendants()) do
					if (v:IsA("TextLabel") or v:IsA("TextButton")) and collect(v.Text) == res then
						return true
					end
				end
				return false
			end
			local function scan(key6, cb2)
				local val = 0
				for i, v in ipairs(PlayerGui:GetDescendants()) do
					val += 1
					if val % 1500 == 0 then
						task.wait()
					end
					if v:IsA("GuiButton") and findGuiAncestor(v) and wrap(v, key6) and (not cb2 or cb2(v)) then
						return v
					end
				end
				return nil
			end
			local function check(key5)
				local val = 0
				for i, v in ipairs(PlayerGui:GetDescendants()) do
					val += 1
					if val % 1500 == 0 then
						task.wait()
					end
					if v:IsA("TextLabel") and findGuiAncestor(v) and collect(v.Text) == key5 then
						return v
					end
				end
				return nil
			end
			local function isWalkDescendants(inst2, key4)
				local parent = inst2.Parent
				for i = 1, 5 do
					if not parent or parent == PlayerGui then
						break
					end
					for i, v in ipairs(parent:GetDescendants()) do
						if v:IsA("TextLabel") and findGuiAncestor(v) and collect(v.Text):find(key4, 1, true) then
							return true
						end
					end
					parent = parent.Parent
				end
				return false
			end
			local node = {
				function(item)
					if type(firesignal) ~= "function" then
						return false
					end
					return (pcall(firesignal, item.Activated))
				end,
				function(val)
					if type(firesignal) ~= "function" then
						return false
					end
					return (pcall(firesignal, val.MouseButton1Click))
				end,
				function(key)
					pcall(function()
						GuiService2.SelectedObject = key
					end)
					task.wait(0.1)
					return (
						pcall(function()
							VirtualInputManager2:SendKeyEvent(true, Enum.KeyCode.Return, false, game)
							task.wait(0.05)
							VirtualInputManager2:SendKeyEvent(false, Enum.KeyCode.Return, false, game)
						end)
					)
				end,
				function(size)
					local gui = size:FindFirstAncestorOfClass("ScreenGui")
					local guiInset = (gui and gui.IgnoreGuiInset) and Vector2.zero or GuiService2:GetGuiInset()
					local bBUAbsolutePosition = size.AbsolutePosition + size.AbsoluteSize / 2 + guiInset
					return (
						pcall(function()
							VirtualInputManager2:SendMouseButtonEvent(bBUAbsolutePosition.X, bBUAbsolutePosition.Y, 0, true, game, 0)
							task.wait(0.05)
							VirtualInputManager2:SendMouseButtonEvent(bBUAbsolutePosition.X, bBUAbsolutePosition.Y, 0, false, game, 0)
						end)
					)
				end,
			}
			local function wrap(key3)
				for i, v in ipairs(node) do
					if v(key3) then
						return true
					end
				end
				return false
			end
			local function isAutoPrestige(d, e, key2)
				local tmp = os.clock() + key2
				local val = 1
				while os.clock() < tmp and isAlive() and Settings.AutoPrestige do
					if e() then
						return true
					end
					local res = d()
					if res then
						node[val](res)
						local now = os.clock()
						while os.clock() - now < 1.5 do
							if e() then
								return true
							end
							task.wait(0.1)
						end
						val = val % #node + 1
					else
						task.wait(0.4)
					end
				end
				return e()
			end
			local function wrap(b, c)
				local parent = b.Parent
				for i = 1, 6 do
					if not parent or parent == PlayerGui then
						break
					end
					local descendants = parent:GetDescendants()
					for i, k in ipairs(descendants) do
						if c[k] then
							return nil
						end
					end
					for i, v in ipairs(descendants) do
						if v:IsA("GuiButton") and findGuiAncestor(v) then
							return v
						end
					end
					parent = parent.Parent
				end
				return nil
			end
			local function wrap(x, a)
				local cur, parent = nil, x.Parent
				local currentCamera = workspace.CurrentCamera
				local tmp = currentCamera and currentCamera.ViewportSize.X * 0.4 or math.huge
				for i = 1, 6 do
					if not parent or parent == PlayerGui or not parent:IsA("GuiObject") then
						break
					end
					if parent.AbsoluteSize.X > tmp then
						break
					end
					local val = false
					for i, v in ipairs(parent:GetDescendants()) do
						if a[v] then
							val = true
							break
						end
					end
					if val then
						break
					end
					cur = parent
					parent = parent.Parent
				end
				return cur
			end
			local function wrap(model)
				local val = {}
				for i, v in ipairs(model:GetDescendants()) do
					if #val >= 30 then
						break
					end
					val[#val + 1] = v.ClassName .. ":" .. v.Name .. (v:IsA("GuiButton") and "[btn]" or "")
				end
				Hub.out("[AZ AOTR v2] boost card " .. model:GetFullName() .. " -> " .. table.concat(val, ", "))
			end
			local node = { Luck = "luckboost", Gold = "goldboost", EXP = "expboost" }
			local function loop()
				return check("luckboost") ~= nil
			end
			local function retry()
				return scan("FINISH") ~= nil
			end
			local function resolve()
				return scan("YES", function(key)
					return isWalkDescendants(key, "areyousureyouwanttoprestige")
				end)
			end
			local function walkDescendants()
				local prev = {}
				for i, k in ipairs(Hub.Memories) do
					prev[collect((k.Name:gsub("^%[.-%]%s*", "")))] = k
				end
				local tmp, cur = {}, 0
				for i, v in ipairs(PlayerGui:GetDescendants()) do
					cur += 1
					if cur % 1500 == 0 then
						task.wait()
					end
					if v:IsA("TextLabel") and findGuiAncestor(v) then
						local val = prev[collect(v.Text)]
						if val then
							local path = v:GetFullName()
							if not path:find(".Passives.", 1, true) and not path:find(".Storage.", 1, true) then
								tmp[#tmp + 1] = { label = v, mem = val }
							end
						end
					end
				end
				return tmp
			end
			local function getPrestige()
				return tonumber(LocalPlayer:GetAttribute("Prestige")) or 0
			end
			local function isA()
				local res = findChild("Interface", "Equipment", "Prestige", "Progress", "Level")
				if not (res and res:IsA("TextLabel")) then
					return false, "Prestige page not found"
				end
				local bDcText = res.Text
				if collect(bDcText):find("maxlvl", 1, true) then
					return true
				end
				local found, val = bDcText:match("(%d+)%s*/%s*(%d+)")
				found = tonumber(LocalPlayer:GetAttribute("Level")) or tonumber(found)
				val = tonumber(val)
				if found and val and found >= val then
					return true
				end
				return false, ("Level not full ( %s / %s )"):format(tostring(found), tostring(val))
			end
			local tbl = { Luck = "Luck Boost", Gold = "Gold Boost", EXP = "EXP Boost" }
			local function apply(t)
				return (tostring(t):gsub("^%[.-%]%s*", ""))
			end
			local function isGET()
				local ok, res = pcall(function()
					return ReplicatedStorage2:WaitForChild("Assets", 5):WaitForChild("Remotes", 5):WaitForChild("GET", 5)
				end)
				return ok and res or nil
			end
			local function callback(fn, ...)
				local packed = table.pack(...)
				local val, tmp, cur, prev = false, false, false, nil
				task.spawn(function()
					tmp, cur, prev = pcall(function()
						return Hub.Net.Invoke(fn, table.unpack(packed, 1, packed.n))
					end)
					val = true
				end)
				local now = os.clock()
				while not val and os.clock() - now < 8 do
					task.wait(0.1)
				end
				if not val then
					return false, "timeout"
				end
				if not tmp then
					return false, cur
				end
				return cur ~= false, prev
			end
			local function run(arg, src, opts, target)
				target = target or 0
				if target > 4 then
					return
				end
				if type(arg) == "string" then
					local val = src[collect(apply(arg))]
					if val then
						opts[val] = true
					end
				elseif type(arg) == "table" then
					for i, v in pairs(arg) do
						run(i, src, opts, target + 1)
						run(v, src, opts, target + 1)
					end
				end
			end
			local function update(input)
				local out = {}
				for v, item in ipairs(Hub.Memories) do
					out[collect(apply(item.Name))] = item
					out[collect(item.Id)] = item
				end
				local prev = {}
				pcall(run, input, out, prev)
				for v, k in ipairs(walkDescendants()) do
					prev[k.mem] = true
				end
				local cur = {}
				for i in pairs(prev) do
					cur[#cur + 1] = i
				end
				if #cur == 0 then
					return nil
				end
				table.sort(cur, function(name, key)
					local val, tmp = Settings[name.Key] or 5, Settings[key.Key] or 5
					if val ~= tmp then
						return val > tmp
					end
					if name.Stars ~= key.Stars then
						return name.Stars > key.Stars
					end
					return name.Name < key.Name
				end)
				return cur[1], #cur
			end
			local function step(item, obj)
				local inst = isGET()
				if not inst then
					return "the GET remote"
				end
				local data = tbl[item] or (tostring(item) .. " Boost")
				local prev, out = callback(inst, "S_Equipment", "Talents")
				if not prev then
					Hub.out("[AZ AOTR v2] Prestige Talents call failed: " .. tostring(out))
				end
				task.wait(0.5)
				local cur, prev = update(out)
				if not cur then
					save("No Memory cards found - keeping the current pick")
					return "the Memory cards"
				end
				local tmp = apply(cur.Name)
				save("Picking card " .. cur.Name .. " ...")
				local res, val = callback(inst, "S_Equipment", "Prestige", { Talents = tmp, Boosts = data })
				if not res then
					Hub.out("[AZ AOTR v2] Prestige card call failed: " .. tostring(val))
					return "the card remote"
				end
				local now = os.clock()
				while os.clock() - now < 6 and isAlive() and Settings.AutoPrestige do
					if retry() or getPrestige() > obj or not loop() then
						return nil
					end
					task.wait(0.3)
				end
				return "the card remote (no response)"
			end
			local function handler(key)
				entry.Busy = true
				local tmp = getPrestige()
				local n = math.clamp(tmp + 1, 1, 5)
				local ok, err = pcall(function()
					if key <= 1 then
						save("Opening the Prestige page...")
						local function helper()
							local res = findChild("Interface", "Equipment")
							if not (res and findGuiAncestor(res)) then
								return findChild("Interface", "Topbar", "Main", "Categories", "Equipment", "Interact")
							end
							return findChild("Interface", "Equipment", "Categories", "Prestige", "Main", "Interact")
						end
						local function cb()
							local res = findChild("Interface", "Equipment", "Prestige", "B_Prestige")
							return (res and findGuiAncestor(res)) and res or nil
						end
						if not isAutoPrestige(helper, function()
							return cb() ~= nil
						end, 12) then
							return "the Prestige page"
						end
						save("Clicking PRESTIGE...")
						if not isAutoPrestige(cb, function()
							return resolve() ~= nil
						end, 10) then
							return "the PRESTIGE button"
						end
					end
					if key <= 3 then
						save("Confirming with YES...")
						if not isAutoPrestige(resolve, loop, 10) then
							return "the YES button"
						end
					end
					if key <= 4 then
						local val = Settings["PrestigeBoost" .. n] or "Luck"
						save(("Choosing %s boost (prestige #%d)..."):format(val, n))
						local res = step(val, tmp)
						if res then
							return res
						end
					end
					task.wait(0.8)
					save("Clicking FINISH...")
					local function helper()
						return not retry()
					end
					if not isAutoPrestige(function()
						return scan("FINISH")
					end, helper, 12) then
						return "the FINISH button"
					end
					return nil
				end)
				entry.Busy = false
				if not ok then
					save("Error: " .. tostring(err))
					return false
				end
				if err then
					save("Failed at: " .. err .. " (retrying in 30s)")
					return false
				end
				save(("Prestige done (now Prestige %d)"):format(getPrestige()))
				return true
			end
			task.spawn(function()
				local out, data = 0, 0
				while isAlive() do
					task.wait(1)
					data += 1
					if not Settings.AutoPrestige then
						entry.Pending = false
						if data % 5 == 0 then
							save("Off")
						end
					elseif not (InLobby or game.PlaceId == 14916516914) then
						entry.Pending = false
						save("Lobby place only")
					elseif not entry.Busy and os.clock() >= out then
						local prev = getPrestige()
						if prev >= (Settings.PrestigeStopAt or 1) then
							entry.Pending = false
							save(("Stopped: Prestige %d reached the target %d"):format(prev, Settings.PrestigeStopAt or 1))
						else
							local cur = nil
							local val, tmp = isA()
							if data % 5 == 0 and (val or entry.Pending or data <= 30) then
								if retry() then
									cur = 5
								elseif loop() then
									cur = 4
								elseif resolve() then
									cur = 3
								end
							end
							if not cur then
								if val then
									cur = 1
								else
									entry.Pending = false
									save(tmp or "Waiting for max level")
								end
							end
							if cur then
								entry.Pending = true
								local res = handler(cur)
								if res then
									entry.Pending = false
								end
								out = os.clock() + (res and 10 or 30)
							end
						end
					end
				end
			end)
		end
	end
	task.wait()
	local skillTreesTab = lobbySection:Tab({ Title = "Skill Trees", Icon = handler12("bookPagesFill", "bookFill", "book") })
	do
		local mode = 10
		local flag = 1.5
		local buf = 8
		local tbl = {
			Left = {
				["Regen VI"] = {
					"89",
					"88",
					"87",
					"86",
					"85",
					"84",
					"83",
					"82",
					"81",
					"80",
					"79",
					"78",
					"77",
					"76",
					"75",
					"154",
					"73",
					"72",
					"71",
					"70",
				},
				["Injury III"] = {
					"98",
					"97",
					"96",
					"95",
					"94",
					"93",
					"92",
					"91",
					"90",
					"80",
					"79",
					"78",
					"77",
					"76",
					"75",
					"154",
					"73",
					"72",
					"71",
					"70",
				},
			},
			Middle = {
				["Damage V"] = {
					"149",
					"148",
					"147",
					"146",
					"145",
					"144",
					"143",
					"142",
					"141",
					"140",
					"139",
					"138",
					"125",
					"124",
					"123",
					"122",
					"121",
					"120",
					"119",
					"118",
					"117",
					"116",
					"115",
					"114",
					"113",
				},
				["Crit Damage V"] = {
					"137",
					"136",
					"135",
					"134",
					"133",
					"132",
					"131",
					"130",
					"129",
					"128",
					"127",
					"126",
					"125",
					"124",
					"123",
					"122",
					"121",
					"120",
					"119",
					"118",
					"117",
					"116",
					"115",
					"114",
					"113",
				},
			},
			Right = {
				["Tank VIII"] = {
					"69",
					"68",
					"67",
					"66",
					"65",
					"64",
					"63",
					"62",
					"61",
					"60",
					"151",
					"58",
					"45",
					"44",
					"43",
					"42",
					"41",
					"150",
					"39",
					"38",
				},
				["Health XI"] = {
					"57",
					"56",
					"55",
					"54",
					"53",
					"52",
					"51",
					"50",
					"49",
					"48",
					"47",
					"46",
					"45",
					"44",
					"43",
					"42",
					"41",
					"150",
					"39",
					"38",
				},
			},
		}
		local list = skillTreesTab:PageSection({ Title = "Skills", Subtitle = "Auto upgrade the skill tree." })
		local cfg = list:Form()
		local copy = cfg:Row()
		copy:Left():TitleStack({ Title = "Skill Status", Subtitle = "Result of the last request." })
		local entry = copy:Right():Label({ Text = "Idle" })
		local function callback(x)
			pcall(function()
				entry.Text = tostring(x)
			end)
		end
		local node = false
		local inst = nil
		local function run()
			if inst and inst.Parent then
				return inst
			end
			inst = selectCharacter()
			return inst
		end
		local function update(...)
			local res = run()
			if not res then
				return false, "remote not found"
			end
			local packed = table.pack(...)
			local val, tmp, cur = false, false, nil
			task.spawn(function()
				tmp, cur = pcall(function()
					return Hub.Net.Invoke(res, table.unpack(packed, 1, packed.n))
				end)
				val = true
			end)
			local now = os.clock()
			while not val and os.clock() - now < buf do
				task.wait(0.1)
			end
			if not val then
				return false, "timeout"
			end
			return tmp, cur
		end
		local data = {
			{ Name = "Left", On = "SkillLeft", Pick = "SkillLeftPick", Pri = "SkillLeftPriority" },
			{ Name = "Middle", On = "SkillMiddle", Pick = "SkillMiddlePick", Pri = "SkillMiddlePriority" },
			{ Name = "Right", On = "SkillRight", Pick = "SkillRightPick", Pri = "SkillRightPriority" },
		}
		local function isAutoUpgradeSkills()
			local prev = {}
			for i, k in ipairs(data) do
				if Settings[k.On] then
					prev[#prev + 1] = { lane = k, order = i }
				end
			end
			if #prev == 0 then
				callback("No path enabled")
				return
			end
			table.sort(prev, function(key, item)
				local val, tmp = Settings[key.lane.Pri], Settings[item.lane.Pri]
				if val ~= tmp then
					return val < tmp
				end
				return key.order < item.order
			end)
			for i, v in ipairs(prev) do
				if not isAlive() or not Settings.AutoUpgradeSkills then
					return
				end
				local bFcLane = v.lane
				local cur = Settings[bFcLane.Pick]
				local tmp = tbl[bFcLane.Name] and tbl[bFcLane.Name][cur]
				if not tmp then
					callback(bFcLane.Name .. " ( " .. tostring(cur) .. " ): not supported yet")
				else
					local res, val = update("S_Equipment", "Unlock", table.clone(tmp))
					callback(
						res and (bFcLane.Name .. " ( " .. cur .. " ) sent: " .. tostring(val))
							or (bFcLane.Name .. " ( " .. cur .. " ) failed: " .. tostring(val))
					)
					task.wait(flag)
				end
			end
		end
		task.spawn(function()
			local val = 0
			while isAlive() do
				if Settings.AutoUpgradeSkills and (node or os.clock() - val >= mode) then
					node = false
					val = os.clock()
					isAutoUpgradeSkills()
				end
				task.wait(1)
			end
		end)
		local function step(name, fn, k, t)
			local res = name:Row()
			res:Left():TitleStack({ Title = fn, Subtitle = k })
			Widgets.Link(
				res:Right():Toggle({
					Value = Settings[t],
					ValueChanged = function(key, val)
						Settings[t] = val and true or false
						scheduleRefresh()
						if val then
							node = true
						end
					end,
				}),
				Settings,
				t
			)
		end
		local function handler(input, arg, src, opts)
			local cur = input:Row()
			cur:Left():TitleStack({ Title = arg })
			local tmp = cur:Right():PullDownButton({
				Label = Settings[opts],
				Options = src,
				Value = table.find(src, Settings[opts]) or 1,
				ValueChanged = function(key, val)
					if src[val] then
						Settings[opts] = src[val]
						key.Label = src[val]
						scheduleRefresh()
					end
				end,
			})
			stylePullDown(tmp)
			Widgets.Add(function()
				local res = table.find(src, Settings[opts]) or 1
				tmp.Value = res
				tmp.Label = src[res]
			end)
		end
		step(cfg, "Auto Upgrade Skills", "Automatically upgrade skills tree.", "AutoUpgradeSkills")
		step(cfg, "Left", "Upgrade the left path.", "SkillLeft")
		handler(cfg, "Left Path", { "Regen VI", "Injury III" }, "SkillLeftPick")
		step(cfg, "Middle", "Upgrade the middle path.", "SkillMiddle")
		handler(cfg, "Middle Path", { "Damage V", "Crit Damage V" }, "SkillMiddlePick")
		step(cfg, "Right", "Upgrade the right path.", "SkillRight")
		handler(cfg, "Right Path", { "Tank VIII", "Health XI" }, "SkillRightPick")
		local out = skillTreesTab:PageSection({ Title = "Upgrade Priority", Subtitle = "Set which upgrade path goes first." })
		local prev = out:Form()
		local function helper(item, obj)
			local cur = SliderLimits[obj]
			local tmp = prev:Row()
			local function cb(key)
				return item .. " ( " .. key .. " )"
			end
			local res = tmp:Left():TitleStack({ Title = cb(Settings[obj]) })
			Widgets.Link(
				tmp:Right():Slider({
					Minimum = cur[1],
					Maximum = cur[2],
					Value = Settings[obj],
					ValueChanged = function(key, val)
						local n = math.clamp(math.floor(val + 0.5), cur[1], cur[2])
						Settings[obj] = n
						pcall(function()
							res.Title = cb(n)
						end)
						scheduleRefresh()
					end,
				}),
				Settings,
				obj,
				function(key, val)
					pcall(function()
						res.Title = cb(val)
					end)
				end
			)
		end
		helper("Left Priority", "SkillLeftPriority")
		helper("Middle Priority", "SkillMiddlePriority")
		helper("Right Priority", "SkillRightPriority")
	end
	task.wait()
	local perksTab = lobbySection:Tab({ Title = "Perks", Icon = handler12("sparkles", "sparkle", "starFill") })
	do
		local function resolve(a, b, c, d)
			local res = a:Row()
			res:Left():TitleStack({ Title = b, Subtitle = c })
			Widgets.Link(
				res:Right():Toggle({
					Value = Settings[d],
					ValueChanged = function(key, val)
						Settings[d] = val and true or false
						scheduleRefresh()
					end,
				}),
				Settings,
				d
			)
		end
		local function apply(fn, t, x)
			local cur = SliderLimits[x]
			local tmp = fn:Row()
			local function cb(key)
				return t .. " ( " .. key .. " )"
			end
			local res = tmp:Left():TitleStack({ Title = cb(Settings[x]) })
			Widgets.Link(
				tmp:Right():Slider({
					Minimum = cur[1],
					Maximum = cur[2],
					Value = Settings[x],
					ValueChanged = function(key, val)
						local n = math.clamp(math.floor(val + 0.5), cur[1], cur[2])
						Settings[x] = n
						pcall(function()
							res.Title = cb(n)
						end)
						scheduleRefresh()
					end,
				}),
				Settings,
				x,
				function(key, val)
					pcall(function()
						res.Title = cb(val)
					end)
				end
			)
		end
		local copy = perksTab:PageSection({ Title = "Crafting", Subtitle = "Automatically craft perks." })
		local entry = copy:Form()
		resolve(entry, "Auto Craft Perks", "Automatically craft perks.", "AutoCraftPerks")
		local node = entry:Row()
		node:Left():TitleStack({ Title = "Craft Status", Subtitle = "Open the Forge page, then turn Auto Craft on." })
		local inst = node:Right():Label({ Text = "Off" })
		resolve(entry, "Common → Rare", nil, "CraftCommonRare")
		apply(entry, "Common → Rare Chance", "CraftChanceCommonRare")
		resolve(entry, "Rare → Epic", nil, "CraftRareEpic")
		apply(entry, "Rare → Epic Chance", "CraftChanceRareEpic")
		resolve(entry, "Epic → Legendary", nil, "CraftEpicLegendary")
		apply(entry, "Epic → Legendary Chance", "CraftChanceEpicLegendary")
		resolve(entry, "Legendary → Mythic", nil, "CraftLegendaryMythic")
		apply(entry, "Legendary → Mythic Chance", "CraftChanceLegendaryMythic")
		resolve(entry, "Mythic → Divine", nil, "CraftMythicDivine")
		apply(entry, "Mythic → Divine Chance", "CraftChanceMythicDivine")
		local data = {
			{ tab = "COMMON PERK", toggle = "CraftCommonRare", chance = "CraftChanceCommonRare" },
			{ tab = "RARE PERK", toggle = "CraftRareEpic", chance = "CraftChanceRareEpic" },
			{ tab = "EPIC PERK", toggle = "CraftEpicLegendary", chance = "CraftChanceEpicLegendary" },
			{ tab = "LEGENDARY PERK", toggle = "CraftLegendaryMythic", chance = "CraftChanceLegendaryMythic" },
			{ tab = "MYTHIC PERK", toggle = "CraftMythicDivine", chance = "CraftChanceMythicDivine" },
		}
		local tbl = {
			function(item)
				GuiService2.SelectedObject = item
				task.wait(0.1)
				VirtualInputManager2:SendKeyEvent(true, Enum.KeyCode.Return, false, game)
				task.wait(0.05)
				VirtualInputManager2:SendKeyEvent(false, Enum.KeyCode.Return, false, game)
			end,
			function(val)
				assert(type(firesignal) == "function")
				firesignal(val.Activated)
			end,
			function(key)
				assert(type(firesignal) == "function")
				firesignal(key.MouseButton1Click)
			end,
			function(size)
				local gui = size:FindFirstAncestorOfClass("ScreenGui")
				local guiInset = (gui and gui.IgnoreGuiInset) and Vector2.zero or GuiService2:GetGuiInset()
				local bGvAbsolutePosition = size.AbsolutePosition + size.AbsoluteSize / 2 + guiInset
				VirtualInputManager2:SendMouseButtonEvent(bGvAbsolutePosition.X, bGvAbsolutePosition.Y, 0, true, game, 0)
				task.wait(0.05)
				VirtualInputManager2:SendMouseButtonEvent(bGvAbsolutePosition.X, bGvAbsolutePosition.Y, 0, false, game, 0)
			end,
		}
		local out = 1
		local function callback(name)
			pcall(function()
				inst.Text = tostring(name)
			end)
		end
		local function walkDescendants(opts)
			local val = 0
			for i, v in ipairs(PlayerGui:GetDescendants()) do
				val += 1
				if val % 800 == 0 then
					task.wait()
				end
				if isTextWidget(v) and findGuiAncestor(v) and opts(stripRichText(v), v) then
					return v
				end
			end
			return nil
		end
		local function run(arg, src)
			local res = findGuiButton(arg)
			if not res then
				return false
			end
			return (pcall(tbl[src or out], res))
		end
		local function update(input)
			return walkDescendants(function(flag, key)
				return flag == input and findGuiButton(key) ~= nil
			end)
		end
		local function step(obj)
			return walkDescendants(function(flag, key)
				return flag == obj and findGuiButton(key) == nil
			end) ~= nil
		end
		local function handler(item)
			if step(item) then
				return true
			end
			local res = update(item)
			if not res then
				return false
			end
			for i = 0, #tbl - 1 do
				local val = ((out - 1 + i) % #tbl) + 1
				if run(res, val) then
					task.wait(0.5)
					if step(item) then
						out = val
						return true
					end
				end
			end
			return false
		end
		local function helper()
			local res = walkDescendants(function(key)
				return key:find("CHANCE", 1, true) ~= nil and key:match("[%d%.]+%%") ~= nil
			end)
			if not res then
				return nil
			end
			return tonumber(stripRichText(res):match("([%d%.]+)%%"))
		end
		local function cb(key)
			if not handler(key.tab) then
				callback("Can't open tab " .. key.tab)
				return
			end
			local prev = 0
			for i = 1, 100 do
				if not isAlive() or not Settings.AutoCraftPerks or not Settings[key.toggle] then
					return
				end
				local cur = update("AUTO ADD")
				if not cur then
					callback("AUTO ADD button not found")
					return
				end
				run(cur)
				task.wait(0.6)
				local tmp = helper()
				if not tmp or tmp <= 0 then
					callback((key.tab .. ": nothing to craft (crafted %d)"):format(prev))
					return
				end
				local val = Settings[key.chance]
				if tmp + 0.001 < val then
					callback((key.tab .. ": chance %.1f%% is below %d%%"):format(tmp, val))
					return
				end
				local res = update("FORGE")
				if not res then
					callback("FORGE button not found")
					return
				end
				run(res)
				prev += 1
				callback((key.tab .. ": forged %d (chance %.1f%%)"):format(prev, tmp))
				task.wait(2)
			end
		end
		task.spawn(function()
			while isAlive() do
				task.wait(0.8)
				if not Settings.AutoCraftPerks then
					callback("Off")
				else
					local val = {}
					for i, k in ipairs(data) do
						if Settings[k.toggle] then
							val[#val + 1] = k
						end
					end
					if #val == 0 then
						callback("Turn on at least one craft below")
					elseif not update("FORGE") then
						callback("Open the Forge page")
					else
						for i, v in ipairs(val) do
							if not isAlive() or not Settings.AutoCraftPerks then
								break
							end
							cb(v)
						end
					end
				end
			end
		end)
	end
	local gameModeSection = MacUI.Components.Section(Window, { Title = "Game Mode", Disclosure = false })
	task.wait()
	local missionsTab = gameModeSection:Tab({ Title = "Missions", Icon = handler12("listClipboardFill", "clipboardFill", "checklist") })
	task.wait()
	local waveModeTab = gameModeSection:Tab({ Title = "Wave Mode", Icon = handler12("waveformCircleFill", "waveform", "tornado") })
	task.wait()
	local raidModeTab = gameModeSection:Tab({ Title = "Raid Mode", Icon = handler12("diamondFill", "shieldFill", "flameFill") })
	local data4 = { "Shiganshina", "Trost", "Outskirts", "Forest", "Utgard", "Docks", "Stohess", "Chapel" }
	local tbl10 = {
		Shiganshina = { "Skirmish", "Breach" },
		Trost = { "Skirmish", "Protect" },
		Outskirts = { "Skirmish", "Escort" },
		Forest = { "Skirmish", "Guard" },
		Utgard = { "Skirmish", "Defend" },
		Docks = { "Skirmish", "Stall" },
		Stohess = { "Skirmish" },
		Chapel = { "Skirmish" },
	}
	local function handler11(src6)
		return tbl10[src6] or { "Skirmish" }
	end
	local data3 = {
		"Easy (E- Grade)",
		"Normal (E+ Grade)",
		"Hard (D+ Grade)",
		"Severe (B- Grade)",
		"Aberrant (A- Grade)",
		"Freedom (S- Grade)",
	}
	local data2 = {
		"No Perks",
		"No Skills",
		"No Memories",
		"Nightmare",
		"Oddball",
		"Injury Prone",
		"Chronic Injuries",
		"Fog",
		"Glass Cannon",
		"Time Trial",
		"Boring",
		"Simple",
	}
	do
		local out5 = missionsTab:PageSection({
			Title = "Mission Settings",
			Subtitle = "Pick mission, objective, difficulty and modifiers.",
		})
		local out4 = out5:Form()
		local out3 =
			missionsTab:PageSection({ Title = "Auto Mission", Subtitle = "Create your room first, then turn on Auto Start." })
		local out2 = out3:Form()
		local prev12 = out4:Row()
		prev12:Left():TitleStack({ Title = "Mission Status", Subtitle = "Current step and last result." })
		local prev11 = prev12:Right():Label({ Text = "Idle" })
		local prev10 = Color3.fromRGB(255, 69, 58)
		local prev9 = nil
		pcall(function()
			local res = invokeGuiButton(prev11)
			if res then
				prev9 = res.TextColor3
			end
		end)
		local function createRoom(arg9, arg10)
			pcall(function()
				prev11.Text = tostring(arg9)
			end)
			pcall(function()
				local res = invokeGuiButton(prev11)
				if not res then
					return
				end
				if arg10 then
					res.TextColor3 = prev10
				elseif prev9 then
					res.TextColor3 = prev9
				end
			end)
		end
		local prev8 = {}
		local function cb12(arg7, arg8)
			pcall(function()
				prev8[arg7].Value = arg8
			end)
		end
		local function applySetting3(arg5, arg6)
			if not Settings.AutoCreateMission then
				return
			end
			Settings.AutoCreateMission = false
			scheduleRefresh()
			cb12("AutoCreateMission", false)
			if not arg6 and arg5 then
				createRoom("Auto Create off (" .. tostring(arg5) .. ")")
			end
		end
		local prev7 = nil
		local function applySetting2()
			if Settings.AutoCreateMission then
				prev7 = os.clock() + 1.5
			elseif
				(Settings.AutoBestGrade or Settings.AutoBoostMission)
				and not Settings.AutoCreateRaid
				and not Settings.AutoCreateWave
			then
				prev7 = os.clock() + 1.5
			end
		end
		local function isAutoCreateMission2()
			if Settings.AutoCreateMission then
				return
			end
			if Settings.AutoBestGrade or Settings.AutoBoostMission then
				prev7 = os.clock() + 1.5
			end
		end
		local prev6 = nil
		local prev5 = false
		local function getLeader()
			local missions = ReplicatedStorage2:FindFirstChild("Missions")
			if not missions then
				return nil
			end
			for i, v in ipairs(missions:GetChildren()) do
				local leader = v:FindFirstChild("Leader")
				if leader and leader:IsA("ValueBase") and leader.Value == LocalPlayer.Name then
					return v
				end
			end
			return nil
		end
		local function cb11()
			if prev6 and prev6.Parent ~= nil then
				return true
			end
			return getLeader() ~= nil
		end
		local prev4 = {}
		local function cb10(arg2, arg3, arg4)
			return table.find(arg2, arg3) and arg3 or arg4
		end
		local function cb9(input11, input12)
			local val, tmp = {}, {}
			if type(input12) == "table" then
				for i, v in ipairs(input12) do
					if table.find(input11, v) and not tmp[v] then
						tmp[v] = true
						val[#val + 1] = v
					end
				end
			end
			return val
		end
		Settings.MissionSelect = cb10(data4, Settings.MissionSelect, data4[1])
		Settings.MissionObjective = cb10(handler11(Settings.MissionSelect), Settings.MissionObjective, "Skirmish")
		Settings.MissionLevel = cb10(data3, Settings.MissionLevel, data3[1])
		Settings.MissionModifiers = cb9(data2, Settings.MissionModifiers)
		Settings.AdvMissionSelect = cb10(data4, Settings.AdvMissionSelect, data4[1])
		Settings.AdvMissionObjective = cb10(handler11(Settings.AdvMissionSelect), Settings.AdvMissionObjective, "Skirmish")
		Settings.AdvMissionLevel = cb10(data3, Settings.AdvMissionLevel, data3[1])
		Settings.AdvMissionModifiers = cb9(data2, Settings.AdvMissionModifiers)
		local prev3
		local function cb8()
			local val = handler11(Settings.MissionSelect)
			if not table.find(val, Settings.MissionObjective) then
				Settings.MissionObjective = val[1]
			end
			if prev3 then
				pcall(function()
					local res = table.find(val, Settings.MissionObjective) or 1
					prev3.Options = val
					prev3.Value = res
					prev3.Label = val[res]
				end)
			end
			scheduleRefresh()
		end
		local prev2
		local function cb7()
			local val = handler11(Settings.AdvMissionSelect)
			if not table.find(val, Settings.AdvMissionObjective) then
				Settings.AdvMissionObjective = val[1]
			end
			if prev2 then
				pcall(function()
					local res = table.find(val, Settings.AdvMissionObjective) or 1
					prev2.Options = val
					prev2.Value = res
					prev2.Label = val[res]
				end)
			end
			scheduleRefresh()
		end
		local function isMissionSelect(input10)
			if input10 == "MissionObjective" then
				return handler11(Settings.MissionSelect)
			elseif input10 == "AdvMissionObjective" then
				return handler11(Settings.AdvMissionSelect)
			end
			return nil
		end
		local function cb6(input5, input6, input7, input8, input9, target3)
			local cur = (input9 or out4):Row()
			target3 = target3 or applySetting2
			cur:Left():TitleStack({ Title = input5, Subtitle = input6 })
			local tmp = cur:Right():PullDownButton({
				Label = Settings[input8],
				Options = input7,
				Value = table.find(input7, Settings[input8]) or 1,
				ValueChanged = function(key, val)
					local res = isMissionSelect(input8) or input7
					if res[val] then
						Settings[input8] = res[val]
						key.Label = res[val]
						scheduleRefresh()
						if input8 == "MissionSelect" then
							cb8()
						elseif input8 == "AdvMissionSelect" then
							cb7()
						end
						target3()
					end
				end,
			})
			stylePullDown(tmp)
			Widgets.Add(function()
				local val = isMissionSelect(input8) or input7
				local res = table.find(val, Settings[input8]) or 1
				tmp.Value = res
				tmp.Label = val[res]
			end)
			return tmp
		end
		local function pick(obj11, obj12, input2, input3, input4, target2)
			local cur = (input4 or out4):Row()
			target2 = target2 or applySetting2
			cur:Left():TitleStack({ Title = obj11, Subtitle = obj12 })
			local function cb(obj)
				local res = type(obj) == "table" and obj or { obj }
				local val = {}
				for i, v in ipairs(uiKey.ValidIndexes(res, #input2)) do
					val[#val + 1] = input2[v]
				end
				Settings[input3] = val
				scheduleRefresh()
				target2()
			end
			local tmp = {}
			for k, item in ipairs(input2) do
				if table.find(Settings[input3], item) then
					tmp[#tmp + 1] = k
				end
			end
			local ok, err = pcall(function()
				return cur:Right():PopUpButton({
					Options = input2,
					Maximum = #input2,
					Value = tmp,
					Placeholder = "None",
					ValueChanged = function(key, val)
						cb(val)
					end,
				})
			end)
			if not ok or not err then
				err = cur:Right():PullDownButton({
					Label = Settings[input3][1] or "None",
					Options = input2,
					Value = table.find(input2, Settings[input3][1]) or 1,
					ValueChanged = function(key, val)
						cb(val)
						key.Label = input2[val] or "None"
					end,
				})
			end
			stylePullDown(err)
			Widgets.Add(function()
				if ok then
					local val = {}
					for i, v in ipairs(input2) do
						if table.find(Settings[input3], v) then
							val[#val + 1] = i
						end
					end
					err.Value = val
				else
					local res = table.find(input2, Settings[input3][1]) or 1
					err.Value = res
					err.Label = input2[res]
				end
			end)
		end
		local function cb5(obj7, obj8, obj9, obj10, cb4)
			local res = (obj10 or out4):Row()
			prev4[obj9] = { stack = res:Left():TitleStack({ Title = obj7, Subtitle = obj8 }), text = obj8 }
			prev8[obj9] = Widgets.Link(
				res:Right():Toggle({
					Value = Settings[obj9],
					ValueChanged = function(key, val)
						Settings[obj9] = val and true or false
						scheduleRefresh()
						if cb4 then
							cb4(Settings[obj9])
						end
					end,
				}),
				Settings,
				obj9
			)
		end
		local cur12 = true
		local cur11
		cb6("Select Mission", "Choose the mission.", data4, "MissionSelect")
		prev3 = cb6(
			"Select Objective",
			"Objectives available for the selected map.",
			handler11(Settings.MissionSelect),
			"MissionObjective"
		)
		Widgets.Add(cb8)
		cb6("Select Difficulty", "Difficulty used when creating the room.", data3, "MissionLevel")
		pick("Select Modifiers", "Tick the Modifiers to apply after creating.", data2, "MissionModifiers")
		cb5("Auto Create Mission", "Keeps a room ready with these settings.", "AutoCreateMission", out2, function(obj6)
			if obj6 then
				cb12("AutoCreateRaid", false)
				cb12("AutoCreateWave", false)
			end
			if obj6 and not cur12 then
				prev7 = os.clock()
				Hub.autoPaused = false
			end
		end)
		cb5(
			"Auto Start Missions",
			"Starts the mission in your room. Remembered next time.",
			"AutoStartMission",
			out2,
			function(obj4)
				if obj4 then
					cb12("AutoStartRaid", false)
					cb12("AutoStartWave", false)
				end
			end
		)
		local cur10 = out2:Row()
		local cur9 = "Seconds between starts (" .. MIN_DELAY .. " - " .. MAX_DELAY .. ")."
		prev4.JoinDelay = { stack = cur10:Left():TitleStack({ Title = "Join Delay", Subtitle = cur9 }), text = cur9 }
		local cur8 = cur10:Right()
		local cur7 = cur8:Label({ Text = Settings.MissionJoinDelay .. "s" })
		Widgets.Link(
			cur8:Slider({
				Minimum = MIN_DELAY,
				Maximum = MAX_DELAY,
				Value = Settings.MissionJoinDelay,
				ValueChanged = function(key, val)
					Settings.MissionJoinDelay = clampDelay(val)
					pcall(function()
						cur7.Text = Settings.MissionJoinDelay .. "s"
					end)
					scheduleRefresh()
				end,
			}),
			Settings,
			"MissionJoinDelay",
			function(obj4, obj5)
				pcall(function()
					cur7.Text = obj5 .. "s"
				end)
			end
		)
		local cur6 = out2:Row()
		cur6:Left():TitleStack({ Title = "Next Mission", Subtitle = "Countdown to the next start." })
		local cur5 = cur6:Right():Label({ Text = "Off" })
		local cur4 = nil
		local function score(flag2)
			if flag2 == cur4 then
				return
			end
			cur4 = flag2
			pcall(function()
				cur5.Text = flag2
			end)
		end
		local function pick()
			return cb11()
		end
		local tmp12 = 14916516914
		local cur3 = (game.PlaceId == tmp12)
		local cur2 = 8
		local tmp12 = 1.5
		local tmp11 = nil
		local function probe(...)
			if not tmp11 or not tmp11.Parent then
				tmp11 = selectCharacter()
			end
			if not tmp11 then
				return false, "remote not found"
			end
			local prev = tmp11
			local packed = table.pack(...)
			local val, tmp, cur = false, false, nil
			task.spawn(function()
				tmp, cur = pcall(function()
					return Hub.Net.Invoke(prev, table.unpack(packed, 1, packed.n))
				end)
				val = true
			end)
			local now = os.clock()
			while not val and os.clock() - now < cur2 do
				task.wait(0.1)
			end
			if not val then
				return false, "timeout"
			end
			return tmp, cur
		end
		local autoCreateBusy = false
		local tmp10 = 0.17
		local function schedule(obj3)
			if not cur3 then
				if not obj3 then
					createRoom("Not in the lobby place")
				end
				return false
			end
			local res, val = probe("S_Missions", "Leave")
			if not obj3 then
				createRoom(res and "Leave sent" or ("Leave failed: " .. tostring(val)))
			end
			return res
		end
		local function flush(item12)
			local function cb(obj)
				if type(obj) ~= "string" then
					return false
				end
				local val = obj:match("^%s*(%a+)")
				if not val then
					return false
				end
				val = val:lower()
				for i, v in ipairs(data3) do
					local found = v:match("^(%S+)")
					if found and found:lower() == val then
						return true
					end
				end
				return false
			end
			local function isWalkChildren(item)
				if typeof(item) ~= "Instance" then
					return nil
				end
				local out, data = pcall(function()
					return item.Value
				end)
				if out and type(data) == "string" and data ~= "" then
					return data
				end
				local cur, prev = pcall(function()
					return item:GetAttributes()
				end)
				if cur and type(prev) == "table" then
					for i, k in pairs(prev) do
						local text = tostring(i):lower()
						if (text:find("diff") or text:find("grade") or text:find("level")) and cb(k) then
							return k
						end
					end
					for i, v in pairs(prev) do
						if cb(v) then
							return v
						end
					end
				end
				local val, tmp = pcall(function()
					return item:GetChildren()
				end)
				if val and type(tmp) == "table" then
					for i, k in ipairs(tmp) do
						if k:IsA("ValueBase") and k.Name ~= "Leader" then
							local ok, res = pcall(function()
								return k.Value
							end)
							if ok and cb(res) then
								local key = k.Name:lower()
								if key:find("diff") or key:find("grade") or key:find("level") then
									return res
								end
							end
						end
					end
					for i, v in ipairs(tmp) do
						if v:IsA("ValueBase") and v.Name ~= "Leader" then
							local ok, res = pcall(function()
								return v.Value
							end)
							if ok and cb(res) then
								return res
							end
						end
					end
				end
				local ok2, err = pcall(function()
					return item:GetDescendants()
				end)
				if ok2 and type(err) == "table" then
					for i, k in ipairs(err) do
						if k:IsA("ValueBase") and k.Name ~= "Leader" then
							local ok, res = pcall(function()
								return k.Value
							end)
							if ok and cb(res) then
								return res
							end
						end
						local ok, res = pcall(function()
							return k:GetAttributes()
						end)
						if ok and type(res) == "table" then
							for i, v in pairs(res) do
								if cb(v) then
									return v
								end
							end
						end
					end
				end
				return nil
			end
			if type(item12) == "table" then
				for i, v in ipairs({ "Difficulty", "difficulty", "Grade", "Value" }) do
					if cb(item12[v]) then
						return item12[v]
					end
				end
				item12 = nil
			end
			local val = isWalkChildren(item12)
			if val then
				return val
			end
			local res = getLeader()
			if res and res ~= item12 then
				val = isWalkChildren(res)
				if val then
					return val
				end
			end
			return nil
		end
		local function getMissions()
			local val = {}
			local missions = ReplicatedStorage2:FindFirstChild("Missions")
			if missions then
				for i, v in ipairs(missions:GetChildren()) do
					val[v] = true
				end
			end
			return val
		end
		local function findChild(item11)
			local missions = ReplicatedStorage2:FindFirstChild("Missions")
			if not missions then
				return nil
			end
			for i, v in ipairs(missions:GetChildren()) do
				if not item11[v] then
					local leader = v:FindFirstChild("Leader")
					local val
					if leader and leader:IsA("ValueBase") then
						pcall(function()
							val = leader.Value
						end)
					end
					if
						val == nil
						or tostring(val) == LocalPlayer.Name
						or tostring(val) == LocalPlayer.DisplayName
						or tostring(val) == tostring(LocalPlayer.UserId)
					then
						return v
					end
				end
			end
			return getLeader()
		end
		local function queue(item10)
			if typeof(item10) ~= "Instance" then
				return "<" .. typeof(item10) .. ">"
			end
			local path = { item10:GetFullName() }
			pcall(function()
				for i, v in pairs(item10:GetAttributes()) do
					path[#path + 1] = "@" .. tostring(i) .. "=" .. tostring(v)
				end
			end)
			pcall(function()
				for i, v in ipairs(item10:GetDescendants()) do
					local val = ""
					if v:IsA("ValueBase") then
						pcall(function()
							val = "=" .. tostring(v.Value)
						end)
					end
					path[#path + 1] = v.Name .. ":" .. v.ClassName .. val
					if #path > 60 then
						break
					end
				end
			end)
			return table.concat(path, "\n")
		end
		local function stop(item9)
			if typeof(item9) ~= "Instance" then
				return nil
			end
			local ok, res = pcall(function()
				return item9.Name
			end)
			if ok and type(res) == "string" then
				return res
			end
			return nil
		end
		local function start(item8)
			return (item8 or ""):match("^(%S+)") or "Easy"
		end
		local function refresh(item7)
			if type(item7) ~= "string" then
				return nil
			end
			local found = item7:match("^%s*(%a+)")
			return found and found:lower() or nil
		end
		local function isReadAttr()
			local function attributes(key)
				local ok, res = pcall(function()
					return key:GetAttributes()
				end)
				if not ok or type(res) ~= "table" then
					return nil
				end
				local val, tmp
				for i, v in pairs(res) do
					local text = tostring(i):lower()
					if text:find("boost") then
						if type(v) == "string" and table.find(data4, v) then
							val = v
						elseif type(v) == "number" and (text:find("time") or text:find("left")) then
							tmp = v
						end
					end
				end
				return val, tmp
			end
			local boostedMap = workspace:GetAttribute("Boosted_Map")
			local boostedTimer = workspace:GetAttribute("Boosted_Timer")
			if type(boostedMap) ~= "string" or not table.find(data4, boostedMap) then
				boostedMap, boostedTimer = nil, nil
				for i, v in ipairs({ workspace, ReplicatedStorage2, LocalPlayer }) do
					local res, val = attributes(v)
					if res then
						boostedMap, boostedTimer = res, val
						break
					end
				end
			end
			if not boostedMap then
				return nil
			end
			if type(boostedTimer) == "number" and boostedTimer <= 3 then
				return nil
			end
			return boostedMap, (type(boostedTimer) == "number") and boostedTimer or nil
		end
		local tmp9 = nil
		local tmp8 = 600
		local tbl2 = { E = 1, D = 2, C = 3, B = 4, A = 5, S = 6 }
		local function draw(item6)
			if type(item6) ~= "string" then
				return nil
			end
			local key = item6:upper()
			local found, val = key:match("[%[%(]%s*([ABCDES])([%+%-]?)%s*GRADE%f[%A]")
			if not found then
				found, val = key:match("%f[%a]([ABCDES])([%+%-]?)%s*GRADE%f[%A]")
			end
			if not found then
				found, val = key:match("%f[%a]GRADE%f[%A]%s*[%[%(:]*%s*([ABCDES])([%+%-]?)")
			end
			if not found then
				return nil
			end
			return tbl2[found] * 2 + (val == "+" and 1 or 0)
		end
		local function parse(item5)
			if type(item5) ~= "string" then
				return nil
			end
			local out = item5:gsub("<[^>]->", ""):gsub("^%s+", ""):gsub("%s+$", "")
			local key, val = out:upper():match("^[%[%(]?%s*([ABCDES])([%+%-]?)%s*[%]%)]?$")
			if not key then
				return nil
			end
			return tbl2[key] * 2 + (val == "+" and 1 or 0)
		end
		local function isFindChild()
			local buf
			pcall(function()
				local interface = PlayerGui:FindFirstChild("Interface")
				buf = interface and interface:FindFirstChild("Equipment", true)
			end)
			local copy, cfg, list = pcall(function()
				if not buf then
					return nil, nil
				end
				local val, tmp
				for i, v in ipairs(buf:GetDescendants()) do
					if
						v.Name == "Current"
						and v:IsA("TextLabel")
						and v.Parent
						and v.Parent.Name == "Upgrade_Values"
					then
						local res = parse(v.Text)
						if res and (not val or res > val) then
							val, tmp = res, v.Text
						end
					end
				end
				return val, tmp
			end)
			if copy and cfg then
				return cfg, list, "upgrade-current"
			end
			local inst, node, entry = pcall(function()
				if not buf then
					return nil, nil
				end
				local out = {}
				for v, k in ipairs(buf:GetDescendants()) do
					if (k:IsA("TextLabel") or k:IsA("TextButton")) and type(k.Text) == "string" then
						local res = parse(k.Text)
						if res then
							out[#out + 1] =
								{ r = res, text = k.Text, x = k.AbsolutePosition.X, y = k.AbsolutePosition.Y }
						end
					end
				end
				if #out == 0 then
					return nil, nil
				end
				local cur, prev
				for j = 1, #out do
					for i = 1, #out do
						local val, tmp = out[j], out[i]
						if tmp.r == val.r + 1 then
							local n = math.abs(val.y - tmp.y)
							if n <= 40 and (not prev or n < prev) then
								cur, prev = val, n
							end
						end
					end
				end
				if cur then
					return cur.r, cur.text
				end
				return nil, nil
			end)
			if inst and node then
				return node, entry, "panel"
			end
			local prev, out, data = pcall(function()
				for i, v in pairs(LocalPlayer:GetAttributes()) do
					local text = tostring(i):lower()
					if (text:find("grade") or text:find("bladerank") or text == "rank") and type(v) == "string" then
						local res = parse(v) or draw(v)
						if res then
							return res, i .. "=" .. v
						end
					end
				end
				return nil, nil
			end)
			if prev and out then
				return out, data, "attr"
			end
			local tmp, cur = pcall(function()
				return PlayerGui.Interface.Equipment.Categories.Upgrades.Main.Title.Text
			end)
			if tmp and type(cur) == "string" then
				local res = draw(cur)
				if res then
					return math.max(2, res - 1), cur, "title-1"
				end
			end
			local ok, err, ok2, val = pcall(function()
				if not buf then
					return nil, nil
				end
				for i, v in ipairs(buf:GetDescendants()) do
					if (v:IsA("TextLabel") or v:IsA("TextButton")) and type(v.Text) == "string" then
						local res = draw(v.Text)
						if res then
							return math.max(2, res - 1), v.Text, "scan-1"
						end
					end
				end
				return nil, nil
			end)
			if ok and err then
				return err, ok2, val
			end
			return nil
		end
		local function build()
			local out = {}
			for j = #data3, 1, -1 do
				out[#out + 1] = start(data3[j])
			end
			local tmp, cur, prev = isFindChild()
			Hub.LastGear = tmp and ((tostring(cur):gsub("%s+", " ")) .. "/" .. tostring(tmp) .. "/" .. tostring(prev))
				or "unread"
			if tmp9 and os.clock() - tmp9.at < tmp8 and tmp9.gear == tmp then
				local res = table.find(out, tmp9.key)
				if res then
					local val = {}
					for i = res, #out do
						val[#val + 1] = out[i]
					end
					return val
				end
			end
			return out
		end
		cur11 = function(item4)
			if not cur3 then
				createRoom("Not in the lobby place")
				return false
			end
			if autoCreateBusy then
				createRoom("Busy - turn Auto Create off and on again")
				return false
			end
			autoCreateBusy = true
			local function isAutoBestGrade()
				if item4 then
					if Settings.AutoBestGrade or Settings.AutoBoostMission then
						return false
					end
				elseif Settings.AutoCreateMission then
					return false
				end
				createRoom("Stopped (Auto Create turned off)")
				autoCreateBusy = false
				return true
			end
			local missionSelect = Settings.MissionSelect
			local missionObjective = Settings.MissionObjective
			local cb = (item4 and Settings.AutoBoostMission) and isReadAttr() or nil
			local state = {}
			if cb then
				state[#state + 1] = cb
			end
			if cb ~= missionSelect then
				state[#state + 1] = missionSelect
			end
			local slot = item4 and Settings.AutoBestGrade
			local missionLevel = Settings.MissionLevel
			local missionModifiers = Settings.MissionModifiers
			local ref = start(missionLevel)
			local label, frame, btn = nil, nil, nil
			local kind = nil
			local flag, mode = {}, false
			local buf = {}
			for row, child in ipairs(data3) do
				buf[refresh(child)] = true
			end
			for row, key in ipairs(state) do
				local list = slot and build() or { ref }
				if slot then
					flag[#flag + 1] = "first=" .. tostring(list[1])
				end
				local cfg = false
				local copy = true
				local entry = nil
				for v, k in ipairs(list) do
					if entry then
						if refresh(k) ~= entry then
							continue
						end
						entry = nil
					end
					if copy then
						createRoom(("Leaving old room... (%s)"):format(key))
						schedule(true)
						task.wait(0.6)
						copy = false
					end
					if isAutoBestGrade() then
						return false
					end
					createRoom(
						("Creating %s (%s)%s%s..."):format(
							key,
							k,
							key == cb and " (boost)" or "",
							slot and " (best grade)" or ""
						)
					)
					local inst, node
					local data = getMissions()
					for j = 1, (slot and 2 or 1) do
						if j > 1 then
							createRoom(("Retrying %s (%s)..."):format(key, k))
							task.wait(1.2)
							if isAutoBestGrade() then
								return false
							end
						end
						inst, node = probe(
							"S_Missions",
							"Create",
							{
								Difficulty = k,
								Type = "Missions",
								Objective = table.find(handler11(key), missionObjective) and missionObjective or "Skirmish",
								Name = key,
							}
						)
						if not inst then
							if node == "timeout" or node == "remote not found" then
								break
							end
							if not slot then
								break
							end
							node = nil
						else
							break
						end
					end
					if not inst and (node == "timeout" or node == "remote not found" or not slot) then
						createRoom("Create failed: " .. tostring(node), true)
						autoCreateBusy = false
						return false
					end
					if isAutoBestGrade() then
						return false
					end
					if not inst then
						node = nil
					end
					if node == nil or node == false then
						kind = "Create refused (no room returned)"
						flag[#flag + 1] = k .. ":refused"
						if not slot then
							cfg = true
							break
						end
						continue
					end
					copy = true
					local out = stop(node)
					if out and out ~= key then
						kind = key .. " is locked"
						cfg = true
						break
					end
					local prev = node
					if typeof(prev) ~= "Instance" then
						local val
						for i = 1, 10 do
							val = findChild(data)
							if val then
								break
							end
							task.wait(0.25)
						end
						if val then
							prev = val
						end
					end
					local cur = flush(prev)
					local val, tmp = refresh(cur), refresh(k)
					for j = 1, 6 do
						if val == tmp then
							break
						end
						task.wait(0.3)
						if typeof(prev) ~= "Instance" then
							prev = findChild(data) or prev
						end
						cur = flush(prev)
						val = refresh(cur)
					end
					if val == nil then
						local res = queue(prev)
						Hub.LastRoomDump = res
						Hub.out("[AZ AOTR v2] room grade unreadable:\n" .. res)
						pcall(function()
							if type(writefile) == "function" then
								if
									type(makefolder) == "function"
									and type(isfolder) == "function"
									and not isfolder("AZ_AOTR_v2")
								then
									makefolder("AZ_AOTR_v2")
								end
								writefile(
									"AZ_AOTR_v2/LastRoom.txt",
									"key=" .. tostring(k) .. " reply=" .. typeof(node) .. "\n" .. res
								)
							end
						end)
					end
					flag[#flag + 1] = k
						.. ">"
						.. tostring(cur)
						.. (
							(cur == nil)
								and ("{" .. typeof(node) .. (typeof(prev) == "Instance" and (":" .. prev.ClassName) or ":noroom") .. "}")
							or ""
						)
					if val == nil then
						if slot and v < #list then
							continue
						end
						mode = true
					end
					if val == nil or not buf[val] or val == tmp then
						if val ~= nil and not buf[val] then
							mode = true
						end
						label, frame, btn = key, k, (typeof(prev) == "Instance" and prev or node)
						break
					end
					if slot and val ~= nil then
						for i = v + 1, #list do
							if refresh(list[i]) == val then
								entry = val
								break
							end
						end
					end
					if not slot then
						schedule(true)
						applySetting3(nil, true)
						createRoom(missionLevel .. " is locked", true)
						autoCreateBusy = false
						return false
					end
				end
				if btn then
					break
				end
				if not cfg then
					kind = kind or "No playable difficulty found"
				end
			end
			if not btn then
				schedule(true)
				local joined = (#flag > 0) and (" [" .. table.concat(flag, ", ") .. "]") or ""
				createRoom((kind or "Create refused (no room returned)") .. joined, true)
				autoCreateBusy = false
				return false
			end
			prev6 = (typeof(btn) == "Instance") and btn or prev6
			prev5 = item4 and true or false
			if slot and not mode then
				tmp9 = { key = frame, at = os.clock(), gear = (isFindChild()) }
			end
			local tmp = {}
			for k, item in ipairs(data2) do
				if table.find(missionModifiers, item) then
					tmp[#tmp + 1] = item
				end
			end
			for i, v in ipairs(tmp) do
				createRoom(("Modifier %d/%d: %s"):format(i, #tmp, v))
				local res, val = probe("S_Missions", "Modify", v)
				if not res then
					createRoom("Modify failed (" .. v .. "): " .. tostring(val), true)
					autoCreateBusy = false
					return false
				end
				task.wait(tmp10)
				if isAutoBestGrade() then
					return false
				end
			end
			createRoom(
				((slot and ("{gear " .. tostring(Hub.LastGear) .. "} ")) or "")
					.. ("Room created: %s%s / %s%s%s%s"):format(
						label,
						label == cb and " (boost)" or "",
						frame,
						slot and " (best)" or "",
						mode and " (unverified)" or "",
						(slot and #flag > 0) and (" [" .. table.concat(flag, ", ") .. "]") or ""
					)
			)
			autoCreateBusy = false
			return true
		end
		local function send()
			if not cur3 then
				createRoom("Not in the lobby place")
				return false
			end
			if autoCreateBusy then
				return false
			end
			autoCreateBusy = true
			createRoom("Starting mission...")
			local res, val = probe("S_Missions", "Start")
			createRoom(res and "Start sent" or ("Start failed: " .. tostring(val)), not res)
			autoCreateBusy = false
			return res
		end
		local tmp7 = out2:Row()
		tmp7:Left():TitleStack({ Title = "Leave Room", Subtitle = "Leave the current mission room." })
		local tmp6 = tmp7:Right():Button({ Label = "Leave", Callback = function() end })
		debounce(tmp6, function()
			applySetting3("left the room")
			Hub.autoPaused = true
			task.spawn(function()
				local now = os.clock()
				while autoCreateBusy and os.clock() - now < 10 do
					task.wait(0.1)
				end
				if autoCreateBusy then
					createRoom("Busy - try again in a moment")
					return
				end
				schedule(false)
			end)
		end)
		task.spawn(function()
			local inst = os.clock() + 4
			local out, data = 0, 0
			local cur, prev = nil, nil
			local function cb(flag)
				if flag ~= prev then
					prev = flag
					if flag then
						createRoom(flag)
					end
				end
			end
			while isAlive() do
				task.wait(0.5)
				local now = os.clock()
				if autoCreateBusy then
					cur = cur or now
					if now - cur > 150 then
						autoCreateBusy = false
						cur = nil
						createRoom("Auto Create was stuck - reset, trying again", true)
					end
				else
					cur = nil
				end
				local tmp = not Settings.AutoCreateMission
					and (Settings.AutoBestGrade or Settings.AutoBoostMission)
					and not Settings.AutoCreateRaid
					and not Settings.AutoStartRaid
					and not (Settings.AutoCreateWave and Hub.PlayOn())
					and not (Settings.AutoStartWave and Hub.PlayOn())
					and not Hub.autoPaused
				if cur3 and (Settings.AutoCreateMission or tmp) and not autoCreateBusy then
					if now < inst then
						cb(("Auto Create: starting in %ds"):format(math.ceil(inst - now)))
					elseif Hub.Coord.Blocker(100) then
						cb("Waiting for " .. tostring(Hub.Coord.last) .. " to finish")
					else
						local val = false
						if prev7 and now >= prev7 then
							prev7 = nil
							val = true
						elseif now >= data and not cb11() then
							val = true
						end
						if val then
							prev = nil
							local ok, err = pcall(cur11, tmp)
							if not ok then
								autoCreateBusy = false
								Hub.out("[AZ AOTR v2] CreateRoomOnce error: " .. tostring(err))
								createRoom("Create error: " .. tostring(err), true)
								err = false
							end
							if err then
								out = 0
								data = os.clock() + 20
							elseif Settings.AutoCreateMission or tmp then
								out += 1
								data = os.clock() + 6
								if out >= 5 then
									out = 0
									if Settings.AutoCreateMission then
										applySetting3(nil, true)
									else
										Hub.autoPaused = true
									end
									createRoom("Auto Create stopped (failed 5 times)", true)
								end
							end
						end
					end
				end
			end
		end)
		task.spawn(function()
			local data = nil
			local out = nil
			while isAlive() do
				local prev = cb11()
				if out ~= prev5 then
					out = prev5
					data = nil
				end
				local tmp, cur
				if prev5 then
					tmp = Settings.AdvAutoStartMission
					cur = Settings.AdvMissionJoinDelay
				else
					tmp = Settings.AutoStartMission
					cur = Settings.MissionJoinDelay
				end
				if not cur3 then
					data = nil
					score("Wrong place")
				elseif not tmp then
					data = nil
					score("Off")
				elseif not prev then
					data = nil
					score("Waiting for room...")
				elseif Hub.Coord.Blocker(100) then
					data = nil
					score("Waiting: " .. tostring(Hub.Coord.last))
				else
					local now = os.clock()
					local res = clampDelay(cur)
					if not data then
						data = now
					end
					local val = data + res - now
					if val <= 0 then
						score("Starting now...")
						send()
						data = os.clock()
					else
						score(("Next mission in %ds"):format(math.ceil(val)))
					end
				end
				task.wait(0.25)
			end
		end)
		local tmp5 =
			missionsTab:PageSection({ Title = "Advance Missions", Subtitle = "Auto-pick the best grade or boost mission." })
		local tmp4 = tmp5:Form()
		local function save()
			if cur12 then
				return
			end
			Hub.autoPaused = false
			tmp9 = nil
			isAutoCreateMission2()
		end
		cb5("Auto Select Best Grade", "Creates the highest difficulty you can play.", "AutoBestGrade", tmp4, save)
		cb5(
			"Auto Select Boost Mission",
			"Creates the map that has the reward boost now.",
			"AutoBoostMission",
			tmp4,
			save
		)
		cb5(
			"Advance: Auto Start Missions",
			"Starts the mission in your room. Remembered next time.",
			"AdvAutoStartMission",
			tmp4,
			function(item3)
				if item3 then
					cb12("AutoStartRaid", false)
					cb12("AutoStartWave", false)
				end
			end
		)
		local tmp3 = tmp4:Row()
		tmp3:Left():TitleStack({ Title = "Advance: Join Delay", Subtitle = cur9 })
		local val12 = tmp3:Right()
		local tmp2 = val12:Label({ Text = Settings.AdvMissionJoinDelay .. "s" })
		Widgets.Link(
			val12:Slider({
				Minimum = MIN_DELAY,
				Maximum = MAX_DELAY,
				Value = Settings.AdvMissionJoinDelay,
				ValueChanged = function(key, val)
					Settings.AdvMissionJoinDelay = clampDelay(val)
					pcall(function()
						tmp2.Text = Settings.AdvMissionJoinDelay .. "s"
					end)
					scheduleRefresh()
				end,
			}),
			Settings,
			"AdvMissionJoinDelay",
			function(val12, item2)
				pcall(function()
					tmp2.Text = item2 .. "s"
				end)
			end
		)
		local val11 = tmp4:Row()
		val11:Left():TitleStack({ Title = "Boost Now", Subtitle = "Map with the reward boost right now." })
		local val10 = val11:Right():Label({ Text = "-" })
		local val9 = tmp4:Row()
		val9:Left():TitleStack({ Title = "Best Grade Found", Subtitle = "Highest difficulty the last room got." })
		local val8 = val9:Right():Label({ Text = "-" })
		task.spawn(function()
			local prev, out
			while isAlive() do
				local res, cur = isReadAttr()
				local tmp = "No boost"
				if res then
					tmp = res
					if cur then
						tmp = ("%s (%d:%02d)"):format(res, math.floor(cur / 60), math.floor(cur % 60))
					end
				end
				local val = tmp9 and tmp9.key or "-"
				if tmp ~= prev then
					prev = tmp
					pcall(function()
						val10.Text = tmp
					end)
				end
				if val ~= out then
					out = val
					pcall(function()
						val8.Text = val
					end)
				end
				task.wait(1)
			end
		end)
		pcall(function()
			workspace:GetAttributeChangedSignal("Boosted_Map"):Connect(function()
				if not isAlive() or cur12 or not Settings.AutoBoostMission then
					return
				end
				isAutoCreateMission2()
			end)
		end)
		if not hasFileIO then
			createRoom("Can't save settings (executor has no file access)", true)
		elseif Settings.AutoCreateMission or Settings.AutoStartMission then
			if cur3 then
				createRoom("Resuming your saved Auto switches...")
			else
				createRoom("Saved Auto switches will run in the lobby place")
			end
		end
		Hub.Guard("block@5425", function()
			local val7 = {
				{ name = "Attack Titan", map = "Trost", diffs = { "Hard", "Severe", "Aberrant", "Freedom" } },
				{ name = "Armored Titan", map = "Shiganshina", diffs = { "Hard", "Severe", "Aberrant", "Freedom" } },
				{ name = "Female Titan", map = "Stohess", diffs = { "Hard", "Severe", "Aberrant", "Freedom" } },
				{ name = "Colossal Titan", map = "Shiganshina", diffs = { "Aberrant" }, minimum = 3 },
			}
			local val6 = {}
			for value, rec in ipairs(val7) do
				val6[value] = rec.name
			end
			local val5 = { "Hard (C- Grade)", "Severe", "Aberrant (A Grade)", "Freedom (S- Grade)" }
			local function collect(val4)
				for i, v in ipairs(val7) do
					if v.name == val4 then
						return v
					end
				end
				return val7[1]
			end
			local function scan()
				local res = collect(Settings.RaidSelect)
				if table.find(res.diffs, Settings.RaidLevel) then
					return Settings.RaidLevel
				end
				return res.diffs[#res.diffs]
			end
			Settings.RaidSelect = cb10(val6, Settings.RaidSelect, val6[1])
			Settings.RaidModifiers = cb9(data2, Settings.RaidModifiers)
			if not table.find({ "Hard", "Severe", "Aberrant", "Freedom" }, Settings.RaidLevel) then
				Settings.RaidLevel = "Hard"
			end
			local res12 = raidModeTab:PageSection({
				Title = "Raid Settings",
				Subtitle = "Raids start at Hard. Colossal Titan is Aberrant only.",
			})
			local res11 = res12:Form()
			local res10 = raidModeTab:PageSection({
				Title = "Auto Raid",
				Subtitle = "Create your raid room first, then turn on Auto Start.",
			})
			local res9 = res10:Form()
			local res8 = res11:Row()
			res8:Left():TitleStack({ Title = "Raid Status", Subtitle = "Current step and last result." })
			local res7 = res8:Right():Label({ Text = "Idle" })
			local val2 = nil
			pcall(function()
				local res = invokeGuiButton(res7)
				if res then
					val2 = res.TextColor3
				end
			end)
			local function check(key11, key12)
				pcall(function()
					res7.Text = tostring(key11)
				end)
				pcall(function()
					local res = invokeGuiButton(res7)
					if not res then
						return
					end
					if key12 then
						res.TextColor3 = prev10
					elseif val2 then
						res.TextColor3 = val2
					end
				end)
			end
			local val3 = nil
			local function wrap()
				if Settings.AutoCreateRaid then
					val3 = os.clock() + 1.5
				end
			end
			local function applySetting(key11)
				if not Settings.AutoCreateRaid then
					return
				end
				Settings.AutoCreateRaid = false
				scheduleRefresh()
				cb12("AutoCreateRaid", false)
			end
			local val2
			local function loop(key8, key9, key10, cb2, cb3)
				local cur = res11:Row()
				cur:Left():TitleStack({ Title = key8, Subtitle = key9 })
				local tmp = cur:Right():PullDownButton({
					Label = cb2(),
					Options = key10,
					Value = table.find(key10, cb2()) or 1,
					ValueChanged = function(key, val)
						if key10[val] then
							cb3(key10[val])
							key.Label = key10[val]
							scheduleRefresh()
							wrap()
						end
					end,
				})
				stylePullDown(tmp)
				local function setValue()
					local res = table.find(key10, cb2()) or 1
					pcall(function()
						tmp.Value = res
						tmp.Label = key10[res]
					end)
				end
				Widgets.Add(setValue)
				return setValue
			end
			local isRaidSelect2 = function() end
			loop("Select Raid", "Choose the raid boss.", val6, function()
				return Settings.RaidSelect
			end, function(key7)
				Settings.RaidSelect = key7
				task.defer(function()
					isRaidSelect2()
				end)
			end)
			local function retry()
				for i, v in ipairs({ "Hard", "Severe", "Aberrant", "Freedom" }) do
					if v == scan() then
						return val5[i]
					end
				end
				return val5[1]
			end
			isRaidSelect2 = loop("Select Difficulty", "Colossal Titan always uses Aberrant.", val5, retry, function(key6)
				Settings.RaidLevel = key6:match("^(%S+)") or "Hard"
			end)
			do
				local cur = res11:Row()
				cur:Left()
					:TitleStack({ Title = "Select Modifiers", Subtitle = "Tick the Modifiers to apply after creating." })
				local function cb(obj)
					local res = type(obj) == "table" and obj or { obj }
					local val = {}
					for i, v in ipairs(uiKey.ValidIndexes(res, #data2)) do
						val[#val + 1] = data2[v]
					end
					Settings.RaidModifiers = val
					scheduleRefresh()
					wrap()
				end
				local tmp = {}
				for k, item in ipairs(data2) do
					if table.find(Settings.RaidModifiers, item) then
						tmp[#tmp + 1] = k
					end
				end
				local ok, err = pcall(function()
					return cur:Right():PopUpButton({
						Options = data2,
						Maximum = #data2,
						Value = tmp,
						Placeholder = "None",
						ValueChanged = function(key, val)
							cb(val)
						end,
					})
				end)
				if not ok or not err then
					err = cur:Right():PullDownButton({
						Label = Settings.RaidModifiers[1] or "None",
						Options = data2,
						Value = table.find(data2, Settings.RaidModifiers[1]) or 1,
						ValueChanged = function(key, val)
							cb(val)
							key.Label = data2[val] or "None"
						end,
					})
				end
				stylePullDown(err)
				Widgets.Add(function()
					if ok then
						local val = {}
						for i, v in ipairs(data2) do
							if table.find(Settings.RaidModifiers, v) then
								val[#val + 1] = i
							end
						end
						err.Value = val
					else
						local res = table.find(data2, Settings.RaidModifiers[1]) or 1
						err.Value = res
						err.Label = data2[res]
					end
				end)
			end
			local function resolve(key5)
				if not cur3 then
					check("Not in the lobby place")
					return false
				end
				if autoCreateBusy then
					check("Busy - try again in a moment")
					return false
				end
				autoCreateBusy = true
				local inst = collect(Settings.RaidSelect)
				local data = scan()
				check("Leaving old room...")
				schedule(true)
				task.wait(0.6)
				if not key5 and not Settings.AutoCreateRaid then
					check("Stopped (Auto Create turned off)")
					autoCreateBusy = false
					return false
				end
				check(("Creating %s (%s)..."):format(inst.name, data))
				local tbl = { Difficulty = data, Type = "Raids", Objective = inst.name, Name = inst.map }
				if inst.minimum then
					tbl.Minimum = inst.minimum
				end
				local prev, out = probe("S_Missions", "Create", tbl)
				if not prev then
					check("Create failed: " .. tostring(out), true)
					autoCreateBusy = false
					return false
				end
				if out == nil or out == false then
					schedule(true)
					applySetting(true)
					check("Create refused (locked or no room returned)", true)
					autoCreateBusy = false
					return false
				end
				local cur = flush(out)
				if cur ~= nil and cur ~= data then
					schedule(true)
					applySetting(true)
					check(("%s (%s) is locked"):format(inst.name, data), true)
					autoCreateBusy = false
					return false
				end
				prev6 = (typeof(out) == "Instance") and out or prev6
				local tmp = {}
				for k, item in ipairs(data2) do
					if table.find(Settings.RaidModifiers, item) then
						tmp[#tmp + 1] = item
					end
				end
				for i, v in ipairs(tmp) do
					check(("Modifier %d/%d: %s"):format(i, #tmp, v))
					local res, val = probe("S_Missions", "Modify", v)
					if not res then
						check("Modify failed (" .. v .. "): " .. tostring(val), true)
						autoCreateBusy = false
						return false
					end
					task.wait(tmp10)
					if not key5 and not Settings.AutoCreateRaid then
						check("Stopped (Auto Create turned off)")
						autoCreateBusy = false
						return false
					end
				end
				check(("Room created: %s / %s"):format(inst.name, data))
				autoCreateBusy = false
				return true
			end
			local function isRaidSelect()
				if not cur3 then
					check("Not in the lobby place")
					return false
				end
				if autoCreateBusy then
					return false
				end
				autoCreateBusy = true
				check("Starting raid...")
				local tmp, cur = probe("S_Missions", "Start")
				local val = ""
				if tmp and type(cur) == "string" and cur ~= "" then
					val = " (" .. cur .. ")"
				end
				local res = collect(Settings.RaidSelect)
				if tmp and res.minimum then
					val = val .. " | needs " .. res.minimum .. "+ players"
				end
				check(tmp and ("Start sent" .. val) or ("Start failed: " .. tostring(cur)), not tmp)
				autoCreateBusy = false
				return tmp
			end
			cb5(
				"Auto Create Raid",
				"Keeps a raid room ready with these settings.",
				"AutoCreateRaid",
				res9,
				function(key4)
					if key4 then
						cb12("AutoCreateMission", false)
						cb12("AutoCreateWave", false)
					end
					if key4 and not cur12 then
						val3 = os.clock()
					end
				end
			)
			cb5(
				"Auto Start Raid",
				"Starts the raid in your room. Remembered next time.",
				"AutoStartRaid",
				res9,
				function(key2)
					if key2 then
						cb12("AutoStartMission", false)
						cb12("AdvAutoStartMission", false)
						cb12("AutoStartWave", false)
					end
				end
			)
			local res6 = res9:Row()
			res6:Left()
				:TitleStack({ Title = "Join Delay", Subtitle = "Seconds between starts (" .. MIN_DELAY .. " - " .. MAX_DELAY .. ")." })
			local res5 = res6:Right()
			local res4 = res5:Label({ Text = Settings.RaidJoinDelay .. "s" })
			Widgets.Link(
				res5:Slider({
					Minimum = MIN_DELAY,
					Maximum = MAX_DELAY,
					Value = Settings.RaidJoinDelay,
					ValueChanged = function(key, val)
						Settings.RaidJoinDelay = clampDelay(val)
						pcall(function()
							res4.Text = Settings.RaidJoinDelay .. "s"
						end)
						scheduleRefresh()
					end,
				}),
				Settings,
				"RaidJoinDelay",
				function(key2, key3)
					pcall(function()
						res4.Text = key3 .. "s"
					end)
				end
			)
			local res3 = res9:Row()
			res3:Left():TitleStack({ Title = "Next Raid", Subtitle = "Countdown to the next start." })
			local res2 = res3:Right():Label({ Text = "Off" })
			local acc = nil
			local function apply(e)
				if e == acc then
					return
				end
				acc = e
				pcall(function()
					res2.Text = e
				end)
			end
			local t0 = res9:Row()
			t0:Left():TitleStack({ Title = "Leave Room", Subtitle = "Leave the current raid room." })
			local sorted = t0:Right():Button({ Label = "Leave", Callback = function() end })
			debounce(sorted, function()
				applySetting(true)
				task.spawn(function()
					local now = os.clock()
					while autoCreateBusy and os.clock() - now < 10 do
						task.wait(0.1)
					end
					if autoCreateBusy then
						check("Busy - try again in a moment")
						return
					end
					local res = schedule(true)
					check(res and "Leave sent" or "Leave failed", not res)
				end)
			end)
			task.spawn(function()
				local prev = os.clock() + 4
				local tmp, cur = 0, 0
				while isAlive() do
					task.wait(0.5)
					local now = os.clock()
					if cur3 and Settings.AutoCreateRaid and not autoCreateBusy and now >= prev and not Hub.Coord.Blocker(100) then
						local val = false
						if val3 and now >= val3 then
							val3 = nil
							val = true
						elseif now >= cur and not cb11() then
							val = true
						end
						if val then
							if resolve(false) then
								tmp = 0
								cur = os.clock() + 20
							elseif Settings.AutoCreateRaid then
								tmp += 1
								cur = os.clock() + 8
								if tmp >= 3 then
									tmp = 0
									applySetting(true)
									check("Auto Create stopped (failed 3 times)", true)
								end
							end
						end
					end
				end
			end)
			task.spawn(function()
				local cur = nil
				while isAlive() do
					local tmp = cb11()
					if not cur3 then
						cur = nil
						apply("Wrong place")
					elseif not Settings.AutoStartRaid then
						cur = nil
						apply("Off")
					elseif not tmp then
						cur = nil
						apply("Waiting for room...")
					elseif Hub.Coord.Blocker(100) then
						cur = nil
						apply("Waiting: " .. tostring(Hub.Coord.last))
					else
						local now = os.clock()
						local res = clampDelay(Settings.RaidJoinDelay)
						if not cur then
							cur = now
						end
						local val = cur + res - now
						if val <= 0 then
							apply("Starting now...")
							isRaidSelect()
							cur = os.clock()
						else
							apply(("Next raid in %ds"):format(math.ceil(val)))
						end
					end
					task.wait(0.25)
				end
			end)
			Hub.Guard("block@5754", function()
				local mode = raidModeTab
					:PageSection({ Title = "Raid Extras", Subtitle = "Skips cutscenes and opens the reward chest." })
					:Form()
				cb5("Auto Skip Cutscene", "Presses SKIP [E] once your character loads.", "AutoSkipCutscene", mode)
				do
					local tmp = mode:Row()
					tmp:Left()
						:TitleStack({ Title = "Skip Cutscene Status", Subtitle = "What Auto Skip Cutscene is doing." })
					local res = tmp:Right():Label({ Text = "Off" })
					local val = nil
					function FarmModule.SetSkipStatus(target)
						target = tostring(target)
						if target == val then
							return
						end
						val = target
						pcall(function()
							res.Text = target
						end)
					end
				end
				do
					local skipCutsceneDelay = SliderLimits.SkipCutsceneDelay
					local function cb(key)
						return "Skip Delay ( " .. key .. "s )"
					end
					local tmp = mode:Row()
					local res = tmp:Left():TitleStack({
						Title = cb(Settings.SkipCutsceneDelay),
						Subtitle = "Seconds to wait before pressing SKIP. 0 = fastest.",
					})
					Widgets.Link(
						tmp:Right():Slider({
							Minimum = skipCutsceneDelay[1],
							Maximum = skipCutsceneDelay[2],
							Value = Settings.SkipCutsceneDelay,
							ValueChanged = function(key, val)
								local n = math.clamp(math.floor(val + 0.5), skipCutsceneDelay[1], skipCutsceneDelay[2])
								Settings.SkipCutsceneDelay = n
								pcall(function()
									res.Title = cb(n)
								end)
								scheduleRefresh()
							end,
						}),
						Settings,
						"SkipCutsceneDelay",
						function(key, val)
							pcall(function()
								res.Title = cb(val)
							end)
						end
					)
				end
				cb5("Auto Open Chest (Free)", "Opens the Free chest.", "AutoOpenChestFree", mode)
				cb5(
					"Auto Open Chest (Premium)",
					"Opens the Premium chest. Turn on only if you want it.",
					"AutoOpenChestPremium",
					mode
				)
				cb5("Auto Finish Chest", "Presses FINISH after the chests open.", "AutoFinishChest", mode)
				local flag
				do
					local res = mode:Row()
					res:Left()
						:TitleStack({ Title = "Chest Status", Subtitle = "What Auto Open Chest sees right now." })
					flag = res:Right():Label({ Text = "Off" })
				end
				local buf = nil
				local function helper(target)
					target = tostring(target)
					if target == buf then
						return
					end
					buf = target
					pcall(function()
						flag.Text = target
					end)
				end
				local function cb(key)
					local val, tmp = {}, key
					while tmp and tmp ~= PlayerGui and tmp ~= game do
						table.insert(val, 1, tmp.Name)
						tmp = tmp.Parent
					end
					return table.concat(val, ".")
				end
				local function isWalkDescendants()
					local prev = {}
					for i, v in ipairs(PlayerGui:GetDescendants()) do
						if
							isTextWidget(v)
							and findGuiAncestor(v)
							and (function()
								local res = stripRichText(v)
								return res == "OPEN" or res:match("^OPEN%s*%(%d+%)$") ~= nil
							end)()
						then
							local cur = v
							while cur and cur ~= PlayerGui and not cur:IsA("GuiButton") do
								cur = cur.Parent
							end
							if cur and cur ~= PlayerGui then
								local tmp = cb(cur):lower()
								local val = "Unknown"
								if tmp:find("premium") then
									val = "Premium"
								elseif tmp:find("free") then
									val = "Free"
								end
								local res = stripRichText(v):match("%((%d+)%)")
								prev[#prev + 1] =
									{ btn = cur, kind = val, path = cb(cur), empty = (res ~= nil and tonumber(
										res
									) == 0) }
							end
						end
					end
					return prev
				end
				local list
				if Hub.DEV then
					local cur = mode:Row()
					cur:Left():TitleStack({
						Title = "Copy Chest Debug",
						Subtitle = "Copies visible OPEN buttons (send if a chest won't open).",
					})
					local res = cur:Right():Button({ Label = "Copy", Callback = function() end })
					debounce(res, function()
						local tmp = {}
						for i, v in ipairs(isWalkDescendants()) do
							tmp[#tmp + 1] = v.kind .. " | " .. v.path
						end
						local val = list and list()
						tmp[#tmp + 1] = val and ("FINISH | " .. cb(val)) or "FINISH | not visible"
						local joined = table.concat(tmp, "\n")
						pcall(function()
							setclipboard(joined)
						end)
						helper(#tmp > 0 and ("Copied " .. #tmp .. " button(s)") or "No visible OPEN button")
					end)
				end
				list = function()
					for i, v in ipairs(PlayerGui:GetDescendants()) do
						if isTextWidget(v) and findGuiAncestor(v) and stripRichText(v):match("^FINISH") then
							local val = v
							while val and val ~= PlayerGui and not val:IsA("GuiButton") do
								val = val.Parent
							end
							if val and val ~= PlayerGui then
								return val
							end
						end
					end
					return nil
				end
				task.spawn(function()
					local copy, cfg = 0, {}
					local node, entry = nil, 0
					local inst = 5
					local data = 4
					while isAlive() do
						task.wait(0.7)
						local autoOpenChestFree, autoOpenChestPremium, autoFinishChest = Settings.AutoOpenChestFree, Settings.AutoOpenChestPremium, Settings.AutoFinishChest
						if not (autoOpenChestFree or autoOpenChestPremium) then
							helper("Off")
						else
							local out = isWalkDescendants()
							local cur, prev = {}, 0
							for i, row in ipairs(out) do
								if row.empty then
									prev += 1
								else
									cur[#cur + 1] = row
								end
							end
							local tmp = false
							for i, item in ipairs(cur) do
								if
									(item.kind == "Free" and autoOpenChestFree)
									or (item.kind == "Premium" and autoOpenChestPremium)
									or (item.kind == "Unknown" and autoOpenChestFree and autoOpenChestPremium)
								then
									tmp = true
								end
							end
							if tmp then
								for i, k in ipairs(cur) do
									local val = (k.kind == "Free" and autoOpenChestFree)
										or (k.kind == "Premium" and autoOpenChestPremium)
										or (k.kind == "Unknown" and autoOpenChestFree and autoOpenChestPremium)
									if val and os.clock() - (cfg[k.kind] or 0) >= inst then
										cfg[k.kind] = os.clock()
										entry = os.clock()
										helper("Opening " .. k.kind .. " chest...")
										pcall(selectGuiObject, k.btn)
										copy += 1
										break
									end
								end
							else
								local res = list()
								if res and not node then
									node = os.clock()
								end
								if not res then
									node = nil
									if #cur == 0 and prev > 0 then
										helper("No keys left - nothing to open")
									elseif #cur == 0 then
										helper(
											copy > 0 and ("Waiting for chest (opened " .. copy .. ")")
												or "Waiting for chest"
										)
									else
										local val = false
										for i, v in ipairs(cur) do
											if v.kind == "Unknown" then
												val = true
											end
										end
										helper(
											val and "OPEN found but can't tell Free / Premium (use Copy)"
												or "OPEN found (not selected)"
										)
									end
								elseif not autoFinishChest then
									helper(
										prev > 0 and "No keys left - Auto Finish is off"
											or ("Chests done (opened %d) - Auto Finish is off"):format(copy)
									)
								elseif os.clock() - math.max(entry, node or os.clock()) >= data then
									helper("Finishing...")
									entry = os.clock()
									pcall(selectGuiObject, res)
									task.wait(0.5)
									if res.Parent and findGuiAncestor(res) then
										pcall(function()
											local bStAbsolutePosition, bStAbsoluteSize = res.AbsolutePosition, res.AbsoluteSize
											local guiInset = GuiService2:GetGuiInset()
											local bSxX, bSxY = bStAbsolutePosition.X + bStAbsoluteSize.X / 2, bStAbsolutePosition.Y + bStAbsoluteSize.Y / 2 + guiInset.Y
											VirtualInputManager2:SendMouseMoveEvent(bSxX, bSxY, game)
											VirtualInputManager2:SendMouseButtonEvent(bSxX, bSxY, 0, true, game, 1)
											task.wait(0.05)
											VirtualInputManager2:SendMouseButtonEvent(bSxX, bSxY, 0, false, game, 1)
										end)
									end
								else
									helper("Chests opened - finishing soon...")
								end
							end
						end
					end
				end)
			end)
			Hub.Guard("block@5917", function()
				local entry = 2
				local node = 1.5
				local function helper(key)
					if FarmModule.SetSkipStatus then
						FarmModule.SetSkipStatus(key)
					end
				end
				local function walkDescendants()
					local tmp = false
					for i, v in ipairs(PlayerGui:GetDescendants()) do
						if isTextWidget(v) and findGuiAncestor(v) then
							local res = stripRichText(v):upper()
							if res:match("^SKIP") and #res <= 14 then
								tmp = true
								local val = v
								while val and val ~= PlayerGui and not val:IsA("GuiButton") do
									val = val.Parent
								end
								if val and val ~= PlayerGui then
									return val, true
								end
							end
						end
					end
					return nil, tmp
				end
				local function cb()
					pcall(function()
						VirtualInputManager2:SendKeyEvent(true, Enum.KeyCode.E, false, game)
						task.wait(0.05)
						VirtualInputManager2:SendKeyEvent(false, Enum.KeyCode.E, false, game)
					end)
				end
				task.spawn(function()
					local data, inst = 0, 0
					local prev, out = nil, 0
					local cur = nil
					while isAlive() do
						task.wait(0.4)
						if not Settings.AutoSkipCutscene then
							helper("Off")
							prev = nil
							cur = nil
						elseif InLobby then
							helper("Not in a match")
							cur = nil
						else
							local char = LocalPlayer.Character
							local hum = char and char:FindFirstChildOfClass("Humanoid")
							local hrp = char and char:FindFirstChild("HumanoidRootPart")
							if not (hum and hrp and hum.Health > 0) then
								prev = nil
								cur = nil
								helper("Waiting for character")
							else
								if char ~= prev then
									prev, out = char, os.clock()
								end
								if os.clock() - out < entry then
									cur = nil
									helper("Character loading...")
								else
									local val, tmp = walkDescendants()
									if val or tmp then
										if not cur then
											cur = os.clock()
										end
										local num = tonumber(Settings.SkipCutsceneDelay) or 0
										local now = cur + num - os.clock()
										if now > 0 then
											helper(("Skipping in %ds"):format(math.ceil(now)))
										elseif os.clock() - inst >= node then
											inst = os.clock()
											helper("Skipping...")
											if val then
												pcall(selectGuiObject, val)
											end
											local res = walkDescendants()
											if (not val) or res then
												cb()
											end
											data += 1
											helper(("Skipped (%d)"):format(data))
										end
									else
										cur = nil
										helper(
											data > 0 and ("Waiting for cutscene (skipped %d)"):format(data)
												or "Waiting for cutscene"
										)
									end
								end
							end
						end
					end
				end)
			end)
			Hub.Guard("block@5985", function()
				local tbl = { BarrelWood = 40, Base = 0 }
				local obj2 = 1
				local dst = true
				local panel = true
				local part = 1.0
				local set = 0.6
				local WaveTelemetry =
					{ on = true, events = 0, calls = 0, sent = 0, nape = false, remotes = false, fireErr = false }
				function WaveTelemetry.Log(d)
					if WaveTelemetry.on then
						Hub.say("[cannon-debug] " .. d)
					end
				end
				function WaveTelemetry.Val(b, c)
					c = c or 0
					local typeName = typeof(b)
					if typeName == "string" then
						return string.format("%q", #b > 60 and (b:sub(1, 60) .. "...") or b)
					end
					if typeName == "Instance" then
						return "<" .. b.ClassName .. " " .. b:GetFullName() .. ">"
					end
					if typeName == "table" then
						if c >= 2 then
							return "{...}"
						end
						local val, tmp = {}, 0
						for i, v in pairs(b) do
							tmp += 1
							if tmp > 8 then
								val[#val + 1] = "..."
								break
							end
							val[#val + 1] = tostring(i) .. "=" .. WaveTelemetry.Val(v, c + 1)
						end
						return "{" .. table.concat(val, ", ") .. "}"
					end
					if typeName == "number" or typeName == "boolean" or typeName == "nil" then
						return tostring(b)
					end
					return tostring(b) .. "(" .. typeName .. ")"
				end
				function WaveTelemetry.FindModel(x, a)
					if typeof(x) == "Instance" then
						if x:IsA("Model") then
							return x
						end
						return nil
					end
					if type(x) == "table" and a < 4 then
						for i, v in pairs(x) do
							local model = WaveTelemetry.FindModel(v, a + 1)
							if model then
								return model
							end
						end
					end
					return nil
				end
				function WaveTelemetry.SwapPos(fn, k, t)
					if typeof(fn) == "Vector3" then
						return k
					end
					if type(fn) == "table" and t < 4 then
						local val = {}
						for i, v in pairs(fn) do
							val[i] = WaveTelemetry.SwapPos(v, k, t + 1)
						end
						return val
					end
					return fn
				end
				function WaveTelemetry.Args(...)
					local val = {}
					for i = 1, math.min(select("#", ...), 8) do
						val[i] = WaveTelemetry.Val((select(i, ...)))
					end
					return "(" .. table.concat(val, ", ") .. ")"
				end
				function WaveTelemetry.Kids(name)
					local val = {}
					for i, v in ipairs(name:GetChildren()) do
						val[#val + 1] = v.Name .. ":" .. v.ClassName
						if #val >= 30 then
							break
						end
					end
					return table.concat(val, ", ")
				end
				local map = raidModeTab:PageSection({
					Title = "Colossal Titan",
					Subtitle = "Shoots the wall cannon at the Colossal Titan's nape.",
				}):Form()
				cb5(
					"Auto Cannon (Colossal Titan)",
					"Cannon hits the Colossal, then stops so you can kill it.",
					"AutoCannon",
					map,
					function() end
				)
				Settings.AutoDefendEren = true
				Settings.DefendErenRadius = 325
				local text
				do
					local res = map:Row()
					res:Left():TitleStack({ Title = "Auto Defend Status", Subtitle = "What Auto Defend is doing." })
					text = res:Right():Label({ Text = "Off" })
				end
				local count = nil
				local function callback(opts)
					opts = tostring(opts)
					if opts == count then
						return
					end
					count = opts
					pcall(function()
						text.Text = opts
					end)
				end
				local state
				do
					local res = map:Row()
					res:Left():TitleStack({ Title = "Cannon Status", Subtitle = "What Auto Cannon is doing." })
					state = res:Right():Label({ Text = "Off" })
				end
				local slot = nil
				local function run(target)
					target = tostring(target)
					if target == slot then
						return
					end
					slot = target
					pcall(function()
						state.Text = target
					end)
				end
				local row, btn, ref = 0, 0, 0
				local label, frame = "-", "-"
				local function getModel()
					local climbable = workspace:FindFirstChild("Climbable")
					for i, v in ipairs(climbable and climbable:GetDescendants() or {}) do
						if v.Name == "Cannons" and not v:IsA("BasePart") then
							local model = v:FindFirstChildWhichIsA("Model")
							if model then
								return model
							end
						end
					end
					return nil
				end
				local function isHum()
					local titans = workspace:FindFirstChild("Titans")
					local colossalTitan = titans and titans:FindFirstChild("Colossal_Titan")
					local hum = colossalTitan and colossalTitan:FindFirstChildOfClass("Humanoid")
					return (colossalTitan and hum and hum.Health > 0) and colossalTitan or nil
				end
				local function isGetPivot()
					local val = isHum()
					if not val then
						return nil
					end
					local hitboxes = val:FindFirstChild("Hitboxes")
					local hit = hitboxes and hitboxes:FindFirstChild("Hit")
					local nape = hit and hit:FindFirstChild("Nape")
					if nape and nape:IsA("BasePart") then
						return nape.Position
					end
					local fake = val:FindFirstChild("Fake")
					local head = fake and fake:FindFirstChild("Head")
					if head and head:IsA("BasePart") then
						return head.Position
					end
					local ok, res = pcall(function()
						return val:GetPivot().Position
					end)
					return ok and res or nil
				end
				local function getObjectives()
					local objectives = ReplicatedStorage2:FindFirstChild("Objectives")
					if not objectives then
						return nil
					end
					local val =
						{ "Stall_Colossal_Titan", "Stall_Colossal", "Stall_Bertholdt", "Stall_Bertholdt_Titan" }
					for i, v in ipairs(val) do
						local child = objectives:FindFirstChild(v)
						if child then
							return child
						end
					end
					return nil
				end
				local function isRequirement()
					local res = getObjectives()
					if not res then
						return nil, nil
					end
					return tonumber(res.Value) or 0, tonumber(res:GetAttribute("Requirement")) or 1
				end
				local function update()
					local res, val = isRequirement()
					return res ~= nil and res >= val
				end
				local mode, kind = false, false
				local function step()
					if not isHum() then
						mode, kind = false, false
						return false
					end
					if mode then
						return true
					end
					local res = getObjectives()
					if res then
						kind = true
					elseif kind then
						mode = true
					end
					if update() then
						mode = true
					end
					return mode
				end
				local function isAutoCannon()
					return Settings.AutoCannon and FarmModule.CanUseHere() and isHum() ~= nil and not step()
				end
				FarmModule.CannonFarmSmall = false
				FarmModule.ColossalPhase2 = step
				FarmModule.ColossalPhase1 = isAutoCannon
				local function handler()
					local ok, res = pcall(function()
						return ReplicatedStorage2.Assets.Remotes.POST
					end)
					return ok and res or nil
				end
				local flag = nil
				local function helper(...)
					if not flag or not flag.Parent then
						flag = selectCharacter()
					end
					if not flag then
						return false, "remote not found"
					end
					local prev, packed = flag, table.pack(...)
					local val, tmp, cur = false, nil, nil
					task.spawn(function()
						local ok, res, ok2 = pcall(function()
							return Hub.Net.Invoke(prev, table.unpack(packed, 1, packed.n))
						end)
						if ok then
							tmp, cur = res, ok2
						else
							tmp, cur = false, res
						end
						val = true
					end)
					local now = os.clock()
					while not val and os.clock() - now < 5 do
						task.wait(0.05)
					end
					if not val then
						return false, "timeout"
					end
					return tmp == true, cur
				end
				task.spawn(function()
					local cur = nil
					while isAlive() do
						task.wait(0.25)
						Settings.AutoDefendEren = true
						Settings.DefendErenRadius = 325
						local tmp = false
						if not Settings.AutoDefendEren then
							callback("Off")
							cur = nil
						elseif not (Settings.AutoFarm or Settings.AutoFarmThunder) then
							callback("Turn on Auto Farm")
							cur = nil
						elseif not (Settings.AutoCannon and isAutoCannon()) then
							callback("Waiting for phase 1")
							cur = nil
						else
							local res, val = FarmModule.ErenThreats()
							if not val then
								callback("Eren not found")
							elseif res > 0 then
								tmp = true
								cur = nil
								callback(("Defending Eren | %d titan(s) near"):format(res))
							else
								cur = cur or os.clock()
								if FarmModule.DefendErenActive and os.clock() - cur < 1.5 then
									tmp = true
								end
								callback("Eren is safe")
							end
						end
						FarmModule.DefendErenActive = tmp
						if tmp then
							FarmModule.PauseUntil = 0
							FarmModule.MovePauseUntil = 0
						elseif Settings.AutoCannon and isAutoCannon() then
							FarmModule.PauseUntil = os.clock() + 1.2
							FarmModule.MovePauseUntil = os.clock() + 1.2
						elseif FarmModule.PauseUntil and FarmModule.PauseUntil > 0 then
							FarmModule.PauseUntil = 0
							FarmModule.MovePauseUntil = 0
						end
					end
				end)
				task.spawn(function()
					local list, buf = nil, nil
					local node, entry, copy, cfg = false, 0, false, 0
					local inst = false
					local function cb(src)
						local val = nil
						pcall(function()
							if type(getnilinstances) ~= "function" then
								return
							end
							for i, v in ipairs(getnilinstances()) do
								if v.Name == src then
									val = v
									break
								end
							end
						end)
						return val
					end
					local function getBase(arg)
						local barrel = arg:FindFirstChild("Barrel")
						return {
							SFX = { Y = cb("Cannon_Y"), X = cb("Cannon_X") },
							Object = arg,
							BarrelWood = barrel and barrel:FindFirstChild("BarrelWood"),
							Angles = { BarrelWood = tbl.BarrelWood, Base = tbl.Base },
							Base = arg:FindFirstChild("Base"),
							Directions = {},
						}
					end
					local function isFindWhichIsA(input)
						if type(fireproximityprompt) ~= "function" then
							return false
						end
						local prompt = input:FindFirstChildWhichIsA("ProximityPrompt", true)
						if not prompt then
							return false
						end
						local ok = pcall(function()
							local parent = prompt.Parent
							local val = parent
								and (
									(parent:IsA("Attachment") and parent.WorldPosition)
									or (parent:IsA("BasePart") and parent.Position)
								)
							local plr = Players2.LocalPlayer.Character
							local hrp = plr and plr:FindFirstChild("HumanoidRootPart")
							if
								val
								and hrp
								and (hrp.Position - val).Magnitude > math.max(prompt.MaxActivationDistance - 2, 5)
							then
								hrp.CFrame = CFrame.new(val + Vector3.new(0, 3, 0))
								task.wait(0.25)
							end
							fireproximityprompt(prompt)
						end)
						return ok
					end
					local function unwatch()
						if list then
							pcall(function()
								list:Disconnect()
							end)
							list = nil
						end
					end
					while isAlive() do
						task.wait(0.2)
						local data = isHum()
						local autoCannon = Settings.AutoCannon
							and FarmModule.CanUseHere()
							and data ~= nil
							and not step()
							and not FarmModule.DefendErenActive
						if not autoCannon then
							if buf or list then
								unwatch()
								local tmp = buf
								buf = nil
								local val = node and not inst
								node, inst, cfg = false, false, 0
								if tmp and not val then
									pcall(function()
										helper("Cannon", "State", tmp, false, getBase(tmp))
									end)
								end
							end
							if not Settings.AutoCannon then
								run("Off")
							elseif data and FarmModule.DefendErenActive then
								run("Cannon paused: defending Eren")
							elseif data and step() then
								run("Phase 2: cannon stopped - kill the Colossal")
							else
								run("Waiting for Colossal Titan")
							end
						else
							local out = getModel()
							local prev = handler()
							if not out then
								run("No cannon found")
							elseif not prev then
								run("POST remote not found")
							else
								if WaveTelemetry.on and not WaveTelemetry.remotes then
									WaveTelemetry.remotes = true
									local ok, res = pcall(function()
										return ReplicatedStorage2.Assets.Remotes
									end)
									if ok and res then
										WaveTelemetry.Log("Assets.Remotes: " .. WaveTelemetry.Kids(res))
									end
									WaveTelemetry.Log(
										"POST remote: "
											.. prev:GetFullName()
											.. " | cannon: "
											.. out:GetFullName()
											.. " | cannon children: "
											.. WaveTelemetry.Kids(out)
									)
								end
								if not list then
									list = prev.OnClientEvent:Connect(function(key, item, obj, ...)
										if WaveTelemetry.on and WaveTelemetry.events < 60 then
											WaveTelemetry.events += 1
											local ok, err = pcall(WaveTelemetry.Args, key, item, obj, ...)
											if ok then
												WaveTelemetry.Log("POST event #" .. WaveTelemetry.events .. " " .. err)
											end
										end
										if key ~= "Skills" or item ~= "Impact" then
											return
										end
										if not Settings.AutoCannon then
											return
										end
										ref += 1
										local packed = table.pack(obj, ...)
										local cur = nil
										for i = 1, packed.n do
											cur = WaveTelemetry.FindModel(packed[i], 0)
											if cur then
												break
											end
										end
										cur = cur or workspace:FindFirstChild("Cannon")
										if not cur then
											WaveTelemetry.Log("Impact: no Cannon model found in the event args")
											return
										end
										for i = 1, obj2 do
											local tmp = isGetPivot()
											if tmp then
												local ok2, val = pcall(function()
													prev:FireServer("S_Skills", "Impact", cur, tmp)
												end)
												if WaveTelemetry.on and WaveTelemetry.sent < 3 then
													WaveTelemetry.sent += 1
													local ok, err =
														pcall(WaveTelemetry.Args, "S_Skills", "Impact", cur, tmp)
													if ok then
														WaveTelemetry.Log("Impact send #" .. WaveTelemetry.sent .. " " .. err)
													end
												end
												btn += 1
												if not ok2 and not WaveTelemetry.fireErr then
													WaveTelemetry.fireErr = true
													WaveTelemetry.Log("Impact FireServer error: " .. tostring(val))
												end
											elseif WaveTelemetry.on and not WaveTelemetry.nape then
												WaveTelemetry.nape = true
												local res = isHum()
												WaveTelemetry.Log(
													"NapePos() is nil. Colossal children: "
														.. (res and WaveTelemetry.Kids(res) or "none")
												)
												local hitboxes = res and res:FindFirstChild("Hitboxes")
												if hitboxes then
													WaveTelemetry.Log("Hitboxes children: " .. WaveTelemetry.Kids(hitboxes))
												end
											end
										end
									end)
								end
								if dst and not copy and buf ~= out then
									if isFindWhichIsA(out) then
										node = true
										inst = true
										buf = out
										label = "mounted by prompt (E)"
										task.wait(0.6)
										if panel then
											run("Sitting on the cannon - pausing, then leaving before shooting")
											task.wait(part)
											pcall(function()
												helper("Cannon", "State", out, false, getBase(out))
											end)
											inst = false
											label = "left the cannon, shooting"
											task.wait(0.5)
										end
									end
								end
								if not node then
									local res, val = helper("Cannon", "State", out, true, nil)
									label = ("ok=%s res=%s"):format(tostring(res), WaveTelemetry.Val(val))
									buf = out
									task.wait(0.3)
								end
								local cur = false
								local tmp = ref
								for i = 1, 3 do
									local res, val = helper("Cannon", "Shoot", tbl)
									frame = ("ok=%s res=%s"):format(tostring(res), WaveTelemetry.Val(val))
									if res and val ~= false then
										row += 1
										cur = true
										break
									end
									task.wait(0.1)
								end
								if cur then
									local now = os.clock()
									while ref == tmp and os.clock() - now < 0.7 do
										task.wait(0.05)
									end
									if ref == tmp then
										local res = isGetPivot()
										if res then
											local ok = pcall(function()
												prev:FireServer("S_Skills", "Impact", out, res)
											end)
											if ok then
												btn += 1
												label = "no Impact event - sent manual Impact"
											end
										end
									end
								end
								if node then
									cfg = cur and 0 or (cfg + 1)
									if cfg >= 4 then
										node, buf, cfg = false, nil, 0
										entry += 1
										if entry >= 2 then
											copy = true
										end
									end
								end
								if WaveTelemetry.on and WaveTelemetry.calls < 8 then
									WaveTelemetry.calls += 1
									WaveTelemetry.Log("State -> " .. label .. " | Shoot -> " .. frame)
								end
								local res, val = isRequirement()
								run(
									("Phase 1: shooting Colossal | stall %s/%s | shots %d | hits %d | impacts %d | %s"):format(
										tostring(res),
										tostring(val),
										row,
										ref,
										btn,
										tostring(frame):sub(1, 40)
									)
								)
								task.wait(set)
							end
						end
					end
					unwatch()
				end)
			end)
		end)
		Hub.Guard("boss-check-ui", function()
			local entry = raidModeTab:PageSection({
				Title = "Boss Check",
				Subtitle = "Waits for the boss to fully load before farming.",
			})
			local node = entry:Form()
			local inst = node:Row()
			inst:Left()
				:TitleStack({ Title = "Wait For Boss", Subtitle = "Pauses farming while the boss is missing or loading." })
			Widgets.Link(
				inst:Right():Toggle({
					Value = Settings.WaitForBoss,
					ValueChanged = function(key, val)
						Settings.WaitForBoss = val and true or false
						scheduleRefresh()
					end,
				}),
				Settings,
				"WaitForBoss"
			)
			local bossSettle = SliderLimits.BossSettle
			local data = node:Row()
			local out = data:Left():TitleStack({
				Title = "Boss Settle Time ( " .. Settings.BossSettle .. "s )",
				Subtitle = "How long the boss must stay loaded before farming.",
			})
			Widgets.Link(
				data:Right():Slider({
					Minimum = bossSettle[1],
					Maximum = bossSettle[2],
					Value = Settings.BossSettle,
					ValueChanged = function(key, val)
						local n = math.clamp(math.floor(val + 0.5), bossSettle[1], bossSettle[2])
						Settings.BossSettle = n
						pcall(function()
							out.Title = "Boss Settle Time ( " .. n .. "s )"
						end)
						scheduleRefresh()
					end,
				}),
				Settings,
				"BossSettle",
				function(key, item)
					pcall(function()
						out.Title = "Boss Settle Time ( " .. item .. "s )"
					end)
				end
			)
			local prev = node:Row()
			prev:Left():TitleStack({ Title = "Boss Status", Subtitle = "Spawned / loading / ready." })
			local cur = prev:Right():Label({ Text = "Off" })
			task.spawn(function()
				local tmp = nil
				while isAlive() do
					task.wait(0.5)
					local val = "Off"
					if Settings.WaitForBoss then
						pcall(FarmModule.BossBlock)
						val = FarmModule.BossStatus or "Off"
					end
					if val ~= tmp then
						tmp = val
						pcall(function()
							cur.Text = tostring(val)
						end)
					end
				end
			end)
			local res = node:Row()
			res:Left()
				:TitleStack({
					Title = "Boss Info",
					Subtitle = "Prints boss state to Console (F9). Use it if the boss is stuck.",
				})
			res:Right():Button({
				Label = "Print",
				Callback = function()
					pcall(FarmModule.BossDump)
				end,
			})
		end)
		Hub.Guard("block@6225", function()
			local state = { "Trost" }
			local slot = { "Easy (E- Grade)" }
			Settings.WaveSelect = cb10(state, Settings.WaveSelect, state[1])
			Settings.WaveLevel = cb10(slot, Settings.WaveLevel, slot[1])
			local ref = waveModeTab:PageSection({
				Title = "Wave Settings",
				Subtitle = "Pick map and difficulty, then enable Auto Create.",
			})
			local btn = ref:Form()
			local row = waveModeTab:PageSection({
				Title = "Auto Wave",
				Subtitle = "Create your wave room first, then turn on Auto Start.",
			})
			local frame = row:Form()
			local label = btn:Row()
			label:Left():TitleStack({ Title = "Wave Status", Subtitle = "Current step and last result." })
			local kind = label:Right():Label({ Text = "Idle" })
			local mode = nil
			pcall(function()
				local res = invokeGuiButton(kind)
				if res then
					mode = res.TextColor3
				end
			end)
			local function update(fn, k)
				pcall(function()
					kind.Text = tostring(fn)
				end)
				pcall(function()
					local res = invokeGuiButton(kind)
					if not res then
						return
					end
					if k then
						res.TextColor3 = prev10
					elseif mode then
						res.TextColor3 = mode
					end
				end)
			end
			local buf = nil
			local function step()
				if Settings.AutoCreateWave then
					buf = os.clock() + 1.5
				end
			end
			local function applySetting()
				if not Settings.AutoCreateWave then
					return
				end
				Settings.AutoCreateWave = false
				scheduleRefresh()
				cb12("AutoCreateWave", false)
			end
			local function handler(arg, src, opts, name)
				local cur = btn:Row()
				cur:Left():TitleStack({ Title = arg, Subtitle = src })
				local tmp = cur:Right():PullDownButton({
					Label = Settings[name],
					Options = opts,
					Value = table.find(opts, Settings[name]) or 1,
					ValueChanged = function(key, val)
						if opts[val] then
							Settings[name] = opts[val]
							key.Label = opts[val]
							scheduleRefresh()
							step()
						end
					end,
				})
				stylePullDown(tmp)
				Widgets.Add(function()
					local res = table.find(opts, Settings[name]) or 1
					pcall(function()
						tmp.Value = res
						tmp.Label = opts[res]
					end)
				end)
			end
			handler("Select Map", "Choose the wave map.", state, "WaveSelect")
			handler("Select Difficulty", "Waves only has Easy for now.", slot, "WaveLevel")
			local function isAutoCreateMission(input)
				if not cur3 then
					update("Not in the lobby place")
					return false
				end
				if autoCreateBusy then
					update("Busy - try again in a moment")
					return false
				end
				if input and (Settings.AutoCreateMission or Settings.AutoCreateRaid) then
					update("Turn off Auto Create Mission / Raid first", true)
					return false
				end
				autoCreateBusy = true
				local waveSelect = Settings.WaveSelect
				local cur = start(Settings.WaveLevel)
				update("Leaving old room...")
				schedule(true)
				task.wait(0.6)
				if not input and not Settings.AutoCreateWave then
					update("Stopped (Auto Create turned off)")
					autoCreateBusy = false
					return false
				end
				update(("Creating Waves (%s / %s)..."):format(waveSelect, cur))
				local val, tmp = probe(
					"S_Missions",
					"Create",
					{ Difficulty = cur, Type = "Waves", Objective = "Waves", Name = waveSelect }
				)
				if not val then
					update("Create failed: " .. tostring(tmp), true)
					autoCreateBusy = false
					return false
				end
				if tmp == nil or tmp == false then
					schedule(true)
					applySetting()
					update("Create refused (locked or no room returned)", true)
					autoCreateBusy = false
					return false
				end
				local res = flush(tmp)
				if res ~= nil and res ~= cur then
					schedule(true)
					applySetting()
					update(("Waves (%s) is locked"):format(cur), true)
					autoCreateBusy = false
					return false
				end
				prev6 = (typeof(tmp) == "Instance") and tmp or prev6
				update(("Room created: Waves / %s / %s"):format(waveSelect, cur))
				autoCreateBusy = false
				return true
			end
			local function helper()
				if not cur3 then
					update("Not in the lobby place")
					return false
				end
				if autoCreateBusy then
					return false
				end
				autoCreateBusy = true
				update("Starting wave...")
				local res, tmp = probe("S_Missions", "Start")
				local val = ""
				if res and type(tmp) == "string" and tmp ~= "" then
					val = " (" .. tmp .. ")"
				end
				update(res and ("Start sent" .. val) or ("Start failed: " .. tostring(tmp)), not res)
				autoCreateBusy = false
				return res
			end
			cb5(
				"Auto Create Wave",
				"Keeps a wave room ready with these settings.",
				"AutoCreateWave",
				frame,
				function(obj)
					if obj then
						cb12("AutoCreateMission", false)
						cb12("AutoCreateRaid", false)
					end
					if obj and not cur12 then
						buf = os.clock()
					end
				end
			)
			cb5(
				"Auto Start Waves",
				"Starts the wave in your room. Remembered next time.",
				"AutoStartWave",
				frame,
				function(key)
					if key then
						cb12("AutoStartMission", false)
						cb12("AdvAutoStartMission", false)
						cb12("AutoStartRaid", false)
					end
				end
			)
			local list = frame:Row()
			list:Left()
				:TitleStack({ Title = "Join Delay", Subtitle = "Seconds between starts (" .. MIN_DELAY .. " - " .. MAX_DELAY .. ")." })
			local cfg = list:Right()
			local copy = cfg:Label({ Text = Settings.WaveJoinDelay .. "s" })
			Widgets.Link(
				cfg:Slider({
					Minimum = MIN_DELAY,
					Maximum = MAX_DELAY,
					Value = Settings.WaveJoinDelay,
					ValueChanged = function(key, val)
						Settings.WaveJoinDelay = clampDelay(val)
						pcall(function()
							copy.Text = Settings.WaveJoinDelay .. "s"
						end)
						scheduleRefresh()
					end,
				}),
				Settings,
				"WaveJoinDelay",
				function(key, item)
					pcall(function()
						copy.Text = item .. "s"
					end)
				end
			)
			local entry = frame:Row()
			entry:Left():TitleStack({ Title = "Next Wave", Subtitle = "Countdown to the next start." })
			local node = entry:Right():Label({ Text = "Off" })
			local inst = nil
			local function cb(flag)
				if flag == inst then
					return
				end
				inst = flag
				pcall(function()
					node.Text = flag
				end)
			end
			local data = frame:Row()
			data:Left():TitleStack({ Title = "Leave Room", Subtitle = "Leave the current wave room." })
			local out = data:Right():Button({ Label = "Leave", Callback = function() end })
			debounce(out, function()
				applySetting()
				task.spawn(function()
					local now = os.clock()
					while autoCreateBusy and os.clock() - now < 10 do
						task.wait(0.1)
					end
					if autoCreateBusy then
						update("Busy - try again in a moment")
						return
					end
					local res = schedule(true)
					update(res and "Leave sent" or "Leave failed", not res)
				end)
			end)
			task.spawn(function()
				local prev = os.clock() + 4
				local tmp, cur = 0, 0
				while isAlive() do
					task.wait(0.5)
					local now = os.clock()
					if
						cur3
						and Settings.AutoCreateWave
						and Hub.PlayOn()
						and not autoCreateBusy
						and now >= prev
						and not Hub.Coord.Blocker(100)
					then
						local val = false
						if buf and now >= buf then
							buf = nil
							val = true
						elseif now >= cur and not cb11() then
							val = true
						end
						if val then
							if isAutoCreateMission(false) then
								tmp = 0
								cur = os.clock() + 20
							elseif Settings.AutoCreateWave then
								tmp += 1
								cur = os.clock() + 8
								if tmp >= 3 then
									tmp = 0
									applySetting()
									update("Auto Create stopped (failed 3 times)", true)
								end
							end
						end
					end
				end
			end)
			task.spawn(function()
				local cur = nil
				while isAlive() do
					local tmp = cb11()
					if not cur3 then
						cur = nil
						cb("Wrong place")
					elseif not (Settings.AutoStartWave and Hub.PlayOn()) then
						cur = nil
						cb("Off")
					elseif not tmp then
						cur = nil
						cb("Waiting for room...")
					elseif Hub.Coord.Blocker(100) then
						cur = nil
						cb("Waiting: " .. tostring(Hub.Coord.last))
					else
						local now = os.clock()
						local res = clampDelay(Settings.WaveJoinDelay)
						if not cur then
							cur = now
						end
						local val = cur + res - now
						if val <= 0 then
							cb("Starting now...")
							helper()
							cur = os.clock()
						else
							cb(("Next wave in %ds"):format(math.ceil(val)))
						end
					end
					task.wait(0.25)
				end
			end)
		end)
		Hub.Guard("block@6573", function()
			local data = waveModeTab:PageSection({
				Title = "Auto Refill [ Wave ]",
				Subtitle = "Flies to the refill tank and presses R.",
			})
			local out = data:Form()
			local prev = out:Row()
			prev:Left():TitleStack({
				Title = "Auto Refill [ Wave ]",
				Subtitle = "Refills at the nearest tank when out, then flies back.",
			})
			Widgets.Link(
				prev:Right():Toggle({
					Value = Settings.AutoRefillWave,
					ValueChanged = function(key, val)
						Settings.AutoRefillWave = val and true or false
						scheduleRefresh()
					end,
				}),
				Settings,
				"AutoRefillWave"
			)
			local cur = out:Row()
			cur:Left():TitleStack({ Title = "Refill Status", Subtitle = "Current action..." })
			local tmp = cur:Right():Label({ Text = "Off" })
			task.spawn(function()
				local val = nil
				while isAlive() do
					task.wait(0.5)
					local res = FarmModule.WaveRefillStatus and FarmModule.WaveRefillStatus() or "Off"
					if res ~= val then
						val = res
						pcall(function()
							tmp.Text = tostring(res)
						end)
					end
				end
			end)
		end)
		Hub.Guard("block@6603", function()
			local prev = waveModeTab:PageSection({
				Title = "Auto Ready",
				Subtitle = "Presses Ready for you when the vote to start appears.",
			})
			local cur = prev:Form()
			local tmp = cur:Row()
			tmp:Left():TitleStack({ Title = "Auto Ready", Subtitle = "Presses Ready on the start vote." })
			Widgets.Link(
				tmp:Right():Toggle({
					Value = Settings.AutoReady,
					ValueChanged = function(key, val)
						Settings.AutoReady = val and true or false
						scheduleRefresh()
					end,
				}),
				Settings,
				"AutoReady"
			)
			local res = cur:Row()
			res:Left():TitleStack({ Title = "Auto Vote Skip", Subtitle = "Presses Ready on the skip-wait vote." })
			Widgets.Link(
				res:Right():Toggle({
					Value = Settings.AutoVoteSkip,
					ValueChanged = function(key, val)
						Settings.AutoVoteSkip = val and true or false
						scheduleRefresh()
					end,
				}),
				Settings,
				"AutoVoteSkip"
			)
		end)
		Hub.Guard("block@6628", function()
			local out = waveModeTab:PageSection({
				Title = "Leave At Wave",
				Subtitle = "Leave the match once enough waves are cleared.",
			})
			local prev = out:Form()
			local cur = prev:Row()
			cur:Left()
				:TitleStack({ Title = "Leave At Wave", Subtitle = "Go to lobby when Waves Cleared hits the number below." })
			Widgets.Link(
				cur:Right():Toggle({
					Value = Settings.AutoLeaveAtWave,
					ValueChanged = function(key, val)
						Settings.AutoLeaveAtWave = val and true or false
						scheduleRefresh()
					end,
				}),
				Settings,
				"AutoLeaveAtWave"
			)
			local leaveAtWave = SliderLimits.LeaveAtWave
			local function cb(key)
				return "Leave After Waves Cleared ( " .. key .. " )"
			end
			local tmp = prev:Row()
			local res = tmp:Left():TitleStack({
				Title = cb(Settings.LeaveAtWave),
				Subtitle = "Counts the Waves Cleared shown in the objectives.",
			})
			Widgets.Link(
				tmp:Right():Slider({
					Minimum = leaveAtWave[1],
					Maximum = leaveAtWave[2],
					Value = Settings.LeaveAtWave,
					ValueChanged = function(key, val)
						local n = math.clamp(math.floor(val + 0.5), leaveAtWave[1], leaveAtWave[2])
						Settings.LeaveAtWave = n
						pcall(function()
							res.Title = cb(n)
						end)
						scheduleRefresh()
					end,
				}),
				Settings,
				"LeaveAtWave",
				function(key, val)
					pcall(function()
						res.Title = cb(val)
					end)
				end
			)
		end)
		Hub.Guard("wave-extras-ui", function()
			local function handler(name, fn, k, t)
				local res = name:Row()
				res:Left():TitleStack({ Title = fn, Subtitle = k })
				Widgets.Link(
					res:Right():Toggle({
						Value = Settings[t],
						ValueChanged = function(key, val)
							Settings[t] = val and true or false
							scheduleRefresh()
						end,
					}),
					Settings,
					t
				)
			end
			local entry = waveModeTab:PageSection({
				Title = "Waves Farm",
				Subtitle = "Kills the titans for you while a wave match is running.",
			})
			local node = entry:Form()
			do
				local res = node:Row()
				res:Left():TitleStack({
					Title = "Auto Farm Waves",
					Subtitle = "Same engine as Auto Farm [ Blades ] in the Farm tab; turning one on turns the other on.",
				})
				Widgets.Link(
					res:Right():Toggle({
						Value = Settings.AutoFarm,
						ValueChanged = function(key, target)
							target = target and true or false
							if Settings.AutoFarm == target then
								return
							end
							local toggles = FarmModule.Toggles and FarmModule.Toggles.AutoFarm
							if toggles then
								toggles.Value = target
							else
								Settings.AutoFarm = target
								scheduleRefresh()
								FarmModule.Fire("OnAutoFarm", target)
							end
						end,
					}),
					Settings,
					"AutoFarm"
				)
			end
			handler(
				node,
				"Auto Collect Skills Crate",
				"Teleports to your crate, then drops it at the Skills zone. Farm pauses meanwhile.",
				"WaveCollectCrate"
			)
			local inst = waveModeTab:PageSection({
				Title = "Waves Upgrades",
				Subtitle = "Spends wave gold and tokens while a wave match is running.",
			})
			local data = inst:Form()
			handler(
				data,
				"Auto Upgrade Wave Gear",
				"Upgrades all ODM, Blade and Thunder Spear stats with wave gold.",
				"WaveUpgradeGear"
			)
			handler(
				data,
				"Auto Upgrade [Blades All]",
				"Upgrades every Blade / ODM / Crit stat in one go with wave gold.",
				"WaveUpgradeBlades"
			)
			handler(
				data,
				"Auto Buy Base Upgrades",
				"Buys the HQ upgrades picked in Select Upgrades with wave gold.",
				"WaveBaseUpgrade"
			)
			do
				local prev = { "Max", "Regen", "Replenish", "Refills", "Revive" }
				local cur = data:Row()
				cur:Left():TitleStack({
					Title = "Select Upgrades",
					Subtitle = "Tick the HQ upgrades Auto Buy Base Upgrades should buy.",
				})
				local function cb(obj)
					local tmp = {}
					for k, item in ipairs(type(obj) == "table" and obj or { obj }) do
						if type(item) == "number" and prev[item] then
							tmp[item] = true
						end
					end
					local val = {}
					for i, v in ipairs(prev) do
						if tmp[i] then
							val[#val + 1] = v
						end
					end
					Settings.WaveBaseSelect = val
					scheduleRefresh()
				end
				local function applySetting()
					local val = {}
					for i, v in ipairs(prev) do
						if table.find(Settings.WaveBaseSelect or {}, v) then
							val[#val + 1] = i
						end
					end
					return val
				end
				local ok, err = pcall(function()
					return cur:Right():PopUpButton({
						Options = prev,
						Maximum = #prev,
						Value = applySetting(),
						ValueChanged = function(key, val)
							cb(val)
						end,
					})
				end)
				if not ok or not err then
					err = cur:Right():PullDownButton({
						Label = (Settings.WaveBaseSelect or {})[1] or "None",
						Options = prev,
						Value = table.find(prev, (Settings.WaveBaseSelect or {})[1]) or 1,
						ValueChanged = function(key, val)
							cb(val)
							key.Label = prev[val] or "None"
						end,
					})
				end
				pcall(stylePullDown, err)
				Widgets.Add(function()
					if ok then
						err.Value = applySetting()
					else
						local res = table.find(prev, (Settings.WaveBaseSelect or {})[1]) or 1
						err.Value = res
						err.Label = prev[res]
					end
				end)
			end
			do
				local function helper(input, arg, src, opts)
					local cur = data:Row()
					cur:Left():TitleStack({ Title = input, Subtitle = arg })
					local function cb(obj)
						local tmp = {}
						for k, item in ipairs(type(obj) == "table" and obj or { obj }) do
							if type(item) == "number" and src[item] then
								tmp[item] = true
							end
						end
						local val = {}
						for i, v in ipairs(src) do
							if tmp[i] then
								val[#val + 1] = v
							end
						end
						Settings[opts] = val
						scheduleRefresh()
					end
					local function applySetting()
						local val = {}
						for i, v in ipairs(src) do
							if table.find(Settings[opts] or {}, v) then
								val[#val + 1] = i
							end
						end
						return val
					end
					local ok, err = pcall(function()
						return cur:Right():PopUpButton({
							Options = src,
							Maximum = #src,
							Value = applySetting(),
							Placeholder = "None",
							ValueChanged = function(key, val)
								cb(val)
							end,
						})
					end)
					if not ok or not err then
						err = cur:Right():PullDownButton({
							Label = (Settings[opts] or {})[1] or "None",
							Options = src,
							Value = table.find(src, (Settings[opts] or {})[1]) or 1,
							ValueChanged = function(key, target)
								if type(target) == "table" then
									target = target[1]
								end
								cb(target)
								key.Label = src[target] or "None"
							end,
						})
					end
					pcall(stylePullDown, err)
					Widgets.Add(function()
						if ok then
							err.Value = applySetting()
						else
							local res = table.find(src, (Settings[opts] or {})[1]) or 1
							err.Value = res
							err.Label = src[res]
						end
					end)
				end
				handler(
					data,
					"Auto Buy Wave Shop",
					"Buys the shop items that match the rarities below, every wave.",
					"WaveShopBuy"
				)
				helper(
					"Shop Tabs",
					"Tick the shop tabs Auto Buy Wave Shop should buy from.",
					{ "Perks", "Artifacts", "Memories" },
					"WaveShopTabs"
				)
				helper(
					"Shop Rarity",
					"Tick the rarities to buy (Mythic = Mythic perks).",
					{ "Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythic" },
					"WaveShopRarity"
				)
			end
			handler(
				data,
				"Auto Buy Thunder Spears",
				"Buys Thunder Spears from the wave shop when you run out.",
				"WaveBuySpears"
			)
			handler(data, "Auto Roll Blessings", "Spins the blessing machine with wave tokens.", "AutoRollBlessing")
			local out = waveModeTab:PageSection({
				Title = "Die At Wave",
				Subtitle = "Kills your character once enough waves are cleared.",
			})
			local prev = out:Form()
			handler(prev, "Die At Wave", "Kills your character once Waves Cleared reaches the number below.", "WaveDieAt")
			local waveDieAtNum = SliderLimits.WaveDieAtNum
			local cur = prev:Row()
			cur:Left()
				:TitleStack({
					Title = "Die After Waves Cleared",
					Subtitle = "Counts the Waves Cleared shown in the objectives.",
				})
			local tmp = cur:Right()
			local res = tmp:Label({ Text = tostring(Settings.WaveDieAtNum) })
			Widgets.Link(
				tmp:Slider({
					Minimum = waveDieAtNum[1],
					Maximum = waveDieAtNum[2],
					Value = Settings.WaveDieAtNum,
					ValueChanged = function(key, val)
						local n = math.clamp(math.floor(val + 0.5), waveDieAtNum[1], waveDieAtNum[2])
						Settings.WaveDieAtNum = n
						pcall(function()
							res.Text = tostring(n)
						end)
						scheduleRefresh()
					end,
				}),
				Settings,
				"WaveDieAtNum",
				function(key, val)
					pcall(function()
						res.Text = tostring(val)
					end)
				end
			)
		end)
		Hub.Guard("wave-shared-stubs", function()
			FarmModule.NpcBusy = false
			FarmModule.NpcCurrent = nil
			FarmModule.LootBusy = false
			function FarmModule.NpcRelease()
				FarmModule.NpcBusy = false
				FarmModule.NpcCurrent = nil
			end
		end)
		task.delay(2, function()
			cur12 = false
		end)
	end
	do
		local kind = 2.0
		local mode = 0.5
		local flag = 3
		local buf = 3
		local function check(text)
			local out = (text.Text or ""):gsub("<[^>]->", "")
			out = out:gsub("^%s+", ""):gsub("%s+$", "")
			return out
		end
		local function wrap(c)
			local val = c
			while val and val ~= PlayerGui do
				if val:IsA("GuiObject") and not val.Visible then
					return false
				end
				if val:IsA("ScreenGui") and not val.Enabled then
					return false
				end
				val = val.Parent
			end
			return c:IsA("GuiObject") and c.AbsoluteSize.X > 0 and c.AbsoluteSize.Y > 0
		end
		local function walkDescendants(b)
			local parent = b.Parent
			for i = 1, 6 do
				if not parent or parent == PlayerGui then
					break
				end
				for i, v in ipairs(parent:GetDescendants()) do
					if
						(v:IsA("TextLabel") or v:IsA("TextButton"))
						and check(v):upper() == "READY"
						and wrap(v)
					then
						return v
					end
				end
				parent = parent.Parent
			end
			return nil
		end
		local function insideOf(x, a)
			local parent = x.Parent
			while parent and parent ~= PlayerGui and not a:IsDescendantOf(parent) do
				parent = parent.Parent
			end
			if not parent or parent == PlayerGui then
				return nil
			end
			for i, v in ipairs(parent:GetDescendants()) do
				if v:IsA("TextLabel") and check(v):match("^%d+%s*/%s*%d+$") and wrap(v) then
					return v
				end
			end
			return nil
		end
		local function isA(t)
			if t:IsA("GuiButton") then
				return t
			end
			local parent = t.Parent
			for i = 1, 3 do
				if not parent or parent == PlayerGui then
					break
				end
				if parent:IsA("GuiButton") then
					return parent
				end
				parent = parent.Parent
			end
			local caiAbsolutePosition = t.AbsolutePosition + t.AbsoluteSize / 2
			local val, huge = nil, math.huge
			for i, v in ipairs(PlayerGui:GetDescendants()) do
				if v:IsA("GuiButton") and wrap(v) then
					local capAbsolutePosition, capAbsoluteSize = v.AbsolutePosition, v.AbsoluteSize
					if
						caiAbsolutePosition.X >= capAbsolutePosition.X
						and caiAbsolutePosition.X <= capAbsolutePosition.X + capAbsoluteSize.X
						and caiAbsolutePosition.Y >= capAbsolutePosition.Y
						and caiAbsolutePosition.Y <= capAbsolutePosition.Y + capAbsoluteSize.Y
					then
						local carX = capAbsoluteSize.X * capAbsoluteSize.Y
						if carX < huge then
							val, huge = v, carX
						end
					end
				end
			end
			return val
		end
		local function firstAncestorOfClass(size, fn)
			local val = (fn - 1) % 3 + 1
			if val == 1 and type(firesignal) ~= "function" then
				val = 2
			end
			if val == 1 then
				pcall(firesignal, size.Activated)
				pcall(firesignal, size.MouseButton1Click)
			elseif val == 2 then
				local gui = size:FindFirstAncestorOfClass("ScreenGui")
				local guiInset = (gui and gui.IgnoreGuiInset) and Vector2.zero or GuiService2:GetGuiInset()
				local cauAbsolutePosition = size.AbsolutePosition + size.AbsoluteSize / 2 + guiInset
				pcall(function()
					VirtualInputManager2:SendMouseButtonEvent(cauAbsolutePosition.X, cauAbsolutePosition.Y, 0, true, game, 0)
					task.wait(0.05)
					VirtualInputManager2:SendMouseButtonEvent(cauAbsolutePosition.X, cauAbsolutePosition.Y, 0, false, game, 0)
				end)
			else
				pcall(function()
					GuiService2.SelectedObject = size
				end)
				task.wait(0.1)
				pcall(function()
					VirtualInputManager2:SendKeyEvent(true, Enum.KeyCode.Return, false, game)
					task.wait(0.05)
					VirtualInputManager2:SendKeyEvent(false, Enum.KeyCode.Return, false, game)
				end)
				task.wait(0.1)
				pcall(function()
					GuiService2.SelectedObject = nil
				end)
			end
			Hub.dbg("[AZ AOTR v2] Auto Ready pressed, method", val)
		end
		local function loop(opts, name)
			local cfg, list = nil, 0
			local function isWalkDescendants()
				if cfg and cfg.Parent then
					return wrap(cfg) and cfg or nil
				end
				cfg = nil
				if os.clock() - list < kind then
					return nil
				end
				list = os.clock()
				local val = 0
				for i, v in ipairs(PlayerGui:GetDescendants()) do
					val += 1
					if val % 800 == 0 then
						task.wait()
					end
					if (v:IsA("TextLabel") or v:IsA("TextButton")) and check(v):upper() == opts then
						cfg = v
						return wrap(v) and v or nil
					end
				end
				return nil
			end
			task.spawn(function()
				local inst, node, entry, copy = 0, 0, nil, false
				local function cb()
					inst, node, entry, copy = 0, 0, nil, false
				end
				while isAlive() do
					task.wait(mode)
					if not (Settings[name] and Hub.PlayOn()) or not FarmModule.CanUseHere() then
						cb()
					else
						local data = isWalkDescendants()
						if not data then
							cb()
						else
							local out = walkDescendants(data)
							if out and not copy then
								local prev = insideOf(data, out)
								local cur = prev and check(prev) or nil
								local val, tmp
								if cur then
									val, tmp = cur:match("^(%d+)%s*/%s*(%d+)$")
								end
								if val and tmp and tonumber(val) >= tonumber(tmp) then
									copy = true
								elseif inst > 0 and cur and entry and cur ~= entry then
									copy = true
								elseif os.clock() - node >= flag and inst < (cur and buf or 1) then
									local res = isA(out)
									if res then
										inst += 1
										node = os.clock()
										entry = cur
										firstAncestorOfClass(res, inst)
									end
								end
							end
						end
					end
				end
			end)
		end
		loop("VOTE START", "AutoReady")
		loop("VOTE SKIP", "AutoVoteSkip")
		local cfg, list = nil, 0
		local function isWalkDescendants()
			if not (cfg and cfg.Parent) then
				cfg = nil
				if os.clock() - list < kind then
					return nil
				end
				list = os.clock()
				local val = 0
				for i, v in ipairs(PlayerGui:GetDescendants()) do
					val += 1
					if val % 800 == 0 then
						task.wait()
					end
					if
						(v:IsA("TextLabel") or v:IsA("TextButton"))
						and check(v):lower():match("^waves cleared%s*%[%d+%s*/%s*%d+%]")
					then
						cfg = v
						break
					end
				end
			end
			if not cfg or not wrap(cfg) then
				return nil
			end
			local res = check(cfg):match("%[(%d+)%s*/")
			return res and tonumber(res) or nil
		end
		local node = nil
		local function isPOST()
			if not node or not node.Parent then
				local ok, res = pcall(function()
					return game:GetService("ReplicatedStorage").Assets.Remotes:WaitForChild("POST", 5)
				end)
				node = ok and res or nil
			end
			if not node then
				return false
			end
			return (pcall(function()
				Hub.Net.Fire(node, "Functions", "Teleport")
			end))
		end
		task.spawn(function()
			local val = nil
			while isAlive() do
				task.wait(1)
				if not Settings.AutoLeaveAtWave or not FarmModule.CanUseHere() then
					val = nil
				else
					local res = isWalkDescendants()
					if not res then
						val = nil
					elseif res >= (Settings.LeaveAtWave or 10) and (not val or os.clock() - val > 15) then
						val = os.clock()
						Hub.dbg("[AZ AOTR v2] Leave At Wave: waves cleared", res)
						isPOST()
					end
				end
			end
		end)
		Hub.Guard("wave-extras", function()
			local copy = {
				"ODM_Damage",
				"ODM_Control",
				"ODM_Gas",
				"ODM_Speed",
				"Blade_Durability",
				"ODM_Range",
				"Blast_Radius",
				"TS_Control",
				"TS_Range",
				"TS_Damage",
				"TS_Gas",
				"TS_Speed",
				"Crit_Damage",
				"Crit_Chance",
			}
			local entry = {
				{ "Max", "WaveBaseMax" },
				{ "Regen", "WaveBaseRegen" },
				{ "Replenish", "WaveBaseReplenish" },
				{ "Refills", "WaveBaseRefills" },
				{ "Revive", "WaveBaseRevive" },
			}
			local node = 500
			local inst = nil
			local function isWaves()
				if not FarmModule.CanUseHere() then
					return false
				end
				if workspace:FindFirstChild("Waves") then
					return true
				end
				local unclimbable = workspace:FindFirstChild("Unclimbable")
				local objective = unclimbable and unclimbable:FindFirstChild("Objective")
				return (objective and objective:FindFirstChild("Waves")) ~= nil
			end
			local function retry(...)
				if not (inst and inst.Parent) then
					inst = selectCharacter()
				end
				if not inst then
					return false
				end
				local packed = table.pack(...)
				return pcall(function()
					return Hub.Net.Invoke(inst, table.unpack(packed, 1, packed.n))
				end)
			end
			local function resolve(src)
				return isAlive() and Settings[src] and isWaves()
			end
			local function apply(arg)
				task.wait(arg + math.random() * 0.1)
			end
			local function isWaveBuySpears()
				if not Settings.WaveBuySpears then
					return
				end
				local res = FarmModule.SpearsLeft and FarmModule.SpearsLeft()
				if res == 0 then
					retry("Waves", "Shop", "Buy", "Thunder Spears")
				end
			end
			local function callback()
				if not Settings.WaveBaseUpgrade then
					return
				end
				for i, v in ipairs(entry) do
					if not resolve("WaveBaseUpgrade") then
						return
					end
					if table.find(Settings.WaveBaseSelect or {}, v[1]) then
						retry("Waves", "Upgrade", { v[1] })
						apply(0.15)
					end
				end
			end
			local function run()
				if not Settings.AutoRollBlessing then
					return
				end
				retry("Waves", "Blessing", "Spin")
			end
			local function isWaveUpgradeGear()
				if not Settings.WaveUpgradeGear then
					return
				end
				local tbl = {
					Blade_Durability = true,
					ODM_Damage = true,
					ODM_Gas = true,
					ODM_Range = true,
					ODM_Control = true,
					Crit_Chance = true,
					Crit_Damage = true,
					ODM_Speed = true,
				}
				for i, v in ipairs(copy) do
					if not resolve("WaveUpgradeGear") then
						return
					end
					if not (Settings.WaveUpgradeBlades and tbl[v]) then
						retry("Equipment", "Upgrade", { v })
						apply(0.3)
					end
				end
			end
			local data = {
				"Blade_Durability",
				"ODM_Damage",
				"ODM_Gas",
				"ODM_Range",
				"ODM_Control",
				"Crit_Chance",
				"Crit_Damage",
				"ODM_Speed",
			}
			local function update()
				if not resolve("WaveUpgradeBlades") then
					return
				end
				retry("Equipment", "Upgrade", data)
			end
			local function step(input)
				if not input then
					return nil
				end
				local res, tmp, cur = input:ToHSV()
				if tmp < 0.25 then
					return cur > 0.6 and "Common" or nil
				end
				local val = res * 360
				if val < 25 or val >= 340 then
					return "Mythic"
				end
				if val < 78 then
					return "Legendary"
				end
				if val < 170 then
					return "Uncommon"
				end
				if val < 250 then
					return "Rare"
				end
				if val < 300 then
					return "Epic"
				end
				return "Exclusive"
			end
			local function findChild(parent)
				local titles = parent:FindFirstChild("Titles")
				for i, v in ipairs(titles and titles:GetDescendants() or {}) do
					if v:IsA("TextLabel") and v.Visible and v.Text ~= "" then
						local key = v.Text:lower()
						if key:find("perk", 1, true) then
							return "Perks"
						end
						if key:find("artifact", 1, true) then
							return "Artifacts"
						end
						if key:find("memor", 1, true) then
							return "Memories"
						end
					end
				end
				return nil
			end
			local out = {}
			local function isWaveShopBuy()
				if not Settings.WaveShopBuy then
					return
				end
				local ok, err = pcall(function()
					return PlayerGui.Interface.Market.Main
				end)
				local items = ok and err and err:FindFirstChild("Items")
				if not items then
					return
				end
				local waveShopTabs = Settings.WaveShopTabs or {}
				local res = findChild(err)
				local tmp = waveShopTabs
				if res then
					if not table.find(waveShopTabs, res) then
						return
					end
					tmp = { res }
				end
				for i, k in ipairs(items:GetChildren()) do
					if not resolve("WaveShopBuy") then
						return
					end
					local iD = k:GetAttribute("ID")
					local inner = k:FindFirstChild("Inner")
					if type(iD) == "string" and inner then
						local sold = inner:FindFirstChild("Sold")
						local rarity = inner:FindFirstChild("Rarity")
						local guiObject = rarity and rarity:IsA("GuiObject") and step(rarity.BackgroundColor3)
						if not (sold and sold.Visible) and guiObject and table.find(Settings.WaveShopRarity or {}, guiObject) then
							for i, v in ipairs(tmp) do
								local val = iD .. v
								if os.clock() - (out[val] or 0) > 8 then
									out[val] = os.clock()
									Hub.dbg("[AZ AOTR v2] Wave Shop buy:", v, tostring(k.Name), guiObject)
									retry("Waves", "Item", "Buy", v, iD, 1)
									apply(0.3)
								end
							end
						end
					end
				end
			end
			local prev = 0
			local function handler()
				if not Settings.WaveDieAt then
					return
				end
				local res = isWalkDescendants()
				if res and res >= (Settings.WaveDieAtNum or 20) and os.clock() - prev > 20 then
					prev = os.clock()
					local char = LocalPlayer.Character
					local hum = char and char:FindFirstChildOfClass("Humanoid")
					if hum and hum.Health > 0 then
						hum.Health = 0
					end
				end
			end
			local function applySetting(key, obj)
				Settings[key] = obj
				local toggles = FarmModule.Toggles and FarmModule.Toggles[key]
				if toggles then
					pcall(function()
						toggles.Value = obj
					end)
				end
			end
			local function getHum()
				local char = LocalPlayer.Character
				local hrp = char and char:FindFirstChild("HumanoidRootPart")
				local hum = char and char:FindFirstChildOfClass("Humanoid")
				if hrp and hum and hum.Health > 0 then
					return hrp
				end
				return nil
			end
			local function isGetPivot(model)
				local ok, res = pcall(function()
					return model:GetPivot()
				end)
				return ok and res and res.Position or nil
			end
			local function streamAround(pos, cb)
				local res = getHum()
				if not res then
					return
				end
				pcall(function()
					LocalPlayer:RequestStreamAroundAsync(pos, 0.5)
				end)
				local cf = CFrame.new(pos) * res.CFrame.Rotation
				pcall(function()
					res.AssemblyLinearVelocity = Vector3.zero
					res.CFrame = cf
				end)
				local now = os.clock()
				while os.clock() - now < 0.3 and cb() do
					pcall(function()
						res.AssemblyLinearVelocity = Vector3.zero
					end)
					task.wait()
				end
			end
			local tmp, cur = false, 0
			local function helper()
				if not Settings.WaveCollectCrate or tmp or Hub.QuestHold then
					return
				end
				if os.clock() - cur < 5 or FarmModule.Refilling or FarmModule.NpcBusy then
					return
				end
				local waves = workspace:FindFirstChild("Waves")
				local crates = waves and waves:FindFirstChild("Crates")
				local crate = crates and crates:FindFirstChild("Crate_" .. LocalPlayer.Name)
				if not crate then
					return
				end
				tmp = true
				local function isWaveCollectCrate()
					return isAlive() and Settings.WaveCollectCrate
				end
				Hub.QuestHold = true
				local tbl = {
					AutoFarm = Settings.AutoFarm,
					AutoFarmThunder = Settings.AutoFarmThunder,
					AutoClearWave = Settings.AutoClearWave,
				}
				for k, item in pairs(tbl) do
					if item then
						applySetting(k, false)
					end
				end
				pcall(function()
					local res = isGetPivot(crate)
					if res and isWaveCollectCrate() then
						streamAround(res + Vector3.new(0, 5, 0), isWaveCollectCrate)
					end
					if isWaveCollectCrate() then
						task.wait(2)
					end
					local zones = waves:FindFirstChild("Zones")
					local skills = zones and zones:FindFirstChild("Skills")
					local val = skills and isGetPivot(skills)
					if val and isWaveCollectCrate() then
						streamAround(val + Vector3.new(0, 5, 0), isWaveCollectCrate)
					end
					if isWaveCollectCrate() then
						task.wait(2)
					end
				end)
				for i, v in pairs(tbl) do
					if v then
						applySetting(i, true)
					end
				end
				Hub.QuestHold = false
				cur = os.clock()
				tmp = false
			end
			task.spawn(function()
				while isAlive() do
					task.wait(1)
					if Settings.WaveUpgradeBlades and isWaves() then
						local ok, err = pcall(update)
						if not ok then
							Hub.dbg("[AZ AOTR v2] blades all:", err)
						end
					end
				end
			end)
			task.spawn(function()
				local val = { isWaveBuySpears, callback, run, handler, isWaveShopBuy, isWaveUpgradeGear, helper }
				while isAlive() do
					task.wait(3)
					if isWaves() then
						for i, v in ipairs(val) do
							if not isAlive() then
								break
							end
							local ok, err = pcall(v)
							if not ok then
								Hub.dbg("[AZ AOTR v2] wave extras:", err)
							end
						end
					end
				end
			end)
		end)
	end
	Hub.ShopCategory = MacUI.Components.Section(Window, { Title = "Shop", Disclosure = false })
	task.wait()
	Hub.MarketTab =
		Hub.ShopCategory:Tab({ Title = "Market", Icon = handler12("cartFill", "shopping-cart", "cart", "shippingboxFill") })
	Hub.Guard("market", function()
		local marketTab = Hub.MarketTab
		local label = {
			["2x XP Boost [30m]"] = 1,
			["2x XP Boost [1h]"] = 2,
			["2x XP Boost [2h]"] = 3,
			["2x Luck Boost [30m]"] = 4,
			["2x Luck Boost [1h]"] = 5,
			["2x Luck Boost [2h]"] = 6,
			["2x Gold Boost [30m]"] = 7,
			["2x Gold Boost [1h]"] = 8,
			["2x Gold Boost [2h]"] = 9,
		}
		local kind = {
			"2x XP Boost [30m]",
			"2x XP Boost [1h]",
			"2x XP Boost [2h]",
			"2x Luck Boost [30m]",
			"2x Luck Boost [1h]",
			"2x Luck Boost [2h]",
			"2x Gold Boost [30m]",
			"2x Gold Boost [1h]",
			"2x Gold Boost [2h]",
		}
		local mode = {
			["Scout Fashion [2]"] = 1,
			["Anime All-Stars [5]"] = 2,
			["Anime All-Stars [6]"] = 3,
			["Blade Burst [2]"] = 4,
		}
		local flag = { "Scout Fashion [2]", "Anime All-Stars [5]", "Anime All-Stars [6]", "Blade Burst [2]" }
		local buf = { "5", "25", "100", "250", "500" }
		local list = { ["5"] = 1, ["25"] = 2, ["100"] = 3, ["250"] = 4, ["500"] = 5 }
		local cfg = nil
		local function loop(key11)
			pcall(function()
				if cfg then
					cfg.Text = tostring(key11)
				end
			end)
		end
		local function retry()
			return Hub.AntiBan and Hub.AntiBan.IsBlocked and Hub.AntiBan.IsBlocked()
		end
		local copy = nil
		local function resolve(...)
			if not copy or not copy.Parent then
				copy = selectCharacter()
			end
			if not copy then
				return false, "remote not found"
			end
			local prev, packed = copy, table.pack(...)
			local val, tmp, cur = false, false, nil
			task.spawn(function()
				tmp, cur = pcall(function()
					return Hub.Net.Invoke(prev, table.unpack(packed, 1, packed.n))
				end)
				val = true
			end)
			local now = os.clock()
			while not val and os.clock() - now < 8 do
				task.wait(0.05)
			end
			if not val then
				return false, "timeout"
			end
			return tmp, cur
		end
		local function apply(key7, key8, key9, key10)
			local res = key7:Row()
			res:Left():TitleStack({ Title = key8, Subtitle = key9 })
			Widgets.Link(
				res:Right():Toggle({
					Value = Settings[key10],
					ValueChanged = function(key, val)
						Settings[key10] = val and true or false
						scheduleRefresh()
					end,
				}),
				Settings,
				key10
			)
		end
		local function callback(key4, key5, key6)
			local cur = SliderLimits[key6]
			local tmp = key4:Row()
			local function cb(key)
				return key5 .. " ( " .. key .. " )"
			end
			local res = tmp:Left():TitleStack({ Title = cb(Settings[key6]) })
			Widgets.Link(
				tmp:Right():Slider({
					Minimum = cur[1],
					Maximum = cur[2],
					Value = Settings[key6],
					ValueChanged = function(key, val)
						local n = math.clamp(math.floor(val + 0.5), cur[1], cur[2])
						Settings[key6] = n
						pcall(function()
							res.Title = cb(n)
						end)
						scheduleRefresh()
					end,
				}),
				Settings,
				key6,
				function(key, val)
					pcall(function()
						res.Title = cb(val)
					end)
				end
			)
		end
		local function run(c, d, e, key2, key3)
			local cur = c:Row()
			cur:Left():TitleStack({ Title = d, Subtitle = e })
			local tmp = cur:Right():PullDownButton({
				Label = Settings[key3],
				Options = key2,
				Value = table.find(key2, Settings[key3]) or 1,
				ValueChanged = function(key, val)
					if key2[val] then
						Settings[key3] = key2[val]
						key.Label = key2[val]
						scheduleRefresh()
					end
				end,
			})
			stylePullDown(tmp)
			Widgets.Add(function()
				local res = table.find(key2, Settings[key3]) or 1
				tmp.Value = res
				tmp.Label = key2[res]
			end)
		end
		local function update(fn, t, x, a, b)
			local cur = fn:Row()
			cur:Left():TitleStack({ Title = t, Subtitle = x })
			local function cb(obj)
				local res = type(obj) == "table" and obj or { obj }
				local val = {}
				for i, v in ipairs(uiKey.ValidIndexes(res, #a)) do
					val[#val + 1] = a[v]
				end
				Settings[b] = val
				scheduleRefresh()
			end
			local tmp = {}
			for k, item in ipairs(a) do
				if table.find(Settings[b], item) then
					tmp[#tmp + 1] = k
				end
			end
			local ok, err = pcall(function()
				return cur:Right():PopUpButton({
					Options = a,
					Maximum = #a,
					Value = tmp,
					Placeholder = "None",
					ValueChanged = function(key, val)
						cb(val)
					end,
				})
			end)
			if not ok or not err then
				err = cur:Right():PullDownButton({
					Label = Settings[b][1] or "None",
					Options = a,
					Value = table.find(a, Settings[b][1]) or 1,
					ValueChanged = function(key, val)
						cb(val)
						key.Label = a[val] or "None"
					end,
				})
			end
			stylePullDown(err)
			Widgets.Add(function()
				if ok then
					local val = {}
					for i, v in ipairs(a) do
						if table.find(Settings[b], v) then
							val[#val + 1] = i
						end
					end
					err.Value = val
				else
					local res = table.find(a, Settings[b][1]) or 1
					err.Value = res
					err.Label = a[res]
				end
			end)
		end
		local function step(input, arg, src, opts, name)
			local val = input:Row()
			val:Left():TitleStack({ Title = arg, Subtitle = src })
			local res = val:Right():Button({ Label = opts, Callback = function() end })
			debounce(res, name)
		end
		local function handler()
			local tmp = 0
			for i, v in ipairs(Settings.MarketBoosts) do
				local val = label[v]
				if val and isAlive() then
					resolve("S_Market", "Buy", "1_Boosts", val, Settings.MarketBoostAmount)
					tmp = tmp + 1
					task.wait(0.3)
				end
			end
			return tmp
		end
		local function applySetting()
			local val = 0
			for i, v in ipairs(Settings.MarketPotions) do
				if isAlive() then
					resolve("S_Inventory", "Item", v)
					val = val + 1
					task.wait(0.3)
				end
			end
			return val
		end
		local function isMarketSpinPack()
			local val = list[tostring(Settings.MarketSpinPack)]
			if not val then
				return false
			end
			resolve("S_Market", "Buy", "Spins", val, Settings.MarketSpinAmount)
			return true
		end
		local function score()
			local tmp = 0
			for i, v in ipairs(Settings.MarketCrateBuy) do
				local val = mode[v]
				if val and isAlive() then
					resolve("S_Market", "Buy", "Crates", val, Settings.MarketCrateAmount)
					tmp = tmp + 1
					task.wait(0.3)
				end
			end
			return tmp
		end
		local function helper()
			local tmp = {}
			for i, v in ipairs(Settings.MarketCrateOpen) do
				if mode[v] and isAlive() then
					local res, val = resolve("S_Inventory", "Crate", v)
					if res and val then
						tmp[#tmp + 1] = v
					end
					task.wait(0.3)
				end
			end
			return tmp
		end
		local entry = marketTab:PageSection({ Title = "Boosts", Subtitle = "Buy XP / Luck / Gold boosts and drink them." })
		local node = entry:Form()
		apply(node, "Auto Buy Boosts", "Buys the ticked boosts every 30 seconds (lobby only).", "AutoBuyBoosts")
		update(node, "Select Boosts to Buy", "Tick the boosts to buy.", kind, "MarketBoosts")
		callback(node, "Boost Amount", "MarketBoostAmount")
		step(node, "Buy Boosts Now", "Buy the ticked boosts once.", "Buy Now", function()
			if #Settings.MarketBoosts == 0 then
				loop("No boosts selected")
				return
			end
			loop("Buying boosts...")
			local res = handler()
			loop("Bought " .. res .. " boost(s)")
		end)
		apply(node, "Auto Use Potions", "Drinks the ticked potions every 30 seconds (lobby only).", "AutoUsePotions")
		update(node, "Potions to Auto Use", "Tick the potions to drink.", kind, "MarketPotions")
		step(node, "Use Potions Now", "Drink the ticked potions once.", "Use Potions Now", function()
			if #Settings.MarketPotions == 0 then
				loop("No potions selected")
				return
			end
			loop("Using potions...")
			local res = applySetting()
			loop("Used " .. res .. " potion(s)")
		end)
		local inst = marketTab:PageSection({ Title = "Spins", Subtitle = "Buy spin packs." })
		local data = inst:Form()
		apply(data, "Auto Buy Spins", "Buys the chosen pack every 10 seconds (lobby only).", "AutoBuySpins")
		run(data, "Pack Size", "How many spins are in one pack.", buf, "MarketSpinPack")
		callback(data, "Spin Amount", "MarketSpinAmount")
		step(data, "Buy Spins Now", "Buy the chosen pack once.", "Buy Spins Now", function()
			if isMarketSpinPack() then
				loop("Bought " .. Settings.MarketSpinAmount .. "x " .. Settings.MarketSpinPack .. " Spins")
			else
				loop("Select a pack first")
			end
		end)
		local out = marketTab:PageSection({ Title = "Buy Crates", Subtitle = "Buy crates from the market." })
		local prev = out:Form()
		apply(prev, "Auto Buy Crates", "Buys the ticked crates every 10 seconds (lobby only).", "AutoBuyCrates")
		update(prev, "Crate Type", "Tick the crates to buy.", flag, "MarketCrateBuy")
		callback(prev, "Crate Amount", "MarketCrateAmount")
		step(prev, "Buy Crate Now", "Buy the ticked crates once.", "Buy Crate Now", function()
			if #Settings.MarketCrateBuy == 0 then
				loop("Select a crate first")
				return
			end
			loop("Buying crates...")
			local res = score()
			loop("Bought " .. Settings.MarketCrateAmount .. "x from " .. res .. " crate type(s)")
		end)
		local cur = marketTab:PageSection({ Title = "Open Crates", Subtitle = "Open crates from your inventory." })
		local tmp = cur:Form()
		apply(tmp, "Auto Open Crates", "Auto open stops when the inventory is empty.", "AutoOpenCrates")
		update(tmp, "Crate to Open", "Tick the crates to open.", flag, "MarketCrateOpen")
		step(tmp, "Open One Crate", "Open one of each ticked crate once.", "Open One Crate", function()
			if #Settings.MarketCrateOpen == 0 then
				loop("Select a crate first")
				return
			end
			local res = helper()
			if #res > 0 then
				loop("Opened: " .. table.concat(res, ", "))
			else
				loop("None of the ticked crates are in inventory")
			end
		end)
		local res = tmp:Row()
		res:Left():TitleStack({ Title = "Market Status", Subtitle = "Result of the last action." })
		cfg = res:Right():Label({ Text = "Idle" })
		local function cb(secs, key, item, obj)
			task.spawn(function()
				while isAlive() do
					task.wait(secs)
					if not isAlive() then
						break
					end
					if Settings[key] and (not item or InLobby) and not retry() then
						local ok, err = pcall(obj)
						if not ok then
							Hub.dbg("[AZ AOTR v2] market " .. key .. ": " .. tostring(err))
						end
					end
				end
			end)
		end
		cb(30, "AutoBuyBoosts", true, function()
			handler()
		end)
		cb(30, "AutoUsePotions", true, function()
			applySetting()
		end)
		cb(10, "AutoBuySpins", true, function()
			isMarketSpinPack()
		end)
		cb(10, "AutoBuyCrates", true, function()
			score()
		end)
		cb(1, "AutoOpenCrates", false, function()
			local val = #Settings.MarketCrateOpen == 0
			if val or #helper() == 0 then
				Settings.AutoOpenCrates = false
				scheduleRefresh()
				Widgets.Refresh()
				loop(val and "No crate selected - Auto Open stopped" or "Inventory empty - Auto Open stopped")
			end
		end)
	end)
	local miscSection = MacUI.Components.Section(Window, { Title = "Misc", Disclosure = false })
	task.wait()
	local webhookTab = miscSection:Tab({ Title = "Webhook", Icon = handler12("paperplaneFill", "paperplane", "bellFill") })
	Hub.Guard("webhook", function()
		local HttpService = game:GetService("HttpService")
		local webhookTab2 = webhookTab
		local out12 = "Webhook"
		local out11 = 1.2
		local out10 = 600
		local WebhookState = {
			Enabled = false,
			Url = "",
			SendResultTexts = true,
			Lang = "EN",
			ClassicStyle = true,
			HidePlayer = true,
			PingId = "",
			Start = 0,
			LastSeen = 0,
			Matches = 0,
			Gold = 0,
			Gems = 0,
			Exp = 0,
			CurGold = 0,
			CurGems = 0,
		}
		uiKey.Restore(WebhookState, uiKey.Load(out12))
		if WebhookState.Lang ~= "EN" and WebhookState.Lang ~= "TH" and WebhookState.Lang ~= "PT" then
			WebhookState.Lang = "EN"
		end
		local function handler10()
			WebhookState.Start, WebhookState.LastSeen, WebhookState.Matches, WebhookState.Gold, WebhookState.Gems, WebhookState.Exp = os.time(), os.time(), 0, 0, 0, 0
		end
		if WebhookState.Start == 0 or os.time() - WebhookState.LastSeen > out10 then
			handler10()
		end
		local function handler9()
			WebhookState.LastSeen = os.time()
			uiKey.Write(out12, WebhookState)
		end
		local out9 = {
			"^https://discord%.com/api/webhooks/",
			"^https://discordapp%.com/api/webhooks/",
			"^https://canary%.discord%.com/api/webhooks/",
			"^https://ptb%.discord%.com/api/webhooks/",
		}
		local function handler8(target7)
			target7 = tostring(target7 or "")
			for i, v in ipairs(out9) do
				if target7:match(v) then
					return true
				end
			end
			return false
		end
		local function handler7()
			return (syn and syn.request) or http_request or request or (fluxus and fluxus.request)
		end
		local isMissionSelect = function() end
		local function handler6(flag2)
			if flag2 == nil then
				return nil
			end
			flag2 = tostring(flag2):gsub(",", ""):gsub("%s", "")
			local found, val = flag2:match("^([%d%.]+)([KkMmBb]?)$")
			if not found then
				return nil
			end
			found = tonumber(found)
			if not found then
				return nil
			end
			local tbl = { k = 1e3, m = 1e6, b = 1e9 }
			return found * (tbl[(val or ""):lower()] or 1)
		end
		local function handler5(src5)
			for i, v in ipairs(data10) do
				if v.key == src5 then
					return v.last
				end
			end
			return nil
		end
		local out8 = { "Interface.Topbar.Main.Currencies.Gold.Amount", "Interface.HUD.Main.Top.2.Gold.Title" }
		local out7 = { "Interface.Topbar.Main.Currencies.Gems.Amount" }
		local function handler4(src4)
			for i, v in ipairs(src4) do
				local ok, err = pcall(clickByPath, v)
				local val = ok and handler6(err)
				if val and val > 0 then
					return val
				end
			end
			return nil
		end
		local function handler3()
			local res = handler4(out8)
			if res == nil and FarmModule.ReadGold then
				res = FarmModule.ReadGold()
			end
			return res
		end
		local out6 = { "Exp", "XP", "EXP", "Experience", "TotalExp", "TotalXP", "PlayerExp" }
		local out5 = false
		local function readAttr4()
			for v, k in ipairs(out6) do
				local val
				pcall(function()
					val = LocalPlayer:GetAttribute(k)
				end)
				if type(val) == "number" then
					return val
				end
				pcall(function()
					val = LocalPlayer.Character and LocalPlayer.Character:GetAttribute(k)
				end)
				if type(val) == "number" then
					return val
				end
			end
			if not out5 then
				out5 = true
				local val = {}
				local ok, res = pcall(function()
					return LocalPlayer:GetAttributes()
				end)
				for i in pairs(ok and res or {}) do
					val[#val + 1] = i
				end
				Hub.out("[AZ AOTR v2][Webhook] player attributes: " .. table.concat(val, ", "):sub(1, 600))
			end
			return nil
		end
		local function handler2()
			local res, val, tmp = handler3(), handler4(out7), readAttr4()
			if res then
				WebhookState.CurGold = res
			elseif WebhookState.CurGold <= 0 then
				WebhookState.CurGold = handler6(handler5("Gold")) or 0
			end
			if val then
				WebhookState.CurGems = val
			elseif WebhookState.CurGems <= 0 then
				WebhookState.CurGems = handler6(handler5("Gems")) or 0
			end
			return { gold = res, gems = val, exp = tmp }
		end
		local function helper12(text2)
			local text = tostring(text2.Text or ""):gsub("<[^>]->", "")
			return (text:gsub("^%s+", ""):gsub("%s+$", ""))
		end
		local out4 = {
			{ "TIME TAKEN", "Time Taken", "Interface.Rewards.Main.Info.Main.Stats.Time_Taken.Amount" },
			{ "DAMAGE DEALT", "Damage Dealt", "Interface.Rewards.Main.Info.Main.Stats.Damage.Amount" },
			{ "TITANS KILLED", "Titans Killed", "Interface.Rewards.Main.Info.Main.Stats.Kills.Amount" },
			{ "CRITICAL HITS", "Critical Hits", "Interface.Rewards.Main.Info.Main.Stats.Crits.Amount" },
		}
		local function helper11(src3)
			return src3:match("^[%d,%.]+$") or src3:match("^%d+:%d+:?%d*$") or src3:match("^[%d,%.]+[KkMmBb]$")
		end
		local tbl9 = {
			amount = true,
			quantity = true,
			count = true,
			title = true,
			label = true,
			frame = true,
			textlabel = true,
			text = true,
			value = true,
			stack = true,
			main = true,
			content = true,
			holder = true,
			item = true,
		}
		local out3 = { ["MISSION COMPLETED"] = true, ["RAID COMPLETED"] = true }
		local prev12, out2 = nil, 0
		local function isWalkDescendants2()
			if FarmModule.CompleteScreenShown and FarmModule.CompleteScreenShown() then
				return true
			end
			if prev12 and prev12.Parent then
				return findGuiAncestor(prev12) and true or false
			end
			prev12 = nil
			if os.clock() - out2 < 1 then
				return false
			end
			out2 = os.clock()
			local val = 0
			for i, v in ipairs(PlayerGui:GetDescendants()) do
				val += 1
				if val % 800 == 0 then
					task.wait()
				end
				if (v:IsA("TextLabel") or v:IsA("TextButton")) and out3[helper12(v):upper()] then
					prev12 = v
					return findGuiAncestor(v) and true or false
				end
			end
			return false
		end
		local card = {
			icon = true,
			image = true,
			img = true,
			slot = true,
			template = true,
			reward = true,
			rewards = true,
			obtained = true,
			itemframe = true,
			bg = true,
			background = true,
			border = true,
			glow = true,
			shadow = true,
			scrolling = true,
			scroll = true,
			list = true,
			grid = true,
			container = true,
			layout = true,
			rarity = true,
			star = true,
			stars = true,
			inner = true,
			outer = true,
			panel = true,
			box = true,
			row = true,
			column = true,
			side = true,
			layer = true,
			overlay = true,
			root = true,
			window = true,
			section = true,
			body = true,
			header = true,
			footer = true,
			cursor = true,
		}
		local function helper10(target6)
			target6 = tostring(target6):gsub("_", " "):gsub("(%l)(%u)", "%1 %2"):gsub("%s+", " ")
			return (target6:gsub("^%s+", ""):gsub("%s+$", ""))
		end
		local function helper9(src2)
			local text = tostring(src2):lower():gsub("%d+$", "")
			if text == "" or tbl9[text] or card[text] then
				return false
			end
			if
				text:find("^ui")
				or text:find("layout")
				or text:find("padding")
				or text:find("corner")
				or text:find("stroke")
				or text:find("gradient")
			then
				return false
			end
			return true
		end
		local function isReadAttr2(arg11, arg12)
			local tmp = arg11
			for i = 1, 4 do
				if not tmp or tmp == arg12 then
					break
				end
				for i, item in ipairs({ "ItemName", "DisplayName", "Name", "Title", "Item", "ItemId", "Id" }) do
					local val
					pcall(function()
						val = tmp:GetAttribute(item)
					end)
					if type(val) == "string" and val ~= "" then
						return helper10(val)
					end
				end
				for i, k in ipairs(tmp:GetChildren()) do
					if k:IsA("StringValue") and k.Value ~= "" then
						local key = k.Name:lower()
						if key:find("name") or key:find("item") or key:find("title") then
							return helper10(k.Value)
						end
					end
					if k:IsA("TextLabel") and k ~= arg11 then
						local res = helper12(k)
						if res ~= "" and #res <= 40 and not helper11(res) and not res:match("^[IVX]+$") then
							return res
						end
					end
				end
				if tmp ~= arg11 and helper9(tmp.Name) then
					return helper10(tmp.Name)
				end
				if tmp ~= arg11 then
					for i, v in ipairs(tmp:GetChildren()) do
						if (v:IsA("ImageLabel") or v:IsA("ImageButton")) and helper9(v.Name) then
							return helper10(v.Name)
						end
					end
				end
				tmp = tmp.Parent
			end
			return nil
		end
		local prev11 = { "ItemName", "DisplayName", "Title", "Item", "ItemId", "Id" }
		local prev10 = { "Perks", "Drops", "Artifacts", "Frames", "Titles", "Families", "Modifiers", "Skill", "Pass" }
		local prev9 = { "Icon", "Image", "Asset", "AssetId", "Texture", "Thumbnail", "ItemIcon", "Sprite" }
		local prev8 = { "Name", "Title", "DisplayName", "Label", "ItemName" }
		local prev3, prev4, prev5, prev6, prev7 = {}, {}, 0, false, false
		local function helper8(arg10)
			if type(arg10) == "table" then
				return nil
			end
			local text = tostring(arg10 or "")
			return text:match("rbxassetid://(%d+)") or text:match("^%s*(%d+)%s*$")
		end
		local function helper7(arg8, arg9)
			for i, v in ipairs(prev8) do
				local val = arg8[v]
				if type(val) == "string" and val ~= "" and val:len() <= 46 and not val:find("^%d+$") then
					return val
				end
			end
			if type(arg9) == "string" and arg9:find("^%a") and #arg9 <= 46 then
				return arg9
			end
			return nil
		end
		local function readAttr3(arg6, arg7)
			local val
			pcall(function()
				val = arg6:GetAttribute(arg7)
			end)
			if type(val) == "number" then
				return tostring(math.floor(val))
			end
			if type(val) == "string" and val:match("^%d+$") then
				return val
			end
			return nil
		end
		local function findChild4()
			prev6 = true
			local modules = ReplicatedStorage2:FindFirstChild("Modules")
			modules = modules and modules:FindFirstChild("Storage")
			local cur, prev = 0, 0
			local tmp
			tmp = function(obj, input)
				for k, item in pairs(obj) do
					if type(item) == "table" then
						local val = helper7(item, k)
						if val then
							for i, v in ipairs(prev9) do
								local res = helper8(item[v])
								if res and prev4[res] == nil then
									prev4[res] = val
									prev = prev + 1
								end
							end
							local chPId = item.Id or item.ID or item.Index or item.ItemId
							if type(chPId) == "number" or (type(chPId) == "string" and chPId:match("^%d+$")) then
								prev3[tostring(chPId)] = val
								cur = cur + 1
							elseif type(k) == "number" then
								prev3[tostring(k)] = val
								cur = cur + 1
							elseif type(k) == "string" and k:match("^%d+$") then
								prev3[k] = val
								cur = cur + 1
							end
						end
						if input < 4 then
							pcall(tmp, item, input + 1)
						end
					end
				end
			end
			local function cb(key)
				if type(key) == "table" then
					pcall(tmp, key, 1)
				end
			end
			for i, k in ipairs(prev10) do
				local child = modules and modules:FindFirstChild(k)
				if child and child:IsA("ModuleScript") then
					local ok, err = pcall(require, child)
					if ok then
						cb(err)
					end
				end
			end
			if prev == 0 and modules then
				for i, v in ipairs(modules:GetChildren()) do
					if v:IsA("ModuleScript") then
						local ok, err = pcall(require, v)
						if ok then
							cb(err)
						end
					end
				end
			end
			Hub.out(("[AZ AOTR v2][Webhook] game modules read: %d id->name, %d icon->name"):format(cur, prev))
		end
		local function walkDescendants3()
			local tmp, cur = 0, 0
			for i, item in ipairs(PlayerGui:GetDescendants()) do
				tmp = tmp + 1
				if tmp % 900 == 0 then
					task.wait()
				end
				if tmp > 9000 then
					break
				end
				local val
				for i, k in ipairs(prev11) do
					val = readAttr3(item, k)
					if val then
						break
					end
				end
				if val and not prev3[val] then
					for i, v in ipairs(item:GetChildren()) do
						if v:IsA("TextLabel") or v:IsA("TextButton") then
							local res = helper12(v)
							if res ~= "" and #res <= 40 and not helper11(res) then
								prev3[val] = res
								cur += 1
								break
							end
						end
					end
				end
			end
			return cur
		end
		local function helper6(arg5)
			if prev3[arg5] then
				return prev3[arg5]
			end
			if not prev6 then
				pcall(findChild4)
			end
			if prev3[arg5] then
				return prev3[arg5]
			end
			if os.clock() - prev5 > 20 then
				prev5 = os.clock()
				pcall(walkDescendants3)
			end
			return prev3[arg5]
		end
		local tbl8 = {
			MAIN = 1,
			INNER = 1,
			ICON = 1,
			RARITY = 1,
			QUANTITY = 1,
			ITEMS = 1,
			GRID = 1,
			TILES = 1,
			FRAME = 1,
			PANEL = 1,
			BUTTONS = 1,
			INFO = 1,
			REWARDS = 1,
			STAT = 1,
			AMOUNT = 1,
		}
		local function findChild3(arg3, arg4)
			local tmp, cur = arg3, 0
			while tmp and tmp ~= arg4 and cur < 5 do
				local icon = tmp:FindFirstChild("Icon", true)
				if icon and (icon:IsA("ImageLabel") or icon:IsA("ImageButton") or icon:IsA("Decal")) then
					local res = helper8(icon.Image)
					if res then
						local val = prev4[res]
						if val then
							return val, res
						end
					end
				end
				tmp = tmp.Parent
				cur = cur + 1
			end
			return nil, nil
		end
		local function isWalkChildren3(input11, input12, arg2)
			if not input11 then
				return input11
			end
			local text = tostring(input11)
			local found = text:match("^%d+$") or text:match("^%d+_%d+$") or text:match("^%d+ %d+$")
			if not found and tbl8[text:upper()] == nil then
				return text
			end
			if not prev6 then
				pcall(findChild4)
			end
			local inst = input12 and findChild3(input12, arg2)
			if inst then
				return helper10(inst)
			end
			if not found then
				return text
			end
			local data = found:gsub("%D+", "_")
			local res = helper6(data) or helper6(found)
			if res then
				return res
			end
			if not prev7 and input12 then
				prev7 = true
				local out = {}
				local cur, prev = input12, 0
				local tmp
				while cur and cur ~= arg2 and prev < 5 do
					local val = {}
					for i, v in ipairs(cur:GetChildren()) do
						if #val < 8 then
							val[#val + 1] = v.Name .. ":" .. v.ClassName
						end
					end
					local icon = cur:FindFirstChild("Icon", true)
					if icon and not tmp then
						tmp = helper8(icon.Image)
					end
					out[#out + 1] = ("%s[%s]"):format(cur.Name, table.concat(val, " "))
					cur = cur.Parent
					prev = prev + 1
				end
				Hub.out(
					("[AZ AOTR v2][Webhook] reward id %s unresolved (icon %s) :: %s")
						:format(found, tostring(tmp), table.concat(out, " < "))
						:sub(1, 900)
				)
			end
			return ("Item " .. data)
		end
		local prev2 = { "EXCLUSIVE", "SECRET", "DIVINE", "MYTHIC", "LEGENDARY", "EPIC", "RARE", "UNCOMMON", "COMMON" }
		local tbl7 = {
			EXCLUSIVE = "💎 Exclusive",
			SECRET = "🖤 Secret",
			DIVINE = "✨ Divine",
			MYTHIC = "🟣 Mythic",
			LEGENDARY = "🔵 Legendary",
		}
		local function helper5(target5)
			target5 = tostring(target5 or ""):upper()
			for i, v in ipairs(prev2) do
				if target5:find(v, 1, true) then
					return v
				end
			end
			return nil
		end
		local function readAttr2(input9, input10)
			local prev = helper5((helper12(input9):match("%((%a+)%)%s*$")))
			if prev then
				return prev
			end
			local cur = input9
			for i = 1, 5 do
				if not cur or cur == input10 then
					break
				end
				for i, k in ipairs({ "Rarity", "Quality", "Tier", "Rank" }) do
					local val
					pcall(function()
						val = cur:GetAttribute(k)
					end)
					local res = helper5(val)
					if res then
						return res
					end
				end
				local tmp = helper5(cur.Name)
				if tmp then
					return tmp
				end
				for i, v in ipairs(cur:GetChildren()) do
					if v:IsA("TextLabel") then
						local val = helper5(helper12(v))
						if val then
							return val
						end
					elseif v:IsA("ImageLabel") or v:IsA("ImageButton") then
						local res = helper5(v.Name)
						if res then
							return res
						end
					end
				end
				cur = cur.Parent
			end
			return nil
		end
		local function helper4(size)
			local cjpAbsolutePosition, cjpAbsoluteSize = size.AbsolutePosition, size.AbsoluteSize
			return {
				x0 = cjpAbsolutePosition.X,
				y0 = cjpAbsolutePosition.Y,
				x1 = cjpAbsolutePosition.X + cjpAbsoluteSize.X,
				y1 = cjpAbsolutePosition.Y + cjpAbsoluteSize.Y,
				cx = cjpAbsolutePosition.X + cjpAbsoluteSize.X * 0.5,
				cy = cjpAbsolutePosition.Y + cjpAbsoluteSize.Y * 0.5,
				h = math.max(cjpAbsoluteSize.Y, 8),
			}
		end
		local function helper3(input7, input8)
			return math.abs(input7.cy - input8.cy) <= math.max(12, (input7.h + input8.h) * 0.45)
		end
		local function helper2(input5, input6, target4)
			target4 = target4 or 8
			return input5.cx >= input6.x0 - target4
				and input5.cx <= input6.x1 + target4
				and input5.cy >= input6.y0 - target4
				and input5.cy <= input6.y1 + target4
		end
		local function cb12(input3, input4)
			local text = tostring(input3 or ""):lower()
			for i, v in ipairs(input4) do
				if text:find(v, 1, true) then
					return true
				end
			end
			return false
		end
		local cur10, cur11, cur12 =
			{ "gold", "coin", "money", "cash" }, { "gem", "diamond", "crystal" }, { "exp", "experience", " xp" }
		local cur8, cur9 = { "pumpkin" }, { "battlepass" }
		local tbl6 = {
			bg = true,
			background = true,
			border = true,
			glow = true,
			shadow = true,
			outline = true,
			frame = true,
			slot = true,
			template = true,
			container = true,
			holder = true,
			content = true,
			main = true,
			inner = true,
			outer = true,
			panel = true,
			box = true,
			row = true,
			column = true,
			layer = true,
			overlay = true,
			root = true,
			window = true,
			section = true,
			body = true,
			header = true,
			footer = true,
			cursor = true,
		}
		local cur7 = {
			"Interface.Topbar.Main.Currencies",
			"Interface.HUD.Main.Top.2",
			"Interface.HUD.Main.Top",
			"Interface.Gear_Up",
		}
		local tbl5 = {
			gold = { "gold", "coin", "cash", "money" },
			gems = { "gem", "diamond", "crystal" },
			exp = { "exp", "xp" },
			pumpkins = { "pumpkin" },
			bp = { "battlepass" },
		}
		local cur6 = {}
		local cur5 = {}
		local function findChild2(input2)
			local val = PlayerGui
			for i in tostring(input2):gmatch("[^%.]+") do
				if typeof(val) ~= "Instance" then
					return nil
				end
				val = val:FindFirstChild(i)
				if not val then
					return nil
				end
			end
			return val
		end
		local function isA(inst6)
			if not inst6 then
				return nil
			end
			if (inst6:IsA("ImageLabel") or inst6:IsA("ImageButton")) and inst6.Image ~= "" then
				return inst6.Image
			end
			for i, v in ipairs(inst6:GetDescendants()) do
				if (v:IsA("ImageLabel") or v:IsA("ImageButton")) and v.Image ~= "" then
					return v.Image
				end
			end
			return nil
		end
		local function walkDescendants2(obj12)
			local cur, prev = {}, 0
			for k, item in ipairs(PlayerGui:GetDescendants()) do
				prev = prev + 1
				if prev > 5000 then
					break
				end
				if
					(item:IsA("ImageLabel") or item:IsA("ImageButton"))
					and item.Image ~= ""
					and item.Image ~= "rbxasset://textures/blank.png"
				then
					local text = tostring(item.Name):lower()
					for i, v in ipairs(tbl5[obj12] or {}) do
						if text:find(("%f[%a]" .. v .. "%f[%A]")) then
							cur[item.Image] = (cur[item.Image] or 0) + 1
							break
						end
					end
				end
			end
			local val, tmp = nil, 1
			for i, v in pairs(cur) do
				if v > tmp then
					val, tmp = i, v
				end
			end
			return val
		end
		local function isWalkChildren2(obj11)
			if cur6[obj11] then
				return cur6[obj11]
			end
			if cur5[obj11] and os.clock() - cur5[obj11] < 30 then
				return nil
			end
			local val = false
			for i, item in ipairs(cur7) do
				local res = findChild2(item)
				for i, k in ipairs(res and res:GetChildren() or {}) do
					local text = tostring(k.Name):lower()
					for i, v in ipairs(tbl5[obj11] or {}) do
						if text:find(v, 1, true) then
							val = isA(k) or val
							break
						end
					end
					if val then
						break
					end
				end
				if val then
					break
				end
			end
			if not val then
				val = walkDescendants2(obj11) or false
			end
			if val then
				cur6[obj11] = val
			else
				cur5[obj11] = os.clock()
			end
			return val or nil
		end
		local function cb11(obj10)
			if not obj10 or obj10.Image == "" then
				return nil
			end
			if obj10.Image == isWalkChildren2("gold") then
				return "gold"
			end
			if obj10.Image == isWalkChildren2("gems") then
				return "gems"
			end
			if obj10.Image == isWalkChildren2("exp") then
				return "exp"
			end
			return nil
		end
		local function cb10(obj9)
			if not obj9 then
				return nil
			end
			if obj9.R > 0.97 and obj9.G > 0.97 and obj9.B > 0.97 then
				return nil
			end
			if obj9.R < 0.06 and obj9.G < 0.06 and obj9.B < 0.06 then
				return nil
			end
			return obj9
		end
		local function cb9(target3)
			target3 = cb10(target3)
			if not target3 then
				return nil
			end
			local tmp, cur, prev
			pcall(function()
				tmp, cur, prev = target3:ToHSV()
			end)
			if not tmp or not cur or not prev then
				return nil
			end
			if cur < 0.25 then
				return prev > 0.6 and "COMMON" or nil
			end
			local val = tmp * 360
			if val < 25 or val >= 340 then
				return "MYTHIC"
			end
			if val < 78 then
				return "LEGENDARY"
			end
			if val < 170 then
				return "UNCOMMON"
			end
			if val < 250 then
				return "RARE"
			end
			if val < 300 then
				return "EPIC"
			end
			return "EXCLUSIVE"
		end
		local function cb8(obj8)
			if not obj8 then
				return nil
			end
			local val
			pcall(function()
				val = cb10(obj8.ImageColor3)
			end)
			return cb9(val)
		end
		local function cb7(obj7)
			for i, k in ipairs(obj7) do
				local text = tostring(k or ""):lower()
				for i, v in ipairs(prev2) do
					if text:find(("%f[%a]" .. v:lower() .. "%f[%A]")) then
						return v
					end
				end
			end
			return nil
		end
		local cur4 = {
			{ "battlepass", "bp" },
			{ "pumpkin", "pumpkins" },
			{ "pumpkins", "pumpkins" },
			{ "gold", "gold" },
			{ "coin", "gold" },
			{ "coins", "gold" },
			{ "gem", "gems" },
			{ "gems", "gems" },
			{ "exp", "exp" },
			{ "xp", "exp" },
		}
		local tbl4 = { gold = true, gems = true, exp = true, pumpkins = true, bp = true }
		local function cb6(obj6)
			local text = tostring(obj6 or ""):lower()
			if #text > 16 then
				return nil
			end
			for i, v in ipairs(cur4) do
				if text:find(("%f[%a]" .. v[1] .. "%f[%A]")) then
					return v[2]
				end
			end
			return nil
		end
		local function cb5(obj5)
			local text = tostring(obj5 or ""):gsub(",", ""):match("(%d[%.%d]*%s?[KkMmBb]?)")
			return text and handler6(text) or nil
		end
		local function cb4(obj4)
			if not obj4 then
				return 0
			end
			local val, tmp, cur
			pcall(function()
				val, tmp, cur = obj4:ToHSV()
			end)
			if not tmp or not cur or cur < 0.35 then
				return 0
			end
			return tmp * math.min(1, cur + 0.2)
		end
		local function cb3(item12, obj3)
			local val
			if not item12 then
				return nil
			end
			pcall(function()
				val = cb10(item12[obj3])
			end)
			return val
		end
		local tbl3 = {
			frame = true,
			border = true,
			outline = true,
			rarity = true,
			glow = true,
			bg = true,
			background = true,
			slot = true,
			highlight = true,
		}
		local function walkChildren2(item10, item11)
			local tmp, cur, prev, out = nil, 0, item10, 0
			while prev and prev ~= item11 and out < 4 do
				local val = cb3(prev, "BorderColor3")
				if cb4(val) > cur then
					cur, tmp = cb4(val), val
				end
				for i, v in ipairs(prev:GetChildren()) do
					local text = tostring(v.Name):lower():gsub("%d+$", "")
					if tbl3[text] then
						local res = cb3(v, "ImageColor3") or cb3(v, "BackgroundColor3")
						if cb4(res) > cur then
							cur, tmp = cb4(res), res
						end
					end
				end
				prev = prev.Parent
				out = out + 1
			end
			return tmp
		end
		local function cb2(item9)
			if not item9 then
				return "-"
			end
			local val, tmp, cur
			pcall(function()
				val, tmp, cur = item9:ToHSV()
			end)
			if not val then
				return "-"
			end
			return ("%.0f/%.2f/%.2f"):format(val * 360, tmp, cur)
		end
		local function score(name2, item8)
			local cur = {}
			local val, tmp = name2, 0
			while val and val ~= item8 and tmp < 4 do
				cur[#cur + 1] = ("%s{brd=%s bg=%s img=%s}"):format(
					val.Name,
					cb2(cb3(val, "BorderColor3")),
					cb2(cb3(val, "BackgroundColor3")),
					cb2(cb3(val, "ImageColor3"))
				)
				for i, v in ipairs(val:GetChildren()) do
					if v ~= name2 and #cur < 14 then
						local label = (v:IsA("TextLabel") or v:IsA("TextButton"))
								and helper12(v):gsub("%s", "_"):sub(1, 14)
							or "img"
						cur[#cur + 1] = ("%s=%s[%s]"):format(
							v.Name,
							label,
							cb2(cb3(v, "ImageColor3") or cb3(v, "BackgroundColor3"))
						)
					end
				end
				val = val.Parent
				tmp = tmp + 1
			end
			Hub.out(
				("[AZ AOTR v2][Webhook] tile %s id=%s %.0fx%.0f :: %s"):format(
					tostring(name2.Name),
					tostring(name2.Image):match("%d+$") or "-",
					name2.AbsoluteSize.X,
					name2.AbsoluteSize.Y,
					table.concat(cur, " "):sub(1, 700)
				)
			)
		end
		local function pick(item6, item7)
			local prev = walkChildren2(item6, item7)
			local res = cb9(prev)
			if res then
				local val, tmp, cur
				pcall(function()
					val, tmp, cur = prev:ToHSV()
				end)
				return res, val, tmp, cur
			end
			return nil
		end
		local function probe(item5)
			for i, v in ipairs(item5) do
				if cb12(v, cur10) then
					return "gold"
				end
				if cb12(v, cur11) then
					return "gems"
				end
				if cb12(v, cur8) then
					return "pumpkins"
				end
				if cb12(v, cur9) then
					return "bp"
				end
				if cb12(v, cur12) then
					return "exp"
				end
			end
			return "other"
		end
		local function schedule(inst5)
			local parent, val = inst5.Parent, 0
			while parent and parent ~= PlayerGui and val < 7 do
				for i, v in ipairs(parent:GetDescendants()) do
					if v:IsA("TextLabel") and findGuiAncestor(v) then
						local res = helper12(v):upper()
						if res == "OBTAINED" or res == "STATS" then
							return parent
						end
					end
				end
				parent = parent.Parent
				val = val + 1
			end
			return inst5.Parent or inst5
		end
		local function flush(inst4, item4)
			local parent, val, tmp = inst4.Parent, 0, nil
			while parent and parent ~= item4 and val < 4 do
				for i, v in ipairs(parent:GetChildren()) do
					if
						(v:IsA("ImageLabel") or v:IsA("ImageButton"))
						and v.AbsoluteSize.X > 4
						and v.AbsoluteSize.Y > 4
					then
						local key = v.Name:lower():gsub("%d+$", "")
						if key ~= "" and not tbl6[key] then
							return v, parent
						end
						if not tmp then
							tmp = v
						end
					end
				end
				parent = parent.Parent
				val = val + 1
			end
			if tmp then
				return tmp, tmp.Parent
			end
			return nil, nil
		end
		local cur3 = "AZ_AOTR_v2_RewardProbe.txt"
		local tmp10, tmp11, tmp12, cur2 = false, nil, nil, nil
		local tmp8, tmp9 = false, 0
		local function queue(...)
			for i = 1, select("#", ...) do
				local picked = select(i, ...)
				if type(picked) == "function" then
					return picked
				end
			end
			return nil
		end
		local tmp7 = (type(getgenv) == "function" and getgenv()) or _G
		local res2 = queue(
			type(writefile) == "function" and writefile,
			type(tmp7) == "table" and type(tmp7.writefile) == "function" and tmp7.writefile,
			type(_G.syn) == "table" and _G.syn.writefile,
			type(_G.fluxus) == "table" and _G.fluxus.writefile,
			type(_G.KRBLX) == "table" and _G.KRBLX.writefile
		)
		local function stop(item2, item3)
			local val, tmp = {}, false
			tmp = pcall(function()
				for i, v in pairs(item2) do
					if #val < item3 then
						val[#val + 1] = ("%s(%s)"):format(tostring(i):sub(1, 18), type(v))
					end
				end
			end)
			table.sort(val)
			return tmp and table.concat(val, " ") or "?"
		end
		local function start()
			local node = { "", "=== game data modules ===" }
			local ReplicatedStorage = game:GetService("ReplicatedStorage")
			node[#node + 1] = "ReplicatedStorage: " .. stop(ReplicatedStorage, 12)
			local inst = ReplicatedStorage:FindFirstChild("Perks")
			if inst then
				local val = {}
				for i, v in ipairs(inst:GetChildren()) do
					if #val < 25 then
						val[#val + 1] = ("%s:%s%s"):format(
							v.Name,
							v.ClassName,
							next(v:GetAttributes()) and "{" .. stop(v:GetAttributes(), 8) .. "}" or ""
						)
					end
				end
				node[#node + 1] = ("ReplicatedStorage.Perks children=%d: %s"):format(
					#inst:GetChildren(),
					table.concat(val, " "):sub(1, 900)
				)
			end
			local data = ReplicatedStorage:FindFirstChild("Modules")
			data = data and data:FindFirstChild("Storage")
			node[#node + 1] = "Modules.Storage: " .. (data and stop(data:GetChildren(), 20) or "not found")
			local out = 0
			for row, entry in ipairs(data and data:GetChildren() or {}) do
				if entry:IsA("ModuleScript") then
					out += 1
					if out % 4 == 0 then
						task.wait()
					end
					local ok, err = pcall(require, entry)
					if ok and type(err) == "table" then
						node[#node + 1] = ("require %s -> table %s"):format(entry.Name, stop(err, 18):sub(1, 500))
						local val
						pcall(function()
							for i, v in pairs(err) do
								if type(v) == "table" then
									val = v
									break
								end
							end
						end)
						if val then
							node[#node + 1] = ("   sample %s"):format(stop(val, 14):sub(1, 400))
						end
					else
						node[#node + 1] = ("require %s -> %s"):format(
							entry.Name,
							ok and type(err) or ("error " .. tostring(err):sub(1, 90))
						)
					end
				end
			end
			local modules = ReplicatedStorage:FindFirstChild("Modules")
			modules = modules and modules:FindFirstChild("Core")
			local perks = data and data:FindFirstChild("Perks")
			local cur, prev = false, nil
			if perks then
				cur, prev = pcall(require, perks)
			end
			if cur and type(prev) == "table" then
				for k, item in pairs(prev) do
					if type(item) == "table" then
						local val, tmp
						for i, v in pairs(item) do
							val, tmp = i, v
							break
						end
						if type(tmp) == "table" then
							node[#node + 1] = ("Perks.%s[%s] = %s"):format(
								tostring(k),
								tostring(val),
								stop(tmp, 12)
							)
						end
					end
				end
			end
			for i, k in ipairs(modules and modules:GetChildren() or {}) do
				if k:IsA("ModuleScript") then
					out += 1
					if out % 4 == 0 then
						task.wait()
					end
					local ok, err = pcall(require, k)
					if ok and type(err) == "table" then
						node[#node + 1] = ("CORE %s -> table %s"):format(k.Name, stop(err, 18):sub(1, 500))
						local val
						pcall(function()
							for i, v in pairs(err) do
								if type(v) == "table" then
									val = v
									break
								end
							end
						end)
						if val then
							node[#node + 1] = ("   sample %s"):format(stop(val, 14):sub(1, 400))
						end
					else
						node[#node + 1] = ("CORE %s -> %s"):format(
							k.Name,
							ok and type(err) or ("error " .. tostring(err):sub(1, 90))
						)
					end
				end
			end
			return node
		end
		local function refresh()
			local cur = { "", "=== remote handlers ===" }
			local res = type(getconnections) == "function" and type(getsource) == "function"
			if not res then
				cur[#cur + 1] = "getconnections/getsource unavailable"
			end
			local assets = ReplicatedStorage2:FindFirstChild("Assets")
			local remotes = assets and assets:FindFirstChild("Remotes")
			local tmp = {}
			for k, row in ipairs(remotes and remotes:GetChildren() or {}) do
				tmp[#tmp + 1] = row.Name .. ":" .. row.ClassName
			end
			cur[#cur + 1] = "ReplicatedStorage.Assets.Remotes: " .. (remotes and table.concat(tmp, " ") or "not found")
			for k, item in ipairs(remotes and remotes:GetChildren() or {}) do
				cur[#cur + 1] = ("--- %s [%s]"):format(item.Name, item.ClassName)
				local event = item:IsA("RemoteEvent") and item.OnClientEvent or nil
				if event and res then
					local ok, err = pcall(getconnections, event)
					if ok and type(err) == "table" then
						cur[#cur + 1] = ("  OnClientEvent connections: %d"):format(#err)
						for i, v in ipairs(err) do
							if i > 3 then
								break
							end
							local cnzFunction = v.Function
							local val
							pcall(function()
								val = getsource(cnzFunction)
							end)
							if type(val) == "string" then
								cur[#cur + 1] = ("  [%d] source (%d chars): %s"):format(
									i,
									#val,
									val:gsub("%s+", " "):sub(1, 1500)
								)
							else
								cur[#cur + 1] = ("  [%d] no source (%s)"):format(i, type(cnzFunction))
							end
						end
					else
						cur[#cur + 1] = "  getconnections failed: " .. tostring(err):sub(1, 120)
					end
				end
			end
			local perks = ReplicatedStorage2:FindFirstChild("Perks")
			if perks then
				local val = {}
				for i, v in ipairs(perks:GetChildren()) do
					if #val < 30 then
						val[#val + 1] = v.Name .. ":" .. v.ClassName
					end
				end
				cur[#cur + 1] = ("ReplicatedStorage.Perks children=%d: %s"):format(
					#perks:GetChildren(),
					table.concat(val, " "):sub(1, 700)
				)
			end
			return cur
		end
		local tmp3, tmp4, tmp5, tmp6 = {}, {}, {}, {}
		local val10, val11, val12, tmp2 = {}, {}, nil, nil
		local tbl2 = { Effects = 1, Zones = 1, Buffs = 1, HUD = 1, Spears = 1 }
		local val9 = {
			"rarity",
			"perk",
			"reward",
			"drop",
			"amount",
			"artifact",
			"vessel",
			"pumpkin",
			"scroll",
			"shifter",
			"blessing",
			"memory",
			"obtained",
			"inventory",
		}
		local val6, val7, val8 = 0, false, 60
		local function draw(key11, key12)
			local res = type(key11)
			if res == "table" then
				if key12 <= 0 then
					return "{..}"
				end
				local val, tmp = {}, 0
				for i, v in pairs(key11) do
					if tmp >= 8 then
						val[#val + 1] = "..."
						break
					end
					tmp = tmp + 1
					val[#val + 1] = ("%s=%s"):format(tostring(i):sub(1, 16), draw(v, key12 - 1))
				end
				return "{" .. table.concat(val, " ") .. "}"
			elseif res == "string" then
				return '"' .. key11:gsub("[\n\r\t]", " "):sub(1, 44) .. '"'
			end
			return tostring(key11):sub(1, 24)
		end
		local function findChild()
			if val12 then
				return val12, tmp2
			end
			val12, tmp2 = {}, {}
			local modules = ReplicatedStorage2:FindFirstChild("Modules")
			modules = modules and modules:FindFirstChild("Storage")
			local perks = modules and modules:FindFirstChild("Perks")
			local val, tmp = false, nil
			if perks then
				val, tmp = pcall(require, perks)
			end
			if val and type(tmp) == "table" then
				for v, k in pairs(tmp) do
					if type(k) == "table" then
						for i in pairs(k) do
							if type(i) == "string" then
								tmp2[i:lower():gsub("%W", "")] = i
								local key = i:lower():match("^%a+")
								if key and #key >= 5 then
									val12[key] = i
								end
							end
						end
					end
				end
			end
			return val12, tmp2
		end
		local function parse(...)
			if val7 then
				return
			end
			val6 = val6 + 1
			if val6 > 20000 then
				val7 = true
				return
			end
			local picked = select("#", ...)
			local data = (picked > 0 and type(select(1, ...)) == "string") and select(1, ...) or "?"
			local out = val10[data]
			if not out then
				out = { n = 0, sample = nil }
				val10[data] = out
			end
			out.n = out.n + 1
			local prev = tbl2[data] ~= nil
			local cur = {}
			for j = 1, math.min(picked, 8) do
				cur[#cur + 1] = draw(select(j, ...), 3)
			end
			local tmp = ("%s %s (%d args): %s")
				:format(os.date("%H:%M:%S"), data, picked, table.concat(cur, " | "))
				:sub(1, 900)
			out.sample = tmp
			if data == "HUD" and picked >= 5 and select(2, ...) == "Update" and type(select(4, ...)) == "string" then
				val11[select(4, ...)] = { tostring(select(5, ...)), tostring(select(6, ...)) }
			end
			if prev then
				return
			end
			tmp3[#tmp3 + 1] = tmp
			if #tmp3 > val8 then
				table.remove(tmp3, 1)
			end
			if val6 % 400 == 0 then
				tmp6 = {}
			end
			local val = tmp:lower()
			for v, k in ipairs(val9) do
				if val:find(k, 1, true) then
					if not tmp6[tmp] then
						tmp6[tmp] = true
						tmp4[#tmp4 + 1] = tmp
						if #tmp4 > 30 then
							table.remove(tmp4, 1)
						end
						Hub.out("[AZ AOTR v2][Webhook] POST " .. data .. " packet looks like a reward")
					end
					break
				end
			end
			local res = findChild()
			for i in tmp:gmatch("%a[%a']+") do
				local key = res[i:lower()]
				if key then
					tmp5[#tmp5 + 1] = key .. "  <<  " .. tmp
					if #tmp5 > 30 then
						table.remove(tmp5, 1)
					end
					break
				end
			end
		end
		local function getPOST()
			local assets = ReplicatedStorage2:FindFirstChild("Assets")
			local remotes = assets and assets:FindFirstChild("Remotes")
			local pOST = remotes and remotes:FindFirstChild("POST")
			if not pOST or not pOST:IsA("RemoteEvent") then
				return
			end
			pOST.OnClientEvent:Connect(function(...)
				pcall(parse, ...)
			end)
			Hub.out("[AZ AOTR v2][Webhook] listening on ReplicatedStorage.Assets.Remotes.POST")
		end
		pcall(getPOST)
		local acc, val2, val3, val4, val5 = {}, 0, 0, {}, {}
		local function build()
			local val = {}
			for i, v in ipairs({
				"getrawmetatable",
				"setreadonly",
				"getnamecallmethod",
				"newcclosure",
				"hookfunction",
				"getscriptbytecode",
				"getconstants",
				"getproto",
			}) do
				val[#val + 1] = v .. "=" .. tostring(type(rawget(_G, v)))
			end
			return table.concat(val, " ")
		end
		local function send(key8, key9, key10)
			local prev = key9[1]
			local cur = key8
				.. "|"
				.. (
					type(prev) == "string" and prev:sub(1, 60)
					or type(prev) ~= "table" and tostring(prev):sub(1, 40)
					or draw(prev, 1):sub(1, 60)
				)
			if val4[cur] then
				return
			end
			local tmp = {}
			for j = 1, math.min(key9.n or 0, 6) do
				tmp[#tmp + 1] = draw(key9[j], 3)
			end
			local val = {}
			for i = 1, math.min(key10.n or 0, 3) do
				val[#val + 1] = draw(key10[i], 5)
			end
			val4[cur] = 1
			acc[#acc + 1] = ("%s INVOKE_CLIENT %s (%d args): %s -> %s")
				:format(os.date("%H:%M:%S"), key8, key9.n or 0, table.concat(tmp, " | "), table.concat(val, " | "))
				:sub(1, 2000)
			if #acc > 60 then
				table.remove(acc, 1)
			end
		end
		local function save(inst3)
			if true then
				return false
			end
			if not inst3 or not inst3.Parent or inst3.ClassName ~= "RemoteFunction" then
				return false
			end
			if val5[inst3] and inst3.OnClientInvoke == val5[inst3] then
				return true
			end
			local coWOnClientInvoke = inst3.OnClientInvoke
			if type(coWOnClientInvoke) ~= "function" then
				return false
			end
			local isFullName = function(...)
				val2 = val2 + 1
				local val = table.pack(...)
				local packed = table.pack(coWOnClientInvoke(...))
				if val2 <= 2000 then
					pcall(send, inst3.Name, val, packed)
				end
				return table.unpack(packed, 1, packed.n)
			end
			inst3.OnClientInvoke = isFullName
			val5[inst3] = isFullName
			val3 = val3 + 1
			Hub.out("[AZ AOTR v2][Webhook] wrapped OnClientInvoke of " .. inst3:GetFullName())
			return true
		end
		local function getRemotes()
			local assets = ReplicatedStorage2:FindFirstChild("Assets")
			local remotes = assets and assets:FindFirstChild("Remotes")
			if not remotes then
				return 0
			end
			local val = 0
			for i, v in ipairs(remotes:GetChildren()) do
				if v.ClassName == "RemoteFunction" then
					local ok, err = pcall(save, v)
					if ok and err then
						val = val + 1
					end
				end
			end
			return val
		end
		task.spawn(function()
			local val = 0
			while val < 0 do
				val = val + 1
				pcall(getRemotes)
				if val3 > 0 and val > 20 then
					break
				end
				task.wait(val < 20 and 0.5 or 2)
			end
		end)
		local function isReadAttr()
			local data = { "", "=== actor reward dump ===" }
			local prev, out = pcall(function()
				return FarmModule.ActorActive ~= nil and FarmModule.ActorActive() == true
			end)
			local cur = prev and out == true
			data[#data + 1] = "actor injected: " .. tostring(cur)
			local text = tostring(LocalPlayer:GetAttribute("SH_RewardDump"))
			if cur then
				LocalPlayer:SetAttribute("SH_DumpRequest", "webhook_" .. tostring(os.clock()))
				local now = os.clock() + 3
				local val = nil
				repeat
					task.wait(0.25)
					local sHRewardDump = LocalPlayer:GetAttribute("SH_RewardDump")
					if type(sHRewardDump) == "string" and sHRewardDump ~= text then
						val = sHRewardDump
						break
					end
				until os.clock() > now
				if val then
					data[#data + 1] = "SH_RewardDump attribute (" .. #val .. " chars):"
					for i in val:gmatch("[^\n]+") do
						data[#data + 1] = i:sub(1, 900)
					end
				end
			end
			local ok2, res = pcall(function()
				if type(isfile) ~= "function" or type(readfile) ~= "function" then
					return nil
				end
				if not isfile("AZ_AOTR_v2_RewardDump.txt") then
					return nil
				end
				return readfile("AZ_AOTR_v2_RewardDump.txt")
			end)
			if ok2 and type(res) == "string" then
				data[#data + 1] = "AZ_AOTR_v2_RewardDump.txt ("
					.. #res
					.. " chars), first 120 lines; full file has everything:"
				local tmp = 0
				for v in res:gmatch("[^\n]+") do
					tmp = tmp + 1
					if tmp > 120 then
						break
					end
					data[#data + 1] = v:sub(1, 1200)
				end
				data[#data + 1] = "--- picked lines from AZ_AOTR_v2_RewardDump.txt ---"
				local val = 0
				for i in res:gmatch("[^\n]+") do
					if val >= 140 then
						break
					end
					if
						i:find("^  gc{")
						or i:find("^=== gc ")
						or i:find("^PerkList:")
						or i:find("^hunt ")
						or i:find("^Loadout.Perks")
						or i:find("^Cache.Data.Slots")
					then
						val = val + 1
						data[#data + 1] = i:sub(1, 1200)
					end
				end
				data[#data + 1] = "--- picked lines end (" .. val .. ") ---"
			else
				data[#data + 1] = "AZ_AOTR_v2_RewardDump.txt: missing (isfile="
					.. tostring(type(isfile) == "function")
					.. " err="
					.. tostring(ok2 and "nil" or res)
					.. ")"
			end
			local modules = ReplicatedStorage2:FindFirstChild("Modules")
			modules = modules and modules:FindFirstChild("User Interface")
			local rewards = modules and modules:FindFirstChild("Rewards")
			if rewards then
				local ok, err = pcall(require, rewards)
				data[#data + 1] = "UI Rewards module -> "
					.. (ok and draw(err, 3):sub(1, 1500) or ("error " .. tostring(err):sub(1, 140)))
			end
			return data
		end
		local function isWalkDescendants()
			local now, t0 = nil, 0
			for i8, v10 in ipairs(PlayerGui:GetDescendants()) do
				t0 = t0 + 1
				if t0 % 800 == 0 then
					task.wait()
				end
				if (v10:IsA("TextLabel") or v10:IsA("TextButton")) and out3[helper12(v10):upper()] and findGuiAncestor(v10) then
					now = v10
					break
				end
			end
			if not now then
				return nil
			end
			local sorted = schedule(now)
			local obj2 = helper4(sorted)
			local panel, dst = {}, {}
			t0 = 0
			for i8, v9 in ipairs(sorted:GetDescendants()) do
				t0 = t0 + 1
				if t0 % 800 == 0 then
					task.wait()
				end
				if v9:IsA("TextLabel") and findGuiAncestor(v9) then
					local val = helper12(v9)
					local res = helper4(v9)
					if val ~= "" and helper2(res, obj2) then
						panel[#panel + 1] = { obj = v9, text = val, up = val:upper(), box = res, val = helper11(val) }
					end
				end
			end
			local set, part = {}, {}
			for i8, v8 in ipairs(out4) do
				local tmp
				pcall(function()
					tmp = findByPath(v8[3])
				end)
				if tmp and findGuiAncestor(tmp) then
					local val
					pcall(function()
						val = clickByPath(v8[3])
					end)
					if val and val ~= "N/A" then
						part[v8[2]] = true
						dst[tmp] = true
						set[#set + 1] = { name = v8[2], text = val }
					end
				end
			end
			for i8, v7 in ipairs(out4) do
				if not part[v7[2]] then
					local cur
					for i, k in ipairs(panel) do
						if k.up == v7[1] then
							cur = k
							break
						end
					end
					if cur then
						local val, tmp = nil, nil
						for i, v in ipairs(panel) do
							if
								v ~= cur
								and v.val
								and not dst[v.obj]
								and helper3(v.box, cur.box)
								and v.box.cx > cur.box.cx
							then
								local cqfBox = v.box.cx - cur.box.cx
								if not tmp or cqfBox < tmp then
									val, tmp = v, cqfBox
								end
							end
						end
						if val then
							dst[val.obj] = true
							set[#set + 1] = { name = v7[2], text = val.text }
						end
					end
				end
			end
			local cpKY0, cpKY1 = obj2.y0, obj2.y1
			for i8, v6 in ipairs(panel) do
				if v6.up == "OBTAINED" then
					cpKY0 = v6.box.y0 - 4
					cpKY1 = v6.box.y1 + math.max(140, (obj2.y1 - v6.box.y1) * 0.85)
					break
				end
			end
			local map = { x0 = obj2.x0, y0 = cpKY0, x1 = obj2.x1, y1 = cpKY1 }
			local function apply(key6)
				return key6.cx >= map.x0 and key6.cx <= map.x1 and key6.cy >= map.y0 and key6.cy <= map.y1
			end
			local tbl = {
				OBTAINED = true,
				STATS = true,
				REWARDS = true,
				LEAVE = true,
				MODIFIERS = true,
				["MISSION COMPLETED"] = true,
				["RAID COMPLETED"] = true,
			}
			local function callback(key3, key4, key5, target)
				target = target or 2
				return key4 >= key3.x0 - target
					and key4 <= key3.x1 + target
					and key5 >= key3.y0 - target
					and key5 <= key3.y1 + target
			end
			local function run(inst2)
				local cur = helper4(inst2)
				local val, parent, tmp = cur, inst2.Parent, 0
				local n = math.max(1, (cur.x1 - cur.x0) * (cur.y1 - cur.y0))
				while parent and parent ~= sorted and tmp < 3 do
					local res = helper4(parent)
					local cqBX1, cqBY1 = res.x1 - res.x0, res.y1 - res.y0
					if cqBX1 * cqBY1 > n * 4 or cqBX1 / math.max(1, cqBY1) < 0.5 or cqBX1 / math.max(1, cqBY1) > 2 then
						break
					end
					val = res
					parent = parent.Parent
					tmp = tmp + 1
				end
				return val
			end
			local count = {}
			local function update(e, key2)
				local tmp, cur = nil, nil
				for i, v in ipairs(count) do
					if callback(v.rect, e, key2) then
						local val = (v.rect.x1 - v.rect.x0) * (v.rect.y1 - v.rect.y0)
						if not cur or val < cur then
							tmp, cur = v, val
						end
					end
				end
				return tmp
			end
			local function step(d)
				local val = {}
				for i, v in ipairs(panel) do
					if callback(d, v.box.cx, v.box.cy) then
						val[#val + 1] = v
					end
				end
				return val
			end
			local state = {}
			local function handler(a, b, c)
				for i, v in ipairs(state) do
					if math.max(math.abs(v.x - a), math.abs(v.y - b)) <= c then
						return v
					end
				end
				return nil
			end
			t0 = 0
			for i8, v5 in ipairs(sorted:GetDescendants()) do
				t0 = t0 + 1
				if t0 % 800 == 0 then
					task.wait()
				end
				if (v5:IsA("ImageLabel") or v5:IsA("ImageButton")) and findGuiAncestor(v5) then
					local craAbsoluteSize = v5.AbsoluteSize
					local n = craAbsoluteSize.X / math.max(1, craAbsoluteSize.Y)
					if
						craAbsoluteSize.X >= 28
						and craAbsoluteSize.X <= 220
						and craAbsoluteSize.Y >= 28
						and craAbsoluteSize.Y <= 220
						and n >= 0.5
						and n <= 2
					then
						local res = helper4(v5)
						if apply(res) and not update(res.cx, res.cy) then
							count[#count + 1] = { img = v5, rect = run(v5), words = {}, x = res.cx, y = res.cy }
						end
					end
				end
			end
			t0 = 0
			for i8, v4 in ipairs(sorted:GetDescendants()) do
				t0 = t0 + 1
				if t0 % 800 == 0 then
					task.wait()
				end
				if findGuiAncestor(v4) then
					local val = update(
						v4.AbsolutePosition.X + v4.AbsoluteSize.X * 0.5,
						v4.AbsolutePosition.Y + v4.AbsoluteSize.Y * 0.5
					)
					if val then
						if v4:IsA("TextLabel") or v4:IsA("TextButton") or v4:IsA("TextBox") then
							local res = helper12(v4)
							if res ~= "" and #res <= 24 then
								val.words[#val.words + 1] = res
							end
						elseif val.img ~= v4 then
							local text = tostring(v4.Name)
							if text ~= "" and #text <= 24 then
								val.words[#val.words + 1] = text
							end
						end
					end
				end
			end
			for i8, v3 in ipairs(panel) do
				if v3.val and not dst[v3.obj] and v3.box.cy >= cpKY0 and v3.box.cy <= cpKY1 then
					dst[v3.obj] = true
					local inst, node = flush(v3.obj, sorted)
					local data = update(v3.box.cx, v3.box.cy)
					local out = data and data.words or {}
					if inst then
						out[#out + 1] = inst.Name
					end
					if node then
						out[#out + 1] = node.Name
						for i, v in ipairs(node:GetDescendants()) do
							if v:IsA("TextLabel") and #helper12(v) <= 18 then
								out[#out + 1] = helper12(v)
							end
						end
					end
					local prev = cb11(inst) or probe(out)
					local cur = false
					local tmp = isReadAttr2(v3.obj, sorted)
					if not tmp and inst and helper9(inst.Name) then
						tmp = helper10(inst.Name)
					end
					if not tmp and prev ~= "other" then
						tmp = prev:gsub("^%l", string.upper)
					end
					if not tmp then
						local val, crkObj = {}, v3.obj
						for i = 1, 4 do
							if not crkObj or crkObj == sorted then
								break
							end
							val[#val + 1] = crkObj.Name
							crkObj = crkObj.Parent
						end
						if inst then
							val[#val + 1] = "icon:" .. inst.Name
						end
						Hub.out(
							"[AZ AOTR v2][Webhook] unnamed reward '" .. v3.text .. "': " .. table.concat(val, " < ")
						)
						tmp = ("Reward %d"):format(#state + 1)
					end
					tmp = isWalkChildren3(tmp, v3.obj, sorted)
					local val = handler6(v3.text)
					cur = (prev == "other") and (val or 0) > 8
					local res = readAttr2(v3.obj, sorted) or cb7(out)
					if not res and prev == "other" and not cur then
						res = pick((data and data.img.Parent) or node or v3.obj, sorted) or cb8(inst)
					end
					state[#state + 1] = {
						kind = prev,
						name = tmp,
						text = v3.text,
						num = val,
						rarity = res,
						perk = res ~= nil,
						x = v3.box.cx,
						y = v3.box.cy,
						obj = v3.obj,
					}
				end
			end
			local ref = 12
			local function helper(x)
				local crBImg, crBRect = x.img, x.rect
				if #state >= 24 then
					return
				end
				if cb11(crBImg) then
					return
				end
				if handler(x.x, x.y, 70) then
					return
				end
				local inst = {}
				for i, row in ipairs(step(crBRect)) do
					if not row.val then
						inst[#inst + 1] = row.text
					end
				end
				for i, item in ipairs(x.words) do
					if cb6(item) then
						return
					end
				end
				if ref > 0 then
					ref = ref - 1
					score(crBImg, sorted)
				end
				local cur, prev, out, data = cb7(inst) or cb7(x.words)
				if not cur then
					cur, prev, out, data = pick(crBImg.Parent, sorted)
				end
				if not cur or not tbl7[cur] then
					return
				end
				local val, tmp = nil, nil
				for i, k in ipairs(step(crBRect)) do
					if k.val and not dst[k.obj] and not val then
						val, tmp = k, handler6(k.text)
					end
				end
				local res = isReadAttr2(crBImg, sorted)
				if not res then
					for i, v in ipairs(step(crBRect)) do
						if
							not v.val
							and not tbl[v.up]
							and #v.text >= 3
							and #v.text <= 40
							and not helper11(v.text)
						then
							res = v.text
							break
						end
					end
				end
				if not res then
					return
				end
				res = isWalkChildren3(res, crBImg, sorted)
				if val then
					dst[val.obj] = true
				end
				state[#state + 1] = {
					kind = "other",
					name = res,
					text = val and val.text or "1",
					num = tmp or 1,
					rarity = cur,
					perk = true,
					x = x.x,
					y = x.y,
					obj = val and val.obj or crBImg,
					tile = crBImg,
				}
				Hub.out(
					("[AZ AOTR v2][Webhook] perk tile: %s [%s] hue=%.0f sat=%.2f val=%.2f"):format(
						res,
						cur,
						(prev or 0) * 360,
						out or 0,
						data or 0
					)
				)
			end
			for i8, v2 in ipairs(count) do
				helper(v2)
			end
			local function cb(fn, t)
				local cur = false
				for i, item in ipairs(state) do
					if item.kind == t and callback(fn.rect, item.x, item.y) then
						cur = true
						break
					end
				end
				if cur then
					return
				end
				local val, tmp = nil, nil
				for i, k in ipairs(state) do
					if k.kind == "other" and callback(fn.rect, k.x, k.y) then
						local n = math.max(math.abs(k.x - fn.x), math.abs(k.y - fn.y))
						if not tmp or n < tmp then
							val, tmp = k, n
						end
					end
				end
				if val then
					val.kind = t
					val.name = t:gsub("^%l", string.upper)
					val.rarity, val.perk = nil, false
					return
				end
				for i, v in ipairs(step(fn.rect)) do
					if v.val and not dst[v.obj] then
						local n = math.max(math.abs(v.box.cx - fn.x), math.abs(v.box.cy - fn.y))
						if not tmp or n < tmp then
							val, tmp = v, n
						end
					end
				end
				if val then
					dst[val.obj] = true
					state[#state + 1] = {
						kind = t,
						name = t:gsub("^%l", string.upper),
						text = val.text,
						num = handler6(val.text),
						rarity = nil,
						perk = false,
						x = val.box.cx,
						y = val.box.cy,
					}
				end
			end
			for i8, i12 in ipairs(count) do
				for i, v in ipairs(i12.words) do
					local res = cb6(v)
					if res then
						cb(i12, res)
						break
					end
				end
			end
			for i8, i11 in ipairs(panel) do
				local prev = (not i11.val) and cb6(i11.text) or nil
				if prev and apply(i11.box) then
					local cur = update(i11.box.cx, i11.box.cy)
					local tmp = cur and cur.rect or run(i11.obj)
					local val = false
					for i, v in ipairs(state) do
						if v.kind == prev and callback(tmp, v.x, v.y) then
							val = true
							break
						end
					end
					if not val then
						local res = cb5(i11.text)
						if res and res > 0 then
							state[#state + 1] = {
								kind = prev,
								name = prev:gsub("^%l", string.upper),
								text = i11.text,
								num = res,
								rarity = nil,
								perk = false,
								x = i11.box.cx,
								y = i11.box.cy,
							}
						elseif cur then
							cb(cur, prev)
						end
					end
				end
			end
			table.sort(state, function(src, opts)
				if math.abs(src.y - opts.y) > 20 then
					return src.y < opts.y
				end
				return src.x < opts.x
			end)
			local btn = {
				["MISSION COMPLETED"] = true,
				["RAID COMPLETED"] = true,
				["STATS"] = true,
				["OBTAINED"] = true,
				["LEAVE"] = true,
				["MODIFIERS"] = true,
			}
			local label, frame = {}, {}
			for i8, i10 in ipairs(panel) do
				if
					not i10.val
					and not i10.up:match("^STARTING")
					and #i10.text <= 40
					and not btn[i10.up]
					and not frame[i10.text]
				then
					frame[i10.text] = true
					label[#label + 1] = i10.text
				end
			end
			local kind = {}
			for i8, i9 in ipairs(state) do
				kind[#kind + 1] = ("%s:%s%s"):format(i9.kind, i9.name, i9.rarity and ("/" .. i9.rarity) or "")
			end
			Hub.out("[AZ AOTR v2][Webhook] tiles: " .. table.concat(kind, ", "))
			local function service()
				local mode = { "", "=== hover probe ===" }
				local buf, flag = pcall(function()
					return game:GetService("VirtualInputManager")
				end)
				if not (buf and flag) then
					mode[#mode + 1] = "VirtualInputManager unavailable"
					return mode
				end
				local cfg, list = pcall(function()
					return PlayerGui:GetGuiInset()
				end)
				local entry, copy = 0, 0
				if cfg and list then
					entry, copy = list.X or 0, list.Y or 0
				end
				mode[#mode + 1] = ("gui inset: %d,%d | tiles: %d"):format(entry, copy, #count)
				local ok2, err = pcall(function()
					return game:GetService("UserInputService"):GetMouseLocation()
				end)
				local inst, node = findChild()
				local function walkDescendants()
					local val = {}
					for i, v in ipairs(PlayerGui:GetDescendants()) do
						if v:IsA("TextLabel") or v:IsA("TextButton") then
							val[v] = helper12(v)
						end
					end
					return val
				end
				local data = walkDescendants()
				local prev = 0
				for i, k in ipairs(count) do
					if prev >= 6 then
						break
					end
					prev = prev + 1
					mode[#mode + 1] = ("--- tile %s at %d,%d icon=%s"):format(
						tostring(k.img.Name),
						k.x,
						k.y,
						tostring(k.img.Image):sub(-22)
					)
					pcall(function()
						flag:SendMouseMoveEvent(k.x + entry, k.y + copy, false)
					end)
					task.wait(0.5)
					local tmp, cur = 0, 0
					for i, v in ipairs(PlayerGui:GetDescendants()) do
						if (v:IsA("TextLabel") or v:IsA("TextButton")) and findGuiAncestor(v) then
							local val = helper12(v)
							if val ~= "" and data[v] ~= val and cur < 10 then
								local key = val:lower()
								local out = node[key:gsub("%W", "")] or inst[key:match("^%a[%a']*") or ""]
								tmp = tmp + 1
								cur = cur + 1
								local ok, res = pcall(function()
									return v:GetFullName()
								end)
								mode[#mode + 1] = ("      %s%s  [%s]  %q"):format(
									out and (out .. " << ") or "",
									ok and res or "?",
									v.ClassName,
									val:gsub("%s+", " "):sub(1, 130)
								)
								data[v] = val
							end
						end
					end
					mode[#mode + 1] = ("      revealed %d label(s)"):format(tmp)
				end
				if ok2 and err then
					pcall(function()
						flag:SendMouseMoveEvent(err.X, err.Y, false)
					end)
				end
				return mode
			end
			local function isWalkChildren()
				if type(res2) ~= "function" then
					return
				end
				local probeReport = {
					("AZ AOTR v2 reward probe | build %s | place %d | %s"):format(
						Hub.BUILD,
						game.PlaceId,
						os.date("%Y-%m-%d %H:%M:%S")
					),
				}
				local flag, mode = 0, 0
				for i8 in pairs(prev3) do
					flag += 1
				end
				for i8 in pairs(prev4) do
					mode += 1
				end
				probeReport[#probeReport + 1] = ("id->name map: %d entries | icon->name map: %d entries | modules read: %s | writefile: yes"):format(
					flag,
					mode,
					tostring(prev6)
				)
				probeReport[#probeReport + 1] = "id keys: " .. stop(prev3, 20)
				probeReport[#probeReport + 1] = "icon keys: " .. stop(prev4, 20)
				probeReport[#probeReport + 1] = ("items: %d | tiles: %d | labels: %d"):format(#state, #count, #panel)
				for name, i7 in ipairs(state) do
					probeReport[#probeReport + 1] = ("[%d] kind=%s name=%s text=%s num=%s rarity=%s"):format(
						name,
						tostring(i7.kind),
						string.format("%q", tostring(i7.name)),
						string.format("%q", tostring(i7.text)),
						tostring(i7.num),
						tostring(i7.rarity)
					)
					local cur, prev = i7.obj, 0
					if not cur then
						probeReport[#probeReport + 1] = "      (no instance behind this item)"
					end
					while cur and cur ~= sorted and prev < 5 do
						local tmp = {}
						local ok, res = pcall(function()
							return cur:GetAttributes()
						end)
						for i, k in pairs(ok and res or {}) do
							tmp[#tmp + 1] = ("%s=%s"):format(i, tostring(k):sub(1, 24))
						end
						table.sort(tmp)
						local val = {}
						for i, v in ipairs(cur:GetChildren()) do
							if #val < 12 then
								val[#val + 1] = v.Name .. ":" .. v.ClassName
							end
						end
						probeReport[#probeReport + 1] = ("      up%d %s:%s {%s} [%s]")
							:format(prev, cur.Name, cur.ClassName, table.concat(tmp, ","), table.concat(val, " "))
							:sub(1, 400)
						cur = cur.Parent
						prev += 1
					end
					local res = update(i7.x, i7.y)
					if res then
						probeReport[#probeReport + 1] = ("      tile %s words: %s"):format(
							tostring(res.img.Name),
							table.concat(res.words, " | "):sub(1, 300)
						)
					end
					local ctsObj = i7.obj
					for i = 1, 3 do
						if ctsObj and ctsObj ~= sorted then
							ctsObj = ctsObj.Parent
						end
					end
					local icon = ctsObj and ctsObj:FindFirstChild("Icon", true)
					local val = "-"
					pcall(function()
						if i7.obj then
							val = i7.obj:GetFullName()
						end
					end)
					probeReport[#probeReport + 1] = ("      icon: %s | full: %s"):format(
						icon and tostring(icon.Image):sub(1, 80) or "none",
						val
					)
				end
				local list, buf = findChild()
				local copy, cfg = {}, 0
				for name, i6 in ipairs(PlayerGui:GetDescendants()) do
					cfg = cfg + 1
					if cfg % 900 == 0 then
						task.wait()
					end
					if (i6:IsA("TextLabel") or i6:IsA("TextButton")) and #copy < 40 then
						local cur = helper12(i6)
						local tmp = cur:lower():gsub("%W", "")
						local val = (#tmp > 0) and buf[tmp] or nil
						if not val then
							local key = cur:lower():match("^%a[%a']*")
							val = key and list[key] or nil
						end
						if val then
							local ok, res = pcall(function()
								return i6:GetFullName()
							end)
							copy[#copy + 1] = ("%s  [%s]  %s  shown=%s  text=%q"):format(
								val,
								i6.ClassName,
								ok and res or "?",
								tostring(i6.Visible),
								cur:sub(1, 80)
							)
						end
					end
				end
				probeReport[#probeReport + 1] = ("=== perk-name labels in PlayerGui, %d of %d ==="):format(#copy, cfg)
				for name, i5 in ipairs(copy) do
					probeReport[#probeReport + 1] = i5
				end
				local interface = PlayerGui:FindFirstChild("Interface")
				interface = interface and interface:FindFirstChild("Rewards")
				local inst = {}
				local function walkChildren(model, arg)
					if arg > 6 or #inst > 400 then
						return
					end
					for i, v in ipairs(model:GetChildren()) do
						local val = ""
						if v:IsA("TextLabel") or v:IsA("TextButton") then
							val = "  text=" .. helper12(v):gsub("%s+", " "):sub(1, 60)
						elseif v:IsA("ImageLabel") then
							val = "  img=" .. tostring(v.Image):sub(-24)
						end
						inst[#inst + 1] = ("%s%s:%s%s"):format(string.rep("  ", arg), v.Name, v.ClassName, val)
						walkChildren(v, arg + 1)
					end
				end
				if interface then
					walkChildren(interface, 0)
				end
				probeReport[#probeReport + 1] = ("=== Interface.Rewards tree, %d nodes ==="):format(#inst)
				for name, i4 in ipairs(inst) do
					probeReport[#probeReport + 1] = i4
				end
				local out, data = pcall(service)
				for name, i3 in
					ipairs(out and data or { "=== hover probe === failed: " .. tostring(data):sub(1, 200) })
				do
					probeReport[#probeReport + 1] = i3
				end
				if not tmp10 then
					local ok2, res = pcall(start)
					tmp11 = ok2 and res or { "=== game data modules === (failed: " .. tostring(res):sub(1, 200) .. ")" }
					local ok, err = pcall(refresh)
					tmp12 = ok and err or { "=== remote handlers === (failed: " .. tostring(err):sub(1, 200) .. ")" }
					tmp10 = true
				end
				if not tmp8 and tmp9 < 3 then
					tmp9 = tmp9 + 1
					local ok, err = pcall(isReadAttr)
					cur2 = ok and err or { "=== actor reward dump === (failed: " .. tostring(err):sub(1, 200) .. ")" }
					for i, v in ipairs(cur2) do
						if v:find("Modules:") or v:find("SH_RewardDump attribute") then
							tmp8 = true
							break
						end
					end
				end
				for name, i2 in ipairs(tmp11 or {}) do
					probeReport[#probeReport + 1] = i2
				end
				for name, rec in ipairs(tmp12 or {}) do
					probeReport[#probeReport + 1] = rec
				end
				for name, value in ipairs(cur2 or {}) do
					probeReport[#probeReport + 1] = value
				end
				local prev = {}
				for row, slot in pairs(val10) do
					prev[#prev + 1] = { c = row, n = slot.n, s = slot.sample }
				end
				table.sort(prev, function(obj, input)
					if obj.n ~= input.n then
						return obj.n < input.n
					end
					return obj.c < input.c
				end)
				probeReport[#probeReport + 1] = ("=== POST categories (%d packets seen) ==="):format(val6)
				for row, node in ipairs(prev) do
					probeReport[#probeReport + 1] = ("%s x%d"):format(node.c, node.n)
					if node.s then
						probeReport[#probeReport + 1] = "    " .. node.s
					end
				end
				probeReport[#probeReport + 1] = ("=== POST traffic, last %d (non-combat) ==="):format(#tmp3)
				for row, child in ipairs(tmp3) do
					probeReport[#probeReport + 1] = child
				end
				probeReport[#probeReport + 1] = ("=== reward-looking packets, %d ==="):format(#tmp4)
				for row, key in ipairs(tmp4) do
					probeReport[#probeReport + 1] = key
				end
				probeReport[#probeReport + 1] = ("=== perk-name matches, %d ==="):format(#tmp5)
				for row, entry in ipairs(tmp5) do
					probeReport[#probeReport + 1] = entry
				end
				local cur = {}
				for k, item in pairs(val11) do
					cur[#cur + 1] = ("%s=%s/%s"):format(k, item[1], item[2])
				end
				table.sort(cur)
				probeReport[#probeReport + 1] = "=== HUD wallet values === " .. table.concat(cur, " "):sub(1, 1200)
				pcall(getRemotes)
				probeReport[#probeReport + 1] = ("=== remote calls (wrapped=%d invokes=%d) ==="):format(val3, val2)
				probeReport[#probeReport + 1] = "no namecall api on this executor: " .. build()
				probeReport[#probeReport + 1] = "SH_MapInfo: " .. tostring(LocalPlayer:GetAttribute("SH_MapInfo"))
				probeReport[#probeReport + 1] = "SH_PerkBag: " .. tostring(LocalPlayer:GetAttribute("SH_PerkBag"))
				probeReport[#probeReport + 1] = "SH_PerkDiff: " .. tostring(LocalPlayer:GetAttribute("SH_PerkDiff"))
				local tmp = isfile and isfile("AZ_AOTR_v2_PerkDiff.txt")
				probeReport[#probeReport + 1] = "AZ_AOTR_v2_PerkDiff.txt exists: " .. tostring(tmp)
				if tmp then
					local val = readfile and readfile("AZ_AOTR_v2_PerkDiff.txt") or ""
					probeReport[#probeReport + 1] = "--- AZ_AOTR_v2_PerkDiff.txt (" .. #val .. " chars) ---"
					for i in tostring(val):gmatch("[^\n]+") do
						probeReport[#probeReport + 1] = "  " .. i:sub(1, 200)
					end
				end
				for i, v in ipairs(acc) do
					probeReport[#probeReport + 1] = v
				end
				probeReport[#probeReport + 1] = ""
				probeReport[#probeReport + 1] = "raw labels: " .. table.concat(label, " | "):sub(1, 2000)
				pcall(res2, cur3, table.concat(probeReport, "\n"))
			end
			pcall(isWalkChildren)
			return { stats = set, items = state, raw = label }
		end
		local ref = {
			EN = {
				report = "Match Report",
				test = "Test Message",
				gold = "Gold",
				gems = "Gems",
				exp = "EXP",
				serum = "Serum & Perks",
				items = "Items received",
				perks = "Perks (Legendary +)",
				time = "Time",
				damage = "Damage",
				titans = "Titans",
				crits = "Crits",
				session = "Session Totals",
				level = "Lv",
				raw = "Result screen (raw)",
				mythic = "Mythic perks",
				legend = "Legendary perks",
				na = "N/A",
			},
			TH = {
				report = "สรุปแมตช์",
				test = "ข้อความทดสอบ",
				gold = "ทอง",
				gems = "แกม",
				exp = "EXP",
				serum = "เซรั่มและเพิร์ก",
				items = "ของที่ได้ในแมตช์นี้",
				perks = "เพิร์ก (เลเจนด์ขึ้นไป)",
				time = "เวลา",
				damage = "ดาเมจ",
				titans = "ยักษ์",
				crits = "คริติคอล",
				session = "ยอดสะสมเซสชัน",
				level = "เลเวล",
				raw = "ข้อมูลจากหน้าสรุป",
				mythic = "เพิร์ก Mythic",
				legend = "เพิร์ก Legendary",
				na = "N/A",
			},
			PT = {
				report = "Relatório da Partida",
				test = "Mensagem de Teste",
				gold = "Ouro",
				gems = "Gemas",
				exp = "EXP",
				serum = "Soro e Vantagens",
				items = "Itens recebidos",
				perks = "Vantagens (Lendário +)",
				time = "Tempo",
				damage = "Dano",
				titans = "Titãs",
				crits = "Críticos",
				session = "Total da Sessão",
				level = "Nv",
				raw = "Tela de resultado (bruta)",
				mythic = "Vantagens Míticas",
				legend = "Vantagens Lendárias",
				na = "N/D",
			},
		}
		local function collect(key7)
			local val = ref[WebhookState.Lang] or ref.EN
			return val[key7] or ref.EN[key7] or tostring(key7)
		end
		local btn = {
			["Time Taken"] = "time",
			["Damage Dealt"] = "damage",
			["Titans Killed"] = "titans",
			["Critical Hits"] = "crits",
		}
		local frame = { "serum", "siru", "เซรั่ม", "ซีรั่ม", "perk", "injection", "inject" }
		local function scan(key6)
			local text = tostring(key6 or ""):lower()
			for i, v in ipairs(frame) do
				if text:find(v, 1, true) then
					return true
				end
			end
			return false
		end
		local label = { "EXCLUSIVE", "SECRET", "DIVINE", "MYTHIC", "LEGENDARY" }
		local function check(key5)
			local tmp = {}
			for i, v in ipairs(label) do
				local val = key5[v]
				if val and #val > 0 then
					tmp[#tmp + 1] = ("**%s**  ·  %s"):format(tbl7[v], table.concat(val, ", "):sub(1, 400))
				end
			end
			return tmp
		end
		local function wrap(key4)
			if type(key4) == "number" and key4 > 0 then
				return "+" .. formatNumber(key4)
			end
			return nil
		end
		local function loop(target2)
			target2 = math.max(0, math.floor(target2))
			if target2 >= 3600 then
				return ("%dh %02dm"):format(math.floor(target2 / 3600), math.floor(target2 % 3600 / 60))
			end
			if target2 >= 60 then
				return ("%dm"):format(math.floor(target2 / 60))
			end
			return ("%ds"):format(target2)
		end
		local function retry(d)
			local tmp, cur = {}, {}
			for i, k in ipairs(d) do
				if k.kind == "other" and not (k.perk and not tbl7[k.rarity]) then
					local val = tmp[k.name]
					if not val then
						val = { name = k.name, total = 0, chips = 0 }
						tmp[k.name] = val
						cur[#cur + 1] = val
					end
					val.total = val.total + (k.num or 0)
					val.chips = val.chips + 1
				end
			end
			local val = {}
			for i, v in ipairs(cur) do
				val[#val + 1] = ("%s ×%s"):format(v.name, formatNumber(v.total > 0 and v.total or v.chips))
			end
			return val
		end
		local function resolve(d, e, key2, key3)
			e = e or {}
			local prev, out, data = 0, {}, {}
			local tbl = { EXCLUSIVE = {}, SECRET = {}, DIVINE = {}, MYTHIC = {}, LEGENDARY = {} }
			if key3 then
				e = { gold = 12480, gems = 430, exp = 2190 }
				out = { time = "00:02:14", damage = "1.2M", titans = "37", crits = "64" }
				data = {
					{ kind = "other", name = "Serum of the Titan", text = "1", num = 1, rarity = "DIVINE" },
					{ kind = "other", name = "Maximum Firepower", text = "1", num = 1, rarity = "MYTHIC" },
					{ kind = "other", name = "Titan Striker", text = "1", num = 1, rarity = "LEGENDARY" },
					{ kind = "other", name = "ODM Gas", text = "240", num = 240 },
					{ kind = "other", name = "Repair Kit", text = "3", num = 3 },
				}
			elseif key2 then
				data = key2.items or {}
				for i, v in ipairs(key2.stats or {}) do
					local val = btn[v.name]
					if val then
						out[val] = v.text
					end
				end
			end
			for i, v in ipairs(data) do
				if v.kind == "other" then
					if scan(v.name) then
						prev = prev + 1
					end
					if v.rarity and tbl[v.rarity] then
						tbl[v.rarity][#tbl[v.rarity] + 1] = v.name
					end
				end
			end
			local cur = retry(data)
			local tmp = {}
			local function helper(obj, input, arg)
				tmp[#tmp + 1] = { name = obj .. "  " .. input, value = tostring(arg), inline = true }
			end
			local function cb(key, val, item)
				tmp[#tmp + 1] = { name = key .. "  " .. val, value = tostring(item), inline = false }
			end
			helper("🪙", collect("gold"), wrap(e.gold) or collect("na"))
			if WebhookState.SendResultTexts then
				helper("💀", collect("titans"), out.titans or "0")
				helper("⚔️", collect("damage"), out.damage or "0")
				helper("🎯", collect("crits"), out.crits or "0")
				helper("⏱️", collect("time"), out.time or "0")
				if prev > 0 then
					helper("🧪", collect("serum"), "+" .. prev)
				end
				helper("🟣", collect("mythic"), #tbl.MYTHIC)
				helper("🔵", collect("legend"), #tbl.LEGENDARY)
				local res = check(tbl)
				if #res > 0 then
					cb("✨", collect("perks"), table.concat(res, "\n"))
				end
				if #cur > 0 then
					cb("🎁", collect("items"), table.concat(cur, "  ·  "):sub(1, 1000))
				end
			end
			if WebhookState.Matches > 1 or key3 then
				cb(
					"📊",
					collect("session"),
					("🔁 %d  ·  🪙 %s  ·  ⏳ %s"):format(
						math.max(1, WebhookState.Matches),
						formatNumber(WebhookState.Gold),
						loop(os.time() - WebhookState.Start)
					)
				)
			end
			if key2 and #key2.stats == 0 and #key2.items == 0 and key2.raw and #key2.raw > 0 then
				cb("🧾", collect("raw"), table.concat(key2.raw, "  ·  "):sub(1, 900))
			end
			local displayName = LocalPlayer.DisplayName
			if type(displayName) ~= "string" or displayName == "" then
				displayName = LocalPlayer.Name
			end
			local res = handler5("Level")
			local text = ("**%s**%s"):format(
				displayName,
				(res and res ~= "") and ("  ·  " .. collect("level") .. " " .. res) or ""
			)
			return {
				username = "AZ AOTR v2",
				embeds = {
					{
						title = key3 and collect("test") or ("%s #%d"):format(collect("report"), WebhookState.Matches),
						description = text,
						color = key3 and 0x5865F2 or 0x00B894,
						fields = tmp,
						thumbnail = {
							url = ("https://www.roblox.com/headshot-thumbnail/image?userId=%d&width=150&height=150&format=png"):format(
								LocalPlayer.UserId
							),
						},
						footer = { text = "AZ AOTR v2 · AOTR" },
						timestamp = DateTime.now():ToIsoDate(),
					},
				},
			}
		end
		local function apply(c)
			c = tostring(c or ""):lower()
			return (c:gsub("^%l", string.upper))
		end
		local function readAttr()
			local prev = {}
			local sHMapInfo = LocalPlayer:GetAttribute("SH_MapInfo")
			if type(sHMapInfo) == "string" then
				for i in sHMapInfo:gmatch("[^|]+") do
					prev[#prev + 1] = i
				end
			end
			if prev[1] and prev[1] ~= "nil" and prev[1] ~= "" then
				local val = prev[1]
				if prev[2] and prev[2] ~= "nil" and prev[2] ~= "" then
					val = val .. " - " .. prev[2]
				end
				if prev[3] and prev[3] ~= "nil" and prev[3] ~= "" then
					val = val .. " [" .. prev[3] .. "]"
				end
				return val
			end
			local cur = tostring(Settings.MissionSelect or "Mission")
			local text = tostring(Settings.MissionObjective or "")
			local tmp
			local missionDifficulty = Settings.MissionDifficulty
			if type(missionDifficulty) == "string" and missionDifficulty ~= "" then
				tmp = missionDifficulty
			elseif type(missionDifficulty) == "table" then
				for i, v in pairs(missionDifficulty) do
					if type(v) == "string" then
						tmp = v
						break
					end
					if v == true and type(i) == "string" then
						tmp = i
						break
					end
				end
			end
			local val = cur .. (text ~= "" and (" - " .. text) or "")
			if tmp then
				val = val .. " [" .. tmp .. "]"
			end
			return val
		end
		local kind = false
		local function callback(t, x, a, b)
			x = x or {}
			local copy, cfg = {}, {}
			if b then
				x = { gold = 1533697, gems = 0, exp = 214343, pumpkins = 240, bp = 175 }
				copy = { crits = "113", damage = "33,414,477", time = "00:00:32", titans = "49" }
				cfg = {
					{ kind = "other", name = "Unbreakable", num = 2, rarity = "EPIC" },
					{ kind = "other", name = "Defense Fragment", num = 1 },
					{ kind = "other", name = "Flawed Release", num = 1, rarity = "EPIC" },
				}
			elseif a then
				cfg = a.items or {}
				for i, v in ipairs(a.stats or {}) do
					local val = btn[v.name]
					if val then
						copy[val] = v.text
					end
				end
			end
			local displayName = LocalPlayer.DisplayName
			if type(displayName) ~= "string" or displayName == "" then
				displayName = LocalPlayer.Name
			end
			if WebhookState.HidePlayer then
				displayName = "||" .. displayName .. "||"
			end
			local entry = {}
			local function handler(obj)
				entry[#entry + 1] = obj
			end
			handler("🧍 **Player:** " .. displayName)
			handler("")
			if WebhookState.SendResultTexts then
				handler("**Stats**")
				handler("• 🗡️ Critical Hits: `" .. tostring(copy.crits or "0") .. "`")
				handler("• ⚔️ Damage Dealt: `" .. tostring(copy.damage or "0") .. "`")
				handler("• ⏱️ Time Taken: `" .. tostring(copy.time or "0") .. "`")
				handler("• 💀 Titans Killed: `" .. tostring(copy.titans or "0") .. "`")
				handler("")
			end
			handler("**Items**")
			local node = false
			if x.gold and x.gold > 0 then
				handler("• 🪙 Gold: `x" .. formatNumber(x.gold) .. "`")
				node = true
			end
			if x.gems and x.gems > 0 then
				handler("• 💎 Gems: `x" .. formatNumber(x.gems) .. "`")
				node = true
			end
			if x.exp and x.exp > 0 then
				handler("• ✨ XP: `x" .. formatNumber(x.exp) .. "`")
				node = true
			end
			if x.pumpkins and x.pumpkins > 0 then
				handler("• 🎃 Pumpkins: `x" .. formatNumber(x.pumpkins) .. "`")
				node = true
			end
			if x.bp and x.bp > 0 then
				handler("• 🎖️ Battlepass XP: `x" .. formatNumber(x.bp) .. "`")
				node = true
			end
			local data, inst = {}, {}
			for i, row in ipairs(cfg) do
				if row.kind == "other" then
					local text = tostring(row.name) .. "|" .. tostring(row.rarity or "")
					local val = data[text]
					if not val then
						val = { name = row.name, rarity = row.rarity, total = 0 }
						data[text] = val
						inst[#inst + 1] = val
					end
					val.total = val.total + ((row.num and row.num > 0) and row.num or 1)
				end
			end
			for i, k in ipairs(inst) do
				if #table.concat(entry, "\n") > 3400 then
					break
				end
				handler(
					"• "
						.. tostring(k.name)
						.. (k.rarity and (" (" .. apply(k.rarity) .. ")") or "")
						.. ": `x"
						.. formatNumber(k.total)
						.. "`"
				)
				node = true
			end
			if not node then
				handler("• -")
			end
			handler("")
			handler("**Account**")
			local function helper(key, item, flag)
				if flag ~= nil and tostring(flag) ~= "" and tostring(flag) ~= "N/A" then
					handler("• " .. key .. " " .. item .. ": `" .. tostring(flag) .. "`")
				end
			end
			local function cb()
				local res = handler5("ShadowBan")
				if not res or res == "N/A" then
					return nil
				end
				return res
			end
			local out = (t and t.gold) or (WebhookState.CurGold > 0 and WebhookState.CurGold) or handler6(handler5("Gold"))
			local prev = (t and t.gems) or (WebhookState.CurGems > 0 and WebhookState.CurGems) or handler6(handler5("Gems"))
			helper("🪙", "Gold", out and formatNumber(out))
			helper("💎", "Gems", prev and formatNumber(prev))
			helper("🎃", "Pumpkins", handler5("Pumpkins"))
			helper("🔺", "Prestige", handler5("Prestige"))
			local res, cur = handler5("Level"), handler5("XP")
			if res == "N/A" then
				res = nil
			end
			if cur == "N/A" or cur == "" then
				cur = nil
			end
			helper("🏆", "Level", res and (res .. (cur and (" (" .. cur .. ")") or "")))
			helper("🅰️", "Grade", handler5("Grade"))
			helper("📜", "Memory Scrolls", handler5("Scrolls"))
			helper("🧩", "Perks", handler5("Perks"))
			helper("⚡", "Family", handler5("Family"))
			helper("🏷️", "Title", handler5("Title"))
			helper("✨", "Shards", handler5("Shards"))
			helper("🛡️", "Status", cb())
			if not kind then
				kind = true
				local val, tmp = {}, {}
				for i, v in ipairs(data10) do
					if v.gui or v.guis or v.calc then
						if v.last and v.last ~= "N/A" then
							val[#val + 1] = v.key .. "=" .. tostring(v.src or "?")
						else
							tmp[#tmp + 1] = v.key
						end
					end
				end
				Hub.out("[AZ AOTR v2][Webhook] account fields: " .. table.concat(val, ", "):sub(1, 700))
				if #tmp > 0 then
					Hub.out("[AZ AOTR v2][Webhook] account fields NOT found: " .. table.concat(tmp, ", "))
				end
			end
			local tbl = {
				username = "AZ AOTR v2",
				embeds = {
					{
						title = b and ("[TEST] " .. readAttr()) or readAttr(),
						description = table.concat(entry, "\n"):sub(1, 4000),
						color = 0x2B2D31,
						thumbnail = {
							url = ("https://www.roblox.com/headshot-thumbnail/image?userId=%d&width=150&height=150&format=png"):format(
								LocalPlayer.UserId
							),
						},
						footer = { text = "- AZ AOTR v2 · AOTR" .. (
								WebhookState.Matches > 0 and (" · #" .. WebhookState.Matches) or ""
							) },
						timestamp = DateTime.now():ToIsoDate(),
					},
				},
			}
			local text = tostring(WebhookState.PingId or ""):gsub("%D", "")
			if text ~= "" then
				tbl.content = "<@" .. text .. ">"
				tbl.allowed_mentions = { users = { text } }
			end
			return tbl
		end
		local function run(opts, name, fn, k)
			if WebhookState.ClassicStyle == false then
				return resolve(opts, name, fn, k)
			end
			local ok, err = pcall(callback, opts, name, fn, k)
			if ok and err then
				return err
			end
			Hub.out("[AZ AOTR v2][Webhook] new layout failed, using old one: " .. tostring(err))
			return resolve(opts, name, fn, k)
		end
		local function update(src)
			local val = handler7()
			if not val then
				return false, "executor has no http request"
			end
			if not handler8(WebhookState.Url) then
				return false, "invalid webhook link"
			end
			local ok, err = pcall(
				val,
				{ Url = WebhookState.Url, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = HttpService:JSONEncode(
					src
				) }
			)
			if not ok then
				return false, tostring(err)
			end
			local res = type(err) == "table" and (err.StatusCode or err.Status) or nil
			if res and res >= 200 and res < 300 then
				return true, "HTTP " .. tostring(res)
			end
			return false, "HTTP " .. tostring(res)
		end
		local mode = {}
		local flag = false
		local function step()
			if flag then
				return
			end
			flag = true
			local prev
			local function helper(input)
				return input and (#input.stats + #input.items) or -1
			end
			pcall(function()
				prev = isWalkDescendants()
			end)
			task.wait(out11)
			local cur = handler2()
			pcall(function()
				local res = isWalkDescendants()
				if helper(res) >= helper(prev) and res then
					prev = res
				end
			end)
			local tmp = {}
			if prev then
				for i, v in ipairs(prev.items) do
					if v.num and tbl4[v.kind] then
						tmp[v.kind] = (tmp[v.kind] or 0) + v.num
					end
				end
			end
			local function cb(key, item, obj)
				if tmp[key] and tmp[key] > 0 then
					return
				end
				if not (item and obj and item > obj) then
					return
				end
				local val = item - obj
				if prev then
					for i, v in ipairs(prev.items) do
						if v.kind == "other" and v.num and math.abs(v.num - val) <= 1 then
							v.kind = key
							tmp[key] = v.num
							return
						end
					end
				end
				tmp[key] = val
			end
			cb("gold", cur.gold, mode.gold)
			cb("gems", cur.gems, mode.gems)
			cb("exp", cur.exp, mode.exp)
			WebhookState.Matches += 1
			if tmp.gold and tmp.gold > 0 then
				WebhookState.Gold += tmp.gold
			end
			if tmp.gems and tmp.gems > 0 then
				WebhookState.Gems += tmp.gems
			end
			if tmp.exp and tmp.exp > 0 then
				WebhookState.Exp += tmp.exp
			end
			if not cur.gold and tmp.gold and tmp.gold > 0 and WebhookState.CurGold > 0 then
				WebhookState.CurGold += tmp.gold
			end
			if not cur.gems and tmp.gems and tmp.gems > 0 and WebhookState.CurGems > 0 then
				WebhookState.CurGems += tmp.gems
			end
			handler9()
			local res, val = update(run(cur, tmp, prev, false))
			isMissionSelect(res and ("Sent (match " .. WebhookState.Matches .. ")") or ("Send failed: " .. tostring(val)))
			mode = { gold = cur.gold, gems = cur.gems, exp = cur.exp }
			flag = false
		end
		task.spawn(function()
			local tmp, cur, prev, out = nil, nil, false, 0
			while isAlive() do
				task.wait(0.3)
				if not WebhookState.Enabled or not FarmModule.CanUseHere() then
					tmp, cur, prev = nil, nil, false
					mode = {}
				else
					if os.clock() - out >= 30 then
						out = os.clock()
						handler9()
					end
					local val = isWalkDescendants2()
					if val then
						cur = nil
						tmp = tmp or os.clock()
						if not prev and os.clock() - tmp >= 0.5 then
							prev = true
							task.spawn(step)
						end
					else
						tmp = nil
						cur = cur or os.clock()
						if os.clock() - cur >= 3 then
							prev = false
						end
						local res = handler2()
						if mode.gold == nil then
							mode.gold = res.gold
						end
						if mode.gems == nil then
							mode.gems = res.gems
						end
						if mode.exp == nil then
							mode.exp = res.exp
						end
					end
				end
			end
		end)
		if not webhookTab2 then
			local miscSection2 = MacUI.Components.Section(Window, { Title = "Misc", Disclosure = false })
			webhookTab2 = miscSection2:Tab({ Title = "Webhook", Icon = handler12("paperplaneFill", "bellFill", "boltFill") })
		end
		local buf = webhookTab2
			:PageSection({ Title = "🔔 Webhook", Subtitle = "Posts a match report to Discord after each match." })
			:Form()
		local function handler(arg)
			if isMissionSelect then
				isMissionSelect(arg)
			end
		end
		local list = buf:Row()
		list:Left()
			:TitleStack({ Title = "Enable Webhook", Subtitle = "Posts to Discord after a match. Needs a Webhook URL." })
		Widgets.Link(
			list:Right():Toggle({
				Value = WebhookState.Enabled,
				ValueChanged = function(key, val)
					WebhookState.Enabled = val and true or false
					handler9()
					if WebhookState.Enabled and not handler8(WebhookState.Url) then
						handler("Set a valid Webhook URL first")
					end
				end,
			}),
			WebhookState,
			"Enabled"
		)
		local cfg = { "EN", "TH", "PT" }
		local copy = { "English", "ไทย", "Português (BR)" }
		local function helper()
			for i, v in ipairs(cfg) do
				if v == WebhookState.Lang then
					return i
				end
			end
			return 1
		end
		local entry = buf:Row()
		entry:Left()
			:TitleStack({ Title = "Webhook Language", Subtitle = "Language the Discord bot writes the report in." })
		local ok2, node = pcall(function()
			return entry:Right():PullDownButton({
				Label = copy[helper()],
				Options = copy,
				Value = helper(),
				ValueChanged = function(key, target)
					if type(target) == "table" then
						target = target[1]
					end
					local val = cfg[target]
					if not val or val == WebhookState.Lang then
						return
					end
					WebhookState.Lang = val
					key.Label = copy[target]
					handler9()
				end,
			})
		end)
		if ok2 and node then
			pcall(stylePullDown, node)
		end
		local function cb(obj, input)
			WebhookState.Url = (tostring(obj or ""):gsub("%s", ""))
			if input then
				handler9()
			end
		end
		local inst = buf:Row()
		inst:Left()
			:TitleStack({ Title = "Webhook URL", Subtitle = "Copy from Discord Webhooks settings. Keep it private." })
		local ok, err = pcall(function()
			return inst:Right():TextField({
				Placeholder = "https://discord.com/api/webhooks/...",
				Value = WebhookState.Url,
				TextChanged = function(key, item)
					cb(item, false)
				end,
				ValueChanged = function(key, val)
					cb(val, true)
				end,
			})
		end)
		if ok and err then
			pcall(function()
				Widgets.Link(err, WebhookState, "Url")
			end)
		end
		local data = buf:Row()
		data:Left():TitleStack({ Title = "Ping Discord ID", Subtitle = "Optional: your Discord ID, to @mention you." })
		pcall(function()
			return data:Right():TextField({
				Placeholder = "123456789012345678",
				Value = WebhookState.PingId,
				ValueChanged = function(key, val)
					WebhookState.PingId = (tostring(val or ""):gsub("%D", ""))
					handler9()
				end,
			})
		end)
		local out = buf:Row()
		out:Left():TitleStack({ Title = "Hide Player Name", Subtitle = "Wrap your name in a spoiler in the report." })
		pcall(function()
			return out:Right():Toggle({
				Value = WebhookState.HidePlayer and true or false,
				ValueChanged = function(key, val)
					WebhookState.HidePlayer = val and true or false
					handler9()
				end,
			})
		end)
		local prev = buf:Row()
		prev:Left()
			:TitleStack({ Title = "Include Match Stats", Subtitle = "Adds time, damage, kills, crits, perks and items." })
		Widgets.Link(
			prev:Right():Toggle({
				Value = WebhookState.SendResultTexts and true or false,
				ValueChanged = function(key, val)
					WebhookState.SendResultTexts = val and true or false
					handler9()
				end,
			}),
			WebhookState,
			"SendResultTexts"
		)
		local cur = buf:Row()
		cur:Left():TitleStack({ Title = "Send Test", Subtitle = "Send one test message now." })
		local tmp = cur:Right():Button({ Label = "Test", Callback = function() end })
		debounce(tmp, function()
			pcall(function()
				if ok and err and type(err.Value) == "string" and handler8(err.Value:gsub("%s", "")) then
					cb(err.Value, false)
				end
			end)
			handler9()
			isMissionSelect("Sending...")
			local res, val = update(run(handler2(), {}, nil, true))
			isMissionSelect(res and "Test sent" or ("Test failed: " .. tostring(val)))
		end)
		local val = buf:Row()
		val:Left():TitleStack({ Title = "Webhook Status", Subtitle = "Result of the last send." })
		local res = val:Right():Label({ Text = "Idle" })
		isMissionSelect = function(key)
			pcall(function()
				res.Text = tostring(key)
			end)
		end
	end)
	do
		local placeId = game.PlaceId
		local TeleportService = game:GetService("TeleportService")
		local UserInputService2 = game:GetService("UserInputService")
		local FeatureFlags = {
			InfiniteJump = false,
			AntiAFK = true,
			AutoRejoin = true,
			AntiAdmin = true,
			AutoExecute = false,
			CharacterRGB = false,
			EnableFPSLock = false,
			FPSLimit = 144,
			AutoDeleteMap = false,
			AutoHideMenu = false,
		}
		for i3, i4 in pairs(FeatureFlags) do
			Widgets.Defaults.Hub[i3] = i4
		end
		ConfigStore.BuildDefault(Widgets.Defaults.Hub)
		uiKey.Restore(FeatureFlags, Profile.Hub)
		ConfigStore.ApplyHub(FeatureFlags, ConfigStore.AutoloadSnapshot())
		if Hub.LegacyHub then
			ConfigStore.ApplyHub(FeatureFlags, { Hub = Hub.LegacyHub })
		end
		Hub.say("Settings loaded.")
		local val11, settingsSection, advancedTab, serverTab, windowsTab, configTab, val12, tmp2, tmp3, tmp4, tmp5, tmp6, tmp7, tmp8, tmp9
		do
			local val4 = (
				getgenv
				and type(getgenv().AZ_AOTR_v2Url) == "string"
				and getgenv().AZ_AOTR_v2Url ~= ""
				and getgenv().AZ_AOTR_v2Url
			)
				or "https://raw.githubusercontent.com/FakeTanqr/Smooth-Hub-AOT-R/refs/heads/main/AOTR%20Hub%20Cracked%20Key%20System"
			Widgets.ReloadUrl = val4
			local val3 = (getgenv and type(getgenv().AZ_AOTR_v2File) == "string" and getgenv().AZ_AOTR_v2File) or ""
			local val2 = queue_on_teleport or (syn and syn.queue_on_teleport) or (fluxus and fluxus.queue_on_teleport)
			local acc = "AZ_AOTR_v2/AutoExec.lock"
			local t0 = "AZ_AOTR_v2/AutoExec.log"
			local sorted = "AZ_AOTR_v2/AutoExec_cache.lua"
			local obj2 = 300
			local dst = false
			local part, panel = -math.huge, false
			local function callback(b)
				if not Hub.DEV then
					return
				end
				pcall(function()
					if
						type(makefolder) == "function"
						and type(isfolder) == "function"
						and not isfolder("AZ_AOTR_v2")
					then
						makefolder("AZ_AOTR_v2")
					end
					local text = tostring(os.time()) .. " place=" .. tostring(game.PlaceId) .. " " .. b .. "\n"
					if type(appendfile) == "function" then
						appendfile(t0, text)
					elseif type(writefile) == "function" then
						writefile(t0, text)
					end
				end)
			end
			local function run()
				if not dst or val3 ~= "" or panel then
					return
				end
				if type(writefile) ~= "function" then
					return
				end
				if os.clock() - part < obj2 then
					return
				end
				panel = true
				task.spawn(function()
					pcall(function()
						local res = Hub.Fetch(val4, 30)
						if type(res) == "string" and #res > 1000 and res:sub(1, 1) ~= "<" then
							if
								type(makefolder) == "function"
								and type(isfolder) == "function"
								and not isfolder("AZ_AOTR_v2")
							then
								makefolder("AZ_AOTR_v2")
							end
							writefile(sorted, res)
							part = os.clock()
							callback("cache updated (" .. #res .. " bytes)")
						end
					end)
					panel = false
				end)
			end
			local function update()
				if type(val2) ~= "function" then
					callback("queue_on_teleport not supported by this executor")
					return false
				end
				run()
				if not dst then
					pcall(function()
						if type(isfile) == "function" and type(delfile) == "function" and isfile(sorted) then
							delfile(sorted)
						end
					end)
				end
				local tmp = ""
				pcall(function()
					local val = (getgenv and getgenv().script_key) or _G.script_key or shared.script_key or script_key
					if type(val) == "string" then
						tmp = val
					end
				end)
				if tmp == "" then
					pcall(function()
						if type(isfile) == "function" and isfile("AZ_AOTR_v2_key.txt") then
							tmp = (tostring(readfile("AZ_AOTR_v2_key.txt")):gsub("%s", ""))
						end
					end)
				end
				local val = (getgenv and tonumber(getgenv().AZ_AOTR_v2ExecDelay)) or 0
				local text = string.format(
					'            local LOCK = %q\n            local SETTINGS = %q\n            local URL = %q\n            local KEY = %q\n            local FILE = %q\n            local CACHE = %q\n            local DELAY = tonumber(%q) or 0\n            local print = function() end\n            local function log(text)\n                print("[AZ AOTR v2][Auto Execute] " .. text)\n                task.spawn(function()\n                    for i = 1, 10 do\n                        local ok = pcall(function()\n                            game:GetService("StarterGui"):SetCore("SendNotification", { Title = "AZ AOTR v2", Text = "Auto Execute: " .. text, Duration = 6 })\n                        end)\n                        if ok then break end\n                        task.wait(0.5)\n                    end\n                end)\n            end\n            local GENV = (getgenv and getgenv()) or _G\n\n            -- 1) Settings check (file read only, no need to wait for the game)\n            local run = true\n            pcall(function()\n                if type(isfile) == "function" and isfile(SETTINGS) then\n                    local data = game:GetService("HttpService"):JSONDecode(readfile(SETTINGS))\n                    if type(data) == "table" and type(data.Hub) == "table" and data.Hub.AutoExecute == false then run = false end\n                end\n            end)\n            if not run then print("[AZ AOTR v2][Auto Execute] skipped (Auto Execute is off)") return end\n\n            -- 2) Get + compile the script while the game is still loading\n            local compile = loadstring or load\n            local fn, lastErr, source = nil, nil, "none"\n            local function try(src, name)\n                if type(src) == "string" and src ~= "" then\n                    local f, e = compile(src)\n                    if type(f) == "function" then fn, source = f, name return true end\n                    lastErr = tostring(e or src:sub(1, 200))\n                end\n                return false\n            end\n            local function fromFile(path, name)\n                if path ~= "" and type(isfile) == "function" and isfile(path) then\n                    local okf, srcf = pcall(readfile, path)\n                    if okf then return try(srcf, name) end\n                end\n                return false\n            end\n            if not fromFile(FILE, "local file") then fromFile(CACHE, "cache") end\n            if not fn then\n                for i = 1, 4 do\n                    local ok, res = pcall(function() return game:HttpGet(URL .. (URL:find("?", 1, true) and "&" or "?") .. "t=" .. tostring(os.time())) end)\n                    if ok then\n                        if try(res, "download") then break end\n                    else\n                        lastErr = tostring(res)\n                    end\n                    print("[AZ AOTR v2][Auto Execute] download attempt " .. i .. " failed: " .. tostring(lastErr))\n                    task.wait(0.5)\n                end\n            end\n            if not fn then log("could not load the script: " .. tostring(lastErr)) return end\n\n            -- 3) Wait only for what is really needed\n            if not game:IsLoaded() then game.Loaded:Wait() end\n            local Players = game:GetService("Players")\n            while not Players.LocalPlayer do task.wait() end\n            if DELAY > 0 then task.wait(DELAY) end\n\n            local jobKey = tostring(game.JobId)\n            if jobKey == "" then jobKey = "place" .. tostring(game.PlaceId) end\n            if GENV.__AZ_AOTR_v2AutoExec == jobKey then print("[AZ AOTR v2][Auto Execute] duplicate queue ignored") return end\n            GENV.__AZ_AOTR_v2AutoExec = jobKey\n\n            local jobId = tostring(game.JobId)\n            pcall(function()\n                if jobId ~= "" and type(isfile) == "function" and isfile(LOCK) then\n                    local id, t = tostring(readfile(LOCK)):match("^(.-)|(%%d+)$")\n                    if id == jobId and t and os.time() - tonumber(t) < 20 then run = false end\n                end\n            end)\n            if not run then print("[AZ AOTR v2][Auto Execute] skipped (already started in this server)") return end\n            pcall(function()\n                if type(makefolder) == "function" and type(isfolder) == "function" and not isfolder("AZ_AOTR_v2") then makefolder("AZ_AOTR_v2") end\n                writefile(LOCK, jobId .. "|" .. tostring(os.time()))\n            end)\n            if KEY ~= "" then\n                pcall(function() if getgenv then getgenv().script_key = KEY end end)\n                pcall(function() _G.script_key = KEY end)\n                pcall(function() shared.script_key = KEY end)\n                script_key = KEY\n            end\n\n            -- 4) Go\n            local ok, rerr = pcall(fn)\n            log(ok and ("script started (" .. source .. ")") or ("script error: " .. tostring(rerr)))\n        ',
					acc,
					uiKey.Path("AOTR"),
					val4,
					tmp,
					val3,
					(dst and sorted or ""),
					tostring(val)
				)
				local ok, err = pcall(val2, text)
				callback(ok and "queued" or ("queue failed: " .. tostring(err)))
				return ok
			end
			task.spawn(function()
				if val3 ~= "" then
					return
				end
				local copy = (getgenv and getgenv()) or _G
				if copy.AZ_AOTR_v2NoUpdate == true then
					return
				end
				local function cb(key)
					local text, val = tostring(key):match("^(%a*)(%d+)$")
					return text or tostring(key), tonumber(val)
				end
				local node, entry = cb(Hub.BUILD)
				task.wait(4)
				local inst = val4:find("?", 1, true) and "&" or "?"
				local now = val4 .. inst .. "t=" .. tostring(os.time())
				local data = Hub.Fetch(now, 12, { Range = "bytes=0-16000" })
				local out = type(data) == "string" and data:match('SH%.BUILD%s*=%s*"([^"]+)"')
				if not out or out == Hub.BUILD or copy.__AZ_AOTR_v2UpdateTo == out then
					return
				end
				local cur, prev = cb(out)
				local tmp = (cur ~= node) or (prev ~= nil and entry ~= nil and prev > entry)
				if not tmp then
					return
				end
				if type(data) ~= "string" or #data < 100000 then
					data = Hub.Fetch(now, 30)
				end
				if type(data) ~= "string" or #data < 1000 or data:sub(1, 1) == "<" then
					return
				end
				local val = loadstring or load
				local res = type(val) == "function" and val(data)
				if type(res) ~= "function" then
					return
				end
				copy.__AZ_AOTR_v2UpdateTo = out
				Hub.say("New version found (" .. Hub.BUILD .. " -> " .. out .. "), reloading...")
				pcall(function()
					game:GetService("StarterGui"):SetCore(
						"SendNotification",
						{ Title = "AZ AOTR v2", Text = "Updating to " .. out .. "...", Duration = 5 }
					)
				end)
				if dst and type(writefile) == "function" then
					pcall(writefile, sorted, data)
				end
				copy.__AZ_AOTR_v2_Reexec = true
				task.spawn(res)
			end)
			local function step(a)
				if a then
					uiKey.Flush("AOTR")
					update()
				elseif type(clear_teleport_queue) == "function" then
					pcall(clear_teleport_queue)
				end
			end
			if FeatureFlags.AutoExecute then
				update()
			end
			if type(val2) == "function" then
				task.spawn(function()
					while isAlive() do
						task.wait(240)
						if isAlive() and FeatureFlags.AutoExecute then
							pcall(function()
								if type(clear_teleport_queue) == "function" then
									pcall(clear_teleport_queue)
								end
								update()
							end)
						end
					end
				end)
			end
			function val11()
				pcall(function()
					local val = {}
					local body = game:HttpGet(
						"https://games.roblox.com/v1/games/" .. placeId .. "/servers/Public?sortOrder=Asc&limit=100"
					)
					local data = HttpService2:JSONDecode(body)
					if data and data.data then
						for i, v in ipairs(data.data) do
							if type(v) == "table" and v.id ~= game.JobId and v.playing < v.maxPlayers then
								table.insert(val, v.id)
							end
						end
					end
					if #val > 0 then
						pcall(function()
							uiKey.Flush("AOTR")
						end)
						TeleportService:TeleportToPlaceInstance(placeId, val[math.random(1, #val)], LocalPlayer)
					else
						pcall(function()
							uiKey.Flush("AOTR")
						end)
						TeleportService:Teleport(placeId, LocalPlayer)
					end
				end)
			end
			settingsSection = MacUI.Components.Section(Window, { Title = "Settings​", Disclosure = false })
			do
				task.wait()
				advancedTab = settingsSection:Tab({ Title = "Advanced", Icon = handler12("gearshapeFill", "gearshape") })
				local set = advancedTab:PageSection({
					Title = "Advanced Settings",
					Subtitle = "Configure advanced player modifications and tools.",
				})
				local map = set:Form()
				local function handler(src, opts, fn, t, x)
					local res = src:Row()
					res:Left():TitleStack({ Title = opts, Subtitle = fn })
					Widgets.Link(
						res:Right():Toggle({
							Value = FeatureFlags[t],
							ValueChanged = function(key, val)
								FeatureFlags[t] = val and true or false
								if x then
									x(val)
								end
							end,
						}),
						FeatureFlags,
						t
					)
				end
				handler(map, "Infinite Jump", "Allow your character to jump infinitely in the air.", "InfiniteJump")
				handler(map, "Anti-AFK", "Prevent being kicked out of the game due to inactivity.", "AntiAFK")
				handler(map, "Auto Rejoin", "Rejoins the game if you are disconnected.", "AutoRejoin")
				handler(map, "Anti Admin", "Automatically server hop if an admin joins the game.", "AntiAdmin")
				handler(
					map,
					"Auto Execute",
					type(val2) == "function" and "Re-runs the script after you rejoin a server."
						or "Not supported by your executor.",
					"AutoExecute",
					step
				)
				handler(
					map,
					"Auto Hide Menu",
					"Hides the menu on start. Use the logo button or hotkey to open.",
					"AutoHideMenu"
				)
				local text = {}
				do
					local RunService = game:GetService("RunService")
					local val, tmp = nil, nil
					local function cb()
						if val then
							pcall(function()
								val:Destroy()
							end)
							val = nil
						end
					end
					function text.Apply(key)
						if not key then
							cb()
						end
					end
					tmp = RunService.Heartbeat:Connect(function()
						if not isAlive() then
							cb()
							if tmp then
								tmp:Disconnect()
								tmp = nil
							end
							return
						end
						local char = LocalPlayer.Character
						if not (FeatureFlags.CharacterRGB and char) then
							if val then
								cb()
							end
							return
						end
						if not (val and val.Parent and val.Adornee == char) then
							cb()
							local ok, res = pcall(function()
								local highlight = Instance.new("Highlight")
								highlight.Name = "_" .. string.format("%x", math.random(1e8, 1e9))
								highlight.Adornee = char
								highlight.FillTransparency = 1
								highlight.OutlineTransparency = 0
								highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
								highlight.Parent = PlayerGui
								return highlight
							end)
							if ok then
								val = res
							end
						end
						if val then
							val.OutlineColor = Color3.fromHSV((os.clock() * 0.4) % 1, 1, 1)
						end
					end)
				end
				handler(map, "Character [ RGB ]", "Rainbow outline around your character.", "CharacterRGB", text.Apply)
				if isAlive() and not Hub.MenuTouched then
					if FeatureFlags.AutoHideMenu then
						if not Hub.MenuEarlyHidden then
							pcall(function()
								Window.Minimized = true
							end)
						end
					elseif Hub.MenuEarlyHidden then
						pcall(function()
							Window.Minimized = false
						end)
					end
				end
				local Fps = {}
				FarmModule.Fps = Fps
				do
					local RunService = game:GetService("RunService")
					local copy = 240
					local entry =
						{ setfpscap, set_fps_cap, setfps, syn and syn.set_fps_cap, fluxus and fluxus.set_fps_cap }
					local node = { "setfpscap", "set_fps_cap", "setfps", "syn.set_fps_cap", "fluxus.set_fps_cap" }
					local data, inst = nil, nil
					for i = 1, 5 do
						if type(entry[i]) == "function" then
							data, inst = entry[i], node[i]
							break
						end
					end
					Fps.Native = inst
					local function helper()
						return FeatureFlags.EnableFPSLock and true or false
					end
					local function cb()
						return math.clamp(math.floor(tonumber(FeatureFlags.FPSLimit) or 144), 1, 9999)
					end
					Fps.Mode = "off"
					Fps.Measured = 0
					local tbl = { on = helper(), limit = cb() }
					local out = nil
					local function unwatch()
						if out then
							out:Disconnect()
							out = nil
						end
					end
					local function watch(key)
						unwatch()
						local cur = 1 / key
						local now = os.clock()
						local tmp
						tmp = RunService.RenderStepped:Connect(function()
							if not isAlive() then
								tmp:Disconnect()
								return
							end
							local val = now + cur
							while os.clock() < val do
							end
							now = os.clock()
						end)
						out = tmp
					end
					function Fps.Apply()
						local res, val = helper(), cb()
						unwatch()
						if res then
							if data then
								pcall(data, val)
								Fps.Mode = "native"
							elseif val >= 9999 then
								Fps.Mode = "off"
							elseif val <= copy then
								watch(val)
								Fps.Mode = "software"
							else
								Fps.Mode = "unsupported"
							end
						else
							if data then
								pcall(data, 9999)
							end
							Fps.Mode = "off"
						end
						tbl.on, tbl.limit = res, val
					end
					function Fps.Reassert()
						local res, val = helper(), cb()
						if res ~= tbl.on or val ~= tbl.limit then
							Fps.Apply()
						elseif res and Fps.Mode == "native" then
							pcall(data, val)
						end
					end
					local cur, prev = 0, os.clock()
					local tmp
					tmp = RunService.RenderStepped:Connect(function()
						if not isAlive() then
							tmp:Disconnect()
							return
						end
						cur += 1
					end)
					task.spawn(function()
						while isAlive() do
							task.wait(0.5)
							local now = os.clock()
							local val = now - prev
							if val > 0 then
								Fps.Measured = cur / val
							end
							cur, prev = 0, now
							if Fps.OnUpdate then
								pcall(Fps.OnUpdate, Fps.Measured, Fps.Mode, Fps.Native)
							end
						end
					end)
					if helper() then
						Fps.Apply()
					end
				end
				local count = advancedTab:PageSection({ Title = "FPS", Subtitle = "Limit the frame rate of the game." })
				local state = count:Form()
				handler(state, "Enable FPS Lock", "Toggle frame rate limiting on or off.", "EnableFPSLock", function(src)
					Fps.Apply()
				end)
				local ref = state:Row()
				ref:Left():TitleStack({ Title = "FPS Limit Preset", Subtitle = "Choose target frame rate limit." })
				local btn = {
					"15 FPS",
					"30 FPS",
					"60 FPS",
					"120 FPS",
					"144 FPS",
					"240 FPS",
					"500 FPS",
					"1000 FPS",
					"9999 (Unlimited)",
				}
				local frame = { 15, 30, 60, 120, 144, 240, 500, 1000, 9999 }
				local label = table.find(frame, FeatureFlags.FPSLimit) or 5
				local kind = ref:Right():PullDownButton({
					Label = btn[label],
					Options = btn,
					Value = label,
					ValueChanged = function(key, item)
						local val = frame[item]
						FeatureFlags.FPSLimit = val
						key.Label = btn[item]
						if FeatureFlags.EnableFPSLock then
							Fps.Apply()
						end
					end,
				})
				stylePullDown(kind)
				Widgets.Add(function()
					local res = table.find(frame, FeatureFlags.FPSLimit) or 5
					kind.Value = res
					kind.Label = btn[res]
				end)
				local mode = state:Row()
				local flag = mode:Left()
					:TitleStack({ Title = "Current FPS ( -- )", Subtitle = "Live reading, to check the FPS lock." })
				Fps.OnUpdate = function(obj, input, arg)
					local val
					if input == "native" then
						val = "Locked at " .. tostring(FeatureFlags.FPSLimit) .. " FPS using " .. tostring(arg) .. "."
					elseif input == "software" then
						val = "Locked at "
							.. tostring(FeatureFlags.FPSLimit)
							.. " FPS by the built-in limiter (your executor has no FPS cap function)."
					elseif input == "unsupported" then
						val = "Can't lock above 240 FPS: your executor has no FPS cap function."
					else
						val = "Lock is off."
							.. (
								arg and (" Executor supports " .. arg .. ".")
								or " Executor has no FPS cap function (built-in limiter will be used up to 240 FPS)."
							)
					end
					pcall(function()
						flag.Title = "Current FPS ( " .. tostring(math.floor(obj + 0.5)) .. " )"
						flag.Subtitle = val
					end)
				end
				local buf = {}
				FarmModule.MapCleaner = buf
				do
					local list = 6
					local cfg = false
					local function cb()
						local char = LocalPlayer.Character
						local prev = char and char:FindFirstChild("HumanoidRootPart")
						local titans = workspace:FindFirstChild("Titans")
						local rparams = RaycastParams.new()
						rparams.FilterType = Enum.RaycastFilterType.Exclude
						local cur = {}
						if char then
							cur[#cur + 1] = char
						end
						if titans then
							cur[#cur + 1] = titans
						end
						rparams.FilterDescendantsInstances = cur
						local tmp = nil
						local function raycast(key)
							local hit = workspace:Raycast(key, Vector3.new(0, -3000, 0), rparams)
							if hit and (not tmp or hit.Position.Y < tmp) then
								tmp = hit.Position.Y
							end
						end
						if prev then
							raycast(prev.Position)
						end
						if titans then
							local val = 0
							for i, v in ipairs(titans:GetChildren()) do
								local hrp = v:FindFirstChild("HumanoidRootPart")
								if hrp then
									raycast(hrp.Position)
									val += 1
									if val >= 6 then
										break
									end
								end
							end
						end
						return tmp
					end
					function buf.Run()
						if cfg then
							return false, "Already running..."
						end
						cfg = true
						local ok, err, ok2 = pcall(function()
							local entry = cb()
							if not entry then
								return false, "Can't find the ground - stand on the map first"
							end
							local copy = entry + list
							local data = {}
							data[workspace.Terrain] = true
							if workspace.CurrentCamera then
								data[workspace.CurrentCamera] = true
							end
							for entry, slot in ipairs(Players2:GetPlayers()) do
								if slot.Character then
									data[slot.Character] = true
								end
							end
							for entry, node in ipairs({ "Titans", "Debris" }) do
								local child = workspace:FindFirstChild(node)
								if child then
									data[child] = true
								end
							end
							local function isHum(key)
								if data[key] then
									return true
								end
								local name = key.Name
								if name == "Refill" or name == "Spears" then
									return true
								end
								if
									key:IsA("SpawnLocation")
									or key:IsA("ProximityPrompt")
									or key:IsA("ClickDetector")
									or key:IsA("Humanoid")
								then
									return true
								end
								if key:IsA("Model") and key:FindFirstChildOfClass("Humanoid") then
									return true
								end
								return false
							end
							local prev, out = 0, {}
							local function isA(inst)
								prev += 1
								if prev % 1500 == 0 then
									task.wait()
								end
								if isHum(inst) then
									return true
								end
								local cur = false
								if inst:IsA("BasePart") then
									cur = (inst.Position.Y + inst.Size.Y / 2) <= copy
								end
								local children = inst:GetChildren()
								local val, tmp = {}, false
								for k, item in ipairs(children) do
									local res = isA(item)
									val[k] = res
									if res then
										tmp = true
									end
								end
								if not (cur or tmp) then
									return false
								end
								for i, v in ipairs(children) do
									if not val[i] then
										out[#out + 1] = v
									end
								end
								return true
							end
							for item, row in ipairs(workspace:GetChildren()) do
								if not isA(row) then
									out[#out + 1] = row
								end
							end
							for i, k in ipairs(out) do
								pcall(function()
									k:Destroy()
								end)
								if i % 50 == 0 then
									task.wait()
								end
							end
							pcall(function()
								local Lighting = game:GetService("Lighting")
								Lighting.GlobalShadows = false
								for i, v in ipairs(Lighting:GetChildren()) do
									if v:IsA("PostEffect") then
										v.Enabled = false
									end
								end
							end)
							return true,
								("Deleted %d map objects (scanned %d). Rejoin to get the map back."):format(#out, prev)
						end)
						cfg = false
						if not ok then
							return false, "Error: " .. tostring(err)
						end
						return err, ok2
					end
				end
				function FarmModule.DeleteMap()
					task.spawn(function()
						if buf.OnResult then
							buf.OnResult("Deleting the map...")
						end
						local res, val = buf.Run()
						if buf.OnResult then
							buf.OnResult(val or "")
						end
					end)
				end
				task.spawn(function()
					local val, tmp = nil, 0
					while isAlive() do
						task.wait(1)
						if FeatureFlags.AutoDeleteMap and FarmModule.CanUseHere and FarmModule.CanUseHere() then
							val = val or os.clock()
							if os.clock() - val >= 10 and os.clock() - tmp >= 30 then
								tmp = os.clock()
								FarmModule.DeleteMap()
							end
						else
							val = nil
						end
					end
				end)
				local cur = state:Row()
				local tmp = cur:Left():TitleStack({
					Title = "Delete Map",
					Subtitle = "Removes the map on your screen to cut lag. Rejoin to restore.",
				})
				local val
				local res = cur:Right():Button({
					Label = "Delete",
					Callback = function()
						if val then
							val()
						end
					end,
				})
				val = debounce(res, function()
					FarmModule.DeleteMap()
				end)
				buf.OnResult = function(key)
					pcall(function()
						tmp.Subtitle = key
					end)
				end
				handler(state, "Auto Delete Map", "Auto-removes the map in every mission.", "AutoDeleteMap")
			end
			do
				task.wait()
				serverTab = settingsSection:Tab({ Title = "Server", Icon = handler12("globe", "network") })
				local node = serverTab:PageSection({
					Title = "Server Information",
					Subtitle = "Display current server details and identifiers.",
				})
				local inst = node:Form()
				local data = inst:Row()
				data:Left():TitleStack({ Title = "GameId", Subtitle = "The unique ID of this game universe." })
				data:Right():Label({ Text = tostring(game.GameId) })
				local out = inst:Row()
				out:Left()
					:TitleStack({ Title = "PlaceId", Subtitle = "The specific place ID of this server instance." })
				out:Right():Label({ Text = tostring(game.PlaceId) })
				local prev = serverTab:PageSection({
					Title = "Server Actions",
					Subtitle = "Quick tools to copy identifiers or switch servers.",
				})
				local cur = prev:Form()
				local function cb(key, item, obj, input)
					local tmp = key:Row()
					tmp:Left():TitleStack({ Title = item, Subtitle = obj })
					local val
					local res = tmp:Right():Button({
						Label = "Execute",
						Callback = function()
							if val then
								val()
							end
						end,
					})
					val = debounce(res, input)
				end
				cb(cur, "Copy JobId", "Copy current JobId to clipboard for friends to join.", function()
					copyToClipboard(tostring(game.JobId))
				end)
				cb(cur, "Rejoin Server", "Return to the main world.", function()
					pcall(function()
						pcall(function()
							uiKey.Flush("AOTR")
						end)
						if #Players2:GetPlayers() <= 1 then
							LocalPlayer:Kick("\nRejoining...")
							task.wait()
						end
						TeleportService:Teleport(placeId, LocalPlayer)
					end)
				end)
				cb(cur, "Server Hop", "Teleport to a different server to find a new one.", val11)
			end
			task.wait()
			windowsTab = settingsSection:Tab({ Title = "Windows", Icon = handler12("macwindow", "sliderHorizontal3") })
			local buf =
				windowsTab:PageSection({ Title = "Customs Color", Subtitle = "Customize the look of the interface." })
			local list = buf:Form()
			local cfg = list:Row()
			cfg:Left():TitleStack({ Title = "Theme Color", Subtitle = "The whole palette, not just light or dark." })
			val12 = accentList
			local copy = {}
			for child, slot in ipairs(val12) do
				copy[child] = MacUI.Accents[slot]
			end
			local dEFAULTLOOK = ConfigStore.DEFAULT_LOOK.Theme
			tmp2 = "Theme Default"
			tmp3 = table.find(accentList, UiProfile.Theme) and UiProfile.Theme or dEFAULTLOOK
			tmp4 = (UiProfile.Accent == tmp2 or table.find(accentList, UiProfile.Accent)) and UiProfile.Accent or ConfigStore.DEFAULT_LOOK.Accent
			local entry = { "SwitchAccent", "Selection", "SelectionFocused", "Toggle", "Button" }
			local function cb()
				local tmp = MacUI.Accents[tmp3]
				if not tmp then
					return nil
				end
				if tmp4 == tmp2 then
					return tmp
				end
				local macUIAccents = MacUI.Accents[tmp4]
				if not macUIAccents then
					return tmp
				end
				local tbl = { _id = "AZ_AOTR_v2Custom" }
				for item, row in ipairs({ "Dark", "Light" }) do
					local val = {}
					for i, k in pairs(tmp[row] or {}) do
						val[i] = k
					end
					for i, v in ipairs(entry) do
						if macUIAccents[row] and macUIAccents[row][v] ~= nil then
							val[v] = macUIAccents[row][v]
						end
					end
					tbl[row] = val
				end
				MacUI.Accents.AZ_AOTR_v2Custom = tbl
				return tbl
			end
			function tmp5()
				local res = cb()
				if not res then
					return
				end
				pcall(function()
					UI.Accent = res
				end)
				pcall(function()
					if UI.SetTheme then
						UI:SetTheme(res)
					elseif Window.RefreshTheme then
						Window:RefreshTheme()
					end
				end)
				task.spawn(function()
					pcall(function()
						if Window.Maximized then
							Window.Maximized = false
						end
					end)
					for i, v in ipairs({
						data6,
						accountTab,
						autoFarmTab,
						autoQuestTab,
						autoSkillTab,
						lobbyTab,
						progressionTab,
						skillTreesTab,
						perksTab,
						missionsTab,
						waveModeTab,
						raidModeTab,
						webhookTab,
						advancedTab,
						serverTab,
						windowsTab,
						configTab,
						Hub.CursorTab,
					}) do
						if v.Selected then
							v.Selected = false
							task.wait()
							v.Selected = true
							break
						end
					end
				end)
			end
			tmp6 = cfg:Right():PullDownButton({
				Label = tmp3,
				Options = val12,
				Value = table.find(val12, tmp3) or 1,
				ValueChanged = function(key, val)
					if val12[val] and copy[val] then
						tmp3 = val12[val]
						key.Label = val12[val]
						tmp5()
					end
				end,
			})
			stylePullDown(tmp6)
			local node = list:Row()
			node:Left():TitleStack({ Title = "Accent Color", Subtitle = "Changes icons, switches and buttons only." })
			tmp7 = { tmp2 }
			for i, v in ipairs(accentList) do
				table.insert(tmp7, v)
			end
			tmp8 = node:Right():PullDownButton({
				Label = tmp4,
				Options = tmp7,
				Value = table.find(tmp7, tmp4) or 1,
				ValueChanged = function(key, val)
					if tmp7[val] then
						tmp4 = tmp7[val]
						key.Label = tmp7[val]
						tmp5()
					end
				end,
			})
			stylePullDown(tmp8)
			if tmp4 ~= tmp2 then
				tmp5()
			end
			local inst = windowsTab:PageSection({
				Title = "Windows Effects",
				Subtitle = "Manage special visual styles for your script window.",
			})
			local data = inst:Form()
			if type(UiProfile.UIBlur) == "boolean" then
				Window.UIBlur = UiProfile.UIBlur
			end
			if type(UiProfile.Dropshadow) == "boolean" then
				Window.Dropshadow = UiProfile.Dropshadow
			end
			local out = data:Row()
			out:Left()
				:TitleStack({ Title = "Blur Effect", Subtitle = "Enable frosted glass blur effect behind the window." })
			Widgets.Blur = out:Right():Toggle({
				Value = Window.UIBlur,
				ValueChanged = function(key, val)
					Window.UIBlur = val
				end,
			})
			local prev = data:Row()
			prev:Left()
				:TitleStack({ Title = "Shadows Effect", Subtitle = "Enable smooth dropshadow around the script window." })
			Widgets.Shadow = prev:Right():Toggle({
				Value = Window.Dropshadow,
				ValueChanged = function(key, val)
					Window.Dropshadow = val
				end,
			})
			local cur =
				windowsTab:PageSection({ Title = "⌨ Input", Subtitle = "The shortcut that hides and shows the window." })
			local tmp = cur:Form()
			local res = tmp:Row()
			res:Left():TitleStack({ Title = "Minimize Hotkey", Subtitle = "Press to hide or show the window." })
			tmp9 = Enum.KeyCode.LeftAlt
			pcall(function()
				tmp9 = Enum.KeyCode[ConfigStore.DEFAULT_LOOK.Keybind] or Enum.KeyCode.LeftAlt
			end)
			if type(UiProfile.Keybind) == "string" then
				pcall(function()
					local keyCode = Enum.KeyCode[UiProfile.Keybind]
					if keyCode then
						tmp9 = keyCode
					end
				end)
			end
			Widgets.Hotkey = res:Right():KeybindField({
				Value = tmp9,
				ValueChanged = function(key, input)
					tmp9 = input
				end,
				BindPressed = function(key, key, item, obj)
					if not item then
						return
					end
					local val = false
					pcall(function()
						val = game:GetService("UserInputService"):GetFocusedTextBox() ~= nil
					end)
					if obj and val then
						return
					end
					Hub.MenuTouched = true
					Window.Minimized = not Window.Minimized
				end,
			})
		end
		task.spawn(function()
			local val10 = ""
			local val9 = ""
			local val8 = true
			local UserInputService = game:GetService("UserInputService")
			if not UserInputService.TouchEnabled and not val8 then
				return
			end
			local val7 = ""
			do
				local text = tostring(val9 or ""):gsub("%s", "")
				if text ~= "" then
					val7 = text:match("^%d+$") and ("rbxassetid://" .. text) or text
				end
				if
					val7 == ""
					and tostring(val10 or "") ~= ""
					and type(writefile) == "function"
					and (type(getcustomasset) == "function" or type(getsynasset) == "function")
				then
					local val = "AZ_AOTR_v2_logo.png"
					pcall(function()
						local res = Hub.Fetch(val10, 6)
						if type(res) == "string" and #res > 100 then
							writefile(val, res)
						end
					end)
					local ok, res = pcall(function()
						return (getcustomasset or getsynasset)(val)
					end)
					if ok and type(res) == "string" and res ~= "" then
						val7 = res
					end
				end
			end
			if val7 ~= "" then
				pcall(Hub.SetLogo, val7)
			end
			local CoreGui = (type(gethui) == "function" and gethui()) or game:GetService("CoreGui")
			pcall(function()
				local smoothHubToggle = CoreGui:FindFirstChild("AZ_AOTR_v2Toggle")
				if smoothHubToggle then
					smoothHubToggle:Destroy()
				end
			end)
			local gui = Instance.new("ScreenGui")
			gui.Name = "AZ_AOTR_v2Toggle"
			gui.ResetOnSpawn = false
			gui.IgnoreGuiInset = true
			gui.DisplayOrder = 999998
			local ok2 = pcall(function()
				gui.Parent = CoreGui
			end)
			if not ok2 or not gui.Parent then
				gui.Parent = PlayerGui
			end
			local val6 = 6
			local cDGTouchEnabled = UserInputService.TouchEnabled and not UserInputService.MouseEnabled
			local val5 = cDGTouchEnabled and 0.5 or 0.68
			local val4 = cDGTouchEnabled and 300 or 420
			local n4, n5 = math.floor(160 * val5 + 0.5), math.floor(45 * val5 + 0.5)
			local n3 = math.max(4, math.floor(7 * val5 + 0.5))
			local res5 = Color3.fromRGB(255, 142, 8)
			local n2 = math.floor(n5 * 0.74 + 0.5)
			local function scan(class, e, key2)
				local obj = Instance.new(class)
				for i, v in pairs(e) do
					obj[i] = v
				end
				obj.Parent = key2
				return obj
			end
			local function check(d)
				return scan("UICorner", { CornerRadius = UDim.new(0.5, 0) }, d)
			end
			local res4 = scan(
				"Frame",
				{
					Name = "Island",
					AnchorPoint = Vector2.new(0.5, 0),
					Position = UDim2.new(0.5, 0, 0, -60),
					Size = UDim2.fromOffset(12, 12),
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
				},
				gui
			)
			local res3 = scan("UIScale", { Scale = 1 }, res4)
			local res2 = scan(
				"Frame",
				{ Name = "Pill", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0, ZIndex = 2 },
				res4
			)
			check(res2)
			local val3 =
				"iVBORw0KGgoAAAANSUhEUgAAAIAAAACACAYAAADDPmHLAABXWElEQVR42u39eZDl2XXfB37Ouff3e0tmVlXW1t3V3SRArOwmNjVBACQokBTAzQKXMQFSY1LWeByeCGlkOyYcM56YheAoYuT5YzwhWyOPZFK2RhJIGrJIgWNKpAABoImFS3MB2E0sBNgNdFd1177k236/e8+ZP+79vfcyu3rHQop8iMR7mVVdmfm+Z1++R/jzx3N/uAvvQbgfWX/toa3XwAPnkMX+5mvdBaS/Wj7PxzZfzze3/rtzT/P9zh/+NBzD169vbl43J8vr9i58cm3z9QfP44AB8J76dRHf/jflz1F9jsCD8L76flXQHzi3ef8W5xHuPwz6AHi+iXAO7CbCHYf/adsSBBs/FQ89hnNx6/PFBmA9hnO+CsZjGwFpTuLtXeX15Bq+ex7/yP0476rCsCUEfy4Atwf78ON96Lam307Lh9f9VaQDBbDd+vU7KtBnDwO+PyuvbVGerw1fP/r99zd/qBP86gDeDs4V0B1cF7gew8PBRhiOWoa1RXgPPgjBnwvAUeDfs/WePIxwH3JU07uThwHPNxHuKZpuu4hNtrR6hnAKfIb4AtnfhzxHfHQY/KMPaxHtCoA6wbmxZbbHW65ghV/bB1nisoPr8rAwhJtFEJ5OCP5cAAa/DnA/8lw0fTDvgx/fBt3GiFfNPrFA8qiAbQvE2vJ1H56XR8Dfhelq62szmAHScthvbwmAdLiOcW6CdriM8TDFm4BdXeKxwbYF4fgY2xYC+TNt3t+DDFp+O59+VNMHf55fjdjNp4J+smr0AHrKqLfIALR3yM5OeQawDmG6+ZytP7vdQ/ot4KtQaMKlxZnBvK0CoJj2eLyJ3TiNxRZrLmGHhGAf412Y/JkB/D1H3tj7NwHdM0XuQ/S+1vaXITYuAuAzZNByAB8h1iBTQ1NGbwe0Nxth8Fg+1j/u8HoBTLaAb3AWtxGIVIRAWlwSLn0RhqDYvMdVsXiAtVPyjYDFBmvPYzv3Y5Nr+IP7/7YJwNMBfv8R8B9COIfcV0E/GsQdStd2C9jcAakrwd028L4spj076g0ycdRiAXoNcocwAe/L56Me8R7xgDCu3yhVwei3ftYxsDwiCEcfCZcGl4wHwZapAC99EYTlhBwOsLYn39olx0tYC7YDNjn3p90FPEcN38q35b595KiGP0XTa15ukwr+WcgX0BNjhGuQHE27qK8K0NMGyQeoH0fsAPW9CnAsII8q2L5APVTgAU9Iu/Wa0UYQnvLogBbIR+KBiHcZl4iHlsysCEAnWDCyCrbK5JjI40i6tU9uLmHjiB0f/6mzAC74FtgPI7xrS6u/o77+cAH7gSM5+tH8/FBR5lwBfMjNh5zcZ8iJMZLnW9q+i/pyo+3mqBnq9fUoIO4FbFugbQXdHfW0JQCKkJF2eD38lvkZ4oCwJQA99AEn4GK4CqZG7gXTltw7ORg5ZPIqk9uGdNCTR2PS4ArkT412D2A/dCQte4Z8/Gj17XYVuCGY2y7CDAFdfxX1cQHdWsRbZFJ9+xr4EWqOtoZ6FQRztHGUgLiWv+eOkpFYQacBD+W1K+IZIUJjz5KaG95vF4oEI+MimFgRhCykZOQ4ou8DKRi5WZFWgdQk8rwhjVbkcfyTJgAC2JF8/DZR+uJpfPe2KT8K+FCUWWt5zc8HwA+lbUvETiO2LKD7spj5pwA/R9sRah3BWjT2BHfUGrTpUB9tLEGsQmBVEFwRKvBNtQA+gB+BVJ+pr4e3SGvgZ0XzkxXwq+XoEhw0jqpgq4DESJciKV4nxUzulDSPpMEKyJ8o4I+CXs34tglfg/0SyFcPl1q3Ad4usz4d2EOVbSjMWHN70AGylSDPI5KVMGh8FkLsCd6glgjRUZPyeUgEj6jnKgBatb1HUSQIgiGpCkLYcgOaCVlxcRzFRXESEMpzjhgJpMEwBGEhRrvT8ze7yI1V5NOS+UCGgxBIGfrBCoxb0q2ePFqR458Y4N+NvO0+5OAcwjth8YUSrN0ork54qAJ9D2QQOjAr0bmNEKpdtOtbYOdafQO4DNvpWpcQjoEtEZ8iO0vEqKZ4UVK3lJEhNzcpADYQNKNJCA0oHSErIWSCBkISQhCCJwIRpUeRYhkQICMSCtjuKE0VhAq+e800WubBiEAwCChe3i9cRng0PEc8OCRh1TiTccf/LQfOdC3/sxgPI6xCJHrGzNFsqElJUW2G5TkiXzP/PnTVtnz6tmnf9uFPF6QN2gwwAL0N8rrUOgBdo/ZdwLbycYub1wPg6/QNGA3BXlvMfdQCaBZCTAQTgkWiGjEIQTOhF0IIqEDjkd4NUSVaovEt7Xev0AZQR7PjrnQ7c/5KDti84TMKn1GqiCtOBokYPUJkBdh0xv+5DxxbjPmAZv6VZs5nIXims0DXNnR9R+oCqVkUN9B05K++APyk6+2Avx3oQ4n1UES+QA6Z7WrKhyBtu8R6tPLGDtiqArtTBafbFGM8lPRtKMqM+pKnW0cwK4GdOWpaQI+JYCOC9jShJWQjeiaoEl0IAg2B5ajjJea0XctMEjMoYFP9fhDEhwZSZDGZ8b925RXzll8XeDAaVxKoGC4RAywDQemyYLsz/vcpsLcY8wFJfAThCRTBWGbobUXfjFkdcgMz0q3dr6YAbAG/XWffTs2GossA+lMAXx6OyH2JDPXzpy2vAt5sCjED0NtFlzXY23+2lcY1jnpbUjjT6udHBLOi9epE0/LsShQlitH2kYPpnG9rM//+vOX3UuC3g/EFcSKCuFfwHc0FsMW04ycQXnIw4V8H5w8lMTNoBAzFpfb33elUSOMV/2kO7MxH/Bt1PuZwEUMILN3oLNPFQGfQ50gXO1K3JE326G9c/2oEge6y3U49CnwHuq3pa9CrOc+GbgO+jsa3gd7Sct825wPoW+APRZn1j1fM6Br8VhFPNXVLmyjeFYmpRvkjghrRKvgaiAaNKtGEQGbskYPpjLcE568tR/xGF/jtpudxC4y0BG1F60t2IKbMdzt+DOHrDsZ8IMDnySw9EMQwHBfBcdyhV+jHK/56DkznI/5NcH5LlKvZcZxlgL4XVjEXIfBIl5w+rkj9Dn07Jx18xV3AttYfqcI9HfC3a6QMBRcA81JwOQQwMI6I3U7Dx4fLrB5Kxc3r19pamPGEMDy3NYB0tKkRukfUQYMUUx+EYF4sgEQag0aFgDE2YTbqeHPM/NXlmE+kwO/EjidNGBNAqt+vAZ+KMh+t+BGEe2ZjPqDOo2Iklwq+1ExgAN/oxh3/YQ6M5yM+FJ3fI3CDDFlYuNFFo+uEVQMrg94SXY50MRYL0M5JB9OvZBbgrrxv4+sHrV8mtD9A7aVbwF9GkqNdi+QpOsloyAVQz0jvqEv11VOwOToOFaQGISE9iNf5BqcAOZIC9AC2xPo6bbKEJOXvI0jT1wJNX/N0KxbIFYlS0jwRghb/HiQSybTV5Ed3RibMxyveEo2fWLZ8old+NyaueGAXK/+mgaqiIogZi8mKdzncPRvzgWA8LkUoJgaGgAQMA4ekQhr3G/DVeJhMl51RDCyDoVj5PUi1qhhKX8Gp/Ykt9/gVsAAu/A8loOEh5L77y+vZQ+ig9Wkf3db4PhKmhlpT3/DBzNfy6rqBMpRTh9cBOaTBuWpvqulcu1VireXVQaPhyJ816zdLfKjYbVXxoqOWS16vUv1/S5RM40rEaA3m4xVvWoPf8HtNzzWDkQuiilbfrwpqMJ8s+AFX7pqN+aAKTyiIOwFnmNgp4BexXU2W/KgF2vmIDwfnj8jMa3ywJLLC6eiL/yew9Ezngc4iXVrQx0BqAqlbkNr+y24Bngp+dwFZPoLmY0g6g9oYOX4ZzSOkO4WmOWGS0T4ilivgUlKuUUBsXt60BNqk6o9j9c8gfQFTEGjaAp60W/X0QaursGcp/37UmgNrtRwByGhUwGvBxlFRhB4loOIEBJVAlOKbo0GURCtOnib+oho/tmz5WB/4/Zi54cJUBEGKFRNQAc3CYrqs4Ld8MMJFMVoXQi3+gOMYeMQw+smCv2JKnI/5UEh8CcEl0JDoYFNupggvQ6DpqZSZmQAB/KCkxlzZFBu/vOB/AL3v7dXkP4L251CbIDmjJy4j6RjaB8KkR8MKzceLtpuhbS71d1+gqUebYnpVHU2hgOWgjVTgZA1gqaiBNCASanm1ark0m+i+2f6t6xvmPSKG5AxuSKR6XhAUzYqGQPBMwIoLMCFEo0mOROMedd66aPnVFPh8NG4gTFyLtuOoQ/CAmLPYmfPvuHDnbMwHg3AFYWxFwBwv/68KLpg4/WTOj+SIzsd8KDpPCKgJLRnzalmwCr6V32Ft4dvi1kYg6aAIu9VUWb4SAd+25vfn0MHk7xmad6vWD5WpSdHqpubaPkJzRxiaKTaUUKsZrhpb/HK3Ka+iSMxIX58P1dalgl/foLjdcdMiOABB6n8j5b8PJZ1SzYgLwUPRMjeCOlGc6BC8RP4jUbIHgmZGLrRCAR1Fa0AXBPJ4yXeacHo+4oPiXFdlRBGsWg0Ad0SKCC4mS743Kzof82E1rhXjQI/TYawUVihLCywdViSWwIrI0vsaBAa6pqFLPSlkcteUQFC+GuDvz5De0D4S8pIwntSCiqGjMZpWhG3gh6ZJ05Rnb6oPToRtYViDLBtNj9XHJ6sASjF/679n5fOwLRxb3TisuIhQhcVrADqYWO0JEgjuRLcSFLoXl+AlX48OQRTFinCIoGixJtrThMQ9q8h5cXqgpfw7MghqkQAEYTlZ8V25wecjPhIzMw9Ed5IaqzolsMJZ4ixRlhZZkFh6ZkUogmBGl52+SXR5TB8yucnk3ujjlynPf1bwuylxktE8QW2M5hWhnaCpI+SGEFcEadCcCLFBUQKJUJ+1mmMl19elraoDSEMkUIEmNodBjQGSICJIcCAgaRAAQ4IWrcOrK5DyWlOJA8RqPV9LMChSfjaTYgmkGN8gTsRrJTAQpAqOGEomZEeS8pgaI2DsFXipsUmt+AvKYrLi23IkzUf8ekxkjOMCHQG8ZAaGUxPYEltoLu9T1o1r84CMMti41kcCHADtsljDF/eoRZ4HziEL4KjZH8AfLwipmvx8QGiUkJYEU0I80lARCCSiOCqJEGsOXkM1jbGaYqrvG8x1iaDL36qCQC5mPueNK8iDENS0LGw0Tg5V6KxqviHi5Q12L2mgl+8SFAJSGjbiBNMiEFVYA1RLwCaIVCWsgS4poViNZ2R4duKq5ZEcuBEyU4woQvKEiCNE3MHEyASSOBEjWINKQoOU1Jph5mCYRJqUIHA6RtLxFxsE/qTrMGq12EdmD6G9loBv8PkD+HlSgzwlpCkhZ2LsC9CqBNpSXctGTBC0/OiBWld3IeClEOOl360Y4laLKrYBD4NA9af18/WkjaxrBQQvWuebvyfr/6YIluJIrdurV58u5euhxNQED0UQaiwQ18CX5m35M60WrPwuKrKxarYFPENgW2q+Js5JSpqXgJ5Q8/yMS8AQkhixCcQYaA6MUP+Oxoz0ESGvC19yFPH4oqL+jd+X7kKt7r20RPt7hna5mP1UI/yYickJuUTPMQsxCDEFYqimU5QQnGhO40L0QHAjai5vsBsqpcul1WSqWtWKwYyzNudH28+yHWTV9moBfqgLGKKyyTaqc1FAXYoW1yC0WCovWYE7wa1YAahWQsvnXr5rAb4IjdZ/W6X+21BdwFYcoA6uZCB7aQ3HEi+YRFcXwZObz7L2lw7I6YDZy+7IggbNQ8CckUZr6TzW6uhOtYwvKgtwV96DPnAOubFElwntrZj+45fR5Q5xHKqZnxTwTQkpE6MRsxNDIIZIlJ7GAtGEpkxF1bp6ppEh2nailki8mFMI1LoBtqXZvgH56COwEZBDwdZWLOAbIVGpAlY7dToEcwPQXjQ9SNV+8Qr6YBlqxdCrmxCv2UApBYf1vztov61/cqlGyhGyKDkKyaHPRr/oWcw6bs0TN/amzF5/ps9v/7q8886XLF75h1fDb/71f33s4ZNTcpdZiLLwnpUHOhdWyemDkYdiUHxRgV81/f1DSL+7Ab9rSrSfJ8Xnt0pIvgV+JAahEWjoaXIgitAGpQUaMo0lWilRdeNCI6EIjWo1vSXwKdo5NHe85P91dm6dUmGA4PZ0Il+FR0MNwmowtq7VFz9egrlNOqdQLJZXIUAJ689Lxy/gVQisCotV0+8lO1jHMbnmCfVHDOBgZFNb9KSFsewd22uZv/pk8m+/pzvxHee6l9x3qr/r9MTvCpP27KMX87/8331o/7FjU0YZ5mu315T3oDa+hqUjmhfsAsro1mHTX/1+cjRFwnhVo/2D6vMHs78FvkIjSovQEmlxWk+MxGkFRkj9M6UBmlAtwRBkrYcpKmBSfuG1+mC1pFIFAC/vrhxxDoNVsAF4Q7X65er316Ybr9F/iQVCDTfioOlSp3jWMUJ9rj/zxv9LtWRDZlKKXJoNXWZYJJK5LvcaZq/az91bziW+/Z7V6ded6V5x1zSfItgJmlbJCqHhk4/1/7/X/fTpn7/3FI0KXV+D3EMjP+OK+qx+6AsRgDLNo5zbVPrsXGns7N1C+93SzMnHkbwq0b51hNgTk1STn2nEioYTGAUYkRgBI5wxwhhlhDLCGYkxcitCIBBdiFtv5CAEBdwhQKnA+yAE1dir41YQda9WQqoQ6NBMkqqVQyAnaz8dao5RNL50/wr4RdNjtQaRbSsgWy5BSgCrENwtZtOwzOgq4Q6rvZbFq0+l+Zvu6Ptvv7sLrz/dnb1z146h+RixCbhAL1gHednlZrcJn3ys+9UHfu70r7zsbN5XCTcTNbY5augyTvNig8A6uPkAcKNO7wymPx1D8oyQA5qXhDageYSGVdV8iNrTiFbzHxghjOkZu6yBn4gywZmQGWOMgZEoIxeaodhSNU6haNDGpR8GXELppVfRda89dVsHBdUaOGKylYoNo9xD4FefKaY8DqYdiFIAHqaAokv5+ep3iEqtGzhNysR5InQZQ7U73jK//2RavPHOvvv2cz2vP7Ma37GT7yLYDhoirpAE6xRf9S7VJznizV4bfvdR/5/f+gunf+3rd9nDw03zMjI2tI/xMlRJuP2OYXwhvv+Ba8X3Lz+OppeVfD+PkD4Qpg2SdsuGjCkhd8VkBgg5EGMumnwIfGXixlQDE1emZHYwpq5MNDBRZSLY2NHomcachuoGRNZ+uyivFyGokzPDAIXp8Hn5M0dwZ+MWAKQWgqqPXvt/HwBk60OJXt6/WFPUKKUoFEIFHojJ0LlBl0Ch259w65tOpfkbz3Xdt93Vy+tO96NTO2kP9SkiDaaQFFuBe3YhF1M3lIuAZHjcbfR3HpVPfOf7Tn38zj12hHzDPJg4LnVRhPrarW4Uxbp3WPcJtcFfUAywOI90yzLGZePSz++aYvqHlK8dlRJv05Q8ONXxKQmlh05D68bIA2N3ptowdWdXMjtkdlF2JDDF2Ls6J+asIxX2Rg3jUaBpgqmIYrVg4xsTUObknXWpRxwzr0JR/8yLdgzaPyS2yCZZHHpq2+BHNsFdrIWdoKVIFBw0AYtUAA+wOj212RtO2vxNd3X9t53r5TWn+9GxSdpDbIpoXAPeGe7uIqmanQ3gh1YBDY+7UX7zEX3we//5yd89tcMkKNf7HLIaZgHT+juK4r3hjeG0uKcakVQrIPb8BUAeuIYu7of+oTK0uR7dmqL5Bmp76MjRviM0bSn1eihjU6I1v29ogzPCGCNMtLRMdz2xh7NHZE/FdnPW47MV/Mzbb0z3xmH0oS/F/HuXo33uemyuz3UnOeMotKMAjZbVKARzNzd0mKApQlBTqqHkI2wWKrZDQvNqVYacvfTmtZr8Us+vbWIX6B3mCfqEx8Di7NRmb74zL958d5e+9c5e7zvVj6fjfBxsCiFgAknJGRgAX2v4VhRzm0cBP8jHHwmf/Mu/ePIPT4wYR+FaNrJQ0kUylh0TwbIUy9e3mGW8aXDp6jr58vm6gCH1q2Pb+RhioxL5Z6vaX5chc0atRdXQqISkhLYGTDhtbYCMcMYuTAnseGJXhD0ixxT2POupWx3ys99/Y/T2Vy7ux1S+6yUpY7q4uYyLz12PNx98Ml7/7Sdb/YMrYXT+VpjME2OEpo1Kq6VOqyXAw9xxl43G10zAWTsBL4s3W2VkSmahUv7AgM5hlSB1WKss79qx2Wvuzou33N3lN9/Zh1fvd5N2lE+CT5CgZIFOyKbg5iKOiEhYTzE8t1LMAP7H/rh5+Ad/af8LJ0a06sxSWRdJbiSH7A1JIedEFsXwujIWywaxtDi3QCZlwUSec9XP4W3vIVy6H509hC53CWkf3b1F6CNhlIkpEJpM7IUmNMTU0WiglUArPSMaxh6YhMxUYGrGnjTsYRwjc5zAcVGOe+L0zY7w3u+70bzjFfNvTAsR3FxFRcswVi2TJUd0Ra+Lx2bN4lNXmu63n2j5nSdD+/nrcXRpwTQZo6DoKJa8M2xQd3eXo3UhAVcpoxsGdFYAz5k8jizu3rP5a8/0q7ee6/O33NnFV5xI49DkHcTHEKToopPNqjtyVF7c/kUBX+Xjj4w+80P/4sSju2M6zVzLznWJ3MS5SeaWwIFHZjkxF2GBsySwtI7ex6wStQg0DIbac50Iqhu5B1tLmdwBfq2Oak/r4kQuUb9xRPuNSCgfXjLRxoyxKCOMiWd2EHaDsueZUzc74j/9vuvNO161fFWaiUTxEutTcjjP7u4CoqKiYwkyvud42r/nRMf3vexWwmW5XMXF527Ey7/7ZJN/84lWP3Ulto/d1Mm1jolD20akrQUJWc+GwCojqySYkaYNi687ZrPXn+26t57r7Y1n++YbjvcTGjsGPoYIGbxTzA08e9Hs56/hzwj+jspvPNJ+7of/xYmL0xExCDeys5JAh5cPd3oCvQlJtSyHEsmxLo6SS1YgVq3ATWD3+biAh5EFJfjrKKNdJxZI15ZR7X4Y53LUV2VBUmvzxkLtjAlRU6kBuNC6MCYzAaaq7OTEiZsd+t7vu95896uWr0ozNB6mtaO+v1uJn0HCLTnuIojGoLI7bnz3NXd0vOaOBX/1tbIih/nFWZg/dCXe+K0no//OxTZ85moYX5rrZJWYIKXK9or9PHvgbOq+7VznD5ztm3v2+inR9oERlJ6yrxQzA5IHEUSQAfgv54DdAP5vf6n9ox9+//71SUNsxG7krCtgVWcBVp7pXekQkhopO1kj2XusD1gzxixjeAn+5jX40+VzCQLrGtfb/jpy6VIJ/oa16rxAbKcOckakbdC0RBvQypihJAKBEJTouZZ5oRWldUruL5GJZ/aSoT/7/Tfad7zy9uA/w46h6FrZvDj93j13xY2L6kgDo7N7mbPHe77zpZZBlmkVFl+42Vx78GK8tNe6vPGO1Nyx008Jdgpo8QBZsJXg5gjJdQBc1yHCV+QxgP975+Pnf/CX9mcjJTbBrmfXBc4CZYGypAx+rNToDXo3kjhZnGxSMoJesJhrDJAqm1jGr7XPIws4+GzRfl4Cdrkuaozr5G5GfLcMHzR1yyXGGkXHkkqZE4PWfrnQUMagRuJMIkwvLZj8zb+wat7x8oP70izIcwb/aYWimuGnWgkQDUFlJ0Z2Xnmm55VnloP3L0WXVAGX5OuU7CsM+O3A/+T55o9/4BdPdq3TNJFLyXUhmYUIC4Sll6mglTqdhbIskjKpjLeSg2CmmCq2LBPRpkMQGEo4/uwCUJc4FyBcKCvZNkFOHCDdacSvF0HwMnNf1qnKBK3WIQilztJbIgrE2p5oxGk9MBIYmzOZND4xUxH8y/+uPouVKJ2krw3gTwVf5JPnm0d+4P0nszpNE7iYYI4zc2PuDQtgKc7SnQ6h86r9qiQaki+x3rHY4b5TU2SHeY+HMX5zhscG1+fE0vHQ1l7+EDCNyi79tO7Mj7fm9smlsRFSKY5o6d8PPfJSyy/p4Lr+r8okuQbF/av2botIUJEwpIwih+fyvhbgT0U+db599AfffxJ3mjZwLQtzcWZizCXWCD+zpFqAYVUslOHPnJ0sW+ZfFZOmCIG0eAyYTCrN3HMJ/rYpWfJu3eipRApW17Ssr+4gFTKEusKlodbUtUWtdvKktnwdGqR0AUUYu3tzuCzzrABizr8VjwH8P7jQPvoD7z+p7sQRdjWVvt2BGDMXZhKYY2UAFFi50qF0nuhzKL5fjZxiEYLQklfV/2sqPIKyqnHA4tkswHs2JEzr4s8E2Z8hHC9r2Otd+lAYr4ZFyqZO7HpAPaDelZLpMEbtQkRpxGgGa+Am4Xn2Jnod6Z96ISjgqzz0RPvoO99/MrgTG7GrGT0Q4RbOgTsziczNa36fWaF0GujFSKYk8432i+GpIZNK4KdatJ9bhV6WK3Xq6Fl/uocO8+0M5AzpeiFLGmhTfGubllzm+RHEch2hok7D1MlZLaPQsTYoGxFacw9H6cxv9zAHWuHDj08e/r3z8Qu6IySTPz1i4Hg292yQXYk7Kn/4RHz0nb94MprTtMLl7HrLA7fcOfDMjKL5xfQ7S3U6H3w/9EPkr0ZOqbCFqWI6rS6gx+d94RK8PsF1B9eDZ7MAD28WO/urGx6ePEfYg52dzW79sJ/XbBMg1Zk6zVvTO7oeryqjUqWvPgx6CNvtuaeN58ATvOme1ave++md2a9+Zvx43HVJf1JJz9wL4E5pMjZBwiRKGLuHHVs+dD4++s73nwoZ4ki5lIwDUW6JFdMvytyVeeULXeJ0uWXlgd4TvTlZt3y/VN8vGV/V1G8w/0FL/0MXhT84Pkvtf8NhTqVm2a9bN4X4sJAbDqvY26tbueztxVAWOHRgyPKtkagyFxfZzNE9V9ePZ2fSyPhv/cXrr/obv3rykeQ88f2vnt+RZlpINES+toD7UIJQJIqEQC1d29L6MPvc1WbxGxem+WMXGv/gl0ajzpBxAf+WRG5iHOAcOMXvi7HAyvKnC52WzaCEkiwV8FWwbOTgZJ9gkjBdFkGQcWkEhRUup3G6Qikfn23si3Mb/z+MV0Px/0MA6G3l36kNzPW6lq+HLMXzerSq9NjrRI/4ehtWn897LALWZR+1of3p771y1w//4ulHby4l/djr53fleQjB81dPCLYAD6qwBrx3RBa5k9lnrzSLj1+Y5o+eb8MnL8XJhVt6apkJIbLaidwcYdeT6S1RbkEx/VL9vjgLM1ZirDTQmdCZkMikIMXsdwELuVqAgMu8zgW0JQCc93jbFPMflsX8NyefrRD0HbC4VPJ/KCRNPkMsbc2XT+reeagz9tQFxbz+O+K2ntop49vb/2PYY33+6ZeqiHXZdRT2fv6dV+75/v/xzKVk8uiP/4WDe/I8tMGzf7nLsyUGGXoRFMAbkTA0p2DRd2H26UvN4uNPTPPHHm/Dpy7FyRMzPd1lJjEi4wDjhm5nzA1zbnniIKMHEkvAJ5kZzszDOuVbCSyRov1SdgFSMpJorfh15KzkoFiX8SiVLjaVqp8GLAZsYFMLN/H2/mcRgAc+iyz2K4Ey9STKhUrINET8fQUvVW1vN8uZdb+uLOo4olpduG+meLeGoF8QUKoitsrejuOJX/6RK/6t7z178/JCLv6n33ZwxhZxpJZetBBsABcJKmhT53nJhtti1YXZH15pl594cjf9+uNt/IPLYfrkTE+nzKSJyCjCTgu7Do4lE527cNAnZgIzhANRZjgHbhxgRfOdkuubssToEPryTpM815KvYFlJMZI8l6ZPGJG1r8HfCg8B065QyodvwPRRfDgvE5/W/7+78PV1H63A1Pr/iQWyiMg0IilsuHvaEaRuQ7KAFT68YSN3mNyt68tyKNLb6s+/UCHIy+ztWPd/9Ucuylvfe3aVPFz7z95647gt4uT5CEEZHtwGXAvgwcCSgc6Xqzh76GpcfvzCjn3s/Cg8dDlML871TMqMm6Zo+F67HjZ1dxczcZSVq87cmUtmps7MlZkoMzdm4sww5gTmpiylRPwrd1ZB6DP0rqSQSSIkEyzXyL8vEb73ikXBuikWZiXom43xdl7N/8VSEm5O4jz0TKXgdxWyxrUWTAo5Y6q06LZCBlZsxuCrDfBUNzCAn2xr0EIPhfO+XoDgxdV/gyJ5aX5yR0984n958eJr/tHZdGPlV/7WX7qx76tmx/veVZ9eCMzLRnYIioQ6tO054z5fLOLsD662y4+e37OPnW+aP7wappfmekd2xm2E0VMALxZv+C3dJROYA3OMOV7LukN0b6XS58acyFxg6bnU+k1YhUDvmV4jvWeSC8kS5kpyJalh0pagL7Rk7erEU4/PM95kLPQl+NNr5ZRMez8+GT+HZtA2u7bPNmdPmG5GzVNfWa8jpKZ69by1jTOgq8PpMnz7f3WA016sbw6K5IX5sR05+xs/fvFLb/hHZ6ddlsv/j+++3os0J6x7eiHQVkq3Ivvi1iLOPnWlWX70QmufON82n77aTC8vOGFbgB8frVsKTwF825y40A3gu5eAToy5B+Y1up+7M3dnIcoSZYXV/X6lUy/goyR3sivJjRwC2Y1s1dR7j6WWHFbYyvAQ6uWQHUyv4jot94Qa3bzPu+dvJwCbGzqHTqbYzcKgvTwGfn0rBmjXTB1rGhbPGxewNvl5vXg5LGs4pZJrQPZCouocHdJ7QULgfudxv/e3/r3Lj7/un5w+cW2pB//gL18XpTl+VAjcQaL4Zy+PLvzcZ0bLBy+17Weuxum1BfsOo7aBkcKJI4Dn2wF+pNjjwgqt4BsLKRZg4YGFCHMyC2ChsDSpHD+ZpQu9l3CtC0KfheSRFLz4fndypgR/AazvsVC7fqolCxgqf1LvCF0FmkUtQ5wsB6Q+8oyVwO/YvFwzbi9KA4gdyn2bWPfP04byfCgCDS4gPc2bI6WgZyLkuuPel7f2xQftQZE0N7/nVLr737z72vznPzs++b/6pZMrNF3XUSNmm4aTAcTM+z8/Wvzff3P6Db9/Kd7TOydPjBntj2AquDq1age2xUb2TJU+hBWhFG/cWYqwwMqIFloLOqWoszJjRaBzp4Nq7qFXKeZeIkkSOfdkq8MeQ7MnbTV9RDCtZd+wwBahnIwJ0xoI1uNRw01Byrj8bR73I3x2w+Bpu4f59HfYEDEyrlx720xbQKjs18HqLO7a1tbljDKZm11IOAmnE5V827t9L+ARFUlz53V3Le/88LuuXHrfZ9udf/cXTi1xu6STVvIgBA5IkG86tWpaJe9EUHuegD81kMymdBQGj05gJVaaNgQ6cTq3NcVLL5FeoFcvKR7QGyQpWp5EMHWyKkko5aAcyNJj0lfga+Vv2TxV+6/XU3LbtwQf3C9Xw/RpzP/hAKnm/3lUTH4+qH2AmpQMZeBhFTkqkiLrpcuBCRup8/hgXvgtsgx779Ahns2lJFfmbnV631+4EJAWIm+4t7v7f/rha4//q0fakz/wCyd769OFMGkkGx4UvBPe/tLu1H/2wPxLF2esXBF9EX7IlSxCxqprM/LafzsJI1egs1MCOaB3J7uXCH9QDgmYOTkHck513LvFNGMpknW0afkObkBulMKPduWEnOzUO4I3N9dEed+zNIPuO19n/uvs/8nyWu0myrSY/wmbqxd1g664gYzEmgHk7QJP3dWRgfPWyUKVeGe109Brg7YTEZ1E0TYKTRDRUig0F3IRkENC8kxIRXHSQsLbXr582f/4l288/sEvNWff/r5TcmvuT4ZpkGS45OxR2Pm/fufNO3/me25eSJkbS5D45ZhM8a3AVzbLKUPzRpQsXuleBDPDrP55plhJyZjkAr4Ynn1L+7WWesvkmumiTP3IuAiALvHYltuBUK6IPnge577y+eH6+3veI3wYeaAhzBu0fxLN96JZ0NFNtFfCdITaCvUdVIyQl2VF2gpvXiAQMSJaOn11GGTo+DWUvcCyBk7d/hUajBEiNg1+9fJB6HIO18XyqlVZSUydRJDGTYOpNiLaiEgTREIQMagzXLeP8MXJfdBXnuv27hnLE//gDyZ3ffCLo+4HXrq8tbvLLq5Czm5Jm1ef64698yWrKx98pF1cWOjuNPKC2s0uxQpIIaLrKVW7NDB9iNObkSTQI8UFmJEEerHq/5WkJT7KJBKBnMu/2auTPWBphYUpWVOJqXSJLSMWl1hj2M2vw+RxCI/jo7vw3YRfuFVF8zuO+rafdH3gHGGge+lA1+SOGV12xGH+P+8Q4gExCU0QmmBEi8RGaXOhT21xRoS6AeRMxJi6sCOBHc/sAcdQjgEngnFi4ewvEnsRdlsl7TSW91r6M1PrTk9c7t7pl3ftWnvvnq3OTdPo7I74ftvFE1M/jugkr7JvX9047N3ARAlT6376N3cu/Ce/duyeb9zP1//Jv3N9/vITfkpymigm5kKYBvqOS/+bXzmxeP8ft3efnBA889wj1JL+LVHm7qXAI7Xo48pMfDPeJcocZeEwJ9fAUOq0TygDH97TudGFSO+BzroyABqU1Bs5On2qt4FiJi8Ea+ek2RmSLvH1qbite4G8C0PEwyH//2HCuT0kTZD+EpLPIWbIiRW6WhJHLdEWhfRhVE+jDMcTRAgBIoloEDAaiZUxK9PiZSNYtHy40YiXOYDh80aJOy3NODCOgZ3sMp5lmT4x173PXw97v3Op2f/IF9tjv/T50bGf/+xk8o8fnjQ//fCu/M6T7fXvf+li1Ux0N3VlUe92zSN1c8sxPvCSVTs2eewDj43v/JlPTRvzcOkvfsP8eO5VokLuzGMTdn7w1bMwRS7860fbUWxoI89RCAqxQEBAdV3jyBgmofh9Ya3dfcmASjAsxVoMsVGSQMJIRJIKuc9l88dDiQPq8Ge2jOmoxAGZcidwNcXDLTyO8dEOHvbgk1/AuYTznXJkJOw9CBc2pM7bwx+H7t7W6R8LdQRs9RSKUgm1WrgmcNhkAEMo4FI+stcYAKHzzCpnlhlmZnTqEB2fCL4b8RMNfnIMJyeE4yPaUcOuCvv/6tH23u/8+VP+yGV9LE7x7CXavN0MoOfknpvp33jdbHo82sFows7PfbrZf+JafDJOlWzuQUVs1bt3Yfd/+5Zb9/yzd1672GJXDwxpQqUGK7Rhw+/hT4kZBRFj4s4UYVLX30dUXgSvXAKVZkZ1K06qU7EmdcV7PeFTr4KJ4bKsY16KaVO7fv0m+Ls+qYekj+Hh5FbwV7D2w5C4Cw8jDzywlfvX8a+B9cPb2vptSvQ/nEdbj39RyR9jPYi0xfC5volzWBjMapCDkV2LENSe9xJlYU52CoWaOZLLxxAE4pUAYr/BH5vHO/7SPzu9+8E/Gj8adugIke18f/1tQxAJ3eKvf+hE+OKBHnvpKD15fqbHfuiXTo2v3eJSmETJhquKSE6eZ9K89SWrl/zaj11ZvuZkevzinNW1JXatEw4SsqIEuqLCMFwaxAmCq4BYWXwRYYIyJtdBWCkkWKKV8m5oh9cqad4EkLZe9ZZa8g2l1duPS2C4TE8d+hgif84Dj5Tgby1iupmeCuvU7ww6mP/ZdYKfQlKL0iNRCpt3jgXgxiq/XyJ6QCUQzAk0RPoy+i2xTP+GIQC0EgBCnQX0zde8BojDHn6dFyxbgPW6xjMZXCv8wO7K5L2fnoxalwtv/vplI9qMcso+7OaZg7Zu//j39i7+vd+fNn/37beu/JffcxDG7hfe+5nxXR99fHzw77/64EDbuGd9dlERFcgd7O3I3o+/cu5vvrO7/C3n7MYrT/Q3Tk7kYKQ+S1n7eU+adTDv0UUW6deCgYoz0lBCTYHklIBQnOROr1rdQAkOE5AI9KYkz2TNJQDECmNYsmL+XchhRLYVpglbjrAYyc0tbDXF9fIR8z/B+Bs47/mpTZZ09N2cPVTCMrtZTrXsGdp53fTp6gII5ZSKNoVPx72QN6Z+vTZdpoFZ38VRCWtGT9W6z++V10cEl1Iu2qSGVt0CtPIc9hcMRA3fHzP5W5/Y+bqHr4TH/5t33FiFSTyVF7mMfatA72lhOvv9H788umO/u4eu1f/4LbdOTKM//jc/vHf3D/2L00/+4g9fuaKj5pStStk4KNgio40ef9vLuuNv8yW4J9CEsVz1IV9ZyM3HDyKP3grdH98M4Qs3oj92K7RPzDRcX+lotsJXRhNhstewcmeJbOhlPFRCSl1HDIjirngOeLCy6x/AyfVaaFN6/dLicqu4AAXXbfN/HuckPPxQTcLfdSRN3i793vhkMUP5JmJnSuTf2ab7N+z+p+GMSkKaiORCdhgCZR8QWZu1gTtP3covqYU2XUmFiMl9S79lfRXDvJQ2sxetic8x+Jac4fSE8ItfGH/d5/6HeOFn33nt/B3H5JwtC6sU0P5Hr7v+SoiSF0qgc8th/B++cXbnTiuP/we/unvnX/3l/Rv/33devSlNc4zUexntAk+G9TiUHUQViaIyHjVwbuyc2+944/qmk/YYvaXQXV8xvzBv0xMLVr/yyM7sn/xBM9ppabOW8fiBjUQN9SNzTGKlEJZCORglXuOOvq561YXPIfeXOX5tD9clrHP/qzj3l/bvU8rm8B7lfuS+OSEfIP2TaL6v5P7NDM0NOon1JOq45P5mhOgEa4q7C0pjhcSwbP5ozffLoGfrQqOFPbswgUFLpkUYofXzsiBS6gKlPtAMf1+eJ5WNOexE58Iy7P3ThyfpW87mi/ee7HctiwpgWcSzexhYONywpOG193bTbzmdH/u/fGzn5JdutDffed+BuTdjsTJZVMn+ZZhrEyrxgDlWhKMeq1CVrFHQkQSmkxF7Z6fp+Dec9pNnxr78mT8Y9bvB3FVWYrVUPJSOpdQIXIobwMnlRCSZ4g6MSO4pk7+dYqEpPYDsWLso5r8RrLlcSr+7+/iFL5TS79Gpa33K6Hdt/e7Pyu2e7eDPhktaNWhpCl17MC8mPwTUmroBNGi9bPy6K0FCjREKuVKkPDdeBWigYBlIluR5zgpuZu2FHcUTuv+Dv3Di1K98bvqEtnjeDCbKVnJA8EyeSfPdr5p/3YfedfWJn/306Nj/6QMnbsgoHWQNT5NWrIfZREVK76MGgYLhlqHPbqvk/TJbTuaLzlFlVIW+cV3Tz5TRODsSLA+XQ2rgJ6EMdK4JH1L98xbX8cb8c/45DtNsb/4sU3mzU1eKPymXK9nZyq3cUV8PKfkm4h+EwR31XK9mUreAtLB7yobZqzFKzo8UzRdoUVqxdVWwWIAXqP11xdOH/fxG4AB2P/ilnabkEE8/ZRrEyDONb/765Us/8qNXb/7Xvz/d/9u/duxmmNgqS5Dn25WQYSdRRLSskIsIUYQRokMdJLpXhRkU8ojID/eCB5cgVsHfSv9mgPal7Qtl4nco/e6+8ulL2vq2+za5P0A6U1i/0tWS+k28HnWIm6se7mUFfAj+otc7OvWWjodyUMG9nFMz1hnAiJ6RljRoRKF+m5AZ+8APKEwQJjhTMUbPNixaGD1KU0e1MIHPDLm6gusrlipcfcuZ9KXvfcl8hYVnnQsLYqS5yhvuXt31Wz9+9dZ/9Ts7o//q43tXwzR1ScKLmFUY+mKIQuvQeD04UUmotAjLlmXyDdtXCY/xbmAt2n7MK/XbDVinf5S+PwAfrrn/bZZu4sD60V+tlb9QWb/qrF+2Ev23uWQCTQ0CJZbdP68VQZFyMVOEkFMlfy65bivleSS5loVDAdqFqRhTN6ZCnTIQpjg7Ugik5GkAp56KoXdktSFpWp6Z2uyNd+TFW+7q+7fcudL7TnXjvakdJ/sufUnrnr2L6KQ58qoz3bnf/IlL59/63jP92XF+/MfeML83zTS+sNX1UkOMYg4EwRp3DVKo47WSXZcbP1Qesu3fO+Cea4NZQRp8BR67rQDQNv9NuFmif4CPPNPvur33l/pq8ivxwySjqanDHlrXvjvC0PkLiSAD6E6MwzM0uS5+qtO6MpbMmMyYwMSFHVd2JLPjzo7ALoEpsIuxIyUYrD2V4rMRpHL2yCpBTtgosrhzx2avuTst3nJ3l990Rwqv3u8mo1EqJE0aC5VqEjzn57UmEBXy3Ln3RD732z9x8cm3v+/sahT9yR9+zfxcOlCivpC5BaFRMRHEVYOkAn7dp1ibiEPDcYUb1L2vcYDgfY/HmgGs/+W69KF3l7m/wfxPrtUM4Ol+z8V+3fu/iXCmymolfrC4Wfb0XJk/AhINzVovYnQEjeXQgyWiGI2Ven+rxc8Xrc+MXZmK1oZQZhdnFymcgMCuGFOFIDUZyiArg1VP4eyJLO49lmevPZNXb72ry998Vx9ffryfaJPP4DZBYhkz6QPZvLJy5RLAvwC4gkJeOGeO+R0f+NFL137on5+6uTvyi+94xfKONBN/IUIQNfvAFr4JIGs6fHQ0XgvdrQS8FzzkCmTcAr4ufqyHbi4Cl56mJfp0FqC/upn6OZGRpaLTUMe+pZj/VGKkEuxFVK1SoJbD5oXAWYluNDXVK35eGEtmQgF/x4VdyewCeyi7UdnFOSbONCksMqx6AaPfGzF/xfE0/wt39KtvO5f8gbN9c+9eNyX6iaeQNBlfEZKmoJDn5md22P+X77os/94vnXr85Ch3D3x9vjfdco/heXwDF9roHqSeia8LtPhhZycDVymQtWj/9ti8RJy+kj7OQI/jer1mAMeKJWiqkDz4IHAX/nQ2IB5l+86G+BTJN1CfIKOMpnZD/BRLDBCV9QWNKIHo5XJ2G4zGwybA88xEYMoG/D2cPQ12LLnuL1bs9UZQWJ0YM3/16bT4ljv71bfe1cnrznbt2WmeErxw9hAqjarja5Imtnj3vjK7YOtp44me+Ll3Xpb/5IMnPvsfx4P42rvzXflW8hCe6/d1xGU4RbeehbZBTBW3XGYQN/ksNNUCSFfNfijEz+IlCzg4uH2qNLmGcxfOe3B+6hligOFxYoGkY5X8oUb9uV73agKSE2Kh3PCRFUFi2ezFidSav0Va8coDbEzUmZqwI8quVCbQEDl+q9PjJ0e2euPZfPCmu7r+zXcmfc2pbnRsmndRO7umUc1a5pzta0vhEhSxRfadcTz+d99x7Rv/9seOf34SDkavuLM5aQdpq533TDkAKB5Ua2Qv6w9jILK24vexMjkVFaeveX+NB4YUkAyacJngehW/dhyPTwLnoX0Lvr3Y+7Quadv805QawMTRvFOrWs16zEujEnKzuaErXrj/ZLieqbSulfLdCwE0wq4ouySO4ezFaCcuLfX4X3v16urfftv16SjYfjkVGUKZn1Fyx4ZG9WvM2fOUNbRl8vEo7P7nb7n1qn/4qd2Hp83B6twxvYvuWfYQZV3t1roDb7X3MZS/fbgDVHmNnTL+5bRFQHpKL0DAlz3EFmdVAkAZ19WLY2XxA+DB8+vv8/S/06G271XUpqjVu72to76ohZ+mUr6kWuypaZ86kb7ktWg5hYYykcxUhB0COzh7OLuxseOXF3riJ161uvJfvv3qmVET7vRed/JSQ56bW5fcLZf6spYCyteSs+eZdhEnjY//o9fcuu/iLF6y7J3rc0gwy+0YFSlDolLWZ/IgDHVOstDZayV4rKmd5FIBZFXNf20BS1tn+6Zb7d9S3X1uv88w83+SuvS52lC+rD9q/u+16WNDzg8NRitOS6hkT8LEE1P34vPd2XNjt4kcv7zQE3/lld3lv/OOa2dJYS8vOhfsEOB/QikeniIE3mUa9fEb7upfq9lbeY5VQlFXobaCpR6EogqD12FRyn5frm6gMP5WCxHL7JA0Bfh5X0ifrl0rGUC4Wer/k3PPnP6tf5fB/PfV3+8A3pSjzd6Xun/ua71fCNHRet8vWr3pU8u3Y5SxZ6biTCWU/F4yu03k2MUFJ370Fd2Vv/s9V8+SdM/65EH/VOD9NJVjKfa5s+flmBRXEXp3ehH6YTxsq/NpEspY1zAJrHXnX0dl9Vua+jEcfrhRyJ+H2f/1N3uoBoDPQLuzDl18Wf19JX0aRcRHaJMITT2TZrXQY1X7pRxvaGsJd+xetV9LoceNnSayd2nB8Xe/srv6977n2hlyAV//FIO/PWf4vH4LX3cTO/fC7yNO72UwpCyCVGsgudC9pzoHIKva9pVC+bZ2A+P6UTl/Do1+P5e6xJr0oUXYLetfXqlezFAZFxLoUK940hDcSn1/PfkrjEWYkJiiTBF2MHZaZe+JJcfe/arl9f/Pd9+4kyzHrPsTAL6XU0LUq01fvTijjhI4K9RWiK4wOtHa/s2V8IG6AyA1NpDC+R8SLqPC+xNTLQFfwYOW6x/h2Cb/Pzr794wWwOvQ53RVTP663bv12oxopc5f5vv7etmrmn6sNHDK2gjTVth9csnuj7yiv/n3v9bgO25eWLnMBUIQHUXRSVk8cZQ6a/isiyYv5mEu7LSiKszxMvo97ANKHQdzJw+UbwKmsboFw/u6ADIEfwvB4gns2u3y/4eHhZRnblyojZFjoxr8DZx//ZHgr0FDRLUcbyza77RWTroNOf8YLTd/GmzniTk7P/Tyfvbffve1u7/q4G8DjkAsgIcJ6Ng7gl+/cEOf+MJlfdwyV6W1RRiZh4mKtlFEy03WMnzq/vR1tOcDvqKt+ScutI/fXJFCZA6V7LFMRPeu9CIkrRmCOjlRyZ4Ek3HdAkob/y+rWgc4dmTx877n6AIAfFQOm9mNUgUcZ+htczgpCMFyKfWq1KJPafSMTBl7YgyljTsSmz5xoJMfekW//Iffc+VlmO59xcEvJwSAysrViGigZli+Ivn88evN/MGLk/6j5xt58GLTfuF62EkZvXPXFt94Kl9+4x1dfuBsF159MrX7Uxtr45NSfYzrWL30F7wcgeC5u47C/4t8/Avtp3/8Xx6/NW3pET0QY+n1xDtOJ17WwKUSPrrUHUDBQsY1lq1fC3ULOGBhXApEutgA/uD5Zw/+1gKwP0OWqWr+8c3Id6N19q9Fvcykhjgql7KG4E9Kq7f1zJjIeBRtcuGmjn7gZV3/M9979dXwlQH/KSRNAysXCdyW9Dr/o2vN4reenPYfv9DK7z4Zxl+6FY7NeiYqxFGENpS9/4sL3X3sUeWXP9+gsrM6MWbx9cfz/HWn8/VvubPz15/pmpceT6PY2DRgYzQoFiBT8jQr463haWKJgfn7wS+GP/p3f+nkwbSBoNzMiTlUyndnpULnSu+B3nuShLJa5n3ZA+ybkhouGzzWaSBd4NcHMohVTf+uPXvx53AQuCgVwN1dWM3rmndbBz4D0idCU48fWmkAxWHDByrlu9COgo0vzLR55zes7L//vmuvUtE9W7148J/K2VNJmgqFi+G27Low/9zlgXevDZ+8FMcXDvTEMjEJoZyLaQOcDIN7qDsFdZy8jSBl+HyUnNEfXg0nfv9S4L//gzaPIsuzU1u86lS++s1n+vzAXb1808nUnJ6miY58Aj566qkYdxEwg7gb5dNP6Of/F+8/fa2NeIhcs8SBFDqYBbBc3/aNdOqkVFbms0OOwyEs2SKA6PFFg7XbpI+V9mVd/lV5ji5gHzgAqwUg2jq60JcAMNamj5b7vkEyjclm0ZOedtQwenyu8Qe+fsU/+v7r36Sqx14w+DVCdy89XA1awFGjtEpkMV+E+UPXRstPXGjs4xea+PCVOH5ypqdSpWEbBZg0sNMMB6MK4Lc7mO2wqeHUmayJwlRBWoLBzrVOd37tMeUDjzQI9HsjFvfu5sVrTudb33JXZ28408eXHe/Hk7GNg7Aua2uj/PEl/vidv3D6ogvaRruas95S58ADM3y9D7haU74neg2FBkacnJycd8gxYasDPIY6Cu4b0ke9ehvz/1PP0QLkeckAvCusn6MeSSUmEMmlFkBGCSUT0EL2HDUQLdGM1drHZqo/9PKO/+57rj+gqseHefrnDbgKGrX4bzXAe8zm12dx/snLo+7jFxr/jSea5rNXw+TyQs8eJWlSNtfBzPDM5nbgpveGoZvpGa/5fL0frL6hsdPahJUAMg0mu0EFiBmOfeFmOPbpq4Gf/UybWmV5emKzV5yyi998tu+++Y7E60/3uwfJF3/5n596fGHEScvVbHpLnFuuHLgUATBnGYWVKZ1m+rX2Z5KVq+HmXSkOaS0KLQRrw4b0MRzDd+4ti5/Ppfp3226gdZXo0crVjz4j3qJ0aKDO9Od6IzcSPBPH0ZrHbqn/8MtX+g+/5/pbQ9ATtnwW8AdWzTpsr1FE4xCwWUdm/sTNMP/9K9PVRx9v+K0n2vbz18POjSWnXGjbWHx3IWlyHMnm5tnVcpkhSSi5BARbpVYnr49GGla3PIsQeLV6w9lYqeBXRtOy56DltGyt/4wijGMZ4zXgVq/+0ce1+dAXY7bM7NSYi6KsVo5MW7uWk84UDlw5cAoLqDuLICwsFv5fd7pAZQIL5eiTrsoiaFgdDv5iKCwgA+vXWvvP47z7uc+slSygreFLW96yqg0bvp+wdUq9jnyPG+IjNzS/62WL5me+98Y7Qoj7tuyeCv4W4EOEvg7YsCVJ51+8GuYPXpz0v36+0d99Mo4euRl3DzrOihDbCO1A0iTlNp45liAhUoAWLetUXoH3ukZVWDhMHKv19uGipg2tObd6iErr722VzrqOaq2tgWwo8Fw3VDigjpCDY3ux8vkE+pTpXViOhVnqdSEwN2UmwtwLVdxMvFDCmdCR6XB6D2V1LDs5Lsm9FvC7MTnkevAB7PqyBH8D5euhxc+feh4WwEe1/5+r/w+IJGjyhvHbFVFbvyFMYo6P3Az9u1+5Ov7T333znSHGkyw6UxUtEXoBPASFRiUEL/Tebovch9nnLsflbz856T96odXfvxTHj98Kx+c9E1XiKECr+IkRCbFFmT8hp03TJFXpGfxkcgrlyrrDppVUoXTdTGoxxb20VWXoxXu9nTNUduvBWN+cox8YTXV7udXLAGeZ3Ckkl1a3mQrfUWX4EisEUBLKjR9xFp6Za7npt8jOkoZV7FilkgUky6RYfv6UlBx6ct+SB8rXRcImCRs4/1qw9i78wYeq+X+eUdehgRDvK9FTQmT7zPjA+2swaQifux5WP/6NyxP/4Ltv/mgQPZ3mXRaVEETRVsuQsyUwn686v/XZ683Bbzy503/0fKOfKhH6dJnZj5uULJ9sbO5oMsi4WR1CLqbbt0y6r017GsCufDp53VSpnTUfGDqsRNEMY9ZbbdYqCIdW2MW2xrSGKV0rum66uVIvhlsRKGOwMkUg1yvvRIYTb0tgqVL4/rOwomEVy47gypw+1t5AzqTck+Oocv4rpjNscQprV+Tr/WHC57X2P0Qla38+AnCDNenj0Ud/REKmTdaHLob5X33N4vjff8fBXwtNc5aUiHujUHTUZrOFXPvsjeb6J85P579+vvFPXW7bJ2fsdM5OE2gnAZm2pF3hunuJ2cyx5Gpe26G42rpFOnzIBnBfJ13rbduhnZprCTV7ERxj0Pyh1z7s3sCGqdQPCfuGt7i4AhHWgoDkQxlEmdj19T5/IXYq9C69WOX7Kzy/Ky/3fVYoXQisci4FoM7pY6Azp89KConMlCSG9S05HGBhF9M5FmfPoP3ven7m/7AF2Kk6dtt5KLyVJJ+9Epf/hzctvuG/+I5b/zlxdIzF/OZBipf+6Al98uNP7Fz7tS+1q9+70sYnbzE1Y3ccmYwj8XhLErhV6MHK6qTVN2590dsqSFWDpQA1gGs+aHrVsmoV1ivTQ96M1L66VJa32lQRLZM2Lpvz8WvG0mdbPhsKPHboay51cGOL7TTX3d2EkbKR1Err14UubC58dDnRudL1UjTfquaHRM5NoXvpjRwXhQF8Ear218i/OY81Lzmi/e9+/gsLh1yANJur0h3r4MhDgmsp9v/BNy2P/R+/5eDtf3hl9NGPfkm/8KELZw4+/sXIkzOmEji2E9mbjmjO7AFuS0v0jmo2whYz+IaooDJhoGvGUGMI1gYw2QCMbWn+lhCIkCs1WyESq9qoYOZl0mYN/HA63taMpdzmTp3fdkZ/++e3w3S3WLUAGyHIWhg+ezWSCSkXXp+OVLp/rvSW6CWRckMflJwbejVyL+RgFfy9Av4txULA4iUsHCt1/7X2v/uF9Ss2AjADdrd+T6sDiHXuISj+xXnTvfnnzvzjT59H4g4njo84cbxl795doivZS2BjfaIR0UisK0+btedt01vT/wKQbJnrwY9LrjRp9U0dTLuUUztJwtr3Z5WSHQzpnudNK9W2OYkr7QpexMfKxp8HwLSKlK5BZvvzddDn6/TRtcQSZlLjAMGo17u8ui0Lhd+fTEqZPlQGUPdC/5obUkikXIifcz8ix46sC0x28WjkePOw6R8In+ra9/P2/WsBGIYJpa0XaaTOn42qxqSSNo0UfvdC6MZKc99d7GQhmpNy2dsoCZfWt01JlRwqomVUUtZZ4Ub7hpk335qJkxIXZKm8ee4bC2BaePW8jo+6lMYJkK1kBCZe++nlv3EfeutD5J83WUAuZE6O4Eb9LtSvGZuS0Bbow6Jm9jLAOezteS3ZarVENpxv9cLwkUO564OSOidrIlkNaEMiZyWFQOplA37YxZaZPL5JvnEa0y/hzc1i+td5/z7wUy+8W7mxAHOQvQJ6l0G74vtzi5GxINjeCEuZvCr+K6AEL5Gu0iP1zcyV9LCj7LSrQLt9z6muNG2Dv2YMF6ksooVNNNez02uzvvaxUhg32bIKUkrxNlzRkCHyHygqhxk7avRetVuGeKBWJsnVHVagt39ur0sbWmIHF8dzFeZ6pdtyKAKca0+/pwp0ZfqOQkqBHJ3cV3cR+o3Z3wa/uUy+frL4/Qg2fkkJ/B5+CHux2r8WABmX8eL1Lzr0nbcGErNj0qw1LFcAUuW2CVrmCLwOvXQ5sIiZu0cd9/eB33apNYbB/Fa90uqHvQRChbvWSxVMKjnoMBI55P0SSOR1elh+liFd1PJ31fAhLsDwPJh+3aoDDOzlugE/h9JtI5etHGQtsAw/+RBLZCuDGsP3SGBNxuhxGZM9VStWBCCbF8uAkWNT6vyxlHhzPylU74c0vyVdP1mIngeuv0P7fg/hL0b7D1kAbQszldRMW0bVXFbNIdbgPZRBBfK60pYq07V4i2hP3wcsGi+ddHxrr3yiD8yD04qVDa4tIcCc3oSugYk6nhuWFKJeW+fwVbtleDMTyYWuRvybGkH9PFOLP457KHRr6xQQ8FC1fHtBI9WtjYynQUhyBd0qJ48WqjZy/R3qf++DZREsNWWAo6PU7Ynkpp5xV8FCj6XK8hmE3K2wMKqpnpZcP1ox+7XVa08hehxM/3twfurF3UuMN1f4ZGuOTJsKeleCntSsjwysmypWTXQNuFIJrYgE5n0kxswrph1v6QMfXgUeV2PXyvEjQWscoKCwSi3WJr5xvOL+bsQvp0Cnhcis+Pw6GFHPo3WuzDTUWp/Su2NKCarw4i6Q4rIy67k6D16XLLQuU3pZt7ZitokV8GRlwMJrpC+Ke1MFBDwankJNYRPulZu/N1xZF4S8SZXCvSuCEYsrMPUCdIS86rC4W+hdVfHlhNyuSsB34zQWbsfyeX5L+9/94o9lRgDt6r5ZwhctxKb6xQxNrQZlw6MX1iodzPFWoUZh3hs70XnlZMVbUsMHliO+GDK7BJaybW9KXr3qBWk6XjPueN0q8v4+ckWN1ksNKkuu/LdGlwXxwP6049sdvrCMfFJziUFyqFM0UvzqUJVzWxd+TKxqatjSWC93dqC0i+sqFmlwfVrXtPrNuhYBt8rSUVe3zXIRDAl1glcwT+VKp2S8F0wnRbPDuJA6W8bDGAsHWL3onds5+eYK19OYPhv4PyUv+sJKyQImZaJU2AQ/sizmv6+7aK3VHbW0rp2blBw7awlulp2yH41XT5a8JTX8SjfiCyGzh7DanpSpVKtdduKo5zWjjteuWv551/CkZsbASmVNIulaLmK7CfdOl7xDE6tVy68GwT2wIqwnai0oKTlZ+2IFYrUCbjUQbNYkL74NKH35vb1qN3UXn4B7t+kXOMVqRKvvzbCuncvMvlixNH2xjq6VyLFRTDO+6rDcViLHjAfHFpMSN4SE3VJMT+PxWjnu8PTg82WbW40na9FnPsLbtEkFAUZW9tGI5SJerOtKWcsPD7g4yx7uiJlvmqx4cw78T13L50gcc2E11JNqCqgqrJIxHmVeM+p43arhn/WRCyEx8XJlo1wSKSygvZfpq6/fWfBdatyaj/i7NaqXekEzidNnIafCqW1e3QAJ83pMyYBQiLwQ26SENeQsZd2Ahw76gLf1uVbFykbOECPFemvH8T7WoaUVrhNMpDB0yaSebe0ri+dOmeuTW3jYxeYZjytyq+Wg02Dy9Vqp8g3R/u3B//LdSY5Xgb1VNXMZhlOw29XAVLu3ORZTN8TDQVkm5d6Yed2k480p8ovLEQ9r5gTCct1BrKchxeg7ZXeced2o47Vdy8+nhvOVP2ApxS9bLUT1IkgSXrqz4rvUmM1H/L9r1c6dAr5boVkPmWQtSbWkYSSMgFlftF+s+OtKzGtDNN8NGX4qn0tThMDqM/X6ZrcCYiVlinUp0/FY3wsZFbBXdW1LZnho6zJHPdciY3wRSgwwWhXgr0/KVM+g9eEmfgj8fYz9Wur9Mpn9wy5gp5wUl36rJh63XELAYw+5+rustUKYWK4CL2sSf6Fq/j/ril/eR1l6PtRPF3H6TtgfJV4/Lmb/vanhMUlMHZZefWelhOlyIGTh5dMV36WZ2WLMfy2VQDkpnTg51ds6XhtElslSx6nQYvqD46kEkVTLgacK4gBgW0kXVlUownoHD4nFbcSdUiavxTEEfDUuFlOazep29LrFk0qtYN7jeqy4hAjWzsso1wD8WuvLqKnvvKX8jOs8n68c+AXqKxC8rBaJ1KXD5eEuQQrrCLesMhurruXVseeNk543JeXnlw0PKuzjLEiFILpSw4okUhc422beMOl4bRf4x73yqHZMXZjXPNzrSZkuCdECr9hZ8Jc0c2s54u+Y1EsjRqdlKCQFo7daVrUS9CVL5YhyKiVZ14yFsF69dimxTbEAo+rHYwW3WV/T9BU44xqzphoXjDd+X8Z4XJSdPGbFGmhd2JhbfT87vMllZi/Ws+0oPAX42tZt78cfvlaneobunnx5Tf5TBEB3cA5qCljbK9LiXR1AYKBDb3ApXfSlCa8LPW+adrw5C/+kH/Mb2nMSZel1eCLXY5Fi5C5yzyjxwLjnNavAP+wb/lgKOdS8WprSVSuau+PCG3YWvFWMy/Md/l+VLk3wMjRRDXzyukFjSq9duZqdGrIYHmru7W0tanmhWiVBGLZre1ilmvI2tTFUA+JgG/CHFWwOKiFjqtaiLe/XvPL2ipdR7XaCc7UISejx6/VuT6jHm/RqmePbBn5yrTZ2gK00z/gKP6Iew69nfNrVDZNyn6ZIeaz+c6AsT6zSiG9uE9867nhTVv67xYSPqnFSAvNKDa+e60RNwFLDy9ueN417vrGP/IO+5XMxs2vCbCikrJs1ZQpmpzW+hPOBxZgPI6ysMI72IiTpSw8glLQvuZFCT8qlQWQhkXvBvCm5t4DJGF8uK+9e2JApSMZDTX+xCmgFea0Q9e/NgL3jhY4FKS5TQuHmj4DWjZ2wW650Ma2cfQ3eLAqLZ1ht5vea+EzAf2W1/rAA1I0S7fB5xNtx5Z+DrIkgudCcoyzSiG9tE98+XvJma/hvF1M+rD2nLLLQhBIqx5ChGslZeUXIvHLcc/cq8N/0Ix6SxDETZqKlMFM5bxwtxZUAX+yVz3dTupgZk4pbcCeTSiPIldRJCfyilpJq0MKd2ysWW7JkPKzKIoVYGafGapfTq9ketHkoT5Qr2z5rNk0hHePcLAeOOvB2XkvnAW7O6t+bVCvRgi7xZh/nSRg0HYVwfqPtw/7egx+gEDh9DYBf/873/D99shoRpj2xy8R2TEwtMUCjiTZ1NAREWr6rSbx90vGAwd+bj/iAwunaIJH1LJ1tLod7IGhPECd3DYuQGWuZHSqp2NZFjKG/nrcqcGqkLHU3LpBzLCtTWnvtNec3bcjJ6vhUPZ+6rKkXi6qtLc68lLzXGt7js3Hx1YMS6KQEcVBYN7gGOimfXwVkiXOqULFAIWXQxYadMxzgPLahah3YOoedvaekdc9xhesrJgBf/5M+Xu4Sdo4RuwNCOyF2C5o4IvaBtk1IjrwtOm+brHh9hn96a8wvjzKnk+KxAk4dKUfq5wPIpcomATRXHyxaq2i2bqqUTl3NNIY/y1UwNJJTKhquTk5SXkupvedQ+wR9FQJpcLlZgB4CsxlVEOpFDW4WYGVVTPPwhlyvYMvOVnl8ueHfAeDJ+vr8BmjYsHMcBXzdut0Gfdje+ZpBv10KPobfCNjOBJ33eCtYJ1gMpNWSNjT8rnZ8ahEI3Yib0dlNwqKCXRp4uYKfN5dCPdYOgtTOmm/11lPpCQy19qFUS7mSaWy3jHusEazPpawbqIeSnRzBQod1I3KwNaAm45KCISWVbRTTG+X7DIBfjzX1nVTAr0AYFi27Cn712eEYPhAwhoNN4Dzs4x8FnGtHQAd4Vz3Y8CcA+LUFePnf8dHyEXT1MsJeQ1h2xHEg9Lm4giYTPSA5E2NPkEBLRrwpq2ONPvVs7KHH8LUt7lsZyq1SK3ODNaipGlZy96HVOhxGHG7kqpYSa6frRkrZmhn25kNpwmg17aHM1rtOCpv2oN26PLxVO4C9BnxLs4fXawLmp9PyIZh7X13R3iZp+Bqa+qe1AO1VvD+Gxwa7EZCdgC0CMu7IbkgfoClk0FY5u1YWUM/1KFQdJWfF5kTsUfAPzwKWxkutwzc99LVKJ1IZMIEomMTSSBFKxy2nkk93XhYko2JaK2vzvmQx4QBrJiUiv1m/JoWnDF3WSmAF7JB2AxyDcBJvbm5pdWXbevhc+dpwV2v3lTgfLq8/MhRs1mvZNYQEnu+U7lfdAjzw9725sUSXj6D9OXSvJXQNoeuJo3IMSrMS2tGGKj52hOFkDFtUqZ6e21rCUFenVt/6iI8y3tXPdVK1foKxLBq8bCoxQj2VJjdqTb36denweIDFk3Vjdlnc2tp3P1m1fODRe+ywlg/aPZRgd8+X8+prjR4eDz0NBcufQO1+ThZg9zy+oFgBFLu1D3sC3IIu4OMFQXo8aaGNt3FJ8bxHiLXJ0yOMawmtf3YhONJYIcYyotU0+DKDNzVYLHV8t1KOLkeRUi2v1hPpEQjzYuKvT0tFLwRM98t0kS5wPl/BfmxzR2eYq4NyU+fhc7UCd7UCvr/1Az+0tXa1fXTpTynoh4ecj5yLzceQ/gy6d61YgpSL5k+8sodvMYl5qC6ALeAnrJ8WW18f12GTxdEx9KGWnkuaNlzAWA+qbqVuQyNF+5qqXYdbJ8uNvLVEX8O2I/Rt/71z/+Eh70MpGbD229uPfwu0/JkFwF14N/rA29FDQmBo2kePZzTVD69HJLxBph1igwXo6nPzNHd7O2RdTt3+5gPQlfFqDTqFAHGouUtXyBC3U7br1bevU7RFWZUazPp2SjZo+eTc4Z/hKVSqR1m1/i0E/PYC8B7K5dAqBN0FZJnQvFuOSAzHo/O8HJI6dEp2eF4eFoZDG0ebp80Qcn/kIsa4diVHTy3KrLtnNVXTnQ3oPAG6WzR9u/iydSlzo+nbPv1olP5nAOzbC0DRUeEnnyoE/dVySSTvFj7hdKHQOgOcqM95vhUELhGOF65BneC22PyZtchQVj36GCptssLDtNbS2eTmhwCv0fvapx87oul3ba1LAQ/uY08x7X/GQb+NAMDaEgBvAz04tzkm1V8tx6S5px6VrAJhs/rfnwKfbXEOL27jCvZLcYTNU2mlDq93jlTbLh6J3ivot6u2DY91K3XzsD+LZv2FCcBRQbgfedsZ5OCzh6+K9Ver5tf7goNAAHBHfddvPkMmcLY+X9ykZQPIhwSATcS+7dOfUnGrOflHPnwkXXsX9udgvxABGISgmErhfoSHym3BxXmE++u42IXNf3tUKNZ1oKcThHP1+fyRqttjT63CPSd/frt07c/Bf06P/z/4zUPkQlsssAAAAABJRU5ErkJggg=="
			local function wrap(c)
				local inst = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
				local data = {}
				for j = 1, 64 do
					data[inst:byte(j)] = j - 1
				end
				c = c:gsub("[^%w%+/=]", "")
				local tmp, cur, prev, out = {}, 0, 0, 0
				for i = 1, #c do
					local b = c:byte(i)
					if b ~= 61 then
						prev = prev * 64 + data[b]
						out = out + 6
						if out >= 8 then
							out = out - 8
							local val = 2 ^ out
							local n = math.floor(prev / val)
							prev = prev - n * val
							cur = cur + 1
							tmp[cur] = string.char(n)
						end
					end
				end
				return table.concat(tmp)
			end
			local val2 = nil
			do
				local prev = getcustomasset or getsynasset
				if type(writefile) == "function" and type(prev) == "function" then
					pcall(function()
						local cur = wrap(val3)
						if
							type(makefolder) == "function"
							and type(isfolder) == "function"
							and not isfolder("AZ_AOTR_v2")
						then
							makefolder("AZ_AOTR_v2")
						end
						local tmp = "AZ_AOTR_v2/island_logo.png"
						local val = false
						pcall(function()
							val = type(isfile) == "function" and isfile(tmp) and #readfile(tmp) == #cur
						end)
						if not val then
							writefile(tmp, cur)
						end
						local res = prev(tmp)
						if type(res) == "string" and res ~= "" then
							val2 = res
						end
					end)
				end
			end
			local acc = val2 or (val7 ~= "" and val7 or nil)
			local sorted, t0
			if acc then
				sorted = scan(
					"ImageLabel",
					{
						Name = "Logo",
						AnchorPoint = Vector2.new(0.5, 0.5),
						Position = UDim2.new(0, math.floor(n5 / 2 + 0.5), 0.5, 0),
						Size = UDim2.fromOffset(n2, n2),
						BackgroundTransparency = 1,
						Image = acc,
						ScaleType = Enum.ScaleType.Fit,
						ZIndex = 3,
					},
					res2
				)
			else
				t0 = scan(
					"TextLabel",
					{
						Name = "Logo",
						AnchorPoint = Vector2.new(0.5, 0.5),
						Position = UDim2.new(0, math.floor(n5 / 2 + 0.5), 0.5, 0),
						Size = UDim2.fromOffset(n2, n2),
						BackgroundTransparency = 1,
						Text = "S",
						TextColor3 = Color3.new(1, 1, 1),
						Font = Enum.Font.GothamBold,
						TextSize = math.floor(n2 * 0.8),
						ZIndex = 3,
					},
					res2
				)
			end
			local obj2 = scan(
				"Frame",
				{
					Name = "State",
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.new(1, -math.floor(n5 * 0.42 + 0.5), 0.5, 0),
					Size = UDim2.fromOffset(n3, n3),
					BackgroundColor3 = res5,
					BorderSizePixel = 0,
					ZIndex = 3,
				},
				res2
			)
			check(obj2)
			local dst = scan(
				"TextButton",
				{
					Name = "Toggle",
					BackgroundTransparency = 1,
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.fromScale(0.5, 0.5),
					Size = cDGTouchEnabled and UDim2.new(1, 24, 1, 16) or UDim2.fromScale(1, 1),
					Text = "",
					AutoButtonColor = false,
					ZIndex = 6,
				},
				res4
			)
			do
				local RunService = game:GetService("RunService")
				local TweenService = game:GetService("TweenService")
				local function loop(v, x, a)
					return { x = v, v = 0, t = v, k = x, d = a }
				end
				local function retry(k, t)
					local val = -k.k * (k.x - k.t) - k.d * k.v
					k.v = k.v + val * t
					k.x = k.x + k.v * t
					return k.x
				end
				local panel = loop(12, 200, 19)
				local part = loop(12, 200, 19)
				panel.t, part.t = n4, n5
				local set = loop(1, 240, 22)
				local text, map = false, false
				local count = true
				local state = -1
				local slot = os.clock()
				local TextService = game:GetService("TextService")
				local Stats = game:GetService("Stats")
				local ref = false
				local btn = 4
				local row = 4
				local font = Enum.Font.GothamBold
				local frame = math.max(9, math.floor(16 * val5 + 0.5))
				local buf, mode, kind, label = "#8E8E93", "#34C759", "#FFD60A", "#FF453A"
				local list = 1
				pcall(function()
					local res = uiKey.Load("IslandMode")
					if type(res) == "table" and tonumber(res.Mode) then
						list = math.clamp(math.floor(res.Mode), 1, btn)
					end
				end)
				local cfg = {}
				for i = 1, btn do
					cfg[i] = scan(
						"TextLabel",
						{
							Name = "Mode" .. i,
							BackgroundTransparency = 1,
							RichText = true,
							Text = "",
							AnchorPoint = Vector2.new(0, 0.5),
							Position = UDim2.new(0, n5, 0.5, 0),
							Size = UDim2.new(1, -(n5 + math.floor(n5 * 0.8 + 0.5)), 1, 0),
							Font = font,
							TextSize = frame,
							TextColor3 = Color3.new(1, 1, 1),
							TextXAlignment = Enum.TextXAlignment.Center,
							TextTruncate = Enum.TextTruncate.AtEnd,
							TextTransparency = (i == list) and 0 or 1,
							ZIndex = 3,
						},
						res2
					)
				end
				local function resolve(name, fn)
					return tostring(name) .. ' <font color="' .. buf .. '">' .. fn .. "</font>"
				end
				local function apply(opts)
					return (tostring(opts):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"))
				end
				local function callback(src)
					return (src:gsub("<[^>]+>", ""):gsub("&lt;", "<"):gsub("&gt;", ">"):gsub("&amp;", "&"))
				end
				local function isTextSize(arg)
					local ok, res = pcall(function()
						return TextService:GetTextSize(callback(arg), frame, font, Vector2.new(1000, 100)).X
					end)
					return ok and res or (#callback(arg) * frame * 0.6)
				end
				local function run()
					if ref then
						return os.date("%H:%M")
					end
					local cur = math.floor(os.clock() - Hub.T0)
					local n, val, tmp = math.floor(cur / 3600), math.floor(cur % 3600 / 60), cur % 60
					if n > 0 then
						return string.format("%d:%02d:%02d", n, val, tmp)
					end
					return string.format("%02d:%02d", val, tmp)
				end
				local node, entry, copy = 60, 0, os.clock()
				local tbl = { n = 0, mx = 5, exp = nil, paused = false }
				task.spawn(function()
					while isAlive() and gui.Parent do
						pcall(function()
							local tmp = Hub.Warn
							local res, val = tmp.Count(), tmp.NextExpiry()
							tbl.n, tbl.mx = res, tmp.MAX
							tbl.exp = val and (os.clock() + val) or nil
							tbl.paused = tmp.Pause ~= nil and tmp.Pause.Active == true
						end)
						task.wait(1)
					end
				end)
				local function findClass(flag)
					if flag == 1 then
						local inst = 0
						pcall(function()
							inst = math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue() + 0.5)
						end)
						return resolve(math.floor(node + 0.5), "FPS") .. "    " .. resolve(inst, "ms") .. "    " .. run(),
							"999 FPS    999 ms    00:00:00"
					elseif flag == 2 then
						local out, data
						pcall(function()
							local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
							if hum then
								out, data = hum.Health, hum.MaxHealth
							end
						end)
						local cur, prev = "--", buf
						if out and data and data > 0 then
							local n = math.clamp(math.floor(out / data * 100 + 0.5), 0, 100)
							cur = n .. "%"
							prev = n > 50 and mode or (n > 25 and kind or label)
						end
						return '<font color="'
							.. prev
							.. '">'
							.. cur
							.. "</font> "
							.. '<font color="'
							.. buf
							.. '">HP</font>    '
							.. '<font color="'
							.. buf
							.. '">ID</font> '
							.. tostring(LocalPlayer.UserId),
							"100% HP    ID 0000000000"
					elseif flag == row then
						local cFLN, cFLMx = tbl.n, tbl.mx
						local tmp
						if cFLN >= cFLMx then
							tmp = '<font color="' .. label .. '">SHADOW BAN</font>'
						else
							local val = (cFLN >= 3 and "#FF9F0A") or (cFLN >= 1 and kind) or mode
							tmp = '<font color="'
								.. val
								.. '">'
								.. cFLN
								.. "/"
								.. cFLMx
								.. "</font> "
								.. '<font color="'
								.. buf
								.. '">WARN</font>'
						end
						if tbl.exp then
							local n = math.max(0, math.floor(tbl.exp - os.clock() + 0.5))
							tmp = tmp .. "    " .. string.format("%d:%02d", math.floor(n / 60), n % 60)
						end
						if tbl.paused then
							tmp = tmp .. "    " .. '<font color="' .. kind .. '">PAUSED</font>'
						end
						return tmp, "SHADOW BAN    59:59"
					else
						local farmStatus = Hub.FarmStatus
						if type(farmStatus) ~= "string" or farmStatus == "" or farmStatus == "Off" then
							return '<font color="' .. buf .. '">Farm</font> Off', "Farm Off"
						end
						return apply((farmStatus:gsub(" | ", "    "))), "Farm Off"
					end
				end
				local inst = {}
				local function update()
					local res, tmp = findClass(list)
					if inst[list] ~= res then
						inst[list] = res
						cfg[list].Text = res
					end
					local val = math.max(isTextSize(res), list ~= 3 and isTextSize(tmp) or 0)
					local n = math.clamp(n5 + math.floor(val + 0.5) + math.floor(n5 * 0.95 + 0.5), n4, val4)
					if math.abs(n - panel.t) > 6 then
						panel.t = n
					end
				end
				local function step()
					pcall(function()
						uiKey.Write("IslandMode", { Mode = list })
					end)
				end
				local function playAnim(target, input)
					target = ((target - 1) % btn) + 1
					if target == list then
						return
					end
					TweenService:Create(cfg[list], TweenInfo.new(0.16), { TextTransparency = 1 }):Play()
					list = target
					cfg[list].TextTransparency = 1
					inst[list] = nil
					update()
					TweenService:Create(cfg[list], TweenInfo.new(0.3), { TextTransparency = 0 }):Play()
					panel.v = panel.v + 90
					part.v = part.v + 30
					if not input then
						step()
					end
				end
				local data = nil
				local function handler()
					local cur = count
					pcall(function()
						count = not Window.Minimized
					end)
					local tmp = Hub.Warn and Hub.Warn.Pause
					if not tmp then
						return
					end
					if count ~= cur and not count and tmp.Island and list ~= row then
						data = list
						playAnim(row, true)
					end
					if data and (count or not tmp.Island) then
						local val = data
						data = nil
						if list == row then
							playAnim(val, true)
						end
					end
				end
				local out = 0
				local function helper(obj)
					entry = entry + 1
					if obj - copy >= 0.5 then
						node = entry / (obj - copy)
						entry, copy = 0, obj
					end
					if obj >= out then
						out = obj + 0.25
						update()
					end
				end
				update()
				local prev
				prev = RunService.RenderStepped:Connect(function()
					if not isAlive() or not gui.Parent then
						if prev then
							prev:Disconnect()
						end
						return
					end
					local now = os.clock()
					local n = math.min(now - slot, 1 / 30)
					slot = now
					if now - state > 0.25 then
						state = now
						handler()
					end
					res4.Size = UDim2.fromOffset(math.max(10, retry(panel, n)), math.max(10, retry(part, n)))
					set.t = map and 0.97 or (text and 1.02 or 1)
					res3.Scale = math.max(0.2, retry(set, n))
					obj2.BackgroundTransparency = count and 0 or 0.65
					helper(now)
				end)
				TweenService:Create(
					res4,
					TweenInfo.new(0.55, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
					{ Position = UDim2.new(0.5, 0, 0, val6) }
				):Play()
				local function cb(item)
					return item.UserInputType == Enum.UserInputType.Touch
						or item.UserInputType == Enum.UserInputType.MouseButton1
				end
				dst.MouseEnter:Connect(function()
					text = true
				end)
				dst.MouseLeave:Connect(function()
					text = false
				end)
				local tmp, cur = 0, false
				dst.InputBegan:Connect(function(val)
					if val.UserInputType == Enum.UserInputType.MouseButton2 then
						playAnim(list + 1)
						return
					end
					if cb(val) then
						map = true
						cur = false
						local now = os.clock()
						tmp = now
						task.delay(0.45, function()
							if map and tmp == now and not cur then
								cur = true
								playAnim(list + 1)
							end
						end)
					end
				end)
				dst.InputEnded:Connect(function(key)
					if cb(key) and map then
						map = false
						if key.UserInputType == Enum.UserInputType.Touch then
							text = false
						end
					end
				end)
				dst.Activated:Connect(function()
					if cur then
						cur = false
						return
					end
					Hub.MenuTouched = true
					Window.Minimized = not Window.Minimized
					handler()
					panel.v = panel.v + 110
					part.v = part.v + 40
				end)
			end
			while isAlive() and gui.Parent do
				task.wait(1)
			end
			pcall(function()
				gui:Destroy()
			end)
		end)
		task.wait()
		Hub.CursorTab =
			settingsSection:Tab({ Title = "Cursor", Icon = handler12("cursorarrow", "cursorarrowRays", "cursorarrowClick", "boltFill") })
		Hub.Guard("mouse-cursor", function()
			local UserInputService = game:GetService("UserInputService")
			local RunService = game:GetService("RunService")
			local cursorTab = Hub.CursorTab
			local part = "MouseCursor"
			local set = "AZ_AOTR_v2/Cursors"
			local map = "rbxasset://textures/Cursors/KeyboardMouse/ArrowFarCursor.png"
			local text = 4 * 1024 * 1024
			local CursorState = { Enabled = false, MenuOnly = true, Unlock = true, Center = false, Size = 32, Source = "" }
			uiKey.Restore(CursorState, uiKey.Load(part))
			CursorState.Size = math.clamp(tonumber(CursorState.Size) or 32, 12, 128)
			local function resolve()
				uiKey.Write(part, CursorState)
			end
			local count = function() end
			local state = map
			local function apply()
				return (syn and syn.request) or http_request or request or (fluxus and fluxus.request)
			end
			local function callback(src)
				if type(src) ~= "string" then
					return nil
				end
				if src:sub(1, 8) == "\x89PNG\r\n\x1a\n" then
					return "png"
				end
				if src:sub(1, 3) == "\xff\xd8\xff" then
					return "jpg"
				end
				return nil
			end
			local function run(arg)
				local val = 5381
				for i = 1, #arg do
					val = (val * 33 + arg:byte(i)) % 4294967296
				end
				return string.format("%08x", val)
			end
			local function update()
				pcall(function()
					if type(makefolder) == "function" and type(isfolder) == "function" then
						if not isfolder("AZ_AOTR_v2") then
							makefolder("AZ_AOTR_v2")
						end
						if not isfolder(set) then
							makefolder(set)
						end
					end
				end)
			end
			local function step(target)
				target = tostring(target or ""):match("^%s*(.-)%s*$")
				if target == "" then
					return map
				end
				if target:match("^%d+$") then
					return "rbxassetid://" .. target
				end
				if target:match("^rbxassetid://") or target:match("^rbxasset://") then
					return target
				end
				local cur = getcustomasset or getsynasset
				if type(cur) ~= "function" or type(writefile) ~= "function" or type(isfile) ~= "function" then
					return nil, "Executor doesn't support custom files (getcustomasset)"
				end
				if target:match("^https?://") then
					update()
					local ok2, tmp = pcall(function()
						return game:HttpGet(target)
					end)
					if not ok2 or type(tmp) ~= "string" or #tmp == 0 then
						tmp = nil
						local res = apply()
						if res then
							local ok, err = pcall(res, { Url = target, Method = "GET" })
							if ok and type(err) == "table" and type(err.Body) == "string" then
								tmp = err.Body
							end
						end
					end
					if type(tmp) ~= "string" or #tmp == 0 then
						return nil, "Download failed (check the link)"
					end
					if #tmp > text then
						return nil, "Image too large (max 4 MB)"
					end
					local res = callback(tmp)
					if not res then
						return nil, "Not a PNG/JPG image (.cur / .gif / .webp are not supported)"
					end
					local val = set .. "/url_" .. run(target) .. "." .. res
					if not pcall(writefile, val, tmp) then
						return nil, "Could not save image to workspace"
					end
					local ok, err = pcall(cur, val)
					if ok and err then
						return err
					end
					return nil, "getcustomasset failed"
				end
				for i, v in ipairs({ set .. "/" .. target, target }) do
					local val, tmp = pcall(isfile, v)
					if val and tmp then
						local ok2, res = pcall(readfile, v)
						if not ok2 or not callback(res) then
							return nil, "File is not a PNG/JPG image"
						end
						local ok, err = pcall(cur, v)
						if ok and err then
							return err
						end
						return nil, "getcustomasset failed"
					end
				end
				return nil, "File not found: " .. set .. "/" .. target
			end
			local btn, ref, slot
			local function isService()
				btn = Instance.new("ScreenGui")
				btn.Name = "AZ_AOTR_v2Cursor"
				btn.ResetOnSpawn = false
				btn.DisplayOrder = 2147483647
				btn.IgnoreGuiInset = true
				btn.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
				btn.Enabled = false
				local val = false
				for i, v in ipairs({
					function()
						return type(gethui) == "function" and gethui() or nil
					end,
					function()
						return game:GetService("CoreGui")
					end,
					function()
						return PlayerGui
					end,
				}) do
					local ok, err = pcall(v)
					if ok and err and pcall(function()
						btn.Parent = err
					end) and btn.Parent then
						val = true
						break
					end
				end
				if not val then
					btn:Destroy()
					btn = nil
					return
				end
				slot = Instance.new("TextButton")
				slot.Name = "Unlock"
				slot.Text = ""
				slot.BackgroundTransparency = 1
				slot.Size = UDim2.fromOffset(0, 0)
				slot.Modal = false
				slot.Parent = btn
				ref = Instance.new("ImageLabel")
				ref.Name = "Cursor"
				ref.BackgroundTransparency = 1
				ref.BorderSizePixel = 0
				ref.Active = false
				ref.ZIndex = 1000
				ref.Image = state
				ref.Size = UDim2.fromOffset(CursorState.Size, CursorState.Size)
				pcall(function()
					ref.Interactable = false
				end)
				ref.Parent = btn
			end
			isService()
			local row = nil
			local function handler()
				if row ~= nil then
					pcall(function()
						UserInputService.MouseIconEnabled = row
					end)
					row = nil
				end
			end
			local function helper()
				local ok, res = pcall(function()
					return Window.Minimized
				end)
				return ok and not res
			end
			local frame, missionBroker = nil, nil
			local function unwatch()
				if frame then
					frame:Disconnect()
					frame = nil
				end
				handler()
				pcall(function()
					if btn then
						btn:Destroy()
					end
				end)
				btn, ref, slot = nil, nil, nil
			end
			local gAZ_AOTR_v2_Cleanup = _G.AZ_AOTR_v2_Cleanup
			_G.AZ_AOTR_v2_Cleanup = function()
				pcall(unwatch)
				if type(gAZ_AOTR_v2_Cleanup) == "function" then
					pcall(gAZ_AOTR_v2_Cleanup)
				end
			end
			local cGGTouchEnabled = UserInputService.TouchEnabled and not UserInputService.MouseEnabled
			if btn and not cGGTouchEnabled then
				frame = RunService.RenderStepped:Connect(function()
					if not isAlive() then
						unwatch()
						return
					end
					local res = helper()
					local cur = (CursorState.Enabled and (res or not CursorState.MenuOnly)) and true or false
					local tmp = (CursorState.Unlock and res) and true or false
					local val = cur or tmp
					if val ~= missionBroker then
						missionBroker = val
						btn.Enabled = val
						if val then
							if row == nil then
								row = UserInputService.MouseIconEnabled
							end
						else
							slot.Modal = false
							handler()
						end
					end
					if ref.Visible ~= cur then
						ref.Visible = cur
					end
					if not val then
						return
					end
					if slot.Modal ~= tmp then
						slot.Modal = tmp
					end
					if tmp and UserInputService.MouseBehavior ~= Enum.MouseBehavior.Default then
						UserInputService.MouseBehavior = Enum.MouseBehavior.Default
					end
					if cur then
						if UserInputService.MouseIconEnabled then
							UserInputService.MouseIconEnabled = false
						end
						local mousePos = UserInputService:GetMouseLocation()
						local size = CursorState.Size
						ref.Size = UDim2.fromOffset(size, size)
						if CursorState.Center then
							ref.Position = UDim2.fromOffset(mousePos.X - size / 2, mousePos.Y - size / 2)
						else
							ref.Position = UDim2.fromOffset(mousePos.X, mousePos.Y)
						end
					elseif not UserInputService.MouseIconEnabled then
						UserInputService.MouseIconEnabled = true
					end
				end)
			end
			local label = false
			local function cb(obj)
				if label then
					return
				end
				label = true
				count("Loading...")
				local ok, err, ok2 = pcall(step, obj)
				if not ok then
					ok2, err = err, nil
				end
				label = false
				if err then
					state = err
					if ref then
						ref.Image = err
					end
					CursorState.Source = tostring(obj or "")
					resolve()
					count(CursorState.Source == "" and "Using default cursor" or "Cursor applied")
					return true
				end
				count("Failed: " .. tostring(ok2))
				return false
			end
			local kind = cursorTab:PageSection({
				Title = "Mouse cursor",
				Subtitle = "Shows a cursor even if the game locks the mouse.",
			}):Form()
			local mode = kind:Row()
			mode:Left()
				:TitleStack({ Title = "Custom Cursor", Subtitle = "Draw a virtual cursor on top of everything." })
			Widgets.Link(
				mode:Right():Toggle({
					Value = CursorState.Enabled,
					ValueChanged = function(key, val)
						CursorState.Enabled = val and true or false
						resolve()
					end,
				}),
				CursorState,
				"Enabled"
			)
			local flag = kind:Row()
			flag:Left()
				:TitleStack({
					Title = "Only While Menu Is Open",
					Subtitle = "Hide the virtual cursor when the menu is closed.",
				})
			Widgets.Link(
				flag:Right():Toggle({
					Value = CursorState.MenuOnly,
					ValueChanged = function(key, val)
						CursorState.MenuOnly = val and true or false
						resolve()
					end,
				}),
				CursorState,
				"MenuOnly"
			)
			local buf = kind:Row()
			buf:Left()
				:TitleStack({ Title = "Unlock Mouse In Menu", Subtitle = "Frees the mouse while the menu is open." })
			Widgets.Link(
				buf:Right():Toggle({
					Value = CursorState.Unlock,
					ValueChanged = function(key, val)
						CursorState.Unlock = val and true or false
						resolve()
					end,
				}),
				CursorState,
				"Unlock"
			)
			local list = kind:Row()
			list:Left()
				:TitleStack({ Title = "Center Hotspot", Subtitle = "Click at the image center, not its corner." })
			Widgets.Link(
				list:Right():Toggle({
					Value = CursorState.Center,
					ValueChanged = function(key, val)
						CursorState.Center = val and true or false
						resolve()
					end,
				}),
				CursorState,
				"Center"
			)
			local cfg = kind:Row()
			cfg:Left():TitleStack({ Title = "Cursor Size", Subtitle = "Size in pixels (12 - 128)." })
			local copy = cfg:Right()
			local entry = copy:Label({ Text = CursorState.Size .. "px" })
			Widgets.Link(
				copy:Slider({
					Minimum = 12,
					Maximum = 128,
					Value = CursorState.Size,
					ValueChanged = function(key, val)
						CursorState.Size = math.clamp(math.floor((tonumber(val) or 32) + 0.5), 12, 128)
						pcall(function()
							entry.Text = CursorState.Size .. "px"
						end)
						resolve()
					end,
				}),
				CursorState,
				"Size",
				function(obj, input)
					pcall(function()
						entry.Text = input .. "px"
					end)
				end
			)
			local node = cursorTab:PageSection({
				Title = "Cursor image",
				Subtitle = "Image link, file name or Roblox asset id (PNG/JPG).",
			}):Form()
			local inst = node:Row()
			inst:Left():TitleStack({ Title = "Status", Subtitle = "Result of the last apply." })
			local data = inst:Right():Label({ Text = "Idle" })
			count = function(key)
				pcall(function()
					data.Text = tostring(key)
				end)
			end
			local source = CursorState.Source
			local out = node:Row()
			out:Left():TitleStack({
				Title = "Image Source",
				Subtitle = "Link (https://...png), file in workspace/"
					.. set
					.. "/ (e.g. mycursor.png), or rbxassetid.",
			})
			local ok, err = pcall(function()
				return out:Right():TextField({
					Placeholder = "https://.../cursor.png  |  mycursor.png  |  123456789",
					Value = CursorState.Source,
					TextChanged = function(key, item)
						source = tostring(item or "")
					end,
					ValueChanged = function(key, val)
						source = tostring(val or "")
					end,
				})
			end)
			local prev = node:Row()
			prev:Left()
				:TitleStack({ Title = "Apply Image", Subtitle = "Download / load the image and use it as the cursor." })
			local cur = prev:Right():Button({ Label = "Apply", Callback = function() end })
			debounce(cur, function()
				if ok and err and type(err.Value) == "string" and err.Value ~= "" then
					source = err.Value
				end
				cb(source)
			end)
			local tmp = node:Row()
			tmp:Left():TitleStack({ Title = "Reset Image", Subtitle = "Go back to the default Roblox arrow." })
			local val = tmp:Right():Button({ Label = "Reset", Callback = function() end })
			debounce(val, function()
				source = ""
				if ok and err then
					pcall(function()
						err.Value = ""
					end)
				end
				cb("")
			end)
			local res = node:Row()
			res:Left()
				:TitleStack({ Title = "Image Folder", Subtitle = "Put your PNG/JPG here, then type its name above." })
			res:Right():Label({ Text = "workspace/" .. set })
			if cGGTouchEnabled then
				count("Mobile/touch device: virtual cursor is PC only")
			elseif CursorState.Source ~= "" then
				task.spawn(function()
					cb(CursorState.Source)
				end)
			end
		end)
		task.wait()
		Hub.LangTab = settingsSection:Tab({ Title = "Language", Icon = handler12("globe", "textformat", "character", "gearshapeFill") })
		Hub.Guard("language", function()
			local ref = "Language"
			local btn = { "English (ENG)", "ไทย (Thai)", "Español (Spanish)", "Tiếng Việt (Vietnamese)" }
			local frame = { "EN", "TH", "ES", "VI" }
			local label = {
				TH = {
					["Shop"] = "ร้านค้า",
					["Market"] = "ตลาด",
					["Boosts"] = "บูสต์",
					["Spins"] = "สปิน",
					["Buy Crates"] = "ซื้อลัง",
					["Open Crates"] = "เปิดลัง",
					["Buy Now"] = "ซื้อตอนนี้เลย",
					["Buy Boosts Now"] = "ซื้อบูสต์ตอนนี้",
					["Buy Spins Now"] = "ซื้อสปินตอนนี้",
					["Buy Crate Now"] = "ซื้อลังตอนนี้",
					["Open One Crate"] = "เปิดลัง 1 ใบ",
					["Use Potions Now"] = "ใช้โพชั่นตอนนี้",
					["Auto Buy Boosts"] = "ซื้อบูสต์อัตโนมัติ",
					["Auto Use Potions"] = "ใช้โพชั่นอัตโนมัติ",
					["Auto Buy Spins"] = "ซื้อสปินอัตโนมัติ",
					["Auto Buy Crates"] = "ซื้อลังอัตโนมัติ",
					["Auto Open Crates"] = "เปิดลังอัตโนมัติ",
					["Select Boosts to Buy"] = "เลือกบูสต์ที่จะซื้อ",
					["Potions to Auto Use"] = "โพชั่นที่จะใช้อัตโนมัติ",
					["Pack Size"] = "ขนาดแพ็ก",
					["Crate Type"] = "ชนิดลัง",
					["Crate to Open"] = "ลังที่จะเปิด",
					["Market Status"] = "สถานะตลาด",
					["Menu"] = "เมนู",
					["Menu Lobby"] = "เมนูล็อบบี้",
					["Status"] = "สถานะ",
					["Account"] = "บัญชี",
					["In-Game"] = "ในเกม",
					["Lobby"] = "ล็อบบี้",
					["Game Mode"] = "โหมดเกม",
					["Misc"] = "อื่น ๆ",
					["Auto Farm"] = "ฟาร์มอัตโนมัติ",
					["Auto Quest"] = "เควสอัตโนมัติ",
					["Auto Skill"] = "สกิลอัตโนมัติ",
					["Progression"] = "ความก้าวหน้า",
					["Skill Trees"] = "ต้นสกิล",
					["Perks"] = "เพิร์ก",
					["Missions"] = "ภารกิจ",
					["Wave Mode"] = "โหมดเวฟ",
					["Raid Mode"] = "โหมดเรด",
					["Webhook"] = "เว็บฮุค",
					["Advanced"] = "ขั้นสูง",
					["Server"] = "เซิร์ฟเวอร์",
					["Windows"] = "หน้าต่าง",
					["Config"] = "คอนฟิก",
					["Cursor"] = "เคอร์เซอร์",
					["Language"] = "ภาษา",
					["Settings​"] = "ตั้งค่า​",
					["⌨ Input"] = "⌨ การป้อนข้อมูล",
					["▶ Auto Play"] = "▶ เล่นอัตโนมัติ",
					["Equipment"] = "อุปกรณ์",
					["Raid Settings"] = "ตั้งค่าเรด",
					["Advanced Settings"] = "ตั้งค่าขั้นสูง",
					["After the Match"] = "หลังจบแมตช์",
					["Settings Roll"] = "ตั้งค่าการสุ่ม",
					["Windows Effects"] = "เอฟเฟกต์หน้าต่าง",
					["Auto Upgrade Character [ Cole ]"] = "อัปเกรดตัวละครอัตโนมัติ [ Cole ]",
					["Wave Settings"] = "ตั้งค่าเวฟ",
					["Server Information"] = "ข้อมูลเซิร์ฟเวอร์",
					["Auto Claim"] = "รับรางวัลอัตโนมัติ",
					["Raid Extras"] = "ส่วนเสริมเรด",
					["Customs Color"] = "ปรับแต่งสี",
					["Character Selection"] = "เลือกตัวละคร",
					["Auto Roll Blessings [ Roll ]"] = "สุ่มพรอัตโนมัติ [ Roll ]",
					["Roll Family"] = "สุ่มตระกูล",
					["Colossal Titan"] = "ไททันยักษ์ (Colossal)",
					["Prestige Section"] = "ส่วนเพรสทีจ",
					["Server Actions"] = "คำสั่งเซิร์ฟเวอร์",
					["Configuration"] = "การตั้งค่าคอนฟิก",
					["📊 Account Overview"] = "ภาพรวมบัญชี",
					["Mission Settings"] = "ตั้งค่าภารกิจ",
					["Show Roll"] = "แสดงผลการสุ่ม",
					["Share config"] = "แชร์คอนฟิก",
					["Crafting"] = "คราฟต์",
					["FPS"] = "FPS",
					["Mouse cursor"] = "เมาส์เคอร์เซอร์",
					["Cursor image"] = "รูปเคอร์เซอร์",
					["Advance Missions"] = "ภารกิจขั้นสูง",
					["Safety"] = "ความปลอดภัย",
					["Boss Check"] = "ตรวจสอบบอส",
					["Auto Mission"] = "ภารกิจอัตโนมัติ",
					["Auto Raid"] = "เรดอัตโนมัติ",
					["Auto Wave"] = "เวฟอัตโนมัติ",
					["Memories Priority"] = "ลำดับความสำคัญของ Memories",
					["Wave Routine"] = "รูทีนเวฟ",
					["Auto Heal Injuries [ Youmii ]"] = "รักษาอาการบาดเจ็บอัตโนมัติ [ Youmii ]",
					["Auto Farm [ Blades ]"] = "ฟาร์มอัตโนมัติ [ ใบมีด ]",
					["Slash Effects (Nape)"] = "เอฟเฟกต์ฟันคอไททัน",
					["Sparks and blood burst around you on each nape slash."] = "ประกายไฟและเลือดระเบิดรอบตัวทุกครั้งที่ฟันคอ",
					["Hit Effects On Me"] = "เอฟเฟกต์ฟันขึ้นที่ตัวเรา",
					["Slash effects show around you, not on the titan."] = "เอฟเฟกต์ฟันขึ้นรอบตัวเรา ไม่ขึ้นที่ไททัน",
					["Auto Farm [ Thunder Spears ]"] = "ฟาร์มอัตโนมัติ [ หอกสายฟ้า ]",
					["Bypass Farm (No Shadow Ban)"] = "ฟาร์มแบบเลี่ยง (ไม่โดนแบนเงา)",
					["Auto Reload"] = "รีโหลดอัตโนมัติ",
					["Auto Refills [ Blade ]"] = "เติมของอัตโนมัติ [ ใบมีด ]",
					["Auto Refills [ Thunder Spears ]"] = "เติมของอัตโนมัติ [ หอกสายฟ้า ]",
					["Damage Multiplier ( x10 )"] = "ตัวคูณดาเมจ ( x10 )",
					["Auto Retry"] = "ลองใหม่อัตโนมัติ",
					["Auto Leave"] = "ออกอัตโนมัติ",
					["Auto Leave After X Matches"] = "ออกอัตโนมัติหลัง X แมตช์",
					["Leave If Retry Bugs"] = "ออกถ้า Retry บัค",
					["If retry is stuck, go to lobby and restart the mission."] = "ถ้าลองใหม่ค้าง ให้กลับล็อบบี้แล้วเริ่มภารกิจใหม่",
					["Auto Fail Safe"] = "ระบบกันสตรีคอัตโนมัติ",
					["Auto Claim Main Quests"] = "รับเควสหลักอัตโนมัติ",
					["Auto Claim Side Quests"] = "รับเควสรองอัตโนมัติ",
					["Auto Claim Achievements"] = "รับความสำเร็จอัตโนมัติ",
					["Auto Claim Weekly Quests"] = "รับเควสประจำสัปดาห์อัตโนมัติ",
					["Auto Claim Daily Quests"] = "รับเควสประจำวันอัตโนมัติ",
					["Auto Open Pages"] = "เปิดหน้าอัตโนมัติ",
					["Auto Upgrade Gear ( Blade )"] = "อัปเกรดอุปกรณ์อัตโนมัติ ( ใบมีด )",
					["Auto Upgrade Gear ( Thunder Spears )"] = "อัปเกรดอุปกรณ์อัตโนมัติ ( หอกสายฟ้า )",
					["Auto Equip Blade"] = "สวมใบมีดอัตโนมัติ",
					["Auto Equip Thunder Spears"] = "สวมหอกสายฟ้าอัตโนมัติ",
					["Auto Prestige"] = "เพรสทีจอัตโนมัติ",
					["Auto Upgrade Skills"] = "อัปเกรดสกิลอัตโนมัติ",
					["Left"] = "ซ้าย",
					["Middle"] = "กลาง",
					["Right"] = "ขวา",
					["Auto Craft Perks"] = "คราฟต์เพิร์กอัตโนมัติ",
					["Auto Create Mission"] = "สร้างห้องภารกิจอัตโนมัติ",
					["Auto Start Missions"] = "เริ่มภารกิจอัตโนมัติ",
					["Auto Select Best Grade"] = "เลือกเกรดที่ดีที่สุดอัตโนมัติ",
					["⚠️ Warning"] = "⚠️ คำเตือน",
					["In-game warnings last 60 minutes each. 5/5 = Shadow Ban."] = "คำเตือนในเกมอยู่ได้ครั้งละ 60 นาที ครบ 5/5 = Shadow Ban",
					["Warnings (60 min each)"] = "คำเตือน (ครั้งละ 60 นาที)",
					["Counted from warning messages shown in the game."] = "นับจากข้อความเตือนที่ขึ้นในเกม",
					["Shadow Ban Status"] = "สถานะ Shadow Ban",
					["Turns to Shadow Ban when warnings reach 5/5."] = "เปลี่ยนเป็น Shadow Ban เมื่อคำเตือนครบ 5/5",
					["Next Warning Expires"] = "คำเตือนถัดไปจะหมดอายุ",
					["Pause When Warned"] = "หยุดเมื่อถูกเตือน",
					["At the chosen warning count, stops all farm features and waits in the lobby until a warning expires (up to 60 min)."] = "เมื่อคำเตือนถึงจำนวนที่ตั้งไว้ จะหยุดฟีเจอร์ฟาร์มทั้งหมดและรอที่ลอบบี้จนกว่าคำเตือนหายไป 1 อัน (สูงสุด 60 นาที)",
					["Warnings Before Pause"] = "จำนวนคำเตือนก่อนหยุด",
					["Pause when the warning count reaches this number (1-4)."] = "หยุดเมื่อคำเตือนถึงจำนวนนี้ (1-4)",
					["Warning Pause Status"] = "สถานะการหยุดเมื่อถูกเตือน",
					["What the warning pause is doing."] = "ตอนนี้ระบบหยุดเมื่อถูกเตือนกำลังทำอะไร",
					["Show Warning When Minimized"] = "แสดงคำเตือนตอนพับเมนู",
					["When the menu is minimized, the island at the top shows the warning count and time left. Long-press the island to switch views."] = "ตอนพับเมนู แถบด้านบนจะโชว์จำนวนคำเตือนและเวลาที่เหลือ (กดค้างที่แถบเพื่อสลับโหมดได้)",
					["Time left before the oldest warning is removed."] = "เวลาที่เหลือก่อนคำเตือนที่เก่าที่สุดจะหายไป",
					["Clear"] = "ปกติ",
					["Enabled Slots"] = "สล็อตที่เปิดใช้",
					["Tick the skill slots (keys 1-5) to auto press."] = "ติ๊กสล็อตสกิล (ปุ่ม 1-5) ที่ต้องการให้กดอัตโนมัติ",
					["Hold Slots"] = "สล็อตแบบกดค้าง",
					["Tick slots to hold the key. Unticked slots are tapped (Instant)."] = "ติ๊กสล็อตที่ต้องการกดค้าง สล็อตที่ไม่ติ๊กจะกดแตะ (Instant)",
					["Slot 1"] = "สล็อต 1",
					["Slot 2"] = "สล็อต 2",
					["Slot 3"] = "สล็อต 3",
					["Slot 4"] = "สล็อต 4",
					["Slot 5"] = "สล็อต 5",
					["Advance: Auto Start Missions"] = "ขั้นสูง: เริ่มภารกิจอัตโนมัติ",
					["Advance: Select Objective"] = "ขั้นสูง: เลือกเป้าหมาย",
					["Advance: Select Difficulty"] = "ขั้นสูง: เลือกความยาก",
					["Advance: Select Modifiers"] = "ขั้นสูง: เลือกตัวปรับแต่ง",
					["Advance: Join Delay"] = "ขั้นสูง: หน่วงเวลาเข้าร่วม",
					["Auto Select Boost Mission"] = "เลือกภารกิจบูสต์อัตโนมัติ",
					["Auto Create Raid"] = "สร้างห้องเรดอัตโนมัติ",
					["Enable [ Auto Farm Raid ]"] = "เปิดใช้ [ ออโต้ฟาร์มเรด ]",
					["Boss Only (Phase 2)"] = "ตีเฉพาะบอส (เฟส 2)",
					["Auto Start Raid"] = "เริ่มเรดอัตโนมัติ",
					["Auto Skip Cutscene"] = "ข้ามคัตซีนอัตโนมัติ",
					["Auto Open Chest (Free)"] = "เปิดหีบอัตโนมัติ (ฟรี)",
					["Auto Open Chest (Premium)"] = "เปิดหีบอัตโนมัติ (พรีเมียม)",
					["Auto Finish Chest"] = "จบหีบอัตโนมัติ",
					["Auto Cannon (Colossal Titan)"] = "ปืนใหญ่อัตโนมัติ (Colossal Titan)",
					["Auto Defend (only Eren Thunder Spears)"] = "ป้องกันอัตโนมัติ (เฉพาะ Eren หอกสายฟ้า)",
					["Auto Create Wave"] = "สร้างห้องเวฟอัตโนมัติ",
					["Auto Start Waves"] = "เริ่มเวฟอัตโนมัติ",
					["Auto Shop [ Orange ]"] = "ช้อปอัตโนมัติ [ Orange ]",
					["Infinite Jump"] = "กระโดดไม่จำกัด",
					["Anti-AFK"] = "กันโดนเตะ AFK",
					["Auto Rejoin"] = "เข้าเกมใหม่อัตโนมัติ",
					["Anti Admin"] = "กันแอดมิน",
					["Auto Execute"] = "รันสคริปต์อัตโนมัติ",
					["Auto Hide Menu"] = "ซ่อนเมนูอัตโนมัติ",
					["Enable FPS Lock"] = "เปิดล็อก FPS",
					["Auto Delete Map"] = "ลบแมพอัตโนมัติ",
					["Copy JobId"] = "คัดลอก JobId",
					["Rejoin Server"] = "เข้าเซิร์ฟเวอร์ใหม่",
					["Server Hop"] = "ย้ายเซิร์ฟเวอร์",
					["Enter Save Config"] = "บันทึกคอนฟิกที่ใช้อยู่",
					["Create config"] = "สร้างคอนฟิก",
					["Load config"] = "โหลดคอนฟิก",
					["Delete config"] = "ลบคอนฟิก",
					["Refresh list"] = "รีเฟรชรายการ",
					["Set as autoload"] = "ตั้งเป็นโหลดอัตโนมัติ",
					["Reset autoload"] = "รีเซ็ตโหลดอัตโนมัติ",
					["Reset to defaults"] = "รีเซ็ตเป็นค่าเริ่มต้น",
					["Automatically completes missions with Blades."] = "ทำภารกิจให้จบอัตโนมัติด้วยใบมีด",
					["Automatically completes missions with Thunder Spears."] = "ทำภารกิจให้จบอัตโนมัติด้วยหอกสายฟ้า",
					["Reloads your blades when they run out."] = "รีโหลดใบมีดให้เมื่อใบมีดหมด",
					["Refills at the station when blades run out."] = "เติมที่จุดเติมเมื่อใบมีดหมด",
					["Refills at the station when Spears run out."] = "เติมที่จุดเติมเมื่อหอกสายฟ้าหมด",
					["Deal 10x damage to Titans."] = "ใส่ดาเมจไททันเพิ่มเป็น 10 เท่า",
					["Automatically Retry when completed."] = "ลองใหม่อัตโนมัติเมื่อจบแมตช์",
					["Leave to the lobby right when the match ends."] = "ออกไปล็อบบี้ทันทีเมื่อแมตช์จบ",
					["Retry up to the set amount, then leave. Needs Auto Retry."] = "ลองใหม่ตามจำนวนที่ตั้ง แล้วออก ต้องเปิดลองใหม่อัตโนมัติ",
					["Auto-jumps while farming so your gas gets used."] = "กระโดดอัตโนมัติขณะฟาร์ม เพื่อให้แก๊สถูกใช้",
					["Matches to retry before leaving."] = "จำนวนแมตช์ที่ลองใหม่ก่อนออก",
					["Loses the next match on purpose, then resets the streak."] = "แพ้แมตช์ถัดไปโดยตั้งใจ แล้วรีเซ็ตสตรีค",
					["Automatically claim the main quests."] = "รับเควสหลักอัตโนมัติ",
					["Automatically claim the side quests."] = "รับเควสรองอัตโนมัติ",
					["Automatically claim achievements."] = "รับความสำเร็จอัตโนมัติ",
					["Automatically claim the weekly quests."] = "รับเควสประจำสัปดาห์อัตโนมัติ",
					["Automatically claim the daily quests."] = "รับเควสประจำวันอัตโนมัติ",
					["Opens Achievements when the red ! shows, claims, then closes."] = "เมื่อมี ! สีแดง จะเปิดหน้าความสำเร็จ กดรับ แล้วปิด",
					["Automatically upgrade BLADE & ODM."] = "อัปเกรดใบมีดและ ODM อัตโนมัติ",
					["Automatically upgrade thunder spears."] = "อัปเกรดหอกสายฟ้าอัตโนมัติ",
					["Automatically equip blades."] = "สวมใบมีดอัตโนมัติ",
					["Automatically equip thunder spears."] = "สวมหอกสายฟ้าอัตโนมัติ",
					["Automatically prestige."] = "เพรสทีจอัตโนมัติ",
					["Automatically upgrade skills tree."] = "อัปเกรดต้นสกิลอัตโนมัติ",
					["Upgrade the left path."] = "อัปเกรดสายซ้าย",
					["Upgrade the middle path."] = "อัปเกรดสายกลาง",
					["Upgrade the right path."] = "อัปเกรดสายขวา",
					["Automatically craft perks."] = "คราฟต์เพิร์กอัตโนมัติ",
					["Keeps a room ready with these settings."] = "เปิดห้องค้างไว้ตามค่าเหล่านี้",
					["Starts the mission in your room. Remembered next time."] = "เริ่มภารกิจในห้องของคุณ และจำค่าไว้ใช้ครั้งหน้า",
					["Creates the highest difficulty you can play."] = "สร้างห้องความยากสูงสุดที่คุณเล่นได้",
					["Creates the map that has the reward boost now."] = "สร้างห้องแมพที่มีบูสต์รางวัลอยู่ตอนนี้",
					["Keeps a raid room ready with these settings."] = "เปิดห้องเรดค้างไว้ตามค่าเหล่านี้",
					["Starts the raid in your room. Remembered next time."] = "เริ่มเรดในห้องของคุณ และจำค่าไว้ใช้ครั้งหน้า",
					["Presses SKIP [E] once your character loads."] = "กด SKIP [E] เมื่อตัวละครโหลดเสร็จ",
					["Opens the Free chest."] = "เปิดหีบฟรี",
					["Opens the Premium chest. Turn on only if you want it."] = "เปิดหีบพรีเมียม เปิดใช้เมื่อต้องการเท่านั้น",
					["Presses FINISH after the chests open."] = "กด FINISH หลังเปิดหีบเสร็จ",
					["Cannon hits the Colossal, then stops so you can kill it."] = "ปืนใหญ่ยิง Colossal แล้วหยุดให้คุณฆ่าเอง",
					["Also kills titans near Eren while the cannon shoots. Needs Auto Farm."] = "ฆ่าไททันที่เข้าใกล้ Eren ระหว่างยิงปืนใหญ่ ต้องเปิดฟาร์ม",
					["Keeps a wave room ready with these settings."] = "เปิดห้องเวฟค้างไว้ตามค่าเหล่านี้",
					["Starts the wave in your room. Remembered next time."] = "เริ่มเวฟในห้องของคุณ และจำค่าไว้ใช้ครั้งหน้า",
					["Shops at the start of every wave."] = "ซื้อของตอนเริ่มทุกเวฟ",
					["Allow your character to jump infinitely in the air."] = "ให้ตัวละครกระโดดกลางอากาศได้ไม่จำกัด",
					["Prevent being kicked out of the game due to inactivity."] = "ป้องกันการถูกเตะออกจากเกมเพราะไม่ได้ขยับ",
					["Rejoins the game if you are disconnected."] = "เข้าเกมใหม่อัตโนมัติถ้าหลุด",
					["Automatically server hop if an admin joins the game."] = "ย้ายเซิร์ฟเวอร์อัตโนมัติเมื่อแอดมินเข้าเกม",
					["Re-runs the script after you rejoin a server."] = "รันสคริปต์ซ้ำหลังเข้าเซิร์ฟเวอร์ใหม่",
					["Not supported by your executor."] = "executor ของคุณไม่รองรับ",
					["Hides the menu on start. Use the logo button or hotkey to open."] = "ซ่อนเมนูตอนเริ่ม เปิดด้วยปุ่มโลโก้หรือปุ่มลัด",
					["Toggle frame rate limiting on or off."] = "เปิดหรือปิดการจำกัดเฟรมเรต",
					["Auto-removes the map in every mission."] = "ลบแมพอัตโนมัติทุกครั้งที่อยู่ในภารกิจ",
					["Copy current JobId to clipboard for friends to join."] = "คัดลอก JobId ปัจจุบันไปคลิปบอร์ดให้เพื่อนเข้าตาม",
					["Return to the main world."] = "กลับโลกหลัก",
					["Teleport to a different server to find a new one."] = "เทเลพอร์ตไปเซิร์ฟเวอร์อื่นเพื่อหาเซิร์ฟเวอร์ใหม่",
					["Save the current switches into the config in use."] = "บันทึกสวิตช์ปัจจุบันลงในคอนฟิกที่ใช้อยู่",
					["Type a name, then press Create."] = "พิมพ์ชื่อ แล้วกดสร้าง",
					["Saves your current switches under the name above."] = "บันทึกสวิตช์ปัจจุบันตามชื่อด้านบน",
					["Switch to the selected config and apply its switches."] = "สลับไปใช้คอนฟิกที่เลือกและใช้ค่าสวิตช์ของมัน",
					["Delete the selected config."] = "ลบคอนฟิกที่เลือก",
					["Reload the saved configs from file."] = "โหลดรายการคอนฟิกที่บันทึกไว้จากไฟล์ใหม่",
					["Loads the selected config on every start."] = "โหลดคอนฟิกที่เลือกทุกครั้งที่เริ่ม",
					["Stop loading a config automatically."] = "เลิกโหลดคอนฟิกอัตโนมัติ",
					["Resets all switches and the window look. Saved configs stay."] = "รีเซ็ตสวิตช์และหน้าตาทั้งหมด คอนฟิกที่บันทึกไว้ไม่หาย",
					["Apply"] = "ใช้งาน",
					["Apply Image"] = "ใช้รูปนี้",
					["Boost Now"] = "บูสต์ตอนนี้",
					["Copy"] = "คัดลอก",
					["Delete"] = "ลบ",
					["Execute"] = "สั่งทำงาน",
					["Heal"] = "รักษา",
					["Heal Now"] = "รักษาตอนนี้",
					["Join"] = "เข้าร่วม",
					["Join Now"] = "เข้าร่วมตอนนี้",
					["Leave"] = "ออก",
					["Leave Room"] = "ออกจากห้อง",
					["Print"] = "พิมพ์",
					["Refresh"] = "รีเฟรช",
					["Reset"] = "รีเซ็ต",
					["Reset Image"] = "รีเซ็ตรูป",
					["Scan"] = "สแกน",
					["Select"] = "เลือก",
					["Select Now"] = "เลือกตอนนี้",
					["Send Test"] = "ส่งทดสอบ",
					["Shop"] = "ร้านค้า",
					["Shop Now"] = "ช้อปตอนนี้",
					["Test"] = "ทดสอบ",
					["Upgrade"] = "อัปเกรด",
					["Upgrade Now"] = "อัปเกรดตอนนี้",
					["Copy Chest Debug"] = "คัดลอกดีบักหีบ",
					["Copy Claim Debug"] = "คัดลอกดีบักการรับรางวัล",
					["Scan Equipment (Debug)"] = "สแกนอุปกรณ์ (ดีบัก)",
					["Scan Injuries (Debug)"] = "สแกนอาการบาดเจ็บ (ดีบัก)",
					["Scan Shop (Debug)"] = "สแกนร้านค้า (ดีบัก)",
					["Scan Upgrades (Debug)"] = "สแกนอัปเกรด (ดีบัก)",
					["Delete Map"] = "ลบแมพ",
					["Idle"] = "ว่าง",
					["Ready"] = "พร้อม",
					["Off"] = "ปิด",
					["none"] = "ไม่มี",
					["Hidden"] = "ซ่อนอยู่",
					["No rolls yet."] = "ยังไม่มีการสุ่ม",
					["Nothing rolled yet."] = "ยังไม่ได้สุ่มอะไร",
					["Current action..."] = "การทำงานปัจจุบัน...",
					["Accent Color"] = "สีเน้น",
					["Theme Color"] = "สีธีม",
					["Blur Effect"] = "เอฟเฟกต์เบลอ",
					["Shadows Effect"] = "เอฟเฟกต์เงา",
					["Minimize Hotkey"] = "ปุ่มลัดย่อหน้าต่าง",
					["Auto Defend Status"] = "สถานะป้องกันอัตโนมัติ",
					["Auto Play Status"] = "สถานะเล่นอัตโนมัติ",
					["Best Grade Found"] = "เกรดที่ดีที่สุดที่พบ",
					["Blade Upgrade Status"] = "สถานะอัปเกรดใบมีด",
					["Boss Info"] = "ข้อมูลบอส",
					["Boss Status"] = "สถานะบอส",
					["Buy Order"] = "ลำดับการซื้อ",
					["Cannon Status"] = "สถานะปืนใหญ่",
					["Center Hotspot"] = "จุดคลิกตรงกลาง",
					["Chest Status"] = "สถานะหีบ",
					["Claim Status"] = "สถานะการรับรางวัล",
					["Clear Status"] = "สถานะการเคลียร์",
					["Config list"] = "รายการคอนฟิก",
					["Config name"] = "ชื่อคอนฟิก",
					["Cursor Size"] = "ขนาดเคอร์เซอร์",
					["Custom Cursor"] = "เคอร์เซอร์กำหนดเอง",
					["Enable Webhook"] = "เปิดใช้เว็บฮุค",
					["Equipment Status"] = "สถานะอุปกรณ์",
					["FPS Limit Preset"] = "พรีเซ็ตจำกัด FPS",
					["Fail Safe Status"] = "สถานะกันสตรีค",
					["Farm Status"] = "สถานะฟาร์ม",
					["Heal Status"] = "สถานะการรักษา",
					["Image Folder"] = "โฟลเดอร์รูป",
					["Image Source"] = "แหล่งที่มาของรูป",
					["Join Delay"] = "หน่วงเวลาเข้าร่วม",
					["Keep Rarity"] = "เก็บความหายาก",
					["Last Roll"] = "การสุ่มล่าสุด",
					["Leave At Wave"] = "ออกเมื่อถึงเวฟ",
					["List Size"] = "ขนาดรายการ",
					["Loot Status"] = "สถานะการเก็บของ",
					["Mission Status"] = "สถานะภารกิจ",
					["Next Join"] = "การเข้าร่วมครั้งถัดไป",
					["Next Mission"] = "ภารกิจถัดไป",
					["Next Raid"] = "เรดถัดไป",
					["Next Wave"] = "เวฟถัดไป",
					["Only While Menu Is Open"] = "เฉพาะตอนเมนูเปิดอยู่",
					["Raid Status"] = "สถานะเรด",
					["Refill Status"] = "สถานะการเติมของ",
					["Roll Status"] = "สถานะการสุ่ม",
					["Rolled Families"] = "ตระกูลที่สุ่มได้",
					["Routine Status"] = "สถานะรูทีน",
					["Saved Rules"] = "กฎที่บันทึกไว้",
					["Select Character"] = "เลือกตัวละคร",
					["Select Modifiers"] = "เลือกตัวปรับแต่ง",
					["Shop Status"] = "สถานะร้านค้า",
					["Show Rolled Families"] = "แสดงตระกูลที่สุ่มได้",
					["Skill Status"] = "สถานะสกิล",
					["Skip Cutscene Status"] = "สถานะข้ามคัตซีน",
					["Slot"] = "สล็อต",
					["Spin Delay"] = "หน่วงเวลาสปิน",
					["Spin Log"] = "ประวัติสปิน",
					["Spin Status"] = "สถานะสปิน",
					["Stop When 3 Cards Match"] = "หยุดเมื่อการ์ดตรงกัน 3 ใบ",
					["Unlock Mouse In Menu"] = "ปลดล็อกเมาส์ในเมนู",
					["Upgrade Priority"] = "ลำดับความสำคัญการอัปเกรด",
					["Upgrade Status"] = "สถานะการอัปเกรด",
					["Upgrades to Buy"] = "อัปเกรดที่จะซื้อ",
					["Use Spin Delay"] = "ใช้หน่วงเวลาสปิน",
					["Wait For Boss"] = "รอบอส",
					["Wave Status"] = "สถานะเวฟ",
					["Webhook Status"] = "สถานะเว็บฮุค",
					["Webhook URL"] = "ลิงก์เว็บฮุค",
					["When I Get A Keeper"] = "เมื่อได้ของที่ต้องการ",
					["Your Gold"] = "ทองของคุณ",
					["Auto Heal Injuries"] = "รักษาอาการบาดเจ็บอัตโนมัติ",
					["Auto Join Lobby"] = "เข้าล็อบบี้อัตโนมัติ",
					["Auto Loot Crate"] = "เก็บกล่องอัตโนมัติ",
					["Auto Ready"] = "กดพร้อมอัตโนมัติ",
					["Auto Refill [ Wave ]"] = "เติมของอัตโนมัติ [ เวฟ ]",
					["Auto Roll Blessings"] = "สุ่มพรอัตโนมัติ",
					["Auto Spin [ Lucky999+ ]"] = "สปินอัตโนมัติ [ Lucky999+ ]",
					["Auto Upgrade Character"] = "อัปเกรดตัวละครอัตโนมัติ",
					["Auto Upgrade [ Blades ] All"] = "อัปเกรด [ ใบมีด ] ทั้งหมดอัตโนมัติ",
					["Auto Vote Skip"] = "โหวตข้ามอัตโนมัติ",
					["Auto Clear Wave"] = "เคลียร์เวฟอัตโนมัติ",
					["Auto Play"] = "เล่นอัตโนมัติ",
					["Set which upgrade path goes first."] = "ตั้งลำดับว่าจะอัปเกรดสายไหนก่อน",
					["Pauses farming while the boss is missing or loading."] = "หยุดฟาร์มชั่วคราวเมื่อบอสยังไม่มาหรือกำลังโหลด",
					["Loots your own crate with NoClip."] = "เก็บกล่องของตัวเองด้วย NoClip",
					["Auto roll your family."] = "สุ่มตระกูลของคุณอัตโนมัติ",
					["Auto upgrade the skill tree."] = "อัปเกรดต้นสกิลอัตโนมัติ",
					["Auto-pick the best grade or boost mission."] = "เลือกเกรดที่ดีที่สุดหรือภารกิจบูสต์ให้อัตโนมัติ",
					["Automatically enables NoClip while looting."] = "เปิด NoClip อัตโนมัติขณะเก็บของ",
					["Presses SELECT on your slot when the screen appears."] = "กด SELECT ที่ช่องที่เลือกให้เมื่อหน้าจอขึ้น",
					["Presses Ready on the skip-wait vote."] = "กด Ready ตอนโหวตข้ามเวลารอ",
					["Presses Ready on the start vote."] = "กด Ready ตอนโหวตเริ่ม",
					["Automatically prestige and choose your boosts."] = "เพรสทีจและเลือกบูสต์ให้อัตโนมัติ",
					["Auto upgrades and equips Blade, ODM gear and Spears."] = "อัปเกรดและสวมใบมีด ODM หอกสายฟ้าให้อัตโนมัติ",
					["Choose a saved config."] = "เลือกคอนฟิกที่บันทึกไว้",
					["Choose target frame rate limit."] = "เลือกค่าจำกัดเฟรมเรตเป้าหมาย",
					["Choose which character slot to use (one at a time)."] = "เลือกสล็อตตัวละครที่จะใช้ (ทีละหนึ่ง)",
					["Choose which families to keep."] = "เลือกตระกูลที่ต้องการเก็บ",
					["Claims ready rewards. Open Quests / Achievements to refresh."] = "รับรางวัลที่พร้อมรับ เปิดหน้าเควสต์/ความสำเร็จเพื่อรีเฟรช",
					["Click at the image center, not its corner."] = "คลิกที่กลางรูปแทนมุมซ้ายบน",
					["Configure advanced player modifications and tools."] = "ตั้งค่าการปรับแต่งผู้เล่นและเครื่องมือขั้นสูง",
					["Copies visible OPEN buttons (send if a chest won't open)."] = "คัดลอกปุ่ม OPEN ที่เห็น (ส่งให้ผู้พัฒนาถ้าหีบไม่เปิด)",
					["Copy all rolls to the clipboard."] = "คัดลอกผลการสุ่มทั้งหมดไปคลิปบอร์ด",
					["Core features and settings"] = "ฟีเจอร์หลักและการตั้งค่า",
					["Countdown to the next start."] = "นับถอยหลังถึงการเริ่มครั้งถัดไป",
					["Countdown until the next join-lobby request."] = "นับถอยหลังถึงคำขอเข้าล็อบบี้ครั้งถัดไป",
					["Counts the Waves Cleared shown in the objectives."] = "นับจำนวนเวฟที่เคลียร์ตามที่แสดงในเป้าหมาย",
					["Counts wins while Auto Fail Safe is on."] = "นับจำนวนครั้งที่ชนะขณะเปิดระบบกันสตรีค",
					["Loot and kills come first. Heal, upgrades and shop go in between."] = "เก็บกล่องและฆ่าไททันก่อน ส่วนรักษา อัปเกรด ร้านค้าสลับทำตรงกลาง",
					["Create your raid room first, then turn on Auto Start."] = "สร้างห้องเรดก่อน แล้วค่อยเปิดเริ่มอัตโนมัติ",
					["Create your room first, then turn on Auto Start."] = "สร้างห้องก่อน แล้วค่อยเปิดเริ่มอัตโนมัติ",
					["Create your wave room first, then turn on Auto Start."] = "สร้างห้องเวฟก่อน แล้วค่อยเปิดเริ่มอัตโนมัติ",
					["Current step and last result."] = "ขั้นตอนปัจจุบันและผลลัพธ์ล่าสุด",
					["Customize the look of the interface."] = "ปรับหน้าตาของอินเทอร์เฟซ",
					["Copy from Discord Webhooks settings. Keep it private."] = "คัดลอกจากการตั้งค่า Webhook ของ Discord เก็บเป็นความลับ",
					["Display current server details and identifiers."] = "แสดงรายละเอียดและรหัสของเซิร์ฟเวอร์ปัจจุบัน",
					["Won't visit NPCs unless you have this much gold. 0 = off."] = "ไม่ไปหา NPC ถ้าทองน้อยกว่านี้ 0 = ปิด",
					["Download / load the image and use it as the cursor."] = "ดาวน์โหลด/โหลดรูปแล้วใช้เป็นเคอร์เซอร์",
					["Draw a virtual cursor on top of everything."] = "วาดเคอร์เซอร์เสมือนไว้เหนือทุกอย่าง",
					["Enable frosted glass blur effect behind the window."] = "เปิดเอฟเฟกต์เบลอแบบกระจกฝ้าหลังหน้าต่าง",
					["Enable smooth dropshadow around the script window."] = "เปิดเงาที่นุ่มนวลรอบหน้าต่างสคริปต์",
					["Flies to the refill tank and presses R."] = "บินไปที่ถังเติมของและกด R ให้",
					["Frees the mouse while the menu is open."] = "ปล่อยเมาส์ตอนเมนูเปิดเพื่อให้คลิกได้",
					["Go back to the default Roblox arrow."] = "กลับไปใช้ลูกศร Roblox เริ่มต้น",
					["Buys your picked upgrades at Cole once per wave."] = "ซื้ออัปเกรดที่เลือกที่ Cole ครั้งเดียวต่อเวฟ",
					["Presses UPGRADE ALL at Lulu once per wave."] = "กด UPGRADE ALL ที่ Lulu ครั้งเดียวต่อเวฟ",
					["Shops at Orange once per wave."] = "ไปซื้อของที่ Orange ครั้งเดียวต่อเวฟ",
					["Spins the Blessings machine at 2,000+ gold."] = "สุ่มเครื่องพรเมื่อมีทอง 2,000 ขึ้นไป",
					["Heals injuries at Youmii once per wave."] = "ไปรักษาอาการบาดเจ็บที่ Youmii ครั้งเดียวต่อเวฟ",
					["Hidden. Turn on 'Show Rolled Families'."] = "ซ่อนอยู่ เปิด 'แสดงตระกูลที่สุ่มได้' เพื่อดู",
					["Hide the virtual cursor when the menu is closed."] = "ซ่อนเคอร์เซอร์เสมือนเมื่อปิดเมนู",
					["Highest difficulty the last room got."] = "ความยากสูงสุดที่ห้องล่าสุดได้",
					["How long the boss must stay loaded before farming."] = "เวลาที่บอสต้องโหลดครบก่อนเริ่มฟาร์ม",
					["Slows mission end and breaks long win streaks."] = "ไม่ให้ด่านจบเร็วเกินไป และตัดสตรีคชนะ",
					["Keep this rarity or higher. Off = ignore rarity."] = "เก็บความหายากนี้ขึ้นไป ปิด = ไม่สนความหายาก",
					["Keeps pressing ROLL for you."] = "กด ROLL ซ้ำให้เรื่อย ๆ",
					["Leave the current mission room."] = "ออกจากห้องภารกิจปัจจุบัน",
					["Leave the current raid room."] = "ออกจากห้องเรดปัจจุบัน",
					["Leave the current wave room."] = "ออกจากห้องเวฟปัจจุบัน",
					["Leave the match once enough waves are cleared."] = "ออกจากแมตช์เมื่อเคลียร์เวฟครบตามกำหนด",
					["Go to lobby when Waves Cleared hits the number below."] = "กลับล็อบบี้เมื่อเวฟที่ผ่านถึงจำนวนด้านล่าง",
					["Wave Upgrades"] = "อัปเกรดเวฟ",
					["Spends wave gold and tokens while a wave match is running."] = "ใช้ทองและโทเคนของเวฟระหว่างที่แมตช์เวฟกำลังเล่นอยู่",
					["Auto Collect Skills Crate"] = "เก็บกล่องสกิลอัตโนมัติ",
					["Teleports to your crate, then drops it at the Skills zone. Farm pauses meanwhile."] = "วาร์ปไปที่กล่องของคุณ แล้วนำไปส่งที่โซนสกิล ระหว่างนั้นฟาร์มจะหยุดชั่วคราว",
					["Auto Upgrade Wave Gear"] = "อัปเกรดอุปกรณ์เวฟอัตโนมัติ",
					["Upgrades all ODM, Blade and Thunder Spear stats with wave gold."] = "อัปเกรดค่าสถานะ ODM ดาบ และหอกสายฟ้าทั้งหมดด้วยทองของเวฟ",
					["Auto Upgrade [Blades All]"] = "อัปเกรดดาบทั้งหมดอัตโนมัติ",
					["Auto Buy Wave Shop"] = "ซื้อของในร้านเวฟอัตโนมัติ",
					["Buys the shop items that match the rarities below, every wave."] = "ซื้อไอเทมในร้านที่ตรงกับความหายากด้านล่างทุกเวฟ",
					["Shop Tabs"] = "แท็บร้านค้า",
					["Tick the shop tabs Auto Buy Wave Shop should buy from."] = "ติ๊กแท็บร้านที่ให้ซื้อ",
					["Shop Rarity"] = "ความหายากที่ซื้อ",
					["Tick the rarities to buy (Mythic = Mythic perks)."] = "ติ๊กความหายากที่จะซื้อ (Mythic = เพิร์ก Mythic)",
					["Upgrades every Blade / ODM / Crit stat in one go with wave gold."] = "อัปเกรดสเตตัสดาบ / ODM / คริทั้งหมดในครั้งเดียวด้วยทองของเวฟ",
					["Auto Buy Base Upgrades"] = "ซื้ออัปเกรดฐานอัตโนมัติ",
					["Buys the HQ upgrades ticked below with wave gold."] = "ซื้ออัปเกรดฐานที่เลือกไว้ด้านล่างด้วยทองของเวฟ",
					["Base: Max"] = "ฐาน: Max",
					["Base: Regen"] = "ฐาน: Regen",
					["Base: Replenish"] = "ฐาน: Replenish",
					["Base: Refills"] = "ฐาน: Refills",
					["Base: Revive"] = "ฐาน: Revive",
					["Included in Auto Buy Base Upgrades."] = "รวมอยู่ในการซื้ออัปเกรดฐานอัตโนมัติ",
					["Auto Buy Thunder Spears"] = "ซื้อหอกสายฟ้าอัตโนมัติ",
					["Buys Thunder Spears from the wave shop when you run out."] = "ซื้อหอกสายฟ้าจากร้านค้าเวฟเมื่อหอกหมด",
					["Spins the blessing machine with wave tokens."] = "สุ่มเครื่องพรด้วยโทเคนของเวฟ",
					["Die At Wave"] = "ตายที่เวฟ",
					["Kills your character once enough waves are cleared."] = "ทำให้ตัวละครตายเมื่อเคลียร์เวฟได้ครบ",
					["Kills your character once Waves Cleared reaches the number below."] = "ทำให้ตัวละครตายเมื่อเวฟที่ผ่านถึงจำนวนด้านล่าง",
					["Die After Waves Cleared"] = "ตายหลังเคลียร์เวฟ",
					["Limit the frame rate of the game."] = "จำกัดเฟรมเรตของเกม",
					["Manage special visual styles for your script window."] = "จัดการสไตล์พิเศษของหน้าต่างสคริปต์",
					["Map with the reward boost right now."] = "แมพที่มีบูสต์รางวัลอยู่ตอนนี้",
					["Master switch. Wave features only run while ON."] = "สวิตช์หลัก ฟีเจอร์เวฟจะทำงานเมื่อเปิดเท่านั้น",
					["Live reading, to check the FPS lock."] = "ค่าสดเพื่อเช็กว่าล็อก FPS ทำงานไหม",
					["Must be ON for all Wave features. OFF pauses them all."] = "ต้องเปิดไว้ให้ฟีเจอร์เวฟทำงาน ปิดจะหยุดทั้งหมด",
					["On: wait after every roll. Off: continue right away."] = "เปิด: รอหลังสุ่มทุกครั้ง ปิด: ไปต่อทันที",
					["Changes icons, switches and buttons only."] = "เปลี่ยนเฉพาะไอคอน สวิตช์ และปุ่ม",
					["Only hits titans with the nape within this range."] = "โจมตีเฉพาะไททันที่ต้นคออยู่ในระยะนี้",
					["Open the Family page to see your current family live."] = "เปิดหน้า Family เพื่อดูตระกูลปัจจุบันของคุณแบบสด",
					["Open Quests, click each category, then Achievements, then Copy."] = "เปิดเควสต์ กดทุกหมวด แล้วเปิดความสำเร็จ จากนั้นกดคัดลอก",
					["Order: Heal, Upgrades, Shop, Blessings."] = "ลำดับ: รักษา อัปเกรด ร้านค้า พร",
					["Image link, file name or Roblox asset id (PNG/JPG)."] = "ลิงก์รูป ชื่อไฟล์ หรือ asset id (PNG/JPG)",
					["Pick one slot. SELECT is pressed for you."] = "เลือกช่องเดียว สคริปต์กด SELECT ให้",
					["Pick map and difficulty, then enable Auto Create."] = "เลือกแมพและความยาก แล้วเปิดสร้างเวฟอัตโนมัติ",
					["Pick mission, objective, difficulty and modifiers."] = "เลือกภารกิจ เป้าหมาย ความยาก และตัวปรับแต่ง",
					["Pick which upgrades to buy from Cole."] = "เลือกอัปเกรดที่จะซื้อจาก Cole",
					["Posts to Discord after a match. Needs a Webhook URL."] = "ส่งไป Discord เมื่อแมตช์จบ ต้องมี Webhook URL",
					["Press SELECT on the chosen slot once."] = "กด SELECT ที่สล็อตที่เลือกหนึ่งครั้ง",
					["Press to hide or show the window."] = "กดเพื่อซ่อนหรือแสดงหน้าต่าง",
					["Presses Ready for you when the vote to start appears."] = "กดพร้อมให้เมื่อโหวตเริ่มปรากฏ",
					["Presses skill keys 1-5. Instant = tap, Hold = hold."] = "กดปุ่มสกิล 1-5 ให้ Instant = แตะ Hold = กดค้าง",
					["Prints boss state to Console (F9). Use it if the boss is stuck."] = "พิมพ์สถานะบอสลงคอนโซล (F9) ใช้ตอนบอสค้าง",
					["Put your PNG/JPG here, then type its name above."] = "วางรูป PNG/JPG ที่นี่ แล้วพิมพ์ชื่อไฟล์ด้านบน",
					["Quick tools to copy identifiers or switch servers."] = "เครื่องมือด่วนสำหรับคัดลอกรหัสหรือสลับเซิร์ฟเวอร์",
					["Raids start at Hard. Colossal Titan is Aberrant only."] = "เรดเริ่มที่ Hard ส่วน Colossal Titan มีเฉพาะ Aberrant",
					["Read from the HUD."] = "อ่านจาก HUD",
					["Read from your data. N/A = not found."] = "อ่านจากข้อมูลผู้เล่น N/A = ไม่พบค่า",
					["Recent rolls to show (5 - 100)."] = "จำนวนการสุ่มล่าสุดที่จะแสดง (5 - 100)",
					["Removes the map on your screen to cut lag. Rejoin to restore."] = "ลบแมพบนหน้าจอเราเพื่อลดแลค เข้าใหม่เพื่อให้กลับมา",
					["Result of the last apply."] = "ผลลัพธ์ของการใช้งานล่าสุด",
					["Result of the last request."] = "ผลลัพธ์ของคำขอล่าสุด",
					["Result of the last send."] = "ผลลัพธ์ของการส่งล่าสุด",
					["Rewards claimed since the script started."] = "รางวัลที่รับตั้งแต่สคริปต์เริ่มทำงาน",
					["Rolls (2,000 gold each), then flies back."] = "สุ่ม (ครั้งละ 2,000 ทอง) แล้วบินกลับที่เดิม",
					["Run one shopping round right now."] = "ช้อปหนึ่งรอบตอนนี้",
					["Same as Auto Farm [ Blades ], but you stay in place."] = "เหมือนฟาร์ม [ ใบมีด ] แต่ยืนอยู่ที่เดิม",
					["Save your settings under a name (e.g. FarmBoss)."] = "บันทึกการตั้งค่าของคุณภายใต้ชื่อหนึ่ง (เช่น FarmBoss)",
					["Seconds to wait after each roll (0.5 - 10)."] = "วินาทีที่รอหลังสุ่มแต่ละครั้ง (0.5 - 10)",
					["Send one test message now."] = "ส่งข้อความทดสอบหนึ่งข้อความตอนนี้",
					["Send the join-lobby request every Join Delay seconds."] = "ส่งคำขอเข้าล็อบบี้ทุก ๆ ตามวินาทีของหน่วงเวลาเข้าร่วม",
					["Send the join-lobby request once."] = "ส่งคำขอเข้าล็อบบี้หนึ่งครั้ง",
					["Share your config with a short code, or import one."] = "แชร์คอนฟิกด้วยรหัสสั้น หรือนำเข้ารหัส",
					["Posts a match report to Discord after each match."] = "ส่งรายงานแมตช์ไป Discord ทุกครั้งที่จบ",
					["Webhook Language"] = "ภาษาของเว็บฮุค",
					["Language the Discord bot writes the report in."] = "ภาษาที่บอต Discord ใช้เขียนรายงาน",
					["Include Match Stats"] = "รวมสถิติของแมตช์",
					["Adds time, damage, kills, crits, perks and items."] = "เพิ่มเวลา ดาเมจ ยอดฆ่า คริ เพิร์ก และของ",
					["Hold Last Titan"] = "เก็บไททันตัวสุดท้าย",
					["ON: keeps the last titan alive until Safe Time ends."] = "เปิด: เว้นไททันตัวสุดท้ายไว้จนครบ Safe Time",
					["Sends a reward summary to Discord after each match."] = "ส่งสรุปรางวัลไป Discord ทุกครั้งที่จบแมตช์",
					["Set a priority for each memory (0 - 10)."] = "ตั้งลำดับความสำคัญของแต่ละ memory (0 - 10)",
					["Shoots the wall cannon at the Colossal Titan's nape."] = "ยิงปืนใหญ่ประจำกำแพงใส่ต้นคอ Colossal Titan",
					["Show or hide the list."] = "แสดงหรือซ่อนรายการ",
					["Size in pixels (12 - 128)."] = "ขนาดเป็นพิกเซล (12 - 128)",
					["Skips cutscenes and opens the reward chest."] = "ข้ามคัตซีนและเปิดหีบรางวัลให้",
					["Spawned / loading / ready."] = "เกิดแล้ว / กำลังโหลด / พร้อม",
					["Kills titans in range while standing still. Turns other farms off."] = "ยืนนิ่งฆ่าไททันในระยะ ปิดฟาร์มอื่นขณะเปิด",
					["Stop, store it and keep rolling, or ask me."] = "หยุด เก็บไว้แล้วสุ่มต่อ หรือถามฉัน",
					["Stops when 3 matching cards land."] = "หยุดสุ่มเมื่อได้การ์ดตรงกัน 3 ใบ",
					["Tap a family to add / remove"] = "แตะตระกูลเพื่อเพิ่ม / ลบ",
					["The essentials - turn these on and go"] = "ของจำเป็น เปิดแล้วเล่นได้เลย",
					["The shortcut that hides and shows the window."] = "ปุ่มลัดที่ซ่อนและแสดงหน้าต่าง",
					["The specific place ID of this server instance."] = "Place ID เฉพาะของเซิร์ฟเวอร์นี้",
					["The unique ID of this game universe."] = "รหัสเฉพาะของจักรวาลเกมนี้",
					["The whole palette, not just light or dark."] = "ทั้งชุดสี ไม่ใช่แค่โหมดสว่างหรือมืด",
					["Tick the Modifiers to apply after creating."] = "ติ๊กตัวปรับแต่งที่จะใช้หลังสร้างห้อง",
					["Titans closer than this to Eren are killed first."] = "ไททันที่ใกล้ Eren กว่าระยะนี้จะถูกฆ่าก่อน",
					["Seconds to wait before pressing SKIP. 0 = fastest."] = "วินาทีที่รอก่อนกด SKIP 0 = เร็วสุด",
					["Used when you cannot afford everything."] = "ใช้เมื่อคุณมีเงินไม่พอซื้อทุกอย่าง",
					["Shows a cursor even if the game locks the mouse."] = "แสดงเคอร์เซอร์แม้เกมล็อกเมาส์",
					["Visit Cole and buy the selected upgrades right now."] = "ไปหา Cole และซื้ออัปเกรดที่เลือกตอนนี้",
					["Visit Lulu and press UPGRADE ALL right now."] = "ไปหา Lulu และกด UPGRADE ALL ตอนนี้",
					["Visit Youmii and heal right now."] = "ไปหา Youmii และรักษาตอนนี้",
					["Buys selected upgrades at each wave start. Needs gold."] = "ซื้ออัปเกรดที่เลือกตอนเริ่มเวฟ ต้องมีทอง",
					["Upgrades all blade stats at each wave start. Needs gold."] = "อัปเกรดสเตตัสใบมีดทั้งหมดตอนเริ่มเวฟ ต้องมีทอง",
					["Heals broken limbs at each wave start. Needs gold."] = "รักษาแขนขาที่หักตอนเริ่มเวฟ ต้องมีทอง",
					["Waits for the boss to fully load before farming."] = "รอบอสโหลดครบก่อนเริ่มฟาร์ม",
					["What Auto Cannon is doing."] = "ปืนใหญ่อัตโนมัติกำลังทำอะไร",
					["What Auto Defend is doing."] = "ป้องกันอัตโนมัติกำลังทำอะไร",
					["Auto Farm status and why it is paused."] = "สถานะฟาร์ม และเหตุผลที่หยุด",
					["What Auto Open Chest sees right now."] = "สิ่งที่เปิดหีบอัตโนมัติมองเห็นตอนนี้",
					["What Auto Skip Cutscene is doing."] = "ข้ามคัตซีนอัตโนมัติกำลังทำอะไร",
					["What Auto Spin is doing now."] = "สปินอัตโนมัติกำลังทำอะไรอยู่",
					["What the script is doing right now."] = "สคริปต์กำลังทำอะไรอยู่",
					["What to do when a mission ends"] = "สิ่งที่จะทำเมื่อภารกิจจบ",
					["Refills at the nearest tank when out, then flies back."] = "ของหมดจะไปเติมที่ถังใกล้สุด แล้วบินกลับ",
					["Which parts are running."] = "ส่วนที่กำลังทำงานอยู่",
					["Equipment open: prints visible text/buttons to F9."] = "เปิดหน้าอุปกรณ์: พิมพ์ข้อความ/ปุ่มลง F9",
					["Injuries open: prints visible text/buttons to F9."] = "เปิดหน้าบาดเจ็บ: พิมพ์ข้อความ/ปุ่มลง F9",
					["Market open: prints every card to the F9 console."] = "เปิดตลาดไว้: พิมพ์ทุกการ์ดลงคอนโซล F9",
					["Upgrades open: prints visible text/buttons to F9."] = "เปิดหน้าอัปเกรด: พิมพ์ข้อความ/ปุ่มลง F9",
					["Your roll history."] = "ประวัติการสุ่มของคุณ",
					["AZ AOTR v2 - Auto Spin"] = "AZ AOTR v2 - สปินอัตโนมัติ",
				},
				ES = {
					["Menu"] = "Menú",
					["Menu Lobby"] = "Menú Lobby",
					["Status"] = "Estado",
					["Account"] = "Cuenta",
					["In-Game"] = "En Partida",
					["Lobby"] = "Lobby",
					["Game Mode"] = "Modo de Juego",
					["Misc"] = "Varios",
					["Auto Farm"] = "Auto Farmeo",
					["Auto Quest"] = "Auto Misiones",
					["Auto Skill"] = "Auto Habilidad",
					["Progression"] = "Progresión",
					["Skill Trees"] = "Árboles de Habilidad",
					["Perks"] = "Ventajas",
					["Missions"] = "Misiones",
					["Wave Mode"] = "Modo Oleadas",
					["Raid Mode"] = "Modo Raid",
					["Advanced"] = "Avanzado",
					["Server"] = "Servidor",
					["Windows"] = "Ventana",
					["Config"] = "Config",
					["Cursor"] = "Cursor",
					["Language"] = "Idioma",
					["Settings​"] = "Ajustes​",
					["⌨ Input"] = "⌨ Entrada",
					["▶ Auto Play"] = "▶ Auto Jugar",
					["Equipment"] = "Equipo",
					["Raid Settings"] = "Ajustes de Raid",
					["Advanced Settings"] = "Ajustes Avanzados",
					["After the Match"] = "Después de la Partida",
					["Settings Roll"] = "Ajustes de Sorteo",
					["Windows Effects"] = "Efectos de Ventana",
					["Auto Upgrade Character [ Cole ]"] = "Auto Mejorar Personaje [ Cole ]",
					["Wave Settings"] = "Ajustes de Oleada",
					["Server Information"] = "Información del Servidor",
					["Auto Claim"] = "Auto Reclamar",
					["Raid Extras"] = "Extras de Raid",
					["Customs Color"] = "Colores Personalizados",
					["Character Selection"] = "Selección de Personaje",
					["Auto Roll Blessings [ Roll ]"] = "Auto Sorteo de Bendiciones [ Roll ]",
					["Roll Family"] = "Sortear Familia",
					["Colossal Titan"] = "Titán Colosal",
					["Prestige Section"] = "Sección de Prestigio",
					["Server Actions"] = "Acciones del Servidor",
					["Configuration"] = "Configuración",
					["📊 Account Overview"] = "Resumen de la Cuenta",
					["Mission Settings"] = "Ajustes de Misión",
					["Show Roll"] = "Mostrar Sorteo",
					["Share config"] = "Compartir config",
					["Webhook"] = "Webhook",
					["Crafting"] = "Fabricación",
					["Mouse cursor"] = "Cursor del ratón",
					["Cursor image"] = "Imagen del cursor",
					["Advance Missions"] = "Misiones Avanzadas",
					["Safety"] = "Seguridad",
					["Boss Check"] = "Revisión del Jefe",
					["Auto Mission"] = "Auto Misión",
					["Auto Raid"] = "Auto Raid",
					["Auto Wave"] = "Auto Oleada",
					["Memories Priority"] = "Prioridad de Memories",
					["Wave Routine"] = "Rutina de Oleada",
					["Auto Heal Injuries [ Youmii ]"] = "Auto Curar Heridas [ Youmii ]",
					["Auto Farm [ Blades ]"] = "Auto Farmeo [ Espadas ]",
					["Auto Farm [ Thunder Spears ]"] = "Auto Farmeo [ Lanzas de Trueno ]",
					["Bypass Farm (No Shadow Ban)"] = "Farmeo Bypass (Sin Shadow Ban)",
					["Auto Reload"] = "Auto Recargar",
					["Auto Refills [ Blade ]"] = "Auto Rellenar [ Espada ]",
					["Auto Refills [ Thunder Spears ]"] = "Auto Rellenar [ Lanzas de Trueno ]",
					["Damage Multiplier ( x10 )"] = "Multiplicador de Daño ( x10 )",
					["Auto Retry"] = "Auto Reintentar",
					["Auto Leave"] = "Auto Salir",
					["Auto Leave After X Matches"] = "Auto Salir Tras X Partidas",
					["Auto Fail Safe"] = "Auto Seguro de Racha",
					["Auto Claim Main Quests"] = "Auto Reclamar Misiones Principales",
					["Auto Claim Side Quests"] = "Auto Reclamar Misiones Secundarias",
					["Auto Claim Achievements"] = "Auto Reclamar Logros",
					["Auto Claim Weekly Quests"] = "Auto Reclamar Misiones Semanales",
					["Auto Claim Daily Quests"] = "Auto Reclamar Misiones Diarias",
					["Auto Open Pages"] = "Auto Abrir Páginas",
					["Auto Upgrade Gear ( Blade )"] = "Auto Mejorar Equipo ( Espada )",
					["Auto Upgrade Gear ( Thunder Spears )"] = "Auto Mejorar Equipo ( Lanzas de Trueno )",
					["Auto Equip Blade"] = "Auto Equipar Espada",
					["Auto Equip Thunder Spears"] = "Auto Equipar Lanzas de Trueno",
					["Auto Prestige"] = "Auto Prestigio",
					["Auto Upgrade Skills"] = "Auto Mejorar Habilidades",
					["Left"] = "Izquierda",
					["Middle"] = "Centro",
					["Right"] = "Derecha",
					["Auto Craft Perks"] = "Auto Fabricar Ventajas",
					["Auto Create Mission"] = "Auto Crear Misión",
					["Auto Start Missions"] = "Auto Iniciar Misiones",
					["Auto Select Best Grade"] = "Auto Elegir Mejor Grado",
					["⚠️ Warning"] = "⚠️ Advertencia",
					["In-game warnings last 60 minutes each. 5/5 = Shadow Ban."] = "Cada advertencia del juego dura 60 minutos. 5/5 = Shadow Ban.",
					["Warnings (60 min each)"] = "Advertencias (60 min cada una)",
					["Counted from warning messages shown in the game."] = "Se cuentan desde los mensajes de advertencia del juego.",
					["Shadow Ban Status"] = "Estado de Shadow Ban",
					["Turns to Shadow Ban when warnings reach 5/5."] = "Pasa a Shadow Ban al llegar a 5/5.",
					["Next Warning Expires"] = "Próxima advertencia expira",
					["Time left before the oldest warning is removed."] = "Tiempo restante antes de quitar la advertencia más antigua.",
					["Clear"] = "Normal",
					["Enabled Slots"] = "Ranuras activas",
					["Tick the skill slots (keys 1-5) to auto press."] = "Marca las ranuras de habilidad (teclas 1-5) para pulsar automáticamente.",
					["Hold Slots"] = "Ranuras mantenidas",
					["Tick slots to hold the key. Unticked slots are tapped (Instant)."] = "Marca las ranuras que se mantienen pulsadas. Las demás se tocan (Instant).",
					["Slot 1"] = "Ranura 1",
					["Slot 2"] = "Ranura 2",
					["Slot 3"] = "Ranura 3",
					["Slot 4"] = "Ranura 4",
					["Slot 5"] = "Ranura 5",
					["Advance: Auto Start Missions"] = "Avanzado: Auto Iniciar Misiones",
					["Advance: Select Objective"] = "Avanzado: Seleccionar objetivo",
					["Advance: Select Difficulty"] = "Avanzado: Seleccionar dificultad",
					["Advance: Select Modifiers"] = "Avanzado: Elegir Modificadores",
					["Advance: Join Delay"] = "Avanzado: Retraso para Unirse",
					["Auto Select Boost Mission"] = "Auto Elegir Misión con Bonus",
					["Auto Create Raid"] = "Auto Crear Raid",
					["Enable [ Auto Farm Raid ]"] = "Activar [ Auto Farm Raid ]",
					["Boss Only (Phase 2)"] = "Solo jefe (Fase 2)",
					["Auto Start Raid"] = "Auto Iniciar Raid",
					["Auto Skip Cutscene"] = "Auto Saltar Escena",
					["Auto Open Chest (Free)"] = "Auto Abrir Cofre (Gratis)",
					["Auto Open Chest (Premium)"] = "Auto Abrir Cofre (Premium)",
					["Auto Finish Chest"] = "Auto Terminar Cofre",
					["Auto Cannon (Colossal Titan)"] = "Auto Cañón (Titán Colosal)",
					["Auto Defend (only Eren Thunder Spears)"] = "Auto Defender (solo Eren Lanzas de Trueno)",
					["Auto Create Wave"] = "Auto Crear Oleada",
					["Auto Start Waves"] = "Auto Iniciar Oleadas",
					["Auto Shop [ Orange ]"] = "Auto Tienda [ Orange ]",
					["Infinite Jump"] = "Salto Infinito",
					["Anti-AFK"] = "Anti-AFK",
					["Auto Rejoin"] = "Auto Reconectar",
					["Anti Admin"] = "Anti Admin",
					["Auto Execute"] = "Auto Ejecutar",
					["Auto Hide Menu"] = "Auto Ocultar Menú",
					["Enable FPS Lock"] = "Activar Límite de FPS",
					["Auto Delete Map"] = "Auto Borrar Mapa",
					["Copy JobId"] = "Copiar JobId",
					["Rejoin Server"] = "Reentrar al Servidor",
					["Server Hop"] = "Cambiar de Servidor",
					["Enter Save Config"] = "Guardar Config en Uso",
					["Create config"] = "Crear config",
					["Load config"] = "Cargar config",
					["Delete config"] = "Borrar config",
					["Refresh list"] = "Actualizar lista",
					["Set as autoload"] = "Poner como autocarga",
					["Reset autoload"] = "Quitar autocarga",
					["Reset to defaults"] = "Restablecer valores",
					["Automatically completes missions with Blades."] = "Completa misiones automáticamente con Espadas.",
					["Automatically completes missions with Thunder Spears."] = "Completa misiones automáticamente con Lanzas de Trueno.",
					["Reloads your blades when they run out."] = "Recarga tus espadas cuando se agotan.",
					["Refills at the station when blades run out."] = "Rellena en la estación cuando se acaban las espadas y no quedan de repuesto.",
					["Refills at the station when Spears run out."] = "Rellena en la estación cuando se acaban tus Lanzas de Trueno.",
					["Deal 10x damage to Titans."] = "Haces 10 veces más daño a los Titanes.",
					["Automatically Retry when completed."] = "Reintenta automáticamente al terminar.",
					["Leave to the lobby right when the match ends."] = "Vuelve al lobby justo cuando termina la partida.",
					["Retry up to the set amount, then leave. Needs Auto Retry."] = "Reintenta hasta la cantidad indicada y luego sale (requiere Auto Reintentar). No usar junto con Auto Salir.",
					["Auto-jumps while farming so your gas gets used."] = "Salta automáticamente mientras farmeas para gastar gas.",
					["Matches to retry before leaving."] = "Partidas a reintentar antes de salir (usado por Auto Salir Tras X Partidas).",
					["Loses the next match on purpose, then resets the streak."] = "Cuando la racha de victorias llega al número de arriba, la siguiente partida se pierde a propósito: te quedas quieto y los titanes te matan, y la racha se reinicia.",
					["Automatically claim the main quests."] = "Reclama las misiones principales automáticamente.",
					["Automatically claim the side quests."] = "Reclama las misiones secundarias automáticamente.",
					["Automatically claim achievements."] = "Reclama los logros automáticamente.",
					["Automatically claim the weekly quests."] = "Reclama las misiones semanales automáticamente.",
					["Automatically claim the daily quests."] = "Reclama las misiones diarias automáticamente.",
					["Opens Achievements when the red ! shows, claims, then closes."] = "Cuando el juego muestra el ! rojo en el icono de Logros, abre esa página, reclama y la cierra (como un jugador).",
					["Automatically upgrade BLADE & ODM."] = "Mejora automáticamente ESPADA y ODM.",
					["Automatically upgrade thunder spears."] = "Mejora automáticamente las lanzas de trueno.",
					["Automatically equip blades."] = "Equipa las espadas automáticamente.",
					["Automatically equip thunder spears."] = "Equipa las lanzas de trueno automáticamente.",
					["Automatically prestige."] = "Hace prestigio automáticamente.",
					["Automatically upgrade skills tree."] = "Mejora el árbol de habilidades automáticamente.",
					["Upgrade the left path."] = "Mejora el camino izquierdo.",
					["Upgrade the middle path."] = "Mejora el camino central.",
					["Upgrade the right path."] = "Mejora el camino derecho.",
					["Automatically craft perks."] = "Fabrica ventajas automáticamente.",
					["Keeps a room ready with these settings."] = "Mantiene una sala lista con estos ajustes. Se recuerda para la próxima vez.",
					["Starts the mission in your room. Remembered next time."] = "Inicia la misión en tu sala. Se recuerda para la próxima vez.",
					["Creates the highest difficulty you can play."] = "Crea la dificultad más alta que puedes jugar.",
					["Creates the map that has the reward boost now."] = "Crea el mapa que tiene el bonus de recompensa ahora.",
					["Keeps a raid room ready with these settings."] = "Mantiene una sala de raid lista con estos ajustes. Se recuerda para la próxima vez.",
					["Starts the raid in your room. Remembered next time."] = "Inicia la raid en tu sala. Se recuerda para la próxima vez.",
					["Presses SKIP [E] once your character loads."] = "Pulsa SKIP [E] en las escenas cuando tu personaje haya cargado.",
					["Opens the Free chest."] = "Pulsa OPEN en el cofre gratis cuando aparece la pantalla de cofres.",
					["Opens the Premium chest. Turn on only if you want it."] = "Pulsa OPEN en el cofre Premium. Actívalo solo si quieres abrirlo.",
					["Presses FINISH after the chests open."] = "Pulsa FINISH después de abrir los cofres que elegiste.",
					["Cannon hits the Colossal, then stops so you can kill it."] = "Fase 1: sube al cañón de la muralla y dispara al Titán Colosal hasta la escena (Stall Bertholdt completado). Fase 2: el cañón se detiene para que mates al Colosal.",
					["Also kills titans near Eren while the cannon shoots. Needs Auto Farm."] = "Fase 1: mientras el cañón dispara, el Auto Farmeo también mata a los titanes que se acercan a Eren. Requiere Auto Farmeo activado.",
					["Keeps a wave room ready with these settings."] = "Mantiene una sala de oleadas lista con estos ajustes. Se recuerda para la próxima vez.",
					["Starts the wave in your room. Remembered next time."] = "Inicia la oleada en tu sala. Se recuerda para la próxima vez.",
					["Shops at the start of every wave."] = "Compra automáticamente al inicio de cada oleada (el mercado se renueva cada oleada).",
					["Allow your character to jump infinitely in the air."] = "Permite que tu personaje salte infinitamente en el aire.",
					["Prevent being kicked out of the game due to inactivity."] = "Evita que te expulsen del juego por inactividad.",
					["Rejoins the game if you are disconnected."] = "Vuelve a entrar al juego automáticamente si te desconectan o expulsan.",
					["Automatically server hop if an admin joins the game."] = "Cambia de servidor automáticamente si un admin entra al juego.",
					["Re-runs the script after you rejoin a server."] = "Vuelve a ejecutar el script tras teletransportarte o reentrar a un servidor.",
					["Not supported by your executor."] = "Tu executor no lo soporta.",
					["Hides the menu on start. Use the logo button or hotkey to open."] = "Oculta el menú automáticamente al ejecutar el script. Toca el botón del logo o pulsa el atajo para abrirlo.",
					["Toggle frame rate limiting on or off."] = "Activa o desactiva el límite de fotogramas.",
					["Auto-removes the map in every mission."] = "Borra el mapa solo cada vez que estás en una misión.",
					["Copy current JobId to clipboard for friends to join."] = "Copia el JobId actual al portapapeles para que tus amigos se unan.",
					["Return to the main world."] = "Vuelve al mundo principal (este mapa no se puede reentrar directamente).",
					["Teleport to a different server to find a new one."] = "Teletranspórtate a otro servidor para encontrar uno nuevo.",
					["Save the current switches into the config in use."] = "Guarda los interruptores actuales en la config en uso.",
					["Type a name, then press Create."] = "Escribe un nombre y pulsa Crear.",
					["Saves your current switches under the name above."] = "Guarda los interruptores actuales con el nombre de arriba y empieza a usarla.",
					["Switch to the selected config and apply its switches."] = "Cambia a la config seleccionada y aplica sus interruptores.",
					["Delete the selected config."] = "Borra la config seleccionada.",
					["Reload the saved configs from file."] = "Recarga las configs guardadas desde el archivo.",
					["Loads the selected config on every start."] = "Carga la config seleccionada automáticamente cada vez que inicia el script.",
					["Stop loading a config automatically."] = "Deja de cargar una config automáticamente.",
					["Resets all switches and the window look. Saved configs stay."] = 'Devuelve todos los interruptores, deslizadores y el aspecto de la ventana a sus valores por defecto (igual que "AZ AOTR v2 | Default"). Las configs guardadas NO se borran.',
					["Apply"] = "Aplicar",
					["Apply Image"] = "Aplicar Imagen",
					["Boost Now"] = "Activar Bonus Ahora",
					["Copy"] = "Copiar",
					["Delete"] = "Borrar",
					["Execute"] = "Ejecutar",
					["Heal"] = "Curar",
					["Heal Now"] = "Curar Ahora",
					["Join"] = "Unirse",
					["Join Now"] = "Unirse Ahora",
					["Leave"] = "Salir",
					["Leave Room"] = "Salir de la Sala",
					["Print"] = "Imprimir",
					["Refresh"] = "Actualizar",
					["Reset"] = "Restablecer",
					["Reset Image"] = "Restablecer Imagen",
					["Scan"] = "Escanear",
					["Select"] = "Elegir",
					["Select Now"] = "Elegir Ahora",
					["Send Test"] = "Enviar Prueba",
					["Shop"] = "Tienda",
					["Shop Now"] = "Comprar Ahora",
					["Test"] = "Probar",
					["Upgrade"] = "Mejorar",
					["Upgrade Now"] = "Mejorar Ahora",
					["Copy Chest Debug"] = "Copiar Debug de Cofre",
					["Copy Claim Debug"] = "Copiar Debug de Reclamo",
					["Scan Equipment (Debug)"] = "Escanear Equipo (Debug)",
					["Scan Injuries (Debug)"] = "Escanear Heridas (Debug)",
					["Scan Shop (Debug)"] = "Escanear Tienda (Debug)",
					["Scan Upgrades (Debug)"] = "Escanear Mejoras (Debug)",
					["Delete Map"] = "Borrar Mapa",
					["Idle"] = "Inactivo",
					["Ready"] = "Listo",
					["Off"] = "Apagado",
					["none"] = "ninguno",
					["Hidden"] = "Oculto",
					["No rolls yet."] = "Aún no hay sorteos.",
					["Nothing rolled yet."] = "Aún no se ha sorteado nada.",
					["Current action..."] = "Acción actual...",
					["Accent Color"] = "Color de Acento",
					["Theme Color"] = "Color del Tema",
					["Blur Effect"] = "Efecto de Desenfoque",
					["Shadows Effect"] = "Efecto de Sombras",
					["Minimize Hotkey"] = "Atajo para Minimizar",
					["Auto Defend Status"] = "Estado de Auto Defensa",
					["Auto Play Status"] = "Estado de Auto Jugar",
					["Best Grade Found"] = "Mejor Grado Encontrado",
					["Blade Upgrade Status"] = "Estado de Mejora de Espadas",
					["Boss Info"] = "Info del Jefe",
					["Boss Status"] = "Estado del Jefe",
					["Buy Order"] = "Orden de Compra",
					["Cannon Status"] = "Estado del Cañón",
					["Center Hotspot"] = "Punto Activo al Centro",
					["Chest Status"] = "Estado del Cofre",
					["Claim Status"] = "Estado de Reclamo",
					["Clear Status"] = "Estado de Limpieza",
					["Config list"] = "Lista de configs",
					["Config name"] = "Nombre de la config",
					["Cursor Size"] = "Tamaño del Cursor",
					["Custom Cursor"] = "Cursor Personalizado",
					["Enable Webhook"] = "Activar Webhook",
					["Equipment Status"] = "Estado del Equipo",
					["FPS Limit Preset"] = "Preset de Límite de FPS",
					["Fail Safe Status"] = "Estado del Seguro de Racha",
					["Farm Status"] = "Estado del Farmeo",
					["Heal Status"] = "Estado de Curación",
					["Image Folder"] = "Carpeta de Imágenes",
					["Image Source"] = "Origen de la Imagen",
					["Join Delay"] = "Retraso para Unirse",
					["Keep Rarity"] = "Conservar Rareza",
					["Last Roll"] = "Último Sorteo",
					["Leave At Wave"] = "Salir en la Oleada",
					["List Size"] = "Tamaño de la Lista",
					["Loot Status"] = "Estado de Recolección",
					["Mission Status"] = "Estado de la Misión",
					["Next Join"] = "Próxima Unión",
					["Next Mission"] = "Próxima Misión",
					["Next Raid"] = "Próxima Raid",
					["Next Wave"] = "Próxima Oleada",
					["Only While Menu Is Open"] = "Solo con el Menú Abierto",
					["Raid Status"] = "Estado de la Raid",
					["Refill Status"] = "Estado de Recarga",
					["Roll Status"] = "Estado del Sorteo",
					["Rolled Families"] = "Familias Sorteadas",
					["Routine Status"] = "Estado de la Rutina",
					["Saved Rules"] = "Reglas Guardadas",
					["Select Character"] = "Elegir Personaje",
					["Select Modifiers"] = "Elegir Modificadores",
					["Shop Status"] = "Estado de la Tienda",
					["Show Rolled Families"] = "Mostrar Familias Sorteadas",
					["Skill Status"] = "Estado de Habilidades",
					["Skip Cutscene Status"] = "Estado de Saltar Escena",
					["Slot"] = "Ranura",
					["Spin Delay"] = "Retraso de Giro",
					["Spin Log"] = "Registro de Giros",
					["Spin Status"] = "Estado de Giro",
					["Stop When 3 Cards Match"] = "Parar con 3 Cartas Iguales",
					["Unlock Mouse In Menu"] = "Liberar Ratón en el Menú",
					["Upgrade Priority"] = "Prioridad de Mejora",
					["Upgrade Status"] = "Estado de Mejora",
					["Upgrades to Buy"] = "Mejoras a Comprar",
					["Use Spin Delay"] = "Usar Retraso de Giro",
					["Wait For Boss"] = "Esperar al Jefe",
					["Wave Status"] = "Estado de la Oleada",
					["Webhook Status"] = "Estado del Webhook",
					["Webhook URL"] = "URL del Webhook",
					["When I Get A Keeper"] = "Cuando Consiga Uno que Quiero",
					["Your Gold"] = "Tu Oro",
					["Auto Heal Injuries"] = "Auto Curar Heridas",
					["Auto Join Lobby"] = "Auto Unirse al Lobby",
					["Auto Loot Crate"] = "Auto Recoger Caja",
					["Auto Ready"] = "Auto Listo",
					["Auto Refill [ Wave ]"] = "Auto Recarga [ Oleada ]",
					["Auto Roll Blessings"] = "Auto Sorteo de Bendiciones",
					["Auto Spin [ Lucky999+ ]"] = "Auto Giro [ Lucky999+ ]",
					["Auto Upgrade Character"] = "Auto Mejorar Personaje",
					["Auto Upgrade [ Blades ] All"] = "Auto Mejorar [ Espadas ] Todo",
					["Auto Vote Skip"] = "Auto Voto para Saltar",
					["Auto Clear Wave"] = "Auto Limpiar Oleada",
					["Auto Play"] = "Auto Jugar",
					["Set which upgrade path goes first."] = "Ajusta la prioridad de mejora para decidir qué camino mejorar primero.",
					["Pauses farming while the boss is missing or loading."] = "Auto Farmeo / Limpiar Oleada se pausan mientras el jefe no está, sigue cargando (sin cuerpo/nuca, anclado) o acaba de aparecer.",
					["Loots your own crate with NoClip."] = "Recoge tu propia caja (Crate_<tu nombre>) con NoClip automáticamente.",
					["Auto roll your family."] = "Sortea tu familia automáticamente.",
					["Auto upgrade the skill tree."] = "Mejora el árbol de habilidades automáticamente.",
					["Auto-pick the best grade or boost mission."] = "Elige automáticamente el mejor grado o la misión con bonus.",
					["Automatically enables NoClip while looting."] = "Activa NoClip automáticamente mientras recoges.",
					["Presses SELECT on your slot when the screen appears."] = "Pulsa SELECT automáticamente en la ranura elegida cuando aparece la pantalla.",
					["Presses Ready on the skip-wait vote."] = "Pulsa Listo automáticamente en la votación para saltar la espera entre oleadas.",
					["Presses Ready on the start vote."] = "Pulsa Listo automáticamente cuando aparece la votación para empezar.",
					["Automatically prestige and choose your boosts."] = "Hace prestigio y elige tus bonus automáticamente.",
					["Auto upgrades and equips Blade, ODM gear and Spears."] = "Mejora y equipa automáticamente tu Espada, equipo ODM y Lanzas de Trueno.",
					["Choose a saved config."] = "Elige una config guardada.",
					["Choose target frame rate limit."] = "Elige el límite de fotogramas objetivo.",
					["Choose which character slot to use (one at a time)."] = "Elige qué ranura de personaje usar (una a la vez).",
					["Choose which families to keep."] = "Elige qué familias conservar.",
					["Claims ready rewards. Open Quests / Achievements to refresh."] = "Reclama las recompensas que el juego muestra como listas. Abre la página de Misiones / Logros para actualizarlas.",
					["Click at the image center, not its corner."] = "Hace clic en el centro de la imagen en vez de en su esquina superior izquierda.",
					["Configure advanced player modifications and tools."] = "Configura modificaciones y herramientas avanzadas del jugador.",
					["Copies visible OPEN buttons (send if a chest won't open)."] = "Copia los botones OPEN que ve (envíalo si un cofre no se abre).",
					["Copy all rolls to the clipboard."] = "Copia todos los sorteos al portapapeles.",
					["Core features and settings"] = "Funciones y ajustes principales",
					["Countdown to the next start."] = "Cuenta atrás hasta el próximo inicio.",
					["Countdown until the next join-lobby request."] = "Cuenta atrás hasta la próxima solicitud de unirse al lobby.",
					["Counts the Waves Cleared shown in the objectives."] = "Cuenta las Oleadas Superadas que se muestran en los objetivos.",
					["Counts wins while Auto Fail Safe is on."] = "Cuenta las victorias mientras el Auto Seguro de Racha está activo.",
					["Loot and kills come first. Heal, upgrades and shop go in between."] = "Recoger cajas y matar titanes van primero. Curar, mejoras, tienda y bendiciones se turnan en medio y revisan tu oro.",
					["Create your raid room first, then turn on Auto Start."] = "Crea primero tu sala de raid y luego activa Auto Iniciar.",
					["Create your room first, then turn on Auto Start."] = "Crea primero tu sala y luego activa Auto Iniciar.",
					["Create your wave room first, then turn on Auto Start."] = "Crea primero tu sala de oleadas y luego activa Auto Iniciar.",
					["Current step and last result."] = "Paso actual y último resultado.",
					["Customize the look of the interface."] = "Personaliza la apariencia y el estilo visual de la interfaz.",
					["Copy from Discord Webhooks settings. Keep it private."] = "Discord: Server Settings > Integrations > Webhooks > Copy URL. Mantenlo en privado.",
					["Display current server details and identifiers."] = "Muestra los detalles e identificadores del servidor actual.",
					["Won't visit NPCs unless you have this much gold. 0 = off."] = "No vuela hacia Youmii / Cole / Lulu / Orange / Roll a menos que tengas al menos este oro (0 = desactivado).",
					["Download / load the image and use it as the cursor."] = "Descarga / carga la imagen y la usa como cursor.",
					["Draw a virtual cursor on top of everything."] = "Dibuja un cursor virtual sobre todo lo demás.",
					["Enable frosted glass blur effect behind the window."] = "Activa un efecto de vidrio esmerilado detrás de la ventana.",
					["Enable smooth dropshadow around the script window."] = "Activa una sombra suave alrededor de la ventana del script.",
					["Flies to the refill tank and presses R."] = "Vuela al tanque de recarga y pulsa R por ti (apto para móvil).",
					["Frees the mouse while the menu is open."] = "Libera el ratón mientras el menú está abierto para poder hacer clic en las opciones.",
					["Go back to the default Roblox arrow."] = "Vuelve a la flecha por defecto de Roblox.",
					["Buys your picked upgrades at Cole once per wave."] = "Va con Cole, abre Mejoras y compra las que elegiste (una vez por oleada).",
					["Presses UPGRADE ALL at Lulu once per wave."] = "Va con Lulu, abre Equipo y pulsa UPGRADE ALL por ti (una vez por oleada).",
					["Shops at Orange once per wave."] = "Va con Orange, abre el Mercado y hace clic en las cartas por ti (una vez por oleada).",
					["Spins the Blessings machine at 2,000+ gold."] = "Va con Roll y gira la máquina de Bendiciones cuando tengas 2,000 de oro o más.",
					["Heals injuries at Youmii once per wave."] = "Va con Youmii, abre Heridas y pulsa Curar por ti (una vez por oleada).",
					["Hidden. Turn on 'Show Rolled Families'."] = "Oculto. Activa 'Mostrar Familias Sorteadas'.",
					["Hide the virtual cursor when the menu is closed."] = "Oculta el cursor virtual cuando el menú está cerrado.",
					["Highest difficulty the last room got."] = "Dificultad más alta que tuvo la última sala.",
					["How long the boss must stay loaded before farming."] = "Cuánto debe estar el jefe totalmente cargado antes de empezar a farmear. También cuánto esperar a que aparezca un jefe tras reaparecer tú.",
					["Slows mission end and breaks long win streaks."] = "Evita que las misiones terminen demasiado rápido y rompan rachas largas de victorias.",
					["Keep this rarity or higher. Off = ignore rarity."] = "Conserva esta rareza o superior. Apagado = nunca parar por rareza.",
					["Keeps pressing ROLL for you."] = "Sigue pulsando ROLL por ti.",
					["Leave the current mission room."] = "Sale de la sala de misión actual.",
					["Leave the current raid room."] = "Sale de la sala de raid actual.",
					["Leave the current wave room."] = "Sale de la sala de oleadas actual.",
					["Leave the match once enough waves are cleared."] = "Sale de la partida cuando se hayan superado suficientes oleadas.",
					["Go to lobby when Waves Cleared hits the number below."] = "Vuelve al lobby cuando las Oleadas Superadas lleguen al número de abajo.",
					["Wave Upgrades"] = "Mejoras de Oleada",
					["Spends wave gold and tokens while a wave match is running."] = "Gasta el oro y los tokens de oleada mientras hay una partida de oleadas.",
					["Auto Collect Skills Crate"] = "Auto Recoger Caja de Habilidades",
					["Teleports to your crate, then drops it at the Skills zone. Farm pauses meanwhile."] = "Se teletransporta a tu caja y la deja en la zona de Habilidades. El farmeo se pausa mientras tanto.",
					["Auto Upgrade Wave Gear"] = "Auto Mejorar Equipo de Oleada",
					["Upgrades all ODM, Blade and Thunder Spear stats with wave gold."] = "Mejora todos los stats de ODM, Espadas y Lanzas de Trueno con oro de oleada.",
					["Auto Upgrade [Blades All]"] = "Auto Mejorar [Todas las Espadas]",
					["Auto Buy Wave Shop"] = "Auto Comprar Tienda de Oleada",
					["Buys the shop items that match the rarities below, every wave."] = "Compra los objetos de la tienda con las rarezas de abajo, cada oleada.",
					["Shop Tabs"] = "Pestañas de tienda",
					["Tick the shop tabs Auto Buy Wave Shop should buy from."] = "Marca las pestañas de tienda donde comprar.",
					["Shop Rarity"] = "Rareza a comprar",
					["Tick the rarities to buy (Mythic = Mythic perks)."] = "Marca las rarezas a comprar (Mythic = perks Mythic).",
					["Upgrades every Blade / ODM / Crit stat in one go with wave gold."] = "Mejora todos los stats de Espadas / ODM / Crítico de una vez con oro de oleada.",
					["Auto Buy Base Upgrades"] = "Auto Comprar Mejoras de Base",
					["Buys the HQ upgrades ticked below with wave gold."] = "Compra las mejoras de la base marcadas abajo con oro de oleada.",
					["Base: Max"] = "Base: Max",
					["Base: Regen"] = "Base: Regen",
					["Base: Replenish"] = "Base: Replenish",
					["Base: Refills"] = "Base: Refills",
					["Base: Revive"] = "Base: Revive",
					["Included in Auto Buy Base Upgrades."] = "Incluido en Auto Comprar Mejoras de Base.",
					["Auto Buy Thunder Spears"] = "Auto Comprar Lanzas de Trueno",
					["Buys Thunder Spears from the wave shop when you run out."] = "Compra Lanzas de Trueno en la tienda de oleadas cuando se acaban.",
					["Spins the blessing machine with wave tokens."] = "Gira la máquina de Bendiciones con tokens de oleada.",
					["Die At Wave"] = "Morir en Oleada",
					["Kills your character once enough waves are cleared."] = "Mata a tu personaje cuando se superan suficientes oleadas.",
					["Kills your character once Waves Cleared reaches the number below."] = "Mata a tu personaje cuando las Oleadas Superadas lleguen al número de abajo.",
					["Die After Waves Cleared"] = "Morir tras Oleadas Superadas",
					["Limit the frame rate of the game."] = "Limita los fotogramas por segundo del juego.",
					["Manage special visual styles for your script window."] = "Gestiona estilos visuales especiales para la ventana del script.",
					["Map with the reward boost right now."] = "Mapa con el bonus de recompensa ahora mismo.",
					["Master switch. Wave features only run while ON."] = "Interruptor maestro. Las funciones de oleadas (Crear, Iniciar, Listo, Voto para Saltar, Limpiar Oleada, Recoger, Recargar, Tienda) solo funcionan mientras esté ACTIVADO.",
					["Live reading, to check the FPS lock."] = "Se mide en vivo para que veas si el bloqueo funciona.",
					["Must be ON for all Wave features. OFF pauses them all."] = "Debe estar ACTIVADO para que funcionen Auto Crear/Iniciar Oleada, Listo, Voto para Saltar, Limpiar Oleada, Recoger Caja, Recarga y Tienda. Al apagarlo se pausan todas (tus interruptores se mantienen).",
					["On: wait after every roll. Off: continue right away."] = "Activado: espera tras cada sorteo. Apagado: continúa en cuanto aparece el resultado.",
					["Changes icons, switches and buttons only."] = "Solo cambia iconos, interruptores y botones. El fondo se mantiene igual.",
					["Only hits titans with the nape within this range."] = "Solo se golpea a los titanes cuya nuca esté dentro de esta distancia. Súbela si los titanes no mueren.",
					["Open the Family page to see your current family live."] = "Abre la página de Familia para ver tu familia actual en vivo.",
					["Open Quests, click each category, then Achievements, then Copy."] = "Abre la página de Misiones, recorre sus categorías, luego Logros, y pulsa Copiar.",
					["Order: Heal, Upgrades, Shop, Blessings."] = "Orden: Curar > Mejorar Personaje > Mejorar Espadas > Tienda > Bendiciones.",
					["Image link, file name or Roblox asset id (PNG/JPG)."] = "Pega un enlace de imagen, un nombre de archivo o un asset id de Roblox. Solo PNG / JPG.",
					["Pick one slot. SELECT is pressed for you."] = "Elige una ranura. El script pulsa su botón SELECT por ti.",
					["Pick map and difficulty, then enable Auto Create."] = "Elige el mapa y la dificultad, y luego activa Auto Crear Oleada.",
					["Pick mission, objective, difficulty and modifiers."] = "Elige la misión, el objetivo, la dificultad y los modificadores de tu sala.",
					["Pick which upgrades to buy from Cole."] = "Elige qué mejoras debe comprar Cole: Max HP, Regen, Replenish, Refills, Revive.",
					["Posts to Discord after a match. Needs a Webhook URL."] = "Envía un mensaje a Discord cuando termina una partida. Requiere una URL de Webhook válida.",
					["Press SELECT on the chosen slot once."] = "Pulsa SELECT en la ranura elegida una vez.",
					["Press to hide or show the window."] = "Púlsalo para ocultar o mostrar la ventana.",
					["Presses Ready for you when the vote to start appears."] = "Pulsa Listo por ti cuando aparece la votación para empezar.",
					["Presses skill keys 1-5. Instant = tap, Hold = hold."] = "Pulsa por ti las teclas de tus ranuras de habilidad (1-5). Instant = toque, Hold = mantener la tecla.",
					["Prints boss state to Console (F9). Use it if the boss is stuck."] = "Imprime el estado del jefe en la Consola (F9). Úsalo cuando el jefe parezca atascado y envíamelo.",
					["Put your PNG/JPG here, then type its name above."] = "Pon aquí tu propio PNG/JPG y escribe su nombre de archivo arriba.",
					["Quick tools to copy identifiers or switch servers."] = "Herramientas rápidas para copiar identificadores o cambiar de servidor.",
					["Raids start at Hard. Colossal Titan is Aberrant only."] = "Las raids empiezan en Hard. El Titán Colosal es solo Aberrant.",
					["Read from the HUD."] = "Se lee del HUD.",
					["Read from your data. N/A = not found."] = "Se lee de los datos de tu jugador. N/A = no se encontró este valor.",
					["Recent rolls to show (5 - 100)."] = "Sorteos recientes a mostrar (5 - 100).",
					["Removes the map on your screen to cut lag. Rejoin to restore."] = "Quita edificios, árboles y muros solo en TU pantalla para reducir el lag. Reentra para recuperar el mapa.",
					["Result of the last apply."] = "Resultado de la última aplicación.",
					["Result of the last request."] = "Resultado de la última solicitud.",
					["Result of the last send."] = "Resultado del último envío.",
					["Rewards claimed since the script started."] = "Recompensas reclamadas desde que inició el script.",
					["Rolls (2,000 gold each), then flies back."] = "Sortea (2,000 de oro cada vez) mientras tengas 2,000 o más y luego vuela de vuelta a tu lugar.",
					["Run one shopping round right now."] = "Hace una ronda de compras ahora mismo.",
					["Same as Auto Farm [ Blades ], but you stay in place."] = "Mismos ataques con espadas que Auto Farmeo [ Espadas ], pero te quedas donde estás.",
					["Save your settings under a name (e.g. FarmBoss)."] = "Guarda tus ajustes con un nombre (p. ej. FarmBoss).",
					["Seconds to wait after each roll (0.5 - 10)."] = "Segundos de espera tras cada sorteo (0.5 - 10).",
					["Send one test message now."] = "Envía un mensaje de prueba ahora.",
					["Send the join-lobby request every Join Delay seconds."] = "Envía la solicitud de unirse al lobby cada tantos segundos como el Retraso para Unirse.",
					["Send the join-lobby request once."] = "Envía la solicitud de unirse al lobby una vez.",
					["Share your config with a short code, or import one."] = "Envía tu config a tus amigos con un código corto, o importa uno. Los códigos solo guardan tus interruptores (sin URL de Webhook).",
					["Posts a match report to Discord after each match."] = "Envía un informe de la partida a Discord cada vez que aparece la pantalla MISSION COMPLETED.",
					["Webhook Language"] = "Idioma del Webhook",
					["Language the Discord bot writes the report in."] = "Idioma en el que el bot de Discord escribe el informe.",
					["Include Match Stats"] = "Incluir estadísticas de la partida",
					["Adds time, damage, kills, crits, perks and items."] = "Añade tiempo, daño, titanes eliminados, críticos, ventajas e ítems desde la pantalla de resultados.",
					["Hold Last Titan"] = "Mantener el último titán",
					["ON: keeps the last titan alive until Safe Time ends."] = "Activado: el farm respeta el último titán hasta que pasa Safe Time, así la misión no termina antes. Desactivado (predeterminado): mata todo de inmediato.",
					["Sends a reward summary to Discord after each match."] = "Envía un resumen de recompensas a Discord cada vez que termina una partida (pantalla MISSION COMPLETED).",
					["Set a priority for each memory (0 - 10)."] = "Define una prioridad para cada memory (0 - 10).",
					["Shoots the wall cannon at the Colossal Titan's nape."] = "Dispara el cañón de la muralla a la nuca del Titán Colosal.",
					["Show or hide the list."] = "Muestra u oculta la lista.",
					["Size in pixels (12 - 128)."] = "Tamaño en píxeles (12 - 128).",
					["Skips cutscenes and opens the reward chest."] = "Salta las escenas y abre el cofre de recompensa pulsando los botones reales.",
					["Spawned / loading / ready."] = "Apareció / cargando / listo.",
					["Kills titans in range while standing still. Turns other farms off."] = "Quédate quieto y mata a los titanes en rango, sin volar hacia ellos. Apaga Auto Farmeo [ Espadas ] y [ TS ] mientras esté activo.",
					["Stop, store it and keep rolling, or ask me."] = "Parar, guardarlo y seguir sorteando, o preguntarme.",
					["Stops when 3 matching cards land."] = "Deja de sortear (y apaga el Auto Sorteo) en cuanto la máquina saca 3 cartas iguales y muestra una recompensa.",
					["Tap a family to add / remove"] = "Toca una familia para añadir / quitar",
					["The essentials - turn these on and go"] = "Lo esencial: actívalo y a jugar",
					["The shortcut that hides and shows the window."] = "El atajo que oculta y muestra la ventana.",
					["The specific place ID of this server instance."] = "El place ID específico de esta instancia del servidor.",
					["The unique ID of this game universe."] = "El ID único de este universo de juego.",
					["The whole palette, not just light or dark."] = "Toda la paleta, no solo claro u oscuro.",
					["Tick the Modifiers to apply after creating."] = "Marca los Modificadores que se aplicarán tras crear la sala.",
					["Titans closer than this to Eren are killed first."] = "Los titanes más cerca de Eren que esta distancia (studs) se matan primero.",
					["Seconds to wait before pressing SKIP. 0 = fastest."] = "Segundos de espera tras aparecer el botón SKIP antes de pulsarlo. 0 = lo más rápido.",
					["Used when you cannot afford everything."] = "Se usa cuando no te alcanza para todo.",
					["Shows a cursor even if the game locks the mouse."] = "Cursor virtual que puedes ver y usar para hacer clic, incluso cuando el juego bloquea tu ratón.",
					["Visit Cole and buy the selected upgrades right now."] = "Visita a Cole y compra las mejoras seleccionadas ahora mismo.",
					["Visit Lulu and press UPGRADE ALL right now."] = "Visita a Lulu y pulsa UPGRADE ALL ahora mismo.",
					["Visit Youmii and heal right now."] = "Visita a Youmii y cúrate ahora mismo.",
					["Buys selected upgrades at each wave start. Needs gold."] = "Visita a Cole al inicio de cada oleada y compra las mejoras seleccionadas mientras tengas oro suficiente.",
					["Upgrades all blade stats at each wave start. Needs gold."] = "Visita a Lulu al inicio de cada oleada y mejora todas las estadísticas de tus espadas mientras tengas oro suficiente.",
					["Heals broken limbs at each wave start. Needs gold."] = "Visita a Youmii al inicio de cada oleada y cura brazos / piernas rotos (requiere oro suficiente).",
					["Waits for the boss to fully load before farming."] = "Espera a que el jefe de la raid haya aparecido por completo antes de iniciar el Auto Farmeo, para no farmear mientras el jefe aún carga o está congelado.",
					["What Auto Cannon is doing."] = "Lo que está haciendo el Auto Cañón.",
					["What Auto Defend is doing."] = "Lo que está haciendo la Auto Defensa.",
					["Auto Farm status and why it is paused."] = "Lo que está haciendo el Auto Farmeo ahora mismo y por qué está en pausa.",
					["What Auto Open Chest sees right now."] = "Lo que ve el Auto Abrir Cofre ahora mismo.",
					["What Auto Skip Cutscene is doing."] = "Lo que está haciendo el Auto Saltar Escena.",
					["What Auto Spin is doing now."] = "Lo que está haciendo el Auto Giro ahora.",
					["What the script is doing right now."] = "Lo que está haciendo el script ahora mismo.",
					["What to do when a mission ends"] = "Qué hacer cuando termina una misión",
					["Refills at the nearest tank when out, then flies back."] = "Cuando se acaban tus espadas / Lanzas de Trueno, va al tanque más cercano, rellena y vuelve volando.",
					["Which parts are running."] = "Qué partes están funcionando.",
					["Equipment open: prints visible text/buttons to F9."] = "Con la ventana de Equipo abierta: imprime todo texto/botón visible en la consola F9.",
					["Injuries open: prints visible text/buttons to F9."] = "Con la ventana de Heridas abierta: imprime todo texto/botón visible en la consola F9.",
					["Market open: prints every card to the F9 console."] = "Con el Mercado abierto: imprime cada carta (nombre, estrellas, precio, stock) en la consola F9.",
					["Upgrades open: prints visible text/buttons to F9."] = "Con la ventana de Mejoras abierta: imprime todo texto/botón visible en la consola F9.",
					["Your roll history."] = "Tu historial de sorteos.",
					["AZ AOTR v2 - Auto Spin"] = "AZ AOTR v2 - Auto Giro",
				},
				VI = {
					["Menu"] = "Menu",
					["Menu Lobby"] = "Menu Sảnh",
					["Status"] = "Trạng thái",
					["Account"] = "Tài khoản",
					["In-Game"] = "Trong game",
					["Lobby"] = "Sảnh",
					["Game Mode"] = "Chế độ chơi",
					["Misc"] = "Khác",
					["Auto Farm"] = "Tự động farm",
					["Auto Quest"] = "Nhiệm vụ tự động",
					["Auto Skill"] = "Kỹ năng tự động",
					["Progression"] = "Tiến trình",
					["Skill Trees"] = "Cây kỹ năng",
					["Perks"] = "Perk",
					["Missions"] = "Nhiệm vụ",
					["Wave Mode"] = "Chế độ Wave",
					["Raid Mode"] = "Chế độ Raid",
					["Webhook"] = "Webhook",
					["Advanced"] = "Nâng cao",
					["Server"] = "Máy chủ",
					["Windows"] = "Cửa sổ",
					["Config"] = "Cấu hình",
					["Cursor"] = "Con trỏ",
					["Language"] = "Ngôn ngữ",
					["Settings​"] = "Cài đặt​",
					["⌨ Input"] = "⌨ Nhập liệu",
					["▶ Auto Play"] = "▶ Tự động chơi",
					["Equipment"] = "Trang bị",
					["Raid Settings"] = "Cài đặt Raid",
					["Advanced Settings"] = "Cài đặt nâng cao",
					["After the Match"] = "Sau trận đấu",
					["Settings Roll"] = "Cài đặt Roll",
					["Windows Effects"] = "Hiệu ứng cửa sổ",
					["Auto Upgrade Character [ Cole ]"] = "Tự động nâng cấp nhân vật [ Cole ]",
					["Wave Settings"] = "Cài đặt Wave",
					["Server Information"] = "Thông tin máy chủ",
					["Auto Claim"] = "Tự động nhận thưởng",
					["Raid Extras"] = "Phần thưởng Raid",
					["Customs Color"] = "Màu tùy chỉnh",
					["Character Selection"] = "Chọn nhân vật",
					["Auto Roll Blessings [ Roll ]"] = "Tự động Roll Blessing [ Roll ]",
					["Roll Family"] = "Roll Family",
					["Colossal Titan"] = "Colossal Titan",
					["Prestige Section"] = "Mục Prestige",
					["Server Actions"] = "Thao tác máy chủ",
					["Configuration"] = "Cấu hình",
					["📊 Account Overview"] = "Tổng quan tài khoản",
					["Mission Settings"] = "Cài đặt nhiệm vụ",
					["Show Roll"] = "Hiện lịch sử Roll",
					["Share config"] = "Chia sẻ cấu hình",
					["Crafting"] = "Chế tạo",
					["FPS"] = "FPS",
					["Mouse cursor"] = "Con trỏ chuột",
					["Cursor image"] = "Hình con trỏ",
					["Advance Missions"] = "Nhiệm vụ nâng cao",
					["Safety"] = "An toàn",
					["Boss Check"] = "Kiểm tra Boss",
					["Auto Mission"] = "Tự động nhiệm vụ",
					["Auto Raid"] = "Tự động Raid",
					["Auto Wave"] = "Tự động Wave",
					["Memories Priority"] = "Ưu tiên Memories",
					["Wave Routine"] = "Quy trình Wave",
					["Auto Heal Injuries [ Youmii ]"] = "Tự động chữa thương [ Youmii ]",
					["Auto Farm [ Blades ]"] = "Tự động farm [ Blades ]",
					["Auto Farm [ Thunder Spears ]"] = "Tự động farm [ Thunder Spears ]",
					["Bypass Farm (No Shadow Ban)"] = "Farm vượt rào (không bị Shadow Ban)",
					["Auto Reload"] = "Tự động nạp đạn",
					["Auto Refills [ Blade ]"] = "Tự động nạp lại [ Blade ]",
					["Auto Refills [ Thunder Spears ]"] = "Tự động nạp lại [ Thunder Spears ]",
					["Damage Multiplier ( x10 )"] = "Nhân sát thương ( x10 )",
					["Auto Retry"] = "Tự động thử lại",
					["Auto Leave"] = "Tự động rời",
					["Auto Leave After X Matches"] = "Tự động rời sau X trận",
					["Auto Fail Safe"] = "Tự động Fail Safe",
					["Auto Claim Main Quests"] = "Tự động nhận nhiệm vụ chính",
					["Auto Claim Side Quests"] = "Tự động nhận nhiệm vụ phụ",
					["Auto Claim Achievements"] = "Tự động nhận thành tựu",
					["Auto Claim Weekly Quests"] = "Tự động nhận nhiệm vụ tuần",
					["Auto Claim Daily Quests"] = "Tự động nhận nhiệm vụ ngày",
					["Auto Open Pages"] = "Tự động mở trang",
					["Auto Upgrade Gear ( Blade )"] = "Tự động nâng cấp trang bị ( Blade )",
					["Auto Upgrade Gear ( Thunder Spears )"] = "Tự động nâng cấp trang bị ( Thunder Spears )",
					["Auto Equip Blade"] = "Tự động trang bị Blade",
					["Auto Equip Thunder Spears"] = "Tự động trang bị Thunder Spears",
					["Auto Prestige"] = "Tự động Prestige",
					["Auto Upgrade Skills"] = "Tự động nâng cấp kỹ năng",
					["Left"] = "Trái",
					["Middle"] = "Giữa",
					["Right"] = "Phải",
					["Auto Craft Perks"] = "Tự động chế tạo Perk",
					["Auto Create Mission"] = "Tự động tạo nhiệm vụ",
					["Auto Start Missions"] = "Tự động bắt đầu nhiệm vụ",
					["Auto Select Best Grade"] = "Tự động chọn Grade tốt nhất",
					["⚠️ Warning"] = "⚠️ Cảnh báo",
					["In-game warnings last 60 minutes each. 5/5 = Shadow Ban."] = "Mỗi cảnh báo trong game kéo dài 60 phút. 5/5 = Shadow Ban.",
					["Warnings (60 min each)"] = "Cảnh báo (60 phút mỗi lần)",
					["Counted from warning messages shown in the game."] = "Đếm từ tin nhắn cảnh báo hiện trong game.",
					["Shadow Ban Status"] = "Trạng thái Shadow Ban",
					["Turns to Shadow Ban when warnings reach 5/5."] = "Chuyển thành Shadow Ban khi đủ 5/5.",
					["Next Warning Expires"] = "Cảnh báo tiếp theo hết hạn",
					["Time left before the oldest warning is removed."] = "Thời gian còn lại trước khi cảnh báo cũ nhất bị xóa.",
					["Clear"] = "Bình thường",
					["Enabled Slots"] = "Ô kỹ năng bật",
					["Tick the skill slots (keys 1-5) to auto press."] = "Chọn các ô kỹ năng (phím 1-5) để tự động bấm.",
					["Hold Slots"] = "Ô giữ phím",
					["Tick slots to hold the key. Unticked slots are tapped (Instant)."] = "Chọn ô cần giữ phím. Ô không chọn sẽ bấm nhanh (Instant).",
					["Slot 1"] = "Ô 1",
					["Slot 2"] = "Ô 2",
					["Slot 3"] = "Ô 3",
					["Slot 4"] = "Ô 4",
					["Slot 5"] = "Ô 5",
					["Advance: Auto Start Missions"] = "Nâng cao: Tự động bắt đầu nhiệm vụ",
					["Advance: Select Objective"] = "Nâng cao: Chọn mục tiêu",
					["Advance: Select Difficulty"] = "Nâng cao: Chọn độ khó",
					["Advance: Select Modifiers"] = "Nâng cao: Chọn Modifier",
					["Advance: Join Delay"] = "Nâng cao: Độ trễ vào",
					["Auto Select Boost Mission"] = "Tự động chọn nhiệm vụ Boost",
					["Auto Create Raid"] = "Tự động tạo Raid",
					["Enable [ Auto Farm Raid ]"] = "Bật [ Tự động Farm Raid ]",
					["Boss Only (Phase 2)"] = "Chỉ đánh Boss (Phase 2)",
					["Auto Start Raid"] = "Tự động bắt đầu Raid",
					["Auto Skip Cutscene"] = "Tự động bỏ qua cutscene",
					["Auto Open Chest (Free)"] = "Tự động mở rương (Miễn phí)",
					["Auto Open Chest (Premium)"] = "Tự động mở rương (Premium)",
					["Auto Finish Chest"] = "Tự động hoàn tất rương",
					["Auto Cannon (Colossal Titan)"] = "Tự động dùng pháo (Colossal Titan)",
					["Auto Defend (only Eren Thunder Spears)"] = "Tự động bảo vệ (chỉ Eren Thunder Spears)",
					["Auto Create Wave"] = "Tự động tạo Wave",
					["Auto Start Waves"] = "Tự động bắt đầu Wave",
					["Auto Shop [ Orange ]"] = "Tự động mua sắm [ Orange ]",
					["Infinite Jump"] = "Nhảy vô hạn",
					["Anti-AFK"] = "Chống AFK",
					["Auto Rejoin"] = "Tự động vào lại",
					["Anti Admin"] = "Chống Admin",
					["Auto Execute"] = "Tự động thực thi",
					["Auto Hide Menu"] = "Tự động ẩn menu",
					["Enable FPS Lock"] = "Bật khóa FPS",
					["Auto Delete Map"] = "Tự động xóa bản đồ",
					["Copy JobId"] = "Sao chép JobId",
					["Rejoin Server"] = "Vào lại máy chủ",
					["Server Hop"] = "Đổi máy chủ",
					["Enter Save Config"] = "Nhập tên lưu cấu hình",
					["Create config"] = "Tạo cấu hình",
					["Load config"] = "Tải cấu hình",
					["Delete config"] = "Xóa cấu hình",
					["Refresh list"] = "Làm mới danh sách",
					["Set as autoload"] = "Đặt làm tự tải",
					["Reset autoload"] = "Đặt lại tự tải",
					["Reset to defaults"] = "Đặt lại mặc định",
					["Automatically completes missions with Blades."] = "Tự động hoàn thành nhiệm vụ bằng Blades.",
					["Automatically completes missions with Thunder Spears."] = "Tự động hoàn thành nhiệm vụ bằng Thunder Spears.",
					["Reloads your blades when they run out."] = "Tự động nạp kiếm khi hết.",
					["Refills at the station when blades run out."] = "Nạp lại tại trạm khi kiếm hết và không còn kiếm dự phòng.",
					["Refills at the station when Spears run out."] = "Nạp lại tại trạm khi Thunder Spears hết.",
					["Deal 10x damage to Titans."] = "Gây sát thương gấp 10 lần lên Titan.",
					["Automatically Retry when completed."] = "Tự động thử lại khi hoàn thành.",
					["Leave to the lobby right when the match ends."] = "Rời về sảnh ngay khi trận đấu kết thúc.",
					["Retry up to the set amount, then leave. Needs Auto Retry."] = "Thử lại tối đa theo Số lần thử lại, rồi rời (cần bật Tự động thử lại). Không dùng cùng Tự động rời.",
					["Auto-jumps while farming so your gas gets used."] = "Tự động nhảy khi farm để tiêu hao gas.",
					["Matches to retry before leaving."] = "Số trận thử lại trước khi rời (dùng cho Tự động rời sau X trận).",
					["Loses the next match on purpose, then resets the streak."] = "Khi chuỗi thắng đạt số ở trên, trận tiếp theo sẽ cố tình thua: bạn đứng yên để Titan giết, rồi chuỗi thắng được đặt lại.",
					["Automatically claim the main quests."] = "Tự động nhận nhiệm vụ chính.",
					["Automatically claim the side quests."] = "Tự động nhận nhiệm vụ phụ.",
					["Automatically claim achievements."] = "Tự động nhận thành tựu.",
					["Automatically claim the weekly quests."] = "Tự động nhận nhiệm vụ tuần.",
					["Automatically claim the daily quests."] = "Tự động nhận nhiệm vụ ngày.",
					["Opens Achievements when the red ! shows, claims, then closes."] = "Khi game hiện dấu ! đỏ trên biểu tượng Thành tựu, mở trang đó, nhận thưởng rồi đóng lại (như người chơi thật).",
					["Automatically upgrade BLADE & ODM."] = "Tự động nâng cấp BLADE & ODM.",
					["Automatically upgrade thunder spears."] = "Tự động nâng cấp thunder spears.",
					["Automatically equip blades."] = "Tự động trang bị blades.",
					["Automatically equip thunder spears."] = "Tự động trang bị thunder spears.",
					["Automatically prestige."] = "Tự động Prestige.",
					["Automatically upgrade skills tree."] = "Tự động nâng cấp cây kỹ năng.",
					["Upgrade the left path."] = "Nâng cấp nhánh bên trái.",
					["Upgrade the middle path."] = "Nâng cấp nhánh ở giữa.",
					["Upgrade the right path."] = "Nâng cấp nhánh bên phải.",
					["Automatically craft perks."] = "Tự động chế tạo perk.",
					["Keeps a room ready with these settings."] = "Luôn giữ một phòng sẵn sàng với các cài đặt này. Được ghi nhớ cho lần sau.",
					["Starts the mission in your room. Remembered next time."] = "Bắt đầu nhiệm vụ trong phòng của bạn. Được ghi nhớ cho lần sau.",
					["Creates the highest difficulty you can play."] = "Tạo độ khó cao nhất mà bạn có thể chơi.",
					["Creates the map that has the reward boost now."] = "Tạo bản đồ đang có thưởng boost.",
					["Keeps a raid room ready with these settings."] = "Luôn giữ một phòng raid sẵn sàng với các cài đặt này. Được ghi nhớ cho lần sau.",
					["Starts the raid in your room. Remembered next time."] = "Bắt đầu raid trong phòng của bạn. Được ghi nhớ cho lần sau.",
					["Presses SKIP [E] once your character loads."] = "Nhấn SKIP [E] ở các cutscene khi nhân vật của bạn đã tải xong.",
					["Opens the Free chest."] = "Nhấn OPEN trên rương Miễn phí khi màn hình rương hiện ra.",
					["Opens the Premium chest. Turn on only if you want it."] = "Nhấn OPEN trên rương Premium. Chỉ bật nếu bạn muốn mở nó.",
					["Presses FINISH after the chests open."] = "Nhấn FINISH sau khi các rương bạn đã chọn được mở.",
					["Cannon hits the Colossal, then stops so you can kill it."] = "Giai đoạn 1: gắn lên pháo tường và bắn Colossal Titan cho đến cutscene (Stall Bertholdt hoàn thành). Giai đoạn 2: pháo dừng để bạn tiêu diệt Colossal.",
					["Also kills titans near Eren while the cannon shoots. Needs Auto Farm."] = "Giai đoạn 1: trong lúc pháo bắn, Tự động farm cũng tiêu diệt các Titan đến gần Eren. Cần bật Tự động farm.",
					["Keeps a wave room ready with these settings."] = "Luôn giữ một phòng wave sẵn sàng với các cài đặt này. Được ghi nhớ cho lần sau.",
					["Starts the wave in your room. Remembered next time."] = "Bắt đầu wave trong phòng của bạn. Được ghi nhớ cho lần sau.",
					["Shops at the start of every wave."] = "Tự động mua sắm ở đầu mỗi wave mới (chợ được làm mới mỗi wave).",
					["Allow your character to jump infinitely in the air."] = "Cho phép nhân vật của bạn nhảy vô hạn trên không.",
					["Prevent being kicked out of the game due to inactivity."] = "Ngăn bị đá khỏi game do không hoạt động.",
					["Rejoins the game if you are disconnected."] = "Tự động vào lại game nếu bị mất kết nối hoặc bị đá.",
					["Automatically server hop if an admin joins the game."] = "Tự động đổi máy chủ nếu có admin vào game.",
					["Re-runs the script after you rejoin a server."] = "Chạy lại script sau khi dịch chuyển hoặc vào lại máy chủ.",
					["Not supported by your executor."] = "Executor của bạn không hỗ trợ.",
					["Hides the menu on start. Use the logo button or hotkey to open."] = "Tự động ẩn menu khi script chạy. Chạm nút logo hoặc nhấn phím tắt để mở.",
					["Toggle frame rate limiting on or off."] = "Bật hoặc tắt giới hạn tốc độ khung hình.",
					["Auto-removes the map in every mission."] = "Tự xóa bản đồ mỗi khi bạn ở trong nhiệm vụ.",
					["Copy current JobId to clipboard for friends to join."] = "Sao chép JobId hiện tại vào bộ nhớ tạm để bạn bè vào cùng.",
					["Return to the main world."] = "Quay về thế giới chính (bản đồ này không thể vào lại trực tiếp).",
					["Teleport to a different server to find a new one."] = "Dịch chuyển sang máy chủ khác để tìm máy chủ mới.",
					["Save the current switches into the config in use."] = "Lưu các công tắc hiện tại vào cấu hình đang dùng.",
					["Type a name, then press Create."] = "Nhập tên, rồi nhấn Tạo.",
					["Saves your current switches under the name above."] = "Lưu các công tắc hiện tại với tên ở trên và bắt đầu dùng nó.",
					["Switch to the selected config and apply its switches."] = "Chuyển sang cấu hình đã chọn và áp dụng các công tắc của nó.",
					["Delete the selected config."] = "Xóa cấu hình đã chọn.",
					["Reload the saved configs from file."] = "Tải lại các cấu hình đã lưu từ tệp.",
					["Loads the selected config on every start."] = "Tự động tải cấu hình đã chọn mỗi khi script khởi động.",
					["Stop loading a config automatically."] = "Ngừng tự động tải cấu hình.",
					["Resets all switches and the window look. Saved configs stay."] = 'Đặt lại mọi công tắc, thanh trượt và giao diện cửa sổ về giá trị mặc định (giống "AZ AOTR v2 | Default"). Các cấu hình đã lưu KHÔNG bị xóa.',
					["Apply"] = "Áp dụng",
					["Apply Image"] = "Áp dụng hình ảnh",
					["Boost Now"] = "Boost ngay",
					["Copy"] = "Sao chép",
					["Delete"] = "Xóa",
					["Execute"] = "Thực thi",
					["Heal"] = "Chữa trị",
					["Heal Now"] = "Chữa trị ngay",
					["Join"] = "Vào",
					["Join Now"] = "Vào ngay",
					["Leave"] = "Rời",
					["Leave Room"] = "Rời phòng",
					["Print"] = "In",
					["Refresh"] = "Làm mới",
					["Reset"] = "Đặt lại",
					["Reset Image"] = "Đặt lại hình ảnh",
					["Scan"] = "Quét",
					["Select"] = "Chọn",
					["Select Now"] = "Chọn ngay",
					["Send Test"] = "Gửi thử",
					["Shop"] = "Mua sắm",
					["Shop Now"] = "Mua sắm ngay",
					["Test"] = "Thử",
					["Upgrade"] = "Nâng cấp",
					["Upgrade Now"] = "Nâng cấp ngay",
					["Copy Chest Debug"] = "Sao chép Debug rương",
					["Copy Claim Debug"] = "Sao chép Debug nhận thưởng",
					["Scan Equipment (Debug)"] = "Quét trang bị (Debug)",
					["Scan Injuries (Debug)"] = "Quét thương tích (Debug)",
					["Scan Shop (Debug)"] = "Quét cửa hàng (Debug)",
					["Scan Upgrades (Debug)"] = "Quét nâng cấp (Debug)",
					["Delete Map"] = "Xóa bản đồ",
					["Idle"] = "Rảnh",
					["Ready"] = "Sẵn sàng",
					["Off"] = "Tắt",
					["none"] = "không",
					["Hidden"] = "Đã ẩn",
					["No rolls yet."] = "Chưa có lần roll nào.",
					["Nothing rolled yet."] = "Chưa roll được gì.",
					["Current action..."] = "Hành động hiện tại...",
					["Accent Color"] = "Màu nhấn",
					["Theme Color"] = "Màu giao diện",
					["Blur Effect"] = "Hiệu ứng làm mờ",
					["Shadows Effect"] = "Hiệu ứng đổ bóng",
					["Minimize Hotkey"] = "Phím tắt thu nhỏ",
					["Auto Defend Status"] = "Trạng thái Tự động bảo vệ",
					["Auto Play Status"] = "Trạng thái Tự động chơi",
					["Best Grade Found"] = "Grade tốt nhất tìm được",
					["Blade Upgrade Status"] = "Trạng thái nâng cấp Blade",
					["Boss Info"] = "Thông tin Boss",
					["Boss Status"] = "Trạng thái Boss",
					["Buy Order"] = "Thứ tự mua",
					["Cannon Status"] = "Trạng thái pháo",
					["Center Hotspot"] = "Tâm điểm",
					["Chest Status"] = "Trạng thái rương",
					["Claim Status"] = "Trạng thái nhận thưởng",
					["Clear Status"] = "Trạng thái dọn dẹp",
					["Config list"] = "Danh sách cấu hình",
					["Config name"] = "Tên cấu hình",
					["Cursor Size"] = "Kích thước con trỏ",
					["Custom Cursor"] = "Con trỏ tùy chỉnh",
					["Enable Webhook"] = "Bật Webhook",
					["Equipment Status"] = "Trạng thái trang bị",
					["FPS Limit Preset"] = "Mức giới hạn FPS",
					["Fail Safe Status"] = "Trạng thái Fail Safe",
					["Farm Status"] = "Trạng thái farm",
					["Heal Status"] = "Trạng thái chữa trị",
					["Image Folder"] = "Thư mục hình ảnh",
					["Image Source"] = "Nguồn hình ảnh",
					["Join Delay"] = "Độ trễ vào",
					["Keep Rarity"] = "Giữ độ hiếm",
					["Last Roll"] = "Lần roll gần nhất",
					["Leave At Wave"] = "Rời ở Wave",
					["List Size"] = "Kích thước danh sách",
					["Loot Status"] = "Trạng thái nhặt đồ",
					["Mission Status"] = "Trạng thái nhiệm vụ",
					["Next Join"] = "Lần vào tiếp theo",
					["Next Mission"] = "Nhiệm vụ tiếp theo",
					["Next Raid"] = "Raid tiếp theo",
					["Next Wave"] = "Wave tiếp theo",
					["Only While Menu Is Open"] = "Chỉ khi menu đang mở",
					["Raid Status"] = "Trạng thái Raid",
					["Refill Status"] = "Trạng thái nạp lại",
					["Roll Status"] = "Trạng thái Roll",
					["Rolled Families"] = "Các Family đã roll",
					["Routine Status"] = "Trạng thái quy trình",
					["Saved Rules"] = "Quy tắc đã lưu",
					["Select Character"] = "Chọn nhân vật",
					["Select Modifiers"] = "Chọn Modifier",
					["Shop Status"] = "Trạng thái mua sắm",
					["Show Rolled Families"] = "Hiện các Family đã roll",
					["Skill Status"] = "Trạng thái kỹ năng",
					["Skip Cutscene Status"] = "Trạng thái bỏ qua cutscene",
					["Slot"] = "Ô",
					["Spin Delay"] = "Độ trễ Spin",
					["Spin Log"] = "Nhật ký Spin",
					["Spin Status"] = "Trạng thái Spin",
					["Stop When 3 Cards Match"] = "Dừng khi 3 thẻ trùng nhau",
					["Unlock Mouse In Menu"] = "Mở khóa chuột trong menu",
					["Upgrade Priority"] = "Ưu tiên nâng cấp",
					["Upgrade Status"] = "Trạng thái nâng cấp",
					["Upgrades to Buy"] = "Nâng cấp cần mua",
					["Use Spin Delay"] = "Dùng độ trễ Spin",
					["Wait For Boss"] = "Chờ Boss",
					["Wave Status"] = "Trạng thái Wave",
					["Webhook Status"] = "Trạng thái Webhook",
					["Webhook URL"] = "URL Webhook",
					["When I Get A Keeper"] = "Khi tôi nhận được Keeper",
					["Your Gold"] = "Vàng của bạn",
					["Auto Heal Injuries"] = "Tự động chữa thương",
					["Auto Join Lobby"] = "Tự động vào sảnh",
					["Auto Loot Crate"] = "Tự động nhặt Crate",
					["Auto Ready"] = "Tự động sẵn sàng",
					["Auto Refill [ Wave ]"] = "Tự động nạp lại [ Wave ]",
					["Auto Roll Blessings"] = "Tự động Roll Blessing",
					["Auto Spin [ Lucky999+ ]"] = "Tự động Spin [ Lucky999+ ]",
					["Auto Upgrade Character"] = "Tự động nâng cấp nhân vật",
					["Auto Upgrade [ Blades ] All"] = "Tự động nâng cấp [ Blades ] Tất cả",
					["Auto Vote Skip"] = "Tự động bỏ phiếu bỏ qua",
					["Auto Clear Wave"] = "Tự động dọn Wave",
					["Auto Play"] = "Tự động chơi",
					["Set which upgrade path goes first."] = "Điều chỉnh thứ tự ưu tiên nâng cấp để quyết định nhánh nào được nâng cấp trước.",
					["Pauses farming while the boss is missing or loading."] = "Tự động farm / dọn Wave sẽ tạm dừng khi boss chưa xuất hiện, đang tải (chưa có thân/gáy, bị neo) hoặc vừa mới xuất hiện.",
					["Loots your own crate with NoClip."] = "Tự động nhặt crate của riêng bạn (Crate_<tên của bạn>) bằng NoClip.",
					["Auto roll your family."] = "Tự động roll family của bạn.",
					["Auto upgrade the skill tree."] = "Tự động nâng cấp cây kỹ năng.",
					["Auto-pick the best grade or boost mission."] = "Tự động chọn Grade tốt nhất hoặc nhiệm vụ boost.",
					["Automatically enables NoClip while looting."] = "Tự động bật NoClip khi đang nhặt đồ.",
					["Presses SELECT on your slot when the screen appears."] = "Tự động nhấn SELECT ở ô đã chọn khi màn hình hiện ra.",
					["Presses Ready on the skip-wait vote."] = "Tự động nhấn Sẵn sàng ở phiếu bỏ qua thời gian chờ giữa các wave.",
					["Presses Ready on the start vote."] = "Tự động nhấn Sẵn sàng khi phiếu bắt đầu xuất hiện.",
					["Automatically prestige and choose your boosts."] = "Tự động prestige và chọn các boost của bạn.",
					["Auto upgrades and equips Blade, ODM gear and Spears."] = "Tự động nâng cấp và trang bị Blade, đồ ODM và Thunder Spears.",
					["Choose a saved config."] = "Chọn một cấu hình đã lưu.",
					["Choose target frame rate limit."] = "Chọn mức giới hạn tốc độ khung hình mục tiêu.",
					["Choose which character slot to use (one at a time)."] = "Chọn ô nhân vật để dùng (mỗi lần một ô).",
					["Choose which families to keep."] = "Chọn các family muốn giữ lại.",
					["Claims ready rewards. Open Quests / Achievements to refresh."] = "Nhận các phần thưởng mà game báo là đã sẵn sàng. Mở trang Nhiệm vụ / Thành tựu để làm mới chúng.",
					["Click at the image center, not its corner."] = "Nhấp vào tâm của hình ảnh thay vì góc trên bên trái.",
					["Configure advanced player modifications and tools."] = "Cấu hình các tùy chỉnh và công cụ nâng cao cho người chơi.",
					["Copies visible OPEN buttons (send if a chest won't open)."] = "Sao chép các nút OPEN mà nó nhìn thấy (gửi cái này nếu rương không mở được).",
					["Copy all rolls to the clipboard."] = "Sao chép tất cả lần roll vào bộ nhớ tạm.",
					["Core features and settings"] = "Tính năng và cài đặt cốt lõi",
					["Countdown to the next start."] = "Đếm ngược đến lần bắt đầu tiếp theo.",
					["Countdown until the next join-lobby request."] = "Đếm ngược đến lần gửi yêu cầu vào sảnh tiếp theo.",
					["Counts the Waves Cleared shown in the objectives."] = "Đếm số Wave đã dọn hiển thị trong mục tiêu.",
					["Counts wins while Auto Fail Safe is on."] = "Đếm số trận thắng khi Tự động Fail Safe đang bật.",
					["Loot and kills come first. Heal, upgrades and shop go in between."] = "Nhặt crate và tiêu diệt titan được ưu tiên trước. Chữa trị, nâng cấp, mua sắm và blessing lần lượt chen vào giữa và kiểm tra vàng của bạn.",
					["Create your raid room first, then turn on Auto Start."] = "Hãy tạo phòng raid của bạn trước, rồi bật Tự động bắt đầu.",
					["Create your room first, then turn on Auto Start."] = "Hãy tạo phòng của bạn trước, rồi bật Tự động bắt đầu.",
					["Create your wave room first, then turn on Auto Start."] = "Hãy tạo phòng wave của bạn trước, rồi bật Tự động bắt đầu.",
					["Current step and last result."] = "Bước hiện tại và kết quả gần nhất.",
					["Customize the look of the interface."] = "Tùy chỉnh diện mạo và phong cách hình ảnh của giao diện.",
					["Copy from Discord Webhooks settings. Keep it private."] = "Discord: Cài đặt máy chủ > Tích hợp > Webhooks > Sao chép URL. Hãy giữ kín.",
					["Display current server details and identifiers."] = "Hiển thị thông tin và mã định danh của máy chủ hiện tại.",
					["Won't visit NPCs unless you have this much gold. 0 = off."] = "Không bay đến Youmii / Cole / Lulu / Orange / Roll trừ khi bạn có ít nhất lượng vàng này (0 = tắt).",
					["Download / load the image and use it as the cursor."] = "Tải / nạp hình ảnh và dùng nó làm con trỏ.",
					["Draw a virtual cursor on top of everything."] = "Vẽ một con trỏ ảo lên trên mọi thứ.",
					["Enable frosted glass blur effect behind the window."] = "Bật hiệu ứng làm mờ kính mờ phía sau cửa sổ.",
					["Enable smooth dropshadow around the script window."] = "Bật hiệu ứng đổ bóng mượt quanh cửa sổ script.",
					["Flies to the refill tank and presses R."] = "Bay đến bình nạp và nhấn R giúp bạn (thân thiện với di động).",
					["Frees the mouse while the menu is open."] = "Giải phóng chuột khi menu đang mở để bạn có thể nhấp vào các tùy chọn.",
					["Go back to the default Roblox arrow."] = "Quay về mũi tên mặc định của Roblox.",
					["Buys your picked upgrades at Cole once per wave."] = "Đến chỗ Cole, mở Nâng cấp và mua các nâng cấp bạn đã chọn (một lần mỗi wave).",
					["Presses UPGRADE ALL at Lulu once per wave."] = "Đến chỗ Lulu, mở Trang bị và nhấn UPGRADE ALL giúp bạn (một lần mỗi wave).",
					["Shops at Orange once per wave."] = "Đến chỗ Orange, mở Chợ và nhấp vào các thẻ giúp bạn (một lần mỗi wave).",
					["Spins the Blessings machine at 2,000+ gold."] = "Đến chỗ Roll và quay máy Blessings mỗi khi bạn có từ 2,000 vàng trở lên.",
					["Heals injuries at Youmii once per wave."] = "Đến chỗ Youmii, mở Thương tích và nhấp Chữa trị giúp bạn (một lần mỗi wave).",
					["Hidden. Turn on 'Show Rolled Families'."] = "Đã ẩn. Hãy bật 'Hiện các Family đã roll'.",
					["Hide the virtual cursor when the menu is closed."] = "Ẩn con trỏ ảo khi menu đóng.",
					["Highest difficulty the last room got."] = "Độ khó cao nhất mà phòng gần nhất đạt được.",
					["How long the boss must stay loaded before farming."] = "Thời gian boss phải tải xong hoàn toàn trước khi bắt đầu farm. Cũng là thời gian chờ boss xuất hiện sau khi bạn spawn.",
					["Slows mission end and breaks long win streaks."] = "Ngăn nhiệm vụ kết thúc quá nhanh và phá vỡ các chuỗi thắng dài",
					["Keep this rarity or higher. Off = ignore rarity."] = "Giữ độ hiếm này hoặc cao hơn. Tắt = không bao giờ dừng theo độ hiếm.",
					["Keeps pressing ROLL for you."] = "Tiếp tục nhấn ROLL giúp bạn.",
					["Leave the current mission room."] = "Rời phòng nhiệm vụ hiện tại.",
					["Leave the current raid room."] = "Rời phòng raid hiện tại.",
					["Leave the current wave room."] = "Rời phòng wave hiện tại.",
					["Leave the match once enough waves are cleared."] = "Rời trận khi đã dọn đủ số wave.",
					["Go to lobby when Waves Cleared hits the number below."] = "Rời về sảnh khi số Wave đã dọn đạt con số bên dưới.",
					["Wave Upgrades"] = "Nâng cấp Wave",
					["Spends wave gold and tokens while a wave match is running."] = "Dùng vàng và token của Wave khi đang chơi trận Wave.",
					["Auto Collect Skills Crate"] = "Tự động nhặt Skills Crate",
					["Teleports to your crate, then drops it at the Skills zone. Farm pauses meanwhile."] = "Dịch chuyển tới thùng của bạn rồi mang đến khu Skills. Farm tạm dừng trong lúc đó.",
					["Auto Upgrade Wave Gear"] = "Tự động nâng cấp trang bị Wave",
					["Upgrades all ODM, Blade and Thunder Spear stats with wave gold."] = "Nâng cấp mọi chỉ số ODM, Kiếm và Thunder Spears bằng vàng Wave.",
					["Auto Upgrade [Blades All]"] = "Tự động nâng cấp [Toàn bộ Kiếm]",
					["Auto Buy Wave Shop"] = "Tự động mua cửa hàng Wave",
					["Buys the shop items that match the rarities below, every wave."] = "Mua vật phẩm cửa hàng đúng độ hiếm bên dưới ở mỗi wave.",
					["Shop Tabs"] = "Tab cửa hàng",
					["Tick the shop tabs Auto Buy Wave Shop should buy from."] = "Tick các tab cửa hàng sẽ mua.",
					["Shop Rarity"] = "Độ hiếm cần mua",
					["Tick the rarities to buy (Mythic = Mythic perks)."] = "Tick độ hiếm cần mua (Mythic = perk Mythic).",
					["Upgrades every Blade / ODM / Crit stat in one go with wave gold."] = "Nâng cấp mọi chỉ số Kiếm / ODM / Crit cùng lúc bằng vàng Wave.",
					["Auto Buy Base Upgrades"] = "Tự động mua nâng cấp Base",
					["Buys the HQ upgrades ticked below with wave gold."] = "Mua các nâng cấp Base được chọn bên dưới bằng vàng Wave.",
					["Base: Max"] = "Base: Max",
					["Base: Regen"] = "Base: Regen",
					["Base: Replenish"] = "Base: Replenish",
					["Base: Refills"] = "Base: Refills",
					["Base: Revive"] = "Base: Revive",
					["Included in Auto Buy Base Upgrades."] = "Được tính trong Tự động mua nâng cấp Base.",
					["Auto Buy Thunder Spears"] = "Tự động mua Thunder Spears",
					["Buys Thunder Spears from the wave shop when you run out."] = "Mua Thunder Spears từ cửa hàng Wave khi hết.",
					["Spins the blessing machine with wave tokens."] = "Quay máy Blessing bằng token Wave.",
					["Die At Wave"] = "Chết ở Wave",
					["Kills your character once enough waves are cleared."] = "Làm nhân vật chết khi đã dọn đủ số Wave.",
					["Kills your character once Waves Cleared reaches the number below."] = "Làm nhân vật chết khi số Wave đã dọn đạt con số bên dưới.",
					["Die After Waves Cleared"] = "Chết sau khi dọn Wave",
					["Limit the frame rate of the game."] = "Giới hạn tốc độ khung hình của game.",
					["Manage special visual styles for your script window."] = "Quản lý các phong cách hình ảnh đặc biệt cho cửa sổ script của bạn.",
					["Map with the reward boost right now."] = "Bản đồ đang có thưởng boost.",
					["Master switch. Wave features only run while ON."] = "Công tắc chính. Các tính năng Wave (Tạo, Bắt đầu, Sẵn sàng, Bỏ phiếu bỏ qua, Dọn Wave, Nhặt đồ, Nạp lại, Mua sắm) chỉ chạy khi công tắc này BẬT.",
					["Live reading, to check the FPS lock."] = "Đo trực tiếp để bạn thấy khóa có hoạt động hay không.",
					["Must be ON for all Wave features. OFF pauses them all."] = "Phải BẬT thì Tự động tạo/bắt đầu Wave, Sẵn sàng, Bỏ phiếu bỏ qua, Dọn Wave, Nhặt Crate, Nạp lại và Mua sắm mới hoạt động. Tắt đi sẽ tạm dừng tất cả (các công tắc của bạn giữ nguyên).",
					["On: wait after every roll. Off: continue right away."] = "Bật: chờ sau mỗi lần roll. Tắt: tiếp tục ngay khi kết quả hiện ra.",
					["Changes icons, switches and buttons only."] = "Chỉ thay đổi biểu tượng, công tắc và nút. Nền giữ nguyên.",
					["Only hits titans with the nape within this range."] = "Chỉ những titan có gáy nằm trong khoảng cách này so với bạn mới bị đánh. Hãy tăng lên nếu titan không chết.",
					["Open the Family page to see your current family live."] = "Mở trang Family để xem family hiện tại của bạn trực tiếp.",
					["Open Quests, click each category, then Achievements, then Copy."] = "Mở trang Nhiệm vụ và nhấp qua các danh mục của nó, rồi đến Thành tựu, sau đó nhấn Sao chép.",
					["Order: Heal, Upgrades, Shop, Blessings."] = "Thứ tự: Chữa trị > Nâng cấp nhân vật > Nâng cấp Blades > Mua sắm > Blessings.",
					["Image link, file name or Roblox asset id (PNG/JPG)."] = "Dán liên kết hình ảnh, tên tệp hoặc asset id của Roblox. Chỉ PNG / JPG.",
					["Pick one slot. SELECT is pressed for you."] = "Chọn một ô. Script sẽ nhấn nút SELECT của ô đó giúp bạn.",
					["Pick map and difficulty, then enable Auto Create."] = "Chọn bản đồ và độ khó, rồi bật Tự động tạo Wave.",
					["Pick mission, objective, difficulty and modifiers."] = "Chọn nhiệm vụ, mục tiêu, độ khó và modifier cho phòng của bạn.",
					["Pick which upgrades to buy from Cole."] = "Chọn các nâng cấp Cole sẽ mua: Max HP, Regen, Replenish, Refills, Revive.",
					["Posts to Discord after a match. Needs a Webhook URL."] = "Đăng lên Discord khi một trận kết thúc. Cần URL Webhook hợp lệ.",
					["Press SELECT on the chosen slot once."] = "Nhấn SELECT ở ô đã chọn một lần.",
					["Press to hide or show the window."] = "Nhấn để ẩn hoặc hiện cửa sổ.",
					["Presses Ready for you when the vote to start appears."] = "Nhấn Sẵn sàng giúp bạn khi phiếu bắt đầu xuất hiện.",
					["Presses skill keys 1-5. Instant = tap, Hold = hold."] = "Nhấn các phím ô kỹ năng (1-5) giúp bạn. Tức thì = chạm, Giữ = giữ phím.",
					["Prints boss state to Console (F9). Use it if the boss is stuck."] = "In trạng thái boss ra Console (F9). Dùng khi boss có vẻ bị kẹt và hãy gửi nó cho tôi.",
					["Put your PNG/JPG here, then type its name above."] = "Đặt tệp PNG/JPG của riêng bạn vào đây, rồi nhập tên tệp ở trên.",
					["Quick tools to copy identifiers or switch servers."] = "Công cụ nhanh để sao chép mã định danh hoặc đổi máy chủ.",
					["Raids start at Hard. Colossal Titan is Aberrant only."] = "Raid bắt đầu từ Hard. Colossal Titan chỉ có Aberrant.",
					["Read from the HUD."] = "Đọc từ HUD.",
					["Read from your data. N/A = not found."] = "Đọc từ dữ liệu người chơi của bạn. N/A = không tìm thấy giá trị này.",
					["Recent rolls to show (5 - 100)."] = "Số lần roll gần đây cần hiển thị (5 - 100).",
					["Removes the map on your screen to cut lag. Rejoin to restore."] = "Xóa nhà cửa, cây cối và tường chỉ trên màn hình CỦA BẠN để giảm lag. Vào lại để lấy lại bản đồ.",
					["Result of the last apply."] = "Kết quả của lần áp dụng gần nhất.",
					["Result of the last request."] = "Kết quả của yêu cầu gần nhất.",
					["Result of the last send."] = "Kết quả của lần gửi gần nhất.",
					["Rewards claimed since the script started."] = "Phần thưởng đã nhận kể từ khi script khởi động.",
					["Rolls (2,000 gold each), then flies back."] = "Roll (2,000 vàng mỗi lần) khi vàng của bạn từ 2,000 trở lên, rồi bay về vị trí của bạn.",
					["Run one shopping round right now."] = "Chạy một vòng mua sắm ngay bây giờ.",
					["Same as Auto Farm [ Blades ], but you stay in place."] = "Đòn đánh blade giống Tự động farm [ Blades ], nhưng bạn đứng yên tại chỗ.",
					["Save your settings under a name (e.g. FarmBoss)."] = "Lưu cài đặt của bạn dưới một cái tên (ví dụ FarmBoss).",
					["Seconds to wait after each roll (0.5 - 10)."] = "Số giây chờ sau mỗi lần roll (0.5 - 10).",
					["Send one test message now."] = "Gửi một tin nhắn thử ngay bây giờ.",
					["Send the join-lobby request every Join Delay seconds."] = "Gửi yêu cầu vào sảnh mỗi Độ trễ vào giây.",
					["Send the join-lobby request once."] = "Gửi yêu cầu vào sảnh một lần.",
					["Share your config with a short code, or import one."] = "Gửi cấu hình của bạn cho bạn bè bằng mã ngắn, hoặc nhập một mã. Mã chỉ chứa các công tắc của bạn (không có URL Webhook).",
					["Posts a match report to Discord after each match."] = "Gửi báo cáo trận đấu đến Discord mỗi khi màn hình MISSION COMPLETED xuất hiện.",
					["Webhook Language"] = "Ngôn ngữ Webhook",
					["Language the Discord bot writes the report in."] = "Ngôn ngữ mà bot Discord dùng để viết báo cáo.",
					["Include Match Stats"] = "Bao gồm chỉ số trận đấu",
					["Adds time, damage, kills, crits, perks and items."] = "Thêm thời gian, sát thương, số titan hạ được, chí mạng, perk và vật phẩm từ màn hình kết quả.",
					["Hold Last Titan"] = "Giữ con titan cuối",
					["ON: keeps the last titan alive until Safe Time ends."] = "Bật: farm sẽ chừa con titan cuối lại cho tới khi hết Safe Time để ván không kết thúc sớm. Tắt (mặc định): diệt hết ngay lập tức.",
					["Sends a reward summary to Discord after each match."] = "Gửi bản tóm tắt phần thưởng đến Discord mỗi khi một trận kết thúc (màn hình MISSION COMPLETED).",
					["Set a priority for each memory (0 - 10)."] = "Đặt mức ưu tiên cho từng memory (0 - 10).",
					["Shoots the wall cannon at the Colossal Titan's nape."] = "Bắn pháo tường vào gáy của Colossal Titan.",
					["Show or hide the list."] = "Hiện hoặc ẩn danh sách.",
					["Size in pixels (12 - 128)."] = "Kích thước tính bằng pixel (12 - 128).",
					["Skips cutscenes and opens the reward chest."] = "Bỏ qua cutscene và mở rương thưởng bằng cách nhấn các nút thật.",
					["Spawned / loading / ready."] = "Đã xuất hiện / đang tải / sẵn sàng.",
					["Kills titans in range while standing still. Turns other farms off."] = "Đứng yên và tiêu diệt titan trong tầm - không bay đến chúng. Tắt Tự động farm [ Blades ] và [ TS ] khi đang bật.",
					["Stop, store it and keep rolling, or ask me."] = "Dừng, lưu lại và tiếp tục roll, hoặc hỏi tôi.",
					["Stops when 3 matching cards land."] = "Ngừng roll (và tắt Tự động Roll) ngay khi máy ra 3 thẻ trùng nhau và hiện phần thưởng.",
					["Tap a family to add / remove"] = "Chạm vào một family để thêm / xóa",
					["The essentials - turn these on and go"] = "Những thứ thiết yếu - bật chúng lên và đi thôi",
					["The shortcut that hides and shows the window."] = "Phím tắt để ẩn và hiện cửa sổ.",
					["The specific place ID of this server instance."] = "ID địa điểm cụ thể của phiên bản máy chủ này.",
					["The unique ID of this game universe."] = "ID duy nhất của vũ trụ game này.",
					["The whole palette, not just light or dark."] = "Toàn bộ bảng màu, không chỉ sáng hay tối.",
					["Tick the Modifiers to apply after creating."] = "Đánh dấu các Modifier sẽ áp dụng sau khi tạo.",
					["Titans closer than this to Eren are killed first."] = "Titan ở gần Eren hơn khoảng cách này (studs) sẽ bị tiêu diệt trước.",
					["Seconds to wait before pressing SKIP. 0 = fastest."] = "Số giây chờ sau khi nút SKIP hiện ra rồi mới nhấn. 0 = nhanh nhất.",
					["Used when you cannot afford everything."] = "Dùng khi bạn không đủ khả năng mua tất cả.",
					["Shows a cursor even if the game locks the mouse."] = "Con trỏ ảo mà bạn có thể thấy và nhấp, ngay cả khi game khóa chuột của bạn.",
					["Visit Cole and buy the selected upgrades right now."] = "Đến chỗ Cole và mua các nâng cấp đã chọn ngay bây giờ.",
					["Visit Lulu and press UPGRADE ALL right now."] = "Đến chỗ Lulu và nhấn UPGRADE ALL ngay bây giờ.",
					["Visit Youmii and heal right now."] = "Đến chỗ Youmii và chữa trị ngay bây giờ.",
					["Buys selected upgrades at each wave start. Needs gold."] = "Đến chỗ Cole ở đầu mỗi wave mới và mua các nâng cấp đã chọn khi bạn đủ vàng.",
					["Upgrades all blade stats at each wave start. Needs gold."] = "Đến chỗ Lulu ở đầu mỗi wave mới và nâng cấp tất cả chỉ số blade của bạn khi bạn đủ vàng.",
					["Heals broken limbs at each wave start. Needs gold."] = "Đến chỗ Youmii ở đầu mỗi wave mới và chữa tay / chân bị gãy (cần đủ vàng).",
					["Waits for the boss to fully load before farming."] = "Chờ đến khi boss raid xuất hiện hoàn toàn rồi mới bắt đầu Tự động farm, để bạn không farm khi boss còn đang tải hoặc bị đứng hình.",
					["What Auto Cannon is doing."] = "Tự động dùng pháo đang làm gì.",
					["What Auto Defend is doing."] = "Tự động bảo vệ đang làm gì.",
					["Auto Farm status and why it is paused."] = "Tự động farm đang làm gì lúc này, và vì sao nó đang tạm dừng.",
					["What Auto Open Chest sees right now."] = "Những gì Tự động mở rương đang nhìn thấy lúc này.",
					["What Auto Skip Cutscene is doing."] = "Tự động bỏ qua cutscene đang làm gì.",
					["What Auto Spin is doing now."] = "Tự động Spin đang làm gì lúc này.",
					["What the script is doing right now."] = "Script đang làm gì lúc này.",
					["What to do when a mission ends"] = "Việc cần làm khi một nhiệm vụ kết thúc",
					["Refills at the nearest tank when out, then flies back."] = "Khi blades / Thunder Spears hết, đi đến bình nạp gần nhất, nạp lại, rồi bay về.",
					["Which parts are running."] = "Những phần nào đang chạy.",
					["Equipment open: prints visible text/buttons to F9."] = "Khi cửa sổ Trang bị đang mở: in mọi văn bản/nút nhìn thấy ra console F9.",
					["Injuries open: prints visible text/buttons to F9."] = "Khi cửa sổ Thương tích đang mở: in mọi văn bản/nút nhìn thấy ra console F9.",
					["Market open: prints every card to the F9 console."] = "Khi Chợ đang mở: in mọi thẻ (tên, sao, giá, tồn kho) ra console F9.",
					["Upgrades open: prints visible text/buttons to F9."] = "Khi cửa sổ Nâng cấp đang mở: in mọi văn bản/nút nhìn thấy ra console F9.",
					["Your roll history."] = "Lịch sử roll của bạn.",
					["AZ AOTR v2 - Auto Spin"] = "AZ AOTR v2 - Tự động Spin",
				},
			}
			local kind = {
				TH = {
					{ "Retry Amount (", "จำนวนลองใหม่ (" },
					{ "Boss Settle Time (", "เวลารอบอสนิ่ง (" },
					{ "Current FPS (", "FPS ปัจจุบัน (" },
					{ "Enable Slot [", "เปิดสล็อต [" },
					{ "Skill Slot [", "สล็อตสกิล [" },
					{
						"Turn auto press on for slot ",
						"เปิดกดอัตโนมัติสำหรับสล็อต ",
					},
					{ "Auto press key ", "กดปุ่มอัตโนมัติ " },
					{ "Seconds between requests (", "วินาทีระหว่างคำขอ (" },
					{ "Seconds between starts (", "วินาทีระหว่างการเริ่ม (" },
					{
						"Repeatedly requests the lobby. Delay is ",
						"ส่งคำขอเข้าล็อบบี้ซ้ำ ๆ หน่วงเวลา ",
					},
				},
				ES = {
					{ "Retry Amount (", "Cantidad de Reintentos (" },
					{ "Boss Settle Time (", "Tiempo de Espera del Jefe (" },
					{ "Current FPS (", "FPS Actuales (" },
					{ "Enable Slot [", "Activar Ranura [" },
					{ "Skill Slot [", "Ranura de Habilidad [" },
					{ "Turn auto press on for slot ", "Activar pulsación automática para la ranura " },
					{ "Auto press key ", "Pulsar tecla automáticamente " },
					{ "Seconds between requests (", "Segundos entre solicitudes (" },
					{ "Seconds between starts (", "Segundos entre inicios (" },
					{ "Repeatedly requests the lobby. Delay is ", "Solicita el lobby repetidamente. El retraso es " },
				},
				VI = {
					{ "Retry Amount (", "Số lần thử lại (" },
					{ "Boss Settle Time (", "Thời gian chờ Boss ổn định (" },
					{ "Current FPS (", "FPS hiện tại (" },
					{ "Enable Slot [", "Bật ô [" },
					{ "Skill Slot [", "Ô kỹ năng [" },
					{ "Turn auto press on for slot ", "Bật tự động nhấn cho ô " },
					{ "Auto press key ", "Tự động nhấn phím " },
					{ "Seconds between requests (", "Số giây giữa các yêu cầu (" },
					{ "Seconds between starts (", "Số giây giữa các lần bắt đầu (" },
					{
						"Repeatedly requests the lobby. Delay is ",
						"Liên tục gửi yêu cầu vào sảnh. Độ trễ là ",
					},
				},
			}
			local mode = {
				TH = {
					["Interface Language"] = "ภาษาของเมนู",
					["Choose the language used by the AZ AOTR v2 menu."] = "เลือกภาษาที่ใช้ในเมนู AZ AOTR v2",
					["Language"] = "ภาษา",
					["Switch the menu text between English, Thai, Spanish and Vietnamese. Game names and numbers stay as they are."] = "สลับข้อความในเมนูระหว่างอังกฤษ ไทย สเปน และเวียดนาม ชื่อในเกมและตัวเลขจะไม่เปลี่ยน",
					["Current Language"] = "ภาษาปัจจุบัน",
					["Saved automatically and restored next time."] = "บันทึกอัตโนมัติและกลับมาใช้ในครั้งหน้า",
				},
				ES = {
					["Interface Language"] = "Idioma de la interfaz",
					["Choose the language used by the AZ AOTR v2 menu."] = "Elige el idioma que usa el menú de AZ AOTR v2.",
					["Language"] = "Idioma",
					["Switch the menu text between English, Thai, Spanish and Vietnamese. Game names and numbers stay as they are."] = "Cambia el texto del menú entre inglés, tailandés, español y vietnamita. Los nombres del juego y los números no cambian.",
					["Current Language"] = "Idioma actual",
					["Saved automatically and restored next time."] = "Se guarda automáticamente y se restaura la próxima vez.",
				},
				VI = {
					["Interface Language"] = "Ngôn ngữ giao diện",
					["Choose the language used by the AZ AOTR v2 menu."] = "Chọn ngôn ngữ dùng cho menu AZ AOTR v2.",
					["Language"] = "Ngôn ngữ",
					["Switch the menu text between English, Thai, Spanish and Vietnamese. Game names and numbers stay as they are."] = "Chuyển văn bản menu giữa tiếng Anh, tiếng Thái, tiếng Tây Ban Nha và tiếng Việt. Tên trong game và các con số giữ nguyên.",
					["Current Language"] = "Ngôn ngữ hiện tại",
					["Saved automatically and restored next time."] = "Tự động lưu và khôi phục vào lần sau.",
				},
			}
			local flag = {
				TH = {
					["Turns all anti-ban protection on or off. Keep ON when farming."] = "เปิด/ปิดระบบกันแบนทั้งหมด ควรเปิดไว้ตอนฟาร์ม",
					["Optional: your Discord ID, to @mention you."] = "ไม่บังคับ: Discord ID ของคุณ เพื่อให้แท็กถึงคุณ",
					["Always Keep Families"] = "เก็บตระกูลเหล่านี้เสมอ",
					["Always keep these, even below Keep Rarity."] = "เก็บตระกูลเหล่านี้เสมอ แม้จะต่ำกว่าความหายากที่ตั้งไว้",
					["Keep"] = "เก็บ",
					["Ask"] = "ถาม",
					["Skip"] = "ข้าม",
					["Always Ask Families"] = "ถามเสมอสำหรับตระกูลเหล่านี้",
					["Ask me every time these roll."] = "ถามฉันทุกครั้งที่สุ่มได้ตระกูลเหล่านี้",
					["Never Keep Families"] = "ไม่เก็บตระกูลเหล่านี้เด็ดขาด",
					["Never keep these, even above Keep Rarity."] = "ไม่เก็บตระกูลเหล่านี้เด็ดขาด แม้จะสูงกว่าความหายากที่ตั้งไว้",
					["Reload & Refill"] = "รีโหลดและเติมของ",
					["Reload blades and refill supplies automatically"] = "รีโหลดใบมีดและเติมของให้อัตโนมัติ",
					["Smart"] = "อัจฉริยะ",
					["Blades"] = "ใบมีด",
					["Thunder Spears"] = "หอกสายฟ้า",
					["Enable [ Auto Farm ]"] = "เปิดใช้ [ ฟาร์มอัตโนมัติ ]",
					["Turn Auto Farm on or off."] = "เปิดหรือปิดฟาร์มอัตโนมัติ",
					["Turn Auto Farm Raid on or off."] = "เปิดหรือปิดฟาร์มเรดอัตโนมัติ",
					["Tick a boss: in phase 2 Auto Farm Raid hits only that boss, not the other titans."] = "ติ๊กบอสที่ต้องการ: ในเฟส 2 ออโต้ฟาร์มเรดจะตีเฉพาะบอสตัวนั้น ไม่ตีไททันตัวอื่น",
					["Select Equip"] = "เลือกอุปกรณ์",
					["Blades, Spears, or Smart (auto-switch)."] = "ใบมีด หอกสายฟ้า หรืออัจฉริยะ (สลับเอง)",
					["Enable [ Auto Refill ]"] = "เปิดใช้ [ เติมของอัตโนมัติ ]",
					["Turn Auto Refill on or off."] = "เปิดหรือปิดเติมของอัตโนมัติ",
					["Smart refills the weapon you are holding."] = "Smart เติมอาวุธที่ถืออยู่ให้เอง",
					["Delay after spawn before farming. 0 = instant."] = "หน่วงหลังเกิดก่อนฟาร์ม 0 = เริ่มทันที",
					["Flying height above the titan (150-500). Higher = safer."] = "ความสูงที่บินเหนือไททัน (150-500) สูง = ปลอดภัยกว่า",
					["A mission can't finish sooner than this. 0 = off."] = "ภารกิจจะจบเร็วกว่าค่านี้ไม่ได้ 0 = ปิด",
					["Lose on purpose after X wins in a row. 0 = off."] = "ตั้งใจแพ้หลังชนะติดกัน X ครั้ง 0 = ปิด",
					["How long the key is held in Hold mode."] = "ระยะเวลาที่กดปุ่มค้างในโหมดกดค้าง",
					["Wait before pressing the same slot again."] = "รอก่อนกดช่องเดิมซ้ำ (ให้ตรงกับคูลดาวน์สกิล)",
					["Auto Quest [ Thunder Spear ]"] = "เควสอัตโนมัติ [ หอกสายฟ้า ]",
					["Enable"] = "เปิดใช้",
					["Auto Quest [ Thunder Spear ] Round ( 1 )"] = "เควสอัตโนมัติ [ หอกสายฟ้า ] รอบ ( 1 )",
					["Round 1: stand on 3 watchtowers. Needs Prestige 1+, Lv 80+."] = "รอบ 1: ยืนบนหอคอย 3 แห่ง ต้อง Prestige 1+ เลเวล 80+",
					["Auto Quest [ Thunder Spear ] Round ( 2 )"] = "เควสอัตโนมัติ [ หอกสายฟ้า ] รอบ ( 2 )",
					["Round 2: carry 3 supply crates. Needs Prestige 1+, Lv 80+."] = "รอบ 2: ขนกล่องเสบียง 3 กล่อง ต้อง Prestige 1+ เลเวล 80+",
					["Auto Quest [ Thunder Spear ] Round ( 3 )"] = "เควสอัตโนมัติ [ หอกสายฟ้า ] รอบ ( 3 )",
					["Round 3: plays 3 games, then stops. Needs Prestige 1+, Lv 80+."] = "รอบ 3: เล่น 3 เกมแล้วหยุด ต้อง Prestige 1+ เลเวล 80+",
					["Prestige Status"] = "สถานะเพรสทีจ",
					["Skills"] = "สกิล",
					["Select Mission"] = "เลือกภารกิจ",
					["Choose the mission."] = "เลือกภารกิจ",
					["Select Objective"] = "เลือกเป้าหมาย",
					["Objectives available for the selected map."] = "เป้าหมายที่ใช้ได้สำหรับแมพที่เลือก",
					["Select Difficulty"] = "เลือกความยาก",
					["Difficulty used when creating the room."] = "ระดับความยากที่ใช้ตอนสร้างห้อง",
					["Select Raid"] = "เลือกเรด",
					["Choose the raid boss."] = "เลือกบอสเรด",
					["Colossal Titan always uses Aberrant."] = "Colossal Titan ใช้ Aberrant เสมอ",
					["Select Map"] = "เลือกแมป",
					["Choose the wave map."] = "เลือกแมปเวฟ",
					["Waves only has Easy for now."] = "ตอนนี้เวฟมีเฉพาะระดับ Easy",
					["Buy Categories"] = "หมวดที่จะซื้อ",
					["Pick what to buy: Perks, Artifacts, Memories, Crates."] = "เลือกของที่จะซื้อ: Perks, Artifacts, Memories, Crates",
					["Perk Stars"] = "ดาวของเพิร์ก",
					["Star levels to buy for Perks."] = "ระดับดาวของ Perks ที่จะซื้อ",
					["Artifact Stars"] = "ดาวของอาร์ติแฟกต์",
					["Star levels to buy for Artifacts."] = "ระดับดาวของ Artifacts ที่จะซื้อ",
					["Memory Stars"] = "ดาวของเมมโมรี",
					["Star levels to buy for Memories."] = "ระดับดาวของ Memories ที่จะซื้อ",
					["Highest star first"] = "ดาวสูงสุดก่อน",
					["Cheapest first"] = "ถูกที่สุดก่อน",
					["Most expensive first"] = "แพงที่สุดก่อน",
					["Max Price"] = "ราคาสูงสุด",
					["Skip cards that cost more than this (0 = no limit)."] = "ข้ามการ์ดที่ราคาสูงกว่านี้ (0 = ไม่จำกัด)",
					["Keep Coins"] = "เก็บเหรียญไว้",
					["Always leave at least this many coins unspent."] = "เหลือเหรียญไว้ไม่ใช้อย่างน้อยเท่านี้เสมอ",
					["Character [ RGB ]"] = "ตัวละคร [ RGB ]",
					["Rainbow outline around your character."] = "เส้นขอบสีรุ้งรอบตัวละครของคุณ",
					["Result of the last action."] = "ผลของการกระทำล่าสุด",
					["Config in use"] = "คอนฟิกที่ใช้อยู่",
					["The config you picked or created. Your changes belong to this config."] = "คอนฟิกที่คุณเลือกหรือสร้าง การเปลี่ยนแปลงของคุณจะอยู่ในคอนฟิกนี้",
					["Auto-save into config"] = "บันทึกลงคอนฟิกอัตโนมัติ",
					["ON: every change is saved into the config in use by itself. OFF: only when you press Enter Save Config."] = "เปิด: ทุกการเปลี่ยนแปลงจะถูกบันทึกลงคอนฟิกที่ใช้อยู่เอง ปิด: บันทึกเมื่อกด Enter Save Config เท่านั้น",
					["Current autoload config"] = "คอนฟิกที่โหลดอัตโนมัติตอนนี้",
					["Loaded when the script starts."] = "โหลดเมื่อสคริปต์เริ่มทำงาน",
					["Easy (E- Grade)"] = "ง่าย (เกรด E-)",
					["Normal (E+ Grade)"] = "ปกติ (เกรด E+)",
					["Hard (D+ Grade)"] = "ยาก (เกรด D+)",
					["Hard (C- Grade)"] = "ยาก (เกรด C-)",
					["Severe (B- Grade)"] = "รุนแรง (เกรด B-)",
					["Aberrant (A- Grade)"] = "Aberrant (เกรด A-)",
					["Aberrant (A Grade)"] = "Aberrant (เกรด A)",
					["Freedom (S- Grade)"] = "อิสรภาพ (เกรด S-)",
					["Severe"] = "รุนแรง",
					["Common → Rare Chance"] = "โอกาส Common → Rare",
					["Rare → Epic Chance"] = "โอกาส Rare → Epic",
					["Epic → Legendary Chance"] = "โอกาส Epic → Legendary",
					["Legendary → Mythic Chance"] = "โอกาส Legendary → Mythic",
					["Left Path"] = "เส้นทางซ้าย",
					["Middle Path"] = "เส้นทางกลาง",
					["Right Path"] = "เส้นทางขวา",
					["Share status"] = "สถานะการแชร์",
					["Result of the last share / import."] = "ผลของการแชร์ / นำเข้าล่าสุด",
					["Copy share code"] = "คัดลอกโค้ดแชร์",
					["Copies the selected config (or your current switches if none is selected). Paste it in Discord."] = "คัดลอกคอนฟิกที่เลือก (หรือสวิตช์ปัจจุบันของคุณถ้าไม่ได้เลือก) แล้วนำไปวางใน Discord",
					["Import code / link / file"] = "นำเข้าโค้ด / ลิงก์ / ไฟล์",
					["Paste a share code, a getgenv().Configs text, a link to a .txt, or a file name from workspace/"] = "วางโค้ดแชร์ ข้อความ getgenv().Configs ลิงก์ไฟล์ .txt หรือชื่อไฟล์จาก workspace/",
					["Import config"] = "นำเข้าคอนฟิก",
					["Adds it to your Config list. Pick it in Config list and press Load to use it."] = "เพิ่มลงในรายการคอนฟิกของคุณ เลือกในรายการคอนฟิกแล้วกด Load เพื่อใช้งาน",
					["You are in the menu place."] = "คุณอยู่ในหน้าเมนู",
					["Not in the menu place - menu features are idle."] = "ไม่ได้อยู่ในหน้าเมนู - ฟังก์ชันของเมนูพักอยู่",
					["Waiting for slot screen to load..."] = "รอหน้าจอสล็อตโหลด...",
					["Waiting: selecting character..."] = "รอ: กำลังเลือกตัวละคร...",
					["Lobby remote not found"] = "ไม่พบ remote ของล็อบบี้",
					["Joining lobby..."] = "กำลังเข้าล็อบบี้...",
					["Join request sent"] = "ส่งคำขอเข้าร่วมแล้ว",
					["Confirming reroll (Yes)..."] = "กดยืนยันการสุ่มใหม่ (Yes)...",
					["Couldn't open the Family page - open it once yourself"] = "เปิดหน้า Family ไม่สำเร็จ - กรุณาเปิดเองสักครั้ง",
					["Opening the Family page..."] = "กำลังเปิดหน้า Family...",
					["Opening the Family page (F icon)..."] = "กำลังเปิดหน้า Family (ไอคอน F)...",
					["Opening Customization..."] = "กำลังเปิดหน้า Customization...",
					["Open the Family page (menu buttons not found)"] = "เปิดหน้า Family (ไม่พบปุ่มเมนู)",
					["Can't read your current family yet..."] = "ยังอ่านตระกูลปัจจุบันของคุณไม่ได้...",
					["Current family when you started"] = "ตระกูลปัจจุบันตอนคุณเริ่ม",
					["Fires ODM hooks first, so it looks like normal play."] = "ยิงตะขอ ODM ก่อนบิน ให้ดูเหมือนเล่นปกติ",
					["Hooks HELD, flying..."] = "ค้างตะขอไว้ แล้วบินไปหาไททัน...",
					["Clicks the middle of the screen once, waits 1s, then clicks again while Auto Farm [ Blades ] or Auto Clear Wave is running. Both only send their hits when a click happens."] = "คลิกกลางหน้าจอหนึ่งครั้ง รอ 1 วิ แล้วคลิกอีกครั้งขณะ Auto Farm [ Blades ] หรือ Auto Clear Wave ทำงาน ทั้งสองแบบส่งดาเมจเฉพาะตอนที่มีการคลิก",
					["Refills from anywhere. Uses the station if refused."] = "เติมจากที่ไหนก็ได้ ถ้าถูกปฏิเสธจะใช้จุดเติมแทน",
					["Max requests per second (20-100). Lower = safer, slower."] = "จำกัดคำขอต่อวินาที (20-100) ต่ำ = ปลอดภัยกว่าแต่ช้าลง",
					["Leave If Retry Bugs"] = "ออกถ้ารีトライค้าง",
					["If retry is stuck, go to lobby and restart the mission."] = "ถ้าลองใหม่ค้าง ให้กลับล็อบบี้แล้วเริ่มภารกิจใหม่",
					["Leave sent - waiting for the game"] = "ส่งคำสั่งออกแล้ว - รอเกม",
					["Leave button not found"] = "ไม่พบปุ่ม Leave",
					["Retry sent - waiting for the game"] = "ส่งคำสั่งรีไทรแล้ว - รอเกม",
					["Retry button not found"] = "ไม่พบปุ่ม Retry",
					["Retry vote already in"] = "โหวตรีไทรส่งไปแล้ว",
					["Click not registered - trying another method"] = "คลิกไม่ติด - ลองวิธีอื่น",
					["Not available in the lobby / menu"] = "ใช้ไม่ได้ในล็อบบี้ / เมนู",
					["Waiting for the mission to finish"] = "รอให้มิชชั่นจบ",
					["Mission completed - preparing"] = "มิชชั่นสำเร็จ - กำลังเตรียม",
					["Auto Leave After X Matches needs Auto Retry"] = "Auto Leave After X Matches ต้องเปิด Auto Retry",
					["Waiting for a match"] = "รอการแข่งขัน",
					["LOSING ON PURPOSE - standing still, waiting for a titan"] = "แกล้งแพ้ - ยืนเฉยรอไททัน",
					["Waiting for next press..."] = "รอการกดครั้งถัดไป...",
					["Auto Close Daily Rewards"] = "ปิด Daily Rewards อัตโนมัติ",
					["Closes the Daily Rewards popup in the lobby."] = "ปิดป๊อปอัปรางวัลรายวันในล็อบบี้",
					["Closing Daily Rewards popup..."] = "กำลังปิดหน้าต่าง Daily Rewards...",
					["Daily Rewards popup closed"] = "ปิดหน้าต่าง Daily Rewards แล้ว",
					["Could not close Daily Rewards, retrying in 15s"] = "ปิด Daily Rewards ไม่ได้ ลองใหม่ใน 15 วิ",
					["Waiting for the game UI..."] = "รอ UI ของเกม...",
					["Achievement badge! Opening page..."] = "มี achievement ใหม่! กำลังเปิดหน้า...",
					["Achievements page did not open"] = "หน้า Achievement ไม่เปิด",
					["Quest badge! Opening page..."] = "มีเควสต์ใหม่! กำลังเปิดหน้า...",
					["Quests page did not open"] = "หน้าเควสต์ไม่เปิด",
					["Quests page left open (close button not found)"] = "ปล่อยหน้าเควสต์เปิดไว้ (ไม่พบปุ่มปิด)",
					["No path enabled"] = "ไม่ได้เปิดเส้นทางไหน",
					["Craft Status"] = "สถานะการคราฟต์",
					["Open the Forge page, then turn Auto Craft on."] = "เปิดหน้า Forge แล้วเปิด Auto Craft",
					["AUTO ADD button not found"] = "ไม่พบปุ่ม AUTO ADD",
					["FORGE button not found"] = "ไม่พบปุ่ม FORGE",
					["Turn on at least one craft below"] = "เปิดการคราฟต์อย่างน้อยหนึ่งรายการด้านล่าง",
					["Open the Forge page"] = "เปิดหน้า Forge",
					["Not in the lobby place"] = "ไม่อยู่ในล็อบบี้",
					["Busy - turn Auto Create off and on again"] = "กำลังทำงาน - ปิดแล้วเปิด Auto Create ใหม่",
					["Stopped (Auto Create turned off)"] = "หยุดแล้ว (ปิด Auto Create)",
					["Starting mission..."] = "กำลังเริ่มมิชชั่น...",
					["Busy - try again in a moment"] = "กำลังทำงาน - ลองใหม่ในอีกครู่",
					["Auto Create stopped (failed 5 times)"] = "Auto Create หยุดแล้ว (ล้มเหลว 5 ครั้ง)",
					["Can't save settings (executor has no file access)"] = "บันทึกการตั้งค่าไม่ได้ (executor ไม่มีสิทธิ์ไฟล์)",
					["Resuming your saved Auto switches..."] = "กำลังเปิดสวิตช์ Auto ที่บันทึกไว้...",
					["Saved Auto switches will run in the lobby place"] = "สวิตช์ Auto ที่บันทึกไว้จะทำงานในล็อบบี้",
					["Leaving old room..."] = "กำลังออกจากห้องเก่า...",
					["Create refused (locked or no room returned)"] = "สร้างห้องถูกปฏิเสธ (ล็อกหรือไม่ได้ห้อง)",
					["Starting raid..."] = "เริ่ม raid...",
					["Auto Create stopped (failed 3 times)"] = "Auto Create หยุดแล้ว (ล้มเหลว 3 ครั้ง)",
					["No visible OPEN button"] = "ไม่พบปุ่ม OPEN ที่แสดง",
					["No keys left - nothing to open"] = "ไม่มีกุญแจเหลือ - ไม่มีอะไรให้เปิด",
					["Finishing..."] = "กำลังจบ...",
					["Chests opened - finishing soon..."] = "เปิดหีบแล้ว - กำลังจบในไม่ช้า...",
					["Turn on Auto Farm"] = "เปิด Auto Farm",
					["Waiting for phase 1"] = "รอเฟส 1",
					["Eren not found"] = "ไม่พบ Eren",
					["Eren is safe"] = "Eren ปลอดภัย",
					["Cannon paused: defending Eren"] = "ปืนใหญ่หยุด: ป้องกัน Eren",
					["Phase 2: cannon stopped - kill the Colossal"] = "เฟส 2: หยุดปืนใหญ่ - กำจัด Colossal",
					["Waiting for Colossal Titan"] = "รอ Colossal Titan",
					["No cannon found"] = "ไม่พบปืนใหญ่",
					["POST remote not found"] = "ไม่พบ POST remote",
					["Sitting on the cannon - pausing, then leaving before shooting"] = "นั่งบนปืนใหญ่ - หยุดแล้วยิงออกไปก่อน",
					["Turn off Auto Create Mission / Raid first"] = "ปิด Auto Create Mission / Raid ก่อน",
					["Starting wave..."] = "เริ่มเวฟ...",
					["Looting crate (NoClip ON)..."] = "กำลังเก็บของจากหีบ (NoClip เปิด)...",
					["Returning to drop position..."] = "กลับไปยังจุดลง...",
					["Crate ready. Waiting for the NPC visit to finish..."] = "หีบพร้อม รอยุติการเยี่ยม NPC...",
					["Same as Auto Farm [ Blades ], but you stay in place."] = "เหมือนฟาร์ม [ ใบมีด ] แต่ยืนอยู่ที่เดิม",
					["Orange not found (not in wave mode?)"] = "ไม่พบ Orange (ไม่ได้โหมดเวฟ?)",
					["Talking to Orange (E)"] = "กำลังคุยกับ Orange (E)",
					["Clicking [E] Market"] = "คลิก [E] Market",
					["Could not open the Market"] = "เปิด Market ไม่ได้",
					["Nothing selected to buy"] = "ไม่ได้เลือกอะไรจะซื้อ",
					["Not in a match"] = "ไม่ได้อยู่ในการแข่ง",
					["Open the Market first"] = "เปิด Market ก่อน",
					["Waiting for wave mode"] = "รอโหมดเวฟ",
					["Paused (Fail Safe is losing on purpose)"] = "พักชั่วคราว (Fail Safe กำลังแกล้งแพ้)",
					["Youmii not found (not in wave mode?)"] = "ไม่พบ Youmii (ไม่ได้โหมดเวฟ?)",
					["Talking to Youmii (E)"] = "กำลังคุยกับ Youmii (E)",
					["Clicking [E] Injuries"] = "คลิก [E] Injuries",
					["Could not open Injuries"] = "เปิด Injuries ไม่ได้",
					["No injuries"] = "ไม่มีอาการบาดเจ็บ",
					["Heal did not work (not enough gold?)"] = "รักษาไม่สำเร็จ (ทองไม่พอ?)",
					["No Heal button found (press Scan and check F9)"] = "ไม่พบปุ่ม Heal (กด Scan แล้วดู F9)",
					["Open the Injuries window first"] = "เปิดหน้าต่าง Injuries ก่อน",
					["Cole not found (not in wave mode?)"] = "ไม่พบ Cole (ไม่ได้โหมดเวฟ?)",
					["Talking to Cole (E)"] = "กำลังคุยกับ Cole (E)",
					["Clicking [E] Upgrade"] = "คลิก [E] Upgrade",
					["Could not open Upgrades"] = "เปิด Upgrades ไม่ได้",
					["Nothing selected to upgrade"] = "ไม่ได้เลือกอะไรจะอัปเกรด",
					["Open the Upgrades window first"] = "เปิดหน้าต่าง Upgrades ก่อน",
					["Lulu not found (not in wave mode?)"] = "ไม่พบ Lulu (ไม่ได้โหมดเวฟ?)",
					["Talking to Lulu (E)"] = "กำลังคุยกับ Lulu (E)",
					["Clicking [E] Equipment"] = "คลิก [E] Equipment",
					["Could not open Equipment"] = "เปิด Equipment ไม่ได้",
					["Done: pressed UPGRADE ALL"] = "เสร็จ: กด UPGRADE ALL",
					["Open the Equipment window first"] = "เปิดหน้าต่าง Equipment ก่อน",
					["Closing the Blessings window (X)"] = "กำลังปิดหน้าต่าง Blessings (X)",
					["Roll NPC not found (not in wave mode?)"] = "ไม่พบ NPC สำหรับ roll (ไม่ได้โหมดเวฟ?)",
					["Pressing E on the machine"] = "กด E ที่เครื่อง",
					["Clicking the dialogue button"] = "คลิกปุ่มบทสนทนา",
					["Could not open the Blessings window"] = "เปิดหน้าต่าง Blessings ไม่ได้",
					["Stopped: can't read your gold (see F9)"] = "หยุดแล้ว: อ่านทองไม่ได้ (ดู F9)",
					["Stopped: ROLL button not found"] = "หยุดแล้ว: ไม่พบปุ่ม ROLL",
					["Can't read your gold (see F9)"] = "อ่านทองไม่ได้ (ดู F9)",
					["Set a valid Webhook URL first"] = "ตั้ง Webhook URL ที่ถูกต้องก่อน",
					["Sending..."] = "กำลังส่ง...",
					["Test sent"] = "ส่งทดสอบแล้ว",
					["Lock is off."] = "ล็อกปิดอยู่",
					["Loading..."] = "กำลังโหลด...",
					["Mobile/touch device: virtual cursor is PC only"] = "มือถือ/จอสัมผัส: เคอร์เซอร์จำลองมีเฉพาะบน PC",
					["Can't save files"] = "บันทึกไฟล์ไม่ได้",
					["Auto-save is ON"] = "บันทึกอัตโนมัติเปิด",
					["Auto-save is OFF - use Enter Save Config"] = "บันทึกอัตโนมัติปิด - ใช้ Enter Save Config",
					["No config in use - Create or Load one first"] = "ยังไม่ใช้คอนฟิก - Create หรือ Load ก่อน",
					["Default config is read-only - Create your own config"] = "คอนฟิกเริ่มต้นแก้ไขไม่ได้ - Create คอนฟิกของคุณเอง",
					["Executor can't save files"] = "executor บันทึกไฟล์ไม่ได้",
					["Save failed"] = "บันทึกล้มเหลว",
					["Type a config name first"] = "พิมพ์ชื่อคอนฟิกก่อน",
					["That name already exists - pick another name"] = "ชื่อนี้มีอยู่แล้ว - เลือกชื่ออื่น",
					["Select a config first"] = "เลือกคอนฟิกก่อน",
					["Config not found - press Refresh list"] = "ไม่พบคอนฟิก - กด Refresh list",
					["The default config can't be deleted"] = "ลบคอนฟิกเริ่มต้นไม่ได้",
					["List refreshed"] = "รีเฟรชรายการแล้ว",
					["Autoload reset"] = "รีเซ็ต Autoload แล้ว",
					["Could not build the code"] = "สร้างโค้ดไม่ได้",
					["No clipboard - saved to workspace/"] = "ไม่มีคลิปบอร์ด - บันทึกไว้ที่ workspace/",
					["No clipboard and can't save files"] = "ไม่มีคลิปบอร์ดและบันทึกไฟล์ไม่ได้",
					["Importing..."] = "กำลังนำเข้า...",
					["Import failed"] = "นำเข้าล้มเหลว",
					["Press Reset again within 5s to confirm"] = "กด Reset อีกครั้งภายใน 5 วินาทีเพื่อยืนยัน",
					["Everything is back to the default values"] = "ทุกอย่างกลับค่าเริ่มต้นแล้ว",
					["When below 40.0% HEALTH: +25.0% DMG RED., +15.0% INJURY CHANCE RED. and heal an injury every 15s"] = "เมื่อ HP ต่ำกว่า 40.0%: ลดดาเมจที่รับ +25.0%, ลดโอกาสบาดเจ็บ +15.0% และรักษาอาการบาดเจ็บทุก 15 วิ",
					["Upon ignoring death, gain +20.0% DMG, +25.0% HEALTH and +15.0% SPEED"] = "เมื่อรอดตายมาได้: +20.0% ดาเมจ, +25.0% HP และ +15.0% ความเร็ว",
					["All explosions deal 25.0% less self DMG and grant immunity to any explosions for 5s"] = "ทุกการระเบิดเกิดดาเมจกับตัวเองลดลง 25.0% และ immunity ต่อการระเบิด 5 วิ",
					["Ignore up to 1 killing blows per match"] = "หลบการโจมตีสังหารได้สูงสุด 1 ครั้งต่อนัด",
					["Reflect 50.0% of any incoming damage for the next 20s when Tough As Nails is active"] = "สะท้อนดาเมจที่รับ 50.0% เป็นเวลา 20 วิเมื่อ Tough As Nails ทำงาน",
					["Gain a temporary shield that has 15.0% of your MAX HEALTH for 20s after a titan kill"] = "ได้โล่ชั่วคราวที่ 15.0% ของ HP สูงสุด เป็นเวลา 20 วิหลังฆ่าไททัน",
					["Successful counters instantly execute a titan"] = "สวนกลับสำเร็จจะประหารไททันทันที",
					["Ignore up to 2 injuries per match"] = "หลบอาการบาดเจ็บได้สูงสุด 2 ครั้งต่อนัด",
					["5.0% chance to completely block incoming damage"] = "มีโอกาส 5.0% บล็อกดาเมจที่รับทั้งหมด",
					["Explosions create a smaller explosion in their wake, doing 40.0% DMG (4s CD)"] = "การระเบิดสร้างระเบิดลูกเล็กตามหลัง ก่อ 40.0% ดาเมจ (CD 4 วิ)",
					["30.0% of any excess DMG from a finishing blow applies to other titans in a 125m radius (4s CD)"] = "ดาเมจเกินจากท่าสังหาร 30.0% จะโดนไททันอื่นในรัศมี 125 ม (CD 4 วิ)",
					["All DMG dealt fluctuates between 75.0% - 130.0% (Perfect Form makes this 85.0% - 140.0%)"] = "ดาเมจที่สร้างจะสุ่มอยู่ระหว่าง 75.0% - 130.0% (Perfect Form ทำให้เป็น 85.0% - 140.0%)",
					["Increase TS DMG by 25.0%, but for every 100m away from your explosion, lose 2.5% TS DMG"] = "เพิ่มดาเมจ TS 25.0% แต่ทุก 100 ม ที่ห่างจากระเบิดของคุณจะเสีย 2.5% ดาเมจ TS",
					["Critical hits dealt to non-boss type titans' limbs disables limb regeneration"] = "คริติคอลใส่แขนขาของไททันที่ไม่ใช่บอสจะปิดการงอกแขนขา",
					["Blade skills deal 25.0% more DMG and have +15.0% SKILL CD REDUCTION"] = "สกิล blade ก่อ +25.0% ดาเมจ และ +15.0% การลด CD สกิล",
					["Each kill increases DMG by 1.5%, resets after reloading"] = "แต่ละ kill เพิ่มดาเมจ 1.5% จะรีเซ็ตหลัง reload",
					["Increase DMG by 0.4% for every 1.0% of HEALTH lost"] = "เพิ่มดาเมจ 0.4% ทุก ๆ 1.0% ของ HP ที่เสียไป",
					["DMG increases by 3.0% for each shifter currently active in a match"] = "ดาเมจเพิ่ม 3.0% ต่อ shifter ที่กำลังแปลงอยู่ในแมตช์",
					["BLADE DURABILITY increases by 3.0% for every broken segment"] = "ความทนของ blade เพิ่ม 3.0% ทุกท่อนที่หัก",
					["Holding your Spears M1 for longer increases the BLAST RADIUS"] = "ค้าง M1 ของ Spears นานขึ้นจะเพิ่มรัศมีแรงระเบิด",
					["Refilling your gas and blades is 25.0% faster"] = "เติมแก๊สและ blade เร็วขึ้น 25.0%",
					["Deal an additional 20.0% DMG to titans that are stunned"] = "ก่อดาเมจเพิ่มอีก 20.0% กับไททันที่กำลัง stun",
					["Holding your Blades M1 for longer increases the total DMG"] = "ค้าง M1 ของ Blades นานขึ้นจะเพิ่มดาเมจรวม",
					["Being hooked onto an enemy titan recovers 3.0% HEALTH every 2s"] = "เมื่อตะขอติดไททันศัตรู จะฟื้น 3.0% HP ทุก 2 วิ",
					["Awakening Bar fills 15.0% faster, can shift at 60.0% bar and +1.25% DMG for every 10.0% of Bar filled"] = "แถบ Awakening เต็มเร็วขึ้น 15.0% แปลงร่างได้ที่ 60.0% และ +1.25% ดาเมจทุก 10.0% ของแถบ",
					["All support skill effects are multiplied by 1.15x"] = "เอฟเฟกต์สกิล support ทั้งหมดคูณ 1.15 เท่า",
					["Any ranged skills now affect all players, regardless of range"] = "สกิลระยะไกลทุกตัวส่งผลต่อผู้เล่นทุกคนโดยไม่สนใจระยะทาง",
					["Dashes/Flips now have I-Frames"] = "การ dash/flip มี I-Frame แล้ว",
					["Obtain +10.0% more Gems from AFK Zone/Mission Streak"] = "ได้แกมจาก AFK Zone / Mission Streak เพิ่ม 10.0%",
					["Saving a teammate heals both of you for 10.0% HEALTH, each dealing 25.0% more DMG next hit"] = "ช่วยเพื่อนร่วมทีมจะรักษาทั้งสองฝ่าย 10.0% HP และดาเมจครั้งถัดไป +25.0%",
					["Gain 2.0% of your HEALTH back per titan kill"] = "ได้ HP คืน 2.0% ทุกการ kill ไททัน",
					["SKILL COOLDOWN REDUCTION increases by 10.0%"] = "การลด CD สกิลเพิ่มขึ้น 10.0%",
					["Gain 1 extra bandage after refilling your gas and blades"] = "ได้ bandage เพิ่ม 1 ชิ้นหลังเติมแก๊สและ blade",
					["Prestige page not found"] = "ไม่พบหน้า Prestige",
					["Opening the Prestige page..."] = "เปิดหน้า Prestige...",
					["the Prestige page"] = "หน้า Prestige",
					["Clicking PRESTIGE..."] = "กดปุ่ม PRESTIGE...",
					["the PRESTIGE button"] = "ปุ่ม PRESTIGE",
					["Confirming with YES..."] = "กดยืนยัน YES...",
					["the YES button"] = "ปุ่ม YES",
					["Clicking NEXT..."] = "กด NEXT...",
					["the NEXT button"] = "ปุ่ม NEXT",
					["No Memory cards found - keeping the current pick"] = "ไม่พบการ์ด Memory - ใช้ตัวที่เลือกอยู่ตอนนี้",
					["Clicking FINISH..."] = "กด FINISH...",
					["the FINISH button"] = "ปุ่ม FINISH",
					["Lobby place only"] = "ใช้ได้เฉพาะในล็อบบี้",
					["Waiting for max level"] = "รอเลเวลเต็ม",
					["You rolled a family"] = "สุ่มได้ตระกูล",
					["Do you want to keep it?"] = "ต้องการเก็บไว้ไหม?",
					["Keep it and stop"] = "เก็บไว้และหยุด",
					["Store it and keep spinning"] = "เก็บไว้และหมุนต่อ",
					["Discard and roll again"] = "ทิ้งและสุ่มใหม่",
					["Using default cursor"] = "ใช้ cursor เริ่มต้น",
					["Cursor applied"] = "ตั้ง cursor แล้ว",
				},
				ES = {
					["Always Keep Families"] = "Conservar siempre estas familias",
					["Always keep these, even below Keep Rarity."] = "Conserva siempre estas, incluso por debajo de la rareza configurada.",
					["Keep"] = "Conservar",
					["Ask"] = "Preguntar",
					["Skip"] = "Omitir",
					["Always Ask Families"] = "Preguntar siempre por estas familias",
					["Ask me every time these roll."] = "Pregúntame cada vez que salgan estas.",
					["Never Keep Families"] = "No conservar nunca estas familias",
					["Never keep these, even above Keep Rarity."] = "No conservar nunca estas, incluso por encima de la rareza configurada.",
					["Reload & Refill"] = "Recargar y Rellenar",
					["Reload blades and refill supplies automatically"] = "Recarga espadas y rellena suministros automáticamente",
					["Smart"] = "Inteligente",
					["Blades"] = "Espadas",
					["Thunder Spears"] = "Lanzas de Trueno",
					["Enable [ Auto Farm ]"] = "Activar [ Auto Farmeo ]",
					["Turn Auto Farm on or off."] = "Activa o desactiva el Auto Farmeo.",
					["Turn Auto Farm Raid on or off."] = "Activa o desactiva el Auto Farmeo de Raid.",
					["Tick a boss: in phase 2 Auto Farm Raid hits only that boss, not the other titans."] = "Marca un jefe: en la fase 2 el Auto Farm Raid solo atacará a ese jefe, no a los demás titanes.",
					["Select Equip"] = "Seleccionar equipo",
					["Blades, Spears, or Smart (auto-switch)."] = "Espadas, Lanzas de Trueno o Inteligente (cambia automáticamente).",
					["Enable [ Auto Refill ]"] = "Activar [ Auto Recarga ]",
					["Turn Auto Refill on or off."] = "Activa o desactiva la Auto Recarga.",
					["Smart refills the weapon you are holding."] = "Smart vigila el arma que llevas y la recarga sola, Espadas o Lanzas de Trueno, cambiando automáticamente.",
					["Delay after spawn before farming. 0 = instant."] = "Espera tras aparecer antes de farmear. 0 = empezar de inmediato.",
					["Flying height above the titan (150-500). Higher = safer."] = "Qué altura vuelas sobre el titán (150-500). Más alto es más seguro.",
					["A mission can't finish sooner than this. 0 = off."] = "Una misión no puede terminar antes de este tiempo. 0 = desactivado.",
					["Lose on purpose after X wins in a row. 0 = off."] = "Pierde a propósito tras esta cantidad de victorias seguidas. 0 = nunca.",
					["How long the key is held in Hold mode."] = "Cuánto tiempo se mantiene la tecla en modo Mantener.",
					["Wait before pressing the same slot again."] = "Espera antes de volver a pulsar la misma ranura (ajústalo al enfriamiento de tu habilidad).",
					["Auto Quest [ Thunder Spear ]"] = "Auto Misión [ Lanza de Trueno ]",
					["Enable"] = "Activar",
					["Auto Quest [ Thunder Spear ] Round ( 1 )"] = "Auto Misión [ Lanza de Trueno ] Ronda ( 1 )",
					["Round 1: stand on 3 watchtowers. Needs Prestige 1+, Lv 80+."] = "Hace la Ronda 1 automáticamente: colócate en las 3 torres de vigilancia. Requiere Prestigio 1+ y Nivel 80+.",
					["Auto Quest [ Thunder Spear ] Round ( 2 )"] = "Auto Misión [ Lanza de Trueno ] Ronda ( 2 )",
					["Round 2: carry 3 supply crates. Needs Prestige 1+, Lv 80+."] = "Hace la Ronda 2 automáticamente: lleva las 3 cajas de suministros. Requiere Prestigio 1+ y Nivel 80+.",
					["Auto Quest [ Thunder Spear ] Round ( 3 )"] = "Auto Misión [ Lanza de Trueno ] Ronda ( 3 )",
					["Round 3: plays 3 games, then stops. Needs Prestige 1+, Lv 80+."] = "Hace la Ronda 3 automáticamente: juega 3 partidas y luego se desactiva. Requiere Prestigio 1+ y Nivel 80+.",
					["Prestige Status"] = "Estado de Prestigio",
					["Skills"] = "Habilidades",
					["Select Mission"] = "Seleccionar misión",
					["Choose the mission."] = "Elige la misión.",
					["Select Objective"] = "Seleccionar objetivo",
					["Objectives available for the selected map."] = "Objetivos disponibles para el mapa seleccionado.",
					["Select Difficulty"] = "Seleccionar dificultad",
					["Difficulty used when creating the room."] = "Dificultad usada al crear la sala.",
					["Select Raid"] = "Seleccionar raid",
					["Choose the raid boss."] = "Elige el jefe de la raid.",
					["Colossal Titan always uses Aberrant."] = "El Titán Colosal siempre usa Aberrant.",
					["Select Map"] = "Seleccionar mapa",
					["Choose the wave map."] = "Elige el mapa de oleadas.",
					["Waves only has Easy for now."] = "Las oleadas solo tienen Easy por ahora.",
					["Buy Categories"] = "Categorías a comprar",
					["Pick what to buy: Perks, Artifacts, Memories, Crates."] = "Elige qué comprar: Ventajas (pestaña 1), Artefactos (pestaña 2), Recuerdos (pestaña 3), Cajas.",
					["Perk Stars"] = "Estrellas de Ventajas",
					["Star levels to buy for Perks."] = "Qué niveles de estrellas comprar para Ventajas (Common = 1 estrella, Rare = 3 estrellas ...).",
					["Artifact Stars"] = "Estrellas de Artefactos",
					["Star levels to buy for Artifacts."] = "Qué niveles de estrellas comprar para Artefactos (Goggles, Journal, Glasses, Ring, Key ...).",
					["Memory Stars"] = "Estrellas de Recuerdos",
					["Star levels to buy for Memories."] = "Qué niveles de estrellas comprar para Recuerdos (Swiftshot, Riposte, Guardian ...).",
					["Highest star first"] = "Primero la de más estrellas",
					["Cheapest first"] = "Primero la más barata",
					["Most expensive first"] = "Primero la más cara",
					["Max Price"] = "Precio máximo",
					["Skip cards that cost more than this (0 = no limit)."] = "Omite cartas que cuesten más que esto (0 = sin límite).",
					["Keep Coins"] = "Reservar monedas",
					["Always leave at least this many coins unspent."] = "Deja siempre al menos esta cantidad de monedas sin gastar.",
					["Character [ RGB ]"] = "Personaje [ RGB ]",
					["Rainbow outline around your character."] = "Contorno arcoíris alrededor de tu personaje.",
					["Result of the last action."] = "Resultado de la última acción.",
					["Config in use"] = "Config en uso",
					["The config you picked or created. Your changes belong to this config."] = "El config que elegiste o creaste. Tus cambios pertenecen a este config.",
					["Auto-save into config"] = "Autoguardar en el config",
					["ON: every change is saved into the config in use by itself. OFF: only when you press Enter Save Config."] = "ON: cada cambio se guarda solo en el config en uso. OFF: solo cuando pulsas Enter Save Config.",
					["Current autoload config"] = "Config de carga automática actual",
					["Loaded when the script starts."] = "Se carga cuando arranca el script.",
					["Easy (E- Grade)"] = "Fácil (Grado E-)",
					["Normal (E+ Grade)"] = "Normal (Grado E+)",
					["Hard (D+ Grade)"] = "Difícil (Grado D+)",
					["Hard (C- Grade)"] = "Difícil (Grado C-)",
					["Severe (B- Grade)"] = "Severo (Grado B-)",
					["Aberrant (A- Grade)"] = "Aberrant (Grado A-)",
					["Aberrant (A Grade)"] = "Aberrant (Grado A)",
					["Freedom (S- Grade)"] = "Libertad (Grado S-)",
					["Severe"] = "Severo",
					["Common → Rare Chance"] = "Probabilidad Common → Rare",
					["Rare → Epic Chance"] = "Probabilidad Rare → Epic",
					["Epic → Legendary Chance"] = "Probabilidad Epic → Legendary",
					["Legendary → Mythic Chance"] = "Probabilidad Legendary → Mythic",
					["Left Path"] = "Camino izquierdo",
					["Middle Path"] = "Camino central",
					["Right Path"] = "Camino derecho",
					["Share status"] = "Estado de compartir",
					["Result of the last share / import."] = "Resultado del último compartir / importar.",
					["Copy share code"] = "Copiar código para compartir",
					["Copies the selected config (or your current switches if none is selected). Paste it in Discord."] = "Copia el config seleccionado (o tus interruptores actuales si no hay ninguno). Pégalo en Discord.",
					["Import code / link / file"] = "Importar código / enlace / archivo",
					["Paste a share code, a getgenv().Configs text, a link to a .txt, or a file name from workspace/"] = "Pega un código para compartir, un texto getgenv().Configs, un enlace a un .txt o un nombre de archivo de workspace/",
					["Import config"] = "Importar config",
					["Adds it to your Config list. Pick it in Config list and press Load to use it."] = "Lo añade a tu lista de configs. Elígelo en la lista de configs y pulsa Load para usarlo.",
					["You are in the menu place."] = "Estás en el menú.",
					["Not in the menu place - menu features are idle."] = "No estás en el menú: las funciones del menú están inactivas.",
					["Waiting for slot screen to load..."] = "Esperando a que cargue la pantalla de slot...",
					["Waiting: selecting character..."] = "Esperando: seleccionando personaje...",
					["Lobby remote not found"] = "No se encontró el remoto del lobby",
					["Joining lobby..."] = "Uniéndose al lobby...",
					["Join request sent"] = "Solicitud de unión enviada",
					["Confirming reroll (Yes)..."] = "Confirmando repetición (Sí)...",
					["Couldn't open the Family page - open it once yourself"] = "No se pudo abrir la página de Familia: ábrela tú una vez",
					["Opening the Family page..."] = "Abriendo la página de Familia...",
					["Opening the Family page (F icon)..."] = "Abriendo la página de Familia (icono F)...",
					["Opening Customization..."] = "Abriendo Personalización...",
					["Open the Family page (menu buttons not found)"] = "Abre la página de Familia (no se encontraron botones del menú)",
					["Can't read your current family yet..."] = "Todavía no puedo leer tu familia actual...",
					["Current family when you started"] = "Familia actual al empezar",
					["Fires ODM hooks first, so it looks like normal play."] = "Dispara los ganchos de ODM (Q+E) (o los botones de gancho en móvil) antes de volar hacia el titán, así parece un juego ODM normal.",
					["Hooks HELD, flying..."] = "Ganchos agarrados, volando...",
					["Clicks the middle of the screen once, waits 1s, then clicks again while Auto Farm [ Blades ] or Auto Clear Wave is running. Both only send their hits when a click happens."] = "Haz clic en el centro de la pantalla una vez, espera 1 s y vuelve a hacer clic mientras Auto Farm [ Blades ] o Auto Clear Wave están activos. Ambos solo envían sus golpes cuando hay un clic.",
					["Refills from anywhere. Uses the station if refused."] = "Rellena desde cualquier punto del mapa. Prueba primero el remoto; si el servidor lo rechaza, salta a la estación y vuelve al instante.",
					["Max requests per second (20-100). Lower = safer, slower."] = "Limita TODAS las peticiones remotas del script (20-100). El límite del servidor es ~120/s; 50 es el valor seguro por defecto. Menor = más seguro, granjeo más lento.",
					["Leave If Retry Bugs"] = "Salir si el reintento se atasca",
					["If retry is stuck, go to lobby and restart the mission."] = "¿Reintento atascado? Sale al lobby para que Auto Mission reinicie.",
					["Leave sent - waiting for the game"] = "Salida enviada: esperando el juego",
					["Leave button not found"] = "No se encontró el botón de salir",
					["Retry sent - waiting for the game"] = "Reintento enviado: esperando el juego",
					["Retry button not found"] = "No se encontró el botón de reintento",
					["Retry vote already in"] = "Voto de reintento ya enviado",
					["Click not registered - trying another method"] = "El clic no se registró: probando otro método",
					["Not available in the lobby / menu"] = "No disponible en el lobby / menú",
					["Waiting for the mission to finish"] = "Esperando a que termine la misión",
					["Mission completed - preparing"] = "Misión completada: preparando",
					["Auto Leave After X Matches needs Auto Retry"] = "Auto Salir tras X partidas necesita Auto Reintento",
					["Waiting for a match"] = "Esperando una partida",
					["LOSING ON PURPOSE - standing still, waiting for a titan"] = "PERDIENDO A PROPÓSITO: quieto, esperando a un titán",
					["Waiting for next press..."] = "Esperando la próxima pulsación...",
					["Auto Close Daily Rewards"] = "Cerrar Daily Rewards auto",
					["Closes the Daily Rewards popup in the lobby."] = "Cierra la ventana emergente de Daily Rewards que aparece en el lobby tras la actualización del juego (pulsa la X).",
					["Closing Daily Rewards popup..."] = "Cerrando la ventana de Daily Rewards...",
					["Daily Rewards popup closed"] = "Ventana de Daily Rewards cerrada",
					["Could not close Daily Rewards, retrying in 15s"] = "No se pudo cerrar Daily Rewards: se reintentará en 15 s",
					["Waiting for the game UI..."] = "Esperando la interfaz del juego...",
					["Achievement badge! Opening page..."] = "¡Insignia de logro! Abriendo la página...",
					["Achievements page did not open"] = "La página de logros no se abrió",
					["Quest badge! Opening page..."] = "¡Insignia de misión! Abriendo la página...",
					["Quests page did not open"] = "La página de misiones no se abrió",
					["Quests page left open (close button not found)"] = "La página de misiones quedó abierta (no se encontró el botón de cerrar)",
					["No path enabled"] = "Ningún camino activado",
					["Craft Status"] = "Estado de fabricación",
					["Open the Forge page, then turn Auto Craft on."] = "Abre la página de Forja y activa Auto Craft.",
					["AUTO ADD button not found"] = "No se encontró el botón AUTO ADD",
					["FORGE button not found"] = "No se encontró el botón FORGE",
					["Turn on at least one craft below"] = "Activa al menos una fabricación de abajo",
					["Open the Forge page"] = "Abre la página de Forja",
					["Not in the lobby place"] = "No estás en el lobby",
					["Busy - turn Auto Create off and on again"] = "Ocupado: desactiva y vuelve a activar Auto Create",
					["Stopped (Auto Create turned off)"] = "Detenido (Auto Create desactivado)",
					["Starting mission..."] = "Iniciando misión...",
					["Busy - try again in a moment"] = "Ocupado: inténtalo en un momento",
					["Auto Create stopped (failed 5 times)"] = "Auto Create detenido (5 fallos)",
					["Can't save settings (executor has no file access)"] = "No se pueden guardar los ajustes (el executor no tiene acceso a archivos)",
					["Resuming your saved Auto switches..."] = "Restaurando tus interruptores Auto guardados...",
					["Saved Auto switches will run in the lobby place"] = "Los interruptores Auto guardados se ejecutarán en el lobby",
					["Leaving old room..."] = "Saliendo de la sala anterior...",
					["Create refused (locked or no room returned)"] = "Creación rechazada (bloqueada o sin sala devuelta)",
					["Starting raid..."] = "Iniciando incursión...",
					["Auto Create stopped (failed 3 times)"] = "Auto Create detenido (3 fallos)",
					["No visible OPEN button"] = "No hay botón ABRIR visible",
					["No keys left - nothing to open"] = "No quedan llaves: nada que abrir",
					["Finishing..."] = "Terminando...",
					["Chests opened - finishing soon..."] = "Cofres abiertos: terminando en breve...",
					["Turn on Auto Farm"] = "Activa Auto Farm",
					["Waiting for phase 1"] = "Esperando la fase 1",
					["Eren not found"] = "No se encontró a Eren",
					["Eren is safe"] = "Eren está a salvo",
					["Cannon paused: defending Eren"] = "Cañón en pausa: defendiendo a Eren",
					["Phase 2: cannon stopped - kill the Colossal"] = "Fase 2: cañón detenido: elimina al Colosal",
					["Waiting for Colossal Titan"] = "Esperando al titán colosal",
					["No cannon found"] = "No se encontró el cañón",
					["POST remote not found"] = "No se encontró el remoto POST",
					["Sitting on the cannon - pausing, then leaving before shooting"] = "Sentado en el cañón: pausa y sale antes de disparar",
					["Turn off Auto Create Mission / Raid first"] = "Desactiva antes Auto Create Mission / Raid",
					["Starting wave..."] = "Iniciando oleada...",
					["Looting crate (NoClip ON)..."] = "Saqueando el cajón (NoClip ON)...",
					["Returning to drop position..."] = "Volviendo a la posición de salto...",
					["Crate ready. Waiting for the NPC visit to finish..."] = "Cajón listo. Esperando a que termine la visita al NPC...",
					["Same as Auto Farm [ Blades ], but you stay in place."] = "Los mismos ataques de espada que Auto Farm [ Blades ] (basados en clics, los titanes van por turnos), pero te quedas en el sitio.",
					["Orange not found (not in wave mode?)"] = "No se encontró a Orange (¿no estás en modo oleada?)",
					["Talking to Orange (E)"] = "Hablando con Orange (E)",
					["Clicking [E] Market"] = "Pulsando [E] Mercado",
					["Could not open the Market"] = "No se pudo abrir el Mercado",
					["Nothing selected to buy"] = "Nada seleccionado para comprar",
					["Not in a match"] = "No estás en una partida",
					["Open the Market first"] = "Abre primero el Mercado",
					["Waiting for wave mode"] = "Esperando el modo oleada",
					["Paused (Fail Safe is losing on purpose)"] = "En pausa (Fail Safe está perdiendo a propósito)",
					["Youmii not found (not in wave mode?)"] = "No se encontró a Youmii (¿no estás en modo oleada?)",
					["Talking to Youmii (E)"] = "Hablando con Youmii (E)",
					["Clicking [E] Injuries"] = "Pulsando [E] Lesiones",
					["Could not open Injuries"] = "No se pudieron abrir las Lesiones",
					["No injuries"] = "Sin lesiones",
					["Heal did not work (not enough gold?)"] = "La curación no funcionó (¿oro insuficiente?)",
					["No Heal button found (press Scan and check F9)"] = "No se encontró el botón Curar (pulsa Escanear y revisa F9)",
					["Open the Injuries window first"] = "Abre primero la ventana de Lesiones",
					["Cole not found (not in wave mode?)"] = "No se encontró a Cole (¿no estás en modo oleada?)",
					["Talking to Cole (E)"] = "Hablando con Cole (E)",
					["Clicking [E] Upgrade"] = "Pulsando [E] Mejora",
					["Could not open Upgrades"] = "No se pudieron abrir las Mejoras",
					["Nothing selected to upgrade"] = "Nada seleccionado para mejorar",
					["Open the Upgrades window first"] = "Abre primero la ventana de Mejoras",
					["Lulu not found (not in wave mode?)"] = "No se encontró a Lulu (¿no estás en modo oleada?)",
					["Talking to Lulu (E)"] = "Hablando con Lulu (E)",
					["Clicking [E] Equipment"] = "Pulsando [E] Equipo",
					["Could not open Equipment"] = "No se pudo abrir el Equipo",
					["Done: pressed UPGRADE ALL"] = "Hecho: se pulsó MEJORAR TODO",
					["Open the Equipment window first"] = "Abre primero la ventana de Equipo",
					["Closing the Blessings window (X)"] = "Cerrando la ventana de Bendiciones (X)",
					["Roll NPC not found (not in wave mode?)"] = "No se encontró el NPC de tiradas (¿no estás en modo oleada?)",
					["Pressing E on the machine"] = "Pulsando E en la máquina",
					["Clicking the dialogue button"] = "Pulsando el botón de diálogo",
					["Could not open the Blessings window"] = "No se pudo abrir la ventana de Bendiciones",
					["Stopped: can't read your gold (see F9)"] = "Detenido: no puedo leer tu oro (mira F9)",
					["Stopped: ROLL button not found"] = "Detenido: no se encontró el botón ROLL",
					["Can't read your gold (see F9)"] = "No puedo leer tu oro (mira F9)",
					["Set a valid Webhook URL first"] = "Define primero una URL de Webhook válida",
					["Sending..."] = "Enviando...",
					["Test sent"] = "Prueba enviada",
					["Lock is off."] = "El bloqueo está desactivado.",
					["Loading..."] = "Cargando...",
					["Mobile/touch device: virtual cursor is PC only"] = "Móvil/táctil: el cursor virtual es solo para PC",
					["Can't save files"] = "No se pueden guardar archivos",
					["Auto-save is ON"] = "Autoguardado ACTIVADO",
					["Auto-save is OFF - use Enter Save Config"] = "Autoguardado OFF: usa Enter Save Config",
					["No config in use - Create or Load one first"] = "Ningún config en uso: crea o carga uno primero",
					["Default config is read-only - Create your own config"] = "El config predeterminado es solo lectura: crea el tuyo",
					["Executor can't save files"] = "El executor no puede guardar archivos",
					["Save failed"] = "Guardado fallido",
					["Type a config name first"] = "Escribe primero un nombre de config",
					["That name already exists - pick another name"] = "Ese nombre ya existe: elige otro",
					["Select a config first"] = "Selecciona un config primero",
					["Config not found - press Refresh list"] = "Config no encontrado: pulsa Actualizar lista",
					["The default config can't be deleted"] = "El config predeterminado no se puede borrar",
					["List refreshed"] = "Lista actualizada",
					["Autoload reset"] = "Autocarga restablecida",
					["Could not build the code"] = "No se pudo generar el código",
					["No clipboard - saved to workspace/"] = "Sin portapapeles: guardado en workspace/",
					["No clipboard and can't save files"] = "Sin portapapeles y no se pueden guardar archivos",
					["Importing..."] = "Importando...",
					["Import failed"] = "Importación fallida",
					["Press Reset again within 5s to confirm"] = "Pulsa Reset de nuevo en 5 s para confirmar",
					["Everything is back to the default values"] = "Todo ha vuelto a los valores predeterminados",
					["When below 40.0% HEALTH: +25.0% DMG RED., +15.0% INJURY CHANCE RED. and heal an injury every 15s"] = "Por debajo del 40.0% de VIDA: +25.0% menos DMG recibido, +15.0% menos probabilidad de lesión y curas una lesión cada 15 s",
					["Upon ignoring death, gain +20.0% DMG, +25.0% HEALTH and +15.0% SPEED"] = "Al ignorar la muerte, obtienes +20.0% DMG, +25.0% VIDA y +15.0% VELOCIDAD",
					["All explosions deal 25.0% less self DMG and grant immunity to any explosions for 5s"] = "Todas las explosiones hacen 25.0% menos DMG propio y dan inmunidad ante explosiones durante 5 s",
					["Ignore up to 1 killing blows per match"] = "Evita hasta 1 golpe letal por partida",
					["Reflect 50.0% of any incoming damage for the next 20s when Tough As Nails is active"] = "Refleja el 50.0% del daño recibido durante 20 s cuando Tough As Nails está activo",
					["Gain a temporary shield that has 15.0% of your MAX HEALTH for 20s after a titan kill"] = "Consigue un escudo temporal con el 15.0% de tu VIDA MÁXIMA durante 20 s tras matar a un titán",
					["Successful counters instantly execute a titan"] = "Un contraataque exitoso ejecuta a un titán al instante",
					["Ignore up to 2 injuries per match"] = "Evita hasta 2 lesiones por partida",
					["5.0% chance to completely block incoming damage"] = "5.0% de probabilidad de bloquear por completo el daño recibido",
					["Explosions create a smaller explosion in their wake, doing 40.0% DMG (4s CD)"] = "Las explosiones crean una explosión menor a su paso, con 40.0% de DMG (CD 4 s)",
					["30.0% of any excess DMG from a finishing blow applies to other titans in a 125m radius (4s CD)"] = "El 30.0% del DMG excedente de un golpe final afecta a otros titanes en 125 m (CD 4 s)",
					["All DMG dealt fluctuates between 75.0% - 130.0% (Perfect Form makes this 85.0% - 140.0%)"] = "Todo el DMG infligido varía entre 75.0% y 130.0% (Perfect Form lo deja en 85.0% - 140.0%)",
					["Increase TS DMG by 25.0%, but for every 100m away from your explosion, lose 2.5% TS DMG"] = "Aumenta el DMG de TS un 25.0%, pero por cada 100 m de distancia de tu explosión pierdes 2.5% de DMG de TS",
					["Critical hits dealt to non-boss type titans' limbs disables limb regeneration"] = "Los golpes críticos a las extremidades de titanes que no son jefe desactivan su regeneración",
					["Blade skills deal 25.0% more DMG and have +15.0% SKILL CD REDUCTION"] = "Las habilidades de espada hacen +25.0% DMG y dan +15.0% de REDUCCIÓN DE CD",
					["Each kill increases DMG by 1.5%, resets after reloading"] = "Cada baja aumenta el DMG un 1.5%; se reinicia al recargar",
					["Increase DMG by 0.4% for every 1.0% of HEALTH lost"] = "Aumenta el DMG 0.4% por cada 1.0% de VIDA perdida",
					["DMG increases by 3.0% for each shifter currently active in a match"] = "El DMG sube 3.0% por cada transformado activo en la partida",
					["BLADE DURABILITY increases by 3.0% for every broken segment"] = "La DURABILIDAD DE LAS HOJAS sube 3.0% por cada segmento roto",
					["Holding your Spears M1 for longer increases the BLAST RADIUS"] = "Mantener el M1 de las lanzas más tiempo aumenta el RADIO DE EXPLOSIÓN",
					["Refilling your gas and blades is 25.0% faster"] = "Rellenar gas y hojas es un 25.0% más rápido",
					["Deal an additional 20.0% DMG to titans that are stunned"] = "Inflige 20.0% de DMG adicional a los titanes aturdidos",
					["Holding your Blades M1 for longer increases the total DMG"] = "Mantener el M1 de las hojas más tiempo aumenta el DMG total",
					["Being hooked onto an enemy titan recovers 3.0% HEALTH every 2s"] = "Estar anclado a un titán enemigo recupera 3.0% de VIDA cada 2 s",
					["Awakening Bar fills 15.0% faster, can shift at 60.0% bar and +1.25% DMG for every 10.0% of Bar filled"] = "La barra de Despertar se llena 15.0% más rápido, puedes transformarte al 60.0% y +1.25% DMG por cada 10.0% de barra",
					["All support skill effects are multiplied by 1.15x"] = "Todos los efectos de habilidades de apoyo se multiplican por 1.15",
					["Any ranged skills now affect all players, regardless of range"] = "Las habilidades a distancia afectan a todos los jugadores sin importar el rango",
					["Dashes/Flips now have I-Frames"] = "Los desplazamientos y volteretas ahora tienen i-frames",
					["Obtain +10.0% more Gems from AFK Zone/Mission Streak"] = "Consigue un 10.0% más de Gemas de la Zona AFK/Racha de misiones",
					["Saving a teammate heals both of you for 10.0% HEALTH, each dealing 25.0% more DMG next hit"] = "Salvar a un compañero os cura 10.0% de VIDA a ambos y vuestro siguiente golpe hace +25.0% DMG",
					["Gain 2.0% of your HEALTH back per titan kill"] = "Recuperas 2.0% de tu VIDA por cada titán eliminado",
					["SKILL COOLDOWN REDUCTION increases by 10.0%"] = "La REDUCCIÓN DE ENFRIAMIENTO de habilidades sube 10.0%",
					["Gain 1 extra bandage after refilling your gas and blades"] = "Consigue 1 venda extra tras rellenar gas y hojas",
					["Prestige page not found"] = "No se encontró la página de Prestigio",
					["Opening the Prestige page..."] = "Abriendo la página de Prestigio...",
					["the Prestige page"] = "la página de Prestigio",
					["Clicking PRESTIGE..."] = "Pulsando PRESTIGE...",
					["the PRESTIGE button"] = "el botón PRESTIGE",
					["Confirming with YES..."] = "Confirmando con SÍ...",
					["the YES button"] = "el botón SÍ",
					["Clicking NEXT..."] = "Pulsando NEXT...",
					["the NEXT button"] = "el botón NEXT",
					["No Memory cards found - keeping the current pick"] = "No se encontraron tarjetas de Memory: se mantiene la elección actual",
					["Clicking FINISH..."] = "Pulsando FINISH...",
					["the FINISH button"] = "el botón FINISH",
					["Lobby place only"] = "Solo en el lobby",
					["Waiting for max level"] = "Esperando nivel máximo",
					["You rolled a family"] = "Has sacado una familia",
					["Do you want to keep it?"] = "¿Quieres conservarla?",
					["Keep it and stop"] = "Consérvala y para",
					["Store it and keep spinning"] = "Guárdala y sigue girando",
					["Discard and roll again"] = "Descarta y vuelve a tirar",
					["Using default cursor"] = "Usando el cursor predeterminado",
					["Cursor applied"] = "Cursor aplicado",
				},
				VI = {
					["Always Keep Families"] = "Luôn giữ các family này",
					["Always keep these, even below Keep Rarity."] = "Luôn giữ những family này, kể cả khi thấp hơn độ hiếm đã đặt.",
					["Keep"] = "Giữ",
					["Ask"] = "Hỏi",
					["Skip"] = "Bỏ qua",
					["Always Ask Families"] = "Luôn hỏi với các family này",
					["Ask me every time these roll."] = "Hỏi tôi mỗi khi roll ra những family này.",
					["Never Keep Families"] = "Không bao giờ giữ các family này",
					["Never keep these, even above Keep Rarity."] = "Không bao giờ giữ những family này, kể cả khi cao hơn độ hiếm đã đặt.",
					["Reload & Refill"] = "Nạp kiếm & Nạp lại",
					["Reload blades and refill supplies automatically"] = "Tự động nạp kiếm và nạp lại vật tư",
					["Smart"] = "Thông minh",
					["Blades"] = "Blades",
					["Thunder Spears"] = "Thunder Spears",
					["Enable [ Auto Farm ]"] = "Bật [ Tự động farm ]",
					["Turn Auto Farm on or off."] = "Bật hoặc tắt Tự động farm.",
					["Turn Auto Farm Raid on or off."] = "Bật hoặc tắt Tự động farm Raid.",
					["Tick a boss: in phase 2 Auto Farm Raid hits only that boss, not the other titans."] = "Tick Boss: ở phase 2 Auto Farm Raid chỉ đánh Boss đó, không đánh các Titan khác.",
					["Select Equip"] = "Chọn trang bị",
					["Blades, Spears, or Smart (auto-switch)."] = "Blades, Thunder Spears hoặc Thông minh (tự động chuyển).",
					["Enable [ Auto Refill ]"] = "Bật [ Tự động nạp lại ]",
					["Turn Auto Refill on or off."] = "Bật hoặc tắt Tự động nạp lại.",
					["Smart refills the weapon you are holding."] = "Smart theo dõi vũ khí bạn đang cầm và tự nạp lại, Blades hoặc Thunder Spears, tự chuyển đổi.",
					["Delay after spawn before farming. 0 = instant."] = "Chờ sau khi xuất hiện rồi mới farm. 0 = bắt đầu ngay.",
					["Flying height above the titan (150-500). Higher = safer."] = "Độ cao bay trên titan (150-500). Càng cao càng an toàn.",
					["A mission can't finish sooner than this. 0 = off."] = "Nhiệm vụ không thể kết thúc sớm hơn mức này. 0 = tắt.",
					["Lose on purpose after X wins in a row. 0 = off."] = "Cố tình thua sau khi thắng liên tiếp chừng này lần. 0 = không bao giờ.",
					["How long the key is held in Hold mode."] = "Thời gian giữ phím trong chế độ Giữ.",
					["Wait before pressing the same slot again."] = "Chờ trước khi nhấn lại cùng ô (khớp với thời gian hồi chiêu của bạn).",
					["Auto Quest [ Thunder Spear ]"] = "Tự động nhiệm vụ [ Thunder Spear ]",
					["Enable"] = "Bật",
					["Auto Quest [ Thunder Spear ] Round ( 1 )"] = "Tự động nhiệm vụ [ Thunder Spear ] Vòng ( 1 )",
					["Round 1: stand on 3 watchtowers. Needs Prestige 1+, Lv 80+."] = "Tự động làm Vòng 1: đứng trên 3 tháp canh. Cần Prestige 1+ và Cấp 80+.",
					["Auto Quest [ Thunder Spear ] Round ( 2 )"] = "Tự động nhiệm vụ [ Thunder Spear ] Vòng ( 2 )",
					["Round 2: carry 3 supply crates. Needs Prestige 1+, Lv 80+."] = "Tự động làm Vòng 2: khuân 3 thùng tiếp tế. Cần Prestige 1+ và Cấp 80+.",
					["Auto Quest [ Thunder Spear ] Round ( 3 )"] = "Tự động nhiệm vụ [ Thunder Spear ] Vòng ( 3 )",
					["Round 3: plays 3 games, then stops. Needs Prestige 1+, Lv 80+."] = "Tự động làm Vòng 3: chơi 3 ván rồi tự tắt. Cần Prestige 1+ và Cấp 80+.",
					["Prestige Status"] = "Trạng thái Prestige",
					["Skills"] = "Kỹ năng",
					["Select Mission"] = "Chọn nhiệm vụ",
					["Choose the mission."] = "Chọn nhiệm vụ.",
					["Select Objective"] = "Chọn mục tiêu",
					["Objectives available for the selected map."] = "Mục tiêu khả dụng cho bản đồ đã chọn.",
					["Select Difficulty"] = "Chọn độ khó",
					["Difficulty used when creating the room."] = "Độ khó dùng khi tạo phòng.",
					["Select Raid"] = "Chọn Raid",
					["Choose the raid boss."] = "Chọn boss Raid.",
					["Colossal Titan always uses Aberrant."] = "Colossal Titan luôn dùng Aberrant.",
					["Select Map"] = "Chọn bản đồ",
					["Choose the wave map."] = "Chọn bản đồ wave.",
					["Waves only has Easy for now."] = "Wave hiện chỉ có Easy.",
					["Buy Categories"] = "Danh mục cần mua",
					["Pick what to buy: Perks, Artifacts, Memories, Crates."] = "Chọn thứ cần mua: Perk (tab 1), Artifact (tab 2), Memory (tab 3), Thùng.",
					["Perk Stars"] = "Sao của Perk",
					["Star levels to buy for Perks."] = "Mức sao cần mua cho Perk (Common = 1 sao, Rare = 3 sao ...).",
					["Artifact Stars"] = "Sao của Artifact",
					["Star levels to buy for Artifacts."] = "Mức sao cần mua cho Artifact (Goggles, Journal, Glasses, Ring, Key ...).",
					["Memory Stars"] = "Sao của Memory",
					["Star levels to buy for Memories."] = "Mức sao cần mua cho Memory (Swiftshot, Riposte, Guardian ...).",
					["Highest star first"] = "Sao cao nhất trước",
					["Cheapest first"] = "Rẻ nhất trước",
					["Most expensive first"] = "Đắt nhất trước",
					["Max Price"] = "Giá tối đa",
					["Skip cards that cost more than this (0 = no limit)."] = "Bỏ qua thẻ có giá cao hơn mức này (0 = không giới hạn).",
					["Keep Coins"] = "Giữ lại xu",
					["Always leave at least this many coins unspent."] = "Luôn chừa lại ít nhất chừng này xu chưa tiêu.",
					["Character [ RGB ]"] = "Nhân vật [ RGB ]",
					["Rainbow outline around your character."] = "Viền cầu vồng quanh nhân vật của bạn.",
					["Result of the last action."] = "Kết quả của hành động gần nhất.",
					["Config in use"] = "Cấu hình đang dùng",
					["The config you picked or created. Your changes belong to this config."] = "Cấu hình bạn đã chọn hoặc tạo. Các thay đổi của bạn thuộc về cấu hình này.",
					["Auto-save into config"] = "Tự động lưu vào cấu hình",
					["ON: every change is saved into the config in use by itself. OFF: only when you press Enter Save Config."] = "BẬT: mọi thay đổi tự lưu vào cấu hình đang dùng. TẮT: chỉ khi bạn nhấn Enter Save Config.",
					["Current autoload config"] = "Cấu hình tự tải hiện tại",
					["Loaded when the script starts."] = "Được tải khi script khởi động.",
					["Easy (E- Grade)"] = "Dễ (Hạng E-)",
					["Normal (E+ Grade)"] = "Thường (Hạng E+)",
					["Hard (D+ Grade)"] = "Khó (Hạng D+)",
					["Hard (C- Grade)"] = "Khó (Hạng C-)",
					["Severe (B- Grade)"] = "Nghiêm trọng (Hạng B-)",
					["Aberrant (A- Grade)"] = "Aberrant (Hạng A-)",
					["Aberrant (A Grade)"] = "Aberrant (Hạng A)",
					["Freedom (S- Grade)"] = "Tự do (Hạng S-)",
					["Severe"] = "Nghiêm trọng",
					["Common → Rare Chance"] = "Tỷ lệ Common → Rare",
					["Rare → Epic Chance"] = "Tỷ lệ Rare → Epic",
					["Epic → Legendary Chance"] = "Tỷ lệ Epic → Legendary",
					["Legendary → Mythic Chance"] = "Tỷ lệ Legendary → Mythic",
					["Left Path"] = "Nhánh trái",
					["Middle Path"] = "Nhánh giữa",
					["Right Path"] = "Nhánh phải",
					["Share status"] = "Trạng thái chia sẻ",
					["Result of the last share / import."] = "Kết quả của lần chia sẻ / nhập gần nhất.",
					["Copy share code"] = "Sao chép mã chia sẻ",
					["Copies the selected config (or your current switches if none is selected). Paste it in Discord."] = "Sao chép cấu hình đã chọn (hoặc các công tắc hiện tại nếu chưa chọn). Dán vào Discord.",
					["Import code / link / file"] = "Nhập mã / liên kết / tệp",
					["Paste a share code, a getgenv().Configs text, a link to a .txt, or a file name from workspace/"] = "Dán mã chia sẻ, văn bản getgenv().Configs, liên kết tới tệp .txt hoặc tên tệp trong workspace/",
					["Import config"] = "Nhập cấu hình",
					["Adds it to your Config list. Pick it in Config list and press Load to use it."] = "Thêm vào danh sách cấu hình của bạn. Chọn trong danh sách cấu hình và nhấn Load để dùng.",
					["You are in the menu place."] = "Bạn đang ở nơi menu.",
					["Not in the menu place - menu features are idle."] = "Không ở nơi menu - tính năng menu đang tạm nghỉ.",
					["Waiting for slot screen to load..."] = "Đang chờ màn hình slot tải...",
					["Waiting: selecting character..."] = "Đang chờ: chọn nhân vật...",
					["Lobby remote not found"] = "Không tìm thấy remote của lobby",
					["Joining lobby..."] = "Đang vào lobby...",
					["Join request sent"] = "Đã gửi yêu cầu vào",
					["Confirming reroll (Yes)..."] = "Đang xác nhận roll lại (Yes)...",
					["Couldn't open the Family page - open it once yourself"] = "Không mở được trang Family - hãy tự mở một lần",
					["Opening the Family page..."] = "Đang mở trang Family...",
					["Opening the Family page (F icon)..."] = "Đang mở trang Family (biểu tượng F)...",
					["Opening Customization..."] = "Đang mở Customization...",
					["Open the Family page (menu buttons not found)"] = "Mở trang Family (không thấy nút menu)",
					["Can't read your current family yet..."] = "Chưa đọc được family hiện tại của bạn...",
					["Current family when you started"] = "Family hiện tại khi bạn bắt đầu",
					["Fires ODM hooks first, so it looks like normal play."] = "Bắn móc câu ODM (Q+E) (hoặc nút móc câu trên mobile) trước khi bay tới titan, nên trông như chơi ODM bình thường.",
					["Hooks HELD, flying..."] = "Đang giữ móc, bay tới titan...",
					["Clicks the middle of the screen once, waits 1s, then clicks again while Auto Farm [ Blades ] or Auto Clear Wave is running. Both only send their hits when a click happens."] = "Nhấn chuột giữa màn hình một lần, đợi 1s, rồi nhấn lại khi Auto Farm [ Blades ] hoặc Auto Clear Wave đang chạy. Cả hai chỉ gửi đòn đánh khi có cú nhấn.",
					["Refills from anywhere. Uses the station if refused."] = "Nạp lại từ bất kỳ đâu trên bản đồ. Thử remote trước; nếu server từ chối, nhảy tới trạm rồi quay lại ngay.",
					["Max requests per second (20-100). Lower = safer, slower."] = "Giới hạn MỌI remote request của script (20-100). Server cho phép ~120/s; 50 là mặc định an toàn. Thấp hơn = an toàn hơn, farm chậm hơn.",
					["Leave If Retry Bugs"] = "Rời đi khi retry bị kẹt",
					["If retry is stuck, go to lobby and restart the mission."] = "Retry kẹt? Rời về lobby để Auto Mission khởi động lại.",
					["Leave sent - waiting for the game"] = "Đã gửi lệnh rời - đang chờ game",
					["Leave button not found"] = "Không tìm thấy nút Leave",
					["Retry sent - waiting for the game"] = "Đã gửi retry - đang chờ game",
					["Retry button not found"] = "Không tìm thấy nút Retry",
					["Retry vote already in"] = "Đã gửi vote retry rồi",
					["Click not registered - trying another method"] = "Click không được nhận - thử cách khác",
					["Not available in the lobby / menu"] = "Không dùng được ở lobby / menu",
					["Waiting for the mission to finish"] = "Đang chờ mission kết thúc",
					["Mission completed - preparing"] = "Mission hoàn thành - đang chuẩn bị",
					["Auto Leave After X Matches needs Auto Retry"] = "Auto Leave After X Matches cần bật Auto Retry",
					["Waiting for a match"] = "Đang chờ trận đấu",
					["LOSING ON PURPOSE - standing still, waiting for a titan"] = "CỐ TÌNH THUA - đứng yên, chờ titan",
					["Waiting for next press..."] = "Đang chờ lần bấm kế tiếp...",
					["Auto Close Daily Rewards"] = "Tự đóng Daily Rewards",
					["Closes the Daily Rewards popup in the lobby."] = "Đóng popup Daily Rewards mới hiện trong lobby sau bản cập nhật game (bấm dấu X).",
					["Closing Daily Rewards popup..."] = "Đang đóng popup Daily Rewards...",
					["Daily Rewards popup closed"] = "Đã đóng popup Daily Rewards",
					["Could not close Daily Rewards, retrying in 15s"] = "Không đóng được Daily Rewards, thử lại sau 15s",
					["Waiting for the game UI..."] = "Đang chờ UI của game...",
					["Achievement badge! Opening page..."] = "Có badge Achievement! Đang mở trang...",
					["Achievements page did not open"] = "Trang Achievement không mở",
					["Quest badge! Opening page..."] = "Có badge Quest! Đang mở trang...",
					["Quests page did not open"] = "Trang Quest không mở",
					["Quests page left open (close button not found)"] = "Trang Quest vẫn mở (không thấy nút đóng)",
					["No path enabled"] = "Chưa bật nhánh nào",
					["Craft Status"] = "Trạng thái chế tạo",
					["Open the Forge page, then turn Auto Craft on."] = "Mở trang Forge rồi bật Auto Craft.",
					["AUTO ADD button not found"] = "Không tìm thấy nút AUTO ADD",
					["FORGE button not found"] = "Không tìm thấy nút FORGE",
					["Turn on at least one craft below"] = "Bật ít nhất một mục chế tạo bên dưới",
					["Open the Forge page"] = "Mở trang Forge",
					["Not in the lobby place"] = "Không ở nơi lobby",
					["Busy - turn Auto Create off and on again"] = "Đang bận - tắt rồi bật lại Auto Create",
					["Stopped (Auto Create turned off)"] = "Đã dừng (tắt Auto Create)",
					["Starting mission..."] = "Đang bắt đầu mission...",
					["Busy - try again in a moment"] = "Đang bận - thử lại sau lát nữa",
					["Auto Create stopped (failed 5 times)"] = "Auto Create đã dừng (lỗi 5 lần)",
					["Can't save settings (executor has no file access)"] = "Không lưu được cài đặt (executor không có quyền tệp)",
					["Resuming your saved Auto switches..."] = "Đang bật lại các công tắc Auto đã lưu...",
					["Saved Auto switches will run in the lobby place"] = "Các công tắc Auto đã lưu sẽ chạy ở nơi lobby",
					["Leaving old room..."] = "Đang rời phòng cũ...",
					["Create refused (locked or no room returned)"] = "Tạo phòng bị từ chối (bị khóa hoặc không có phòng)",
					["Starting raid..."] = "Đang bắt đầu raid...",
					["Auto Create stopped (failed 3 times)"] = "Auto Create đã dừng (lỗi 3 lần)",
					["No visible OPEN button"] = "Không thấy nút OPEN",
					["No keys left - nothing to open"] = "Hết chìa - không có gì để mở",
					["Finishing..."] = "Đang kết thúc...",
					["Chests opened - finishing soon..."] = "Đã mở rương - sắp kết thúc...",
					["Turn on Auto Farm"] = "Bật Auto Farm",
					["Waiting for phase 1"] = "Đang chờ phase 1",
					["Eren not found"] = "Không thấy Eren",
					["Eren is safe"] = "Eren an toàn",
					["Cannon paused: defending Eren"] = "Đại bác tạm dừng: bảo vệ Eren",
					["Phase 2: cannon stopped - kill the Colossal"] = "Phase 2: thôi đại bác - hạ Colossal",
					["Waiting for Colossal Titan"] = "Đang chờ Colossal Titan",
					["No cannon found"] = "Không thấy đại bác",
					["POST remote not found"] = "Không thấy remote POST",
					["Sitting on the cannon - pausing, then leaving before shooting"] = "Đang ngồi trên đại bác - tạm dừng rồi rời đi trước khi bắn",
					["Turn off Auto Create Mission / Raid first"] = "Tắt Auto Create Mission / Raid trước",
					["Starting wave..."] = "Đang bắt đầu wave...",
					["Looting crate (NoClip ON)..."] = "Đang ăn rương (NoClip bật)...",
					["Returning to drop position..."] = "Quay lại vị trí thả...",
					["Crate ready. Waiting for the NPC visit to finish..."] = "Rương sẵn sàng. Chờ chuyến thăm NPC kết thúc...",
					["Same as Auto Farm [ Blades ], but you stay in place."] = "Đòn blade giống Auto Farm [ Blades ] (dựa vào click, titan lần lượt), nhưng bạn đứng yên tại chỗ.",
					["Orange not found (not in wave mode?)"] = "Không thấy Orange (không ở chế độ wave?)",
					["Talking to Orange (E)"] = "Đang nói chuyện với Orange (E)",
					["Clicking [E] Market"] = "Đang bấm [E] Market",
					["Could not open the Market"] = "Không mở được Market",
					["Nothing selected to buy"] = "Chưa chọn gì để mua",
					["Not in a match"] = "Không ở trong trận",
					["Open the Market first"] = "Mở Market trước đã",
					["Waiting for wave mode"] = "Đang chờ chế độ wave",
					["Paused (Fail Safe is losing on purpose)"] = "Tạm dừng (Fail Safe đang cố tình thua)",
					["Youmii not found (not in wave mode?)"] = "Không thấy Youmii (không ở chế độ wave?)",
					["Talking to Youmii (E)"] = "Đang nói chuyện với Youmii (E)",
					["Clicking [E] Injuries"] = "Đang bấm [E] Injuries",
					["Could not open Injuries"] = "Không mở được Injuries",
					["No injuries"] = "Không có thương tích",
					["Heal did not work (not enough gold?)"] = "Hồi máu không thành (không đủ gold?)",
					["No Heal button found (press Scan and check F9)"] = "Không thấy nút Heal (bấm Scan rồi xem F9)",
					["Open the Injuries window first"] = "Mở cửa sổ Injuries trước đã",
					["Cole not found (not in wave mode?)"] = "Không thấy Cole (không ở chế độ wave?)",
					["Talking to Cole (E)"] = "Đang nói chuyện với Cole (E)",
					["Clicking [E] Upgrade"] = "Đang bấm [E] Upgrade",
					["Could not open Upgrades"] = "Không mở được Upgrades",
					["Nothing selected to upgrade"] = "Chưa chọn gì để nâng cấp",
					["Open the Upgrades window first"] = "Mở cửa sổ Upgrades trước đã",
					["Lulu not found (not in wave mode?)"] = "Không thấy Lulu (không ở chế độ wave?)",
					["Talking to Lulu (E)"] = "Đang nói chuyện với Lulu (E)",
					["Clicking [E] Equipment"] = "Đang bấm [E] Equipment",
					["Could not open Equipment"] = "Không mở được Equipment",
					["Done: pressed UPGRADE ALL"] = "Xong: đã bấm UPGRADE ALL",
					["Open the Equipment window first"] = "Mở cửa sổ Equipment trước đã",
					["Closing the Blessings window (X)"] = "Đang đóng cửa sổ Blessings (X)",
					["Roll NPC not found (not in wave mode?)"] = "Không thấy NPC roll (không ở chế độ wave?)",
					["Pressing E on the machine"] = "Đang nhấn E ở máy",
					["Clicking the dialogue button"] = "Đang bấm nút hội thoại",
					["Could not open the Blessings window"] = "Không mở được cửa sổ Blessings",
					["Stopped: can't read your gold (see F9)"] = "Đã dừng: không đọc được gold (xem F9)",
					["Stopped: ROLL button not found"] = "Đã dừng: không thấy nút ROLL",
					["Can't read your gold (see F9)"] = "Không đọc được gold (xem F9)",
					["Set a valid Webhook URL first"] = "Đặt Webhook URL hợp lệ trước",
					["Sending..."] = "Đang gửi...",
					["Test sent"] = "Đã gửi test",
					["Lock is off."] = "Lock đang tắt.",
					["Loading..."] = "Đang tải...",
					["Mobile/touch device: virtual cursor is PC only"] = "Mobile/cảm ứng: con trỏ ảo chỉ có trên PC",
					["Can't save files"] = "Không lưu được tệp",
					["Auto-save is ON"] = "Tự động lưu đang BẬT",
					["Auto-save is OFF - use Enter Save Config"] = "Tự động lưu đang TẮT - dùng Enter Save Config",
					["No config in use - Create or Load one first"] = "Chưa dùng config nào - Create hoặc Load trước",
					["Default config is read-only - Create your own config"] = "Config mặc định chỉ đọc - Create config của bạn",
					["Executor can't save files"] = "Executor không lưu được tệp",
					["Save failed"] = "Lưu thất bại",
					["Type a config name first"] = "Nhập tên config trước",
					["That name already exists - pick another name"] = "Tên đó đã có - chọn tên khác",
					["Select a config first"] = "Chọn config trước",
					["Config not found - press Refresh list"] = "Không thấy config - bấm Refresh list",
					["The default config can't be deleted"] = "Không xóa được config mặc định",
					["List refreshed"] = "Đã làm mới danh sách",
					["Autoload reset"] = "Đã reset autoload",
					["Could not build the code"] = "Không tạo được mã",
					["No clipboard - saved to workspace/"] = "Không có clipboard - đã lưu vào workspace/",
					["No clipboard and can't save files"] = "Không có clipboard và không lưu được tệp",
					["Importing..."] = "Đang import...",
					["Import failed"] = "Import thất bại",
					["Press Reset again within 5s to confirm"] = "Bấm Reset lần nữa trong 5s để xác nhận",
					["Everything is back to the default values"] = "Mọi thứ đã về giá trị mặc định",
					["When below 40.0% HEALTH: +25.0% DMG RED., +15.0% INJURY CHANCE RED. and heal an injury every 15s"] = "Khi dưới 40.0% MÁU: -25.0% sát thương nhận vào, -15.0% tỷ lệ bị thương và hồi 1 thương mỗi 15s",
					["Upon ignoring death, gain +20.0% DMG, +25.0% HEALTH and +15.0% SPEED"] = "Khi sống sót qua cú chí mạng: +20.0% sát thương, +25.0% máu và +15.0% tốc độ",
					["All explosions deal 25.0% less self DMG and grant immunity to any explosions for 5s"] = "Mọi vụ nổ giảm 25.0% sát thương tự gây và miễn nhiễm nổ trong 5s",
					["Ignore up to 1 killing blows per match"] = "Bỏ qua tối đa 1 đòn chí mạng mỗi trận",
					["Reflect 50.0% of any incoming damage for the next 20s when Tough As Nails is active"] = "Phản 50.0% sát thương nhận vào trong 20s khi Tough As Nails hoạt động",
					["Gain a temporary shield that has 15.0% of your MAX HEALTH for 20s after a titan kill"] = "Nhận khiên tạm bằng 15.0% máu tối đa trong 20s sau khi hạ titan",
					["Successful counters instantly execute a titan"] = "Đòn đỡ thành công sẽ hành quyết titan ngay",
					["Ignore up to 2 injuries per match"] = "Bỏ qua tối đa 2 thương tích mỗi trận",
					["5.0% chance to completely block incoming damage"] = "5.0% cơ hội chặn hoàn toàn sát thương nhận vào",
					["Explosions create a smaller explosion in their wake, doing 40.0% DMG (4s CD)"] = "Các vụ nổ tạo thêm vụ nổ nhỏ phía sau, gây 40.0% sát thương (CD 4s)",
					["30.0% of any excess DMG from a finishing blow applies to other titans in a 125m radius (4s CD)"] = "30.0% sát thương thừa từ đòn kết liễu lan sang titan khác trong bán kính 125m (CD 4s)",
					["All DMG dealt fluctuates between 75.0% - 130.0% (Perfect Form makes this 85.0% - 140.0%)"] = "Toàn bộ sát thương gây ra dao động 75.0% - 130.0% (Perfect Form thành 85.0% - 140.0%)",
					["Increase TS DMG by 25.0%, but for every 100m away from your explosion, lose 2.5% TS DMG"] = "+25.0% sát thương Thunder Spears, nhưng mỗi 100m xa vụ nổ mất 2.5% sát thương TS",
					["Critical hits dealt to non-boss type titans' limbs disables limb regeneration"] = "Đòn chí mạng vào chân tay titan thường (không phải boss) sẽ ngắt hồi phục chi",
					["Blade skills deal 25.0% more DMG and have +15.0% SKILL CD REDUCTION"] = "Kỹ năng blade gây +25.0% sát thương và +15.0% giảm CD kỹ năng",
					["Each kill increases DMG by 1.5%, resets after reloading"] = "Mỗi kill +1.5% sát thương, reset sau khi reload",
					["Increase DMG by 0.4% for every 1.0% of HEALTH lost"] = "+0.4% sát thương cho mỗi 1.0% máu đã mất",
					["DMG increases by 3.0% for each shifter currently active in a match"] = "+3.0% sát thương cho mỗi shifter đang hoạt động trong trận",
					["BLADE DURABILITY increases by 3.0% for every broken segment"] = "Độ bền blade +3.0% cho mỗi đoạn đã gãy",
					["Holding your Spears M1 for longer increases the BLAST RADIUS"] = "Giữ M1 của Spears lâu hơn sẽ tăng bán kính vụ nổ",
					["Refilling your gas and blades is 25.0% faster"] = "Nạp gas và blade nhanh hơn 25.0%",
					["Deal an additional 20.0% DMG to titans that are stunned"] = "Gây thêm 20.0% sát thương lên titan đang bị choáng",
					["Holding your Blades M1 for longer increases the total DMG"] = "Giữ M1 của Blades lâu hơn sẽ tăng tổng sát thương",
					["Being hooked onto an enemy titan recovers 3.0% HEALTH every 2s"] = "Khi móc vào titan địch, hồi 3.0% máu mỗi 2s",
					["Awakening Bar fills 15.0% faster, can shift at 60.0% bar and +1.25% DMG for every 10.0% of Bar filled"] = "Thanh Awakening đầy nhanh hơn 15.0%, shift được ở 60.0% và +1.25% sát thương mỗi 10.0% thanh",
					["All support skill effects are multiplied by 1.15x"] = "Toàn bộ hiệu ứng kỹ năng support nhân 1.15 lần",
					["Any ranged skills now affect all players, regardless of range"] = "Mọi kỹ năng tầm xa giờ tác động lên tất cả người chơi, không giới hạn khoảng cách",
					["Dashes/Flips now have I-Frames"] = "Dash/Flip giờ có i-frame",
					["Obtain +10.0% more Gems from AFK Zone/Mission Streak"] = "Nhận +10.0% Gem từ AFK Zone / Mission Streak",
					["Saving a teammate heals both of you for 10.0% HEALTH, each dealing 25.0% more DMG next hit"] = "Cứu đồng đội hồi 10.0% máu cho cả hai, đòn kế tiếp gây +25.0% sát thương",
					["Gain 2.0% of your HEALTH back per titan kill"] = "Hồi 2.0% máu mỗi lần hạ titan",
					["SKILL COOLDOWN REDUCTION increases by 10.0%"] = "Giảm CD kỹ năng tăng 10.0%",
					["Gain 1 extra bandage after refilling your gas and blades"] = "Nhận thêm 1 băng sau khi nạp gas và blade",
					["Prestige page not found"] = "Không thấy trang Prestige",
					["Opening the Prestige page..."] = "Đang mở trang Prestige...",
					["the Prestige page"] = "trang Prestige",
					["Clicking PRESTIGE..."] = "Đang bấm PRESTIGE...",
					["the PRESTIGE button"] = "nút PRESTIGE",
					["Confirming with YES..."] = "Đang xác nhận YES...",
					["the YES button"] = "nút YES",
					["Clicking NEXT..."] = "Đang bấm NEXT...",
					["the NEXT button"] = "nút NEXT",
					["No Memory cards found - keeping the current pick"] = "Không thấy card Memory - giữ nguyên lựa chọn hiện tại",
					["Clicking FINISH..."] = "Đang bấm FINISH...",
					["the FINISH button"] = "nút FINISH",
					["Lobby place only"] = "Chỉ dùng được ở lobby",
					["Waiting for max level"] = "Đang chờ max level",
					["You rolled a family"] = "Bạn vừa roll được family",
					["Do you want to keep it?"] = "Bạn có muốn giữ không?",
					["Keep it and stop"] = "Giữ lại và dừng",
					["Store it and keep spinning"] = "Cất đi và quay tiếp",
					["Discard and roll again"] = "Bỏ và quay lại",
					["Using default cursor"] = "Dùng con trỏ mặc định",
					["Cursor applied"] = "Đã áp dụng con trỏ",
				},
			}
			local buf = {
				TH = {
					{ "Set Start Farm (", "ตั้งเวลาเริ่มฟาร์ม (" },
					{ "Fly Height (", "ความสูงการบิน (" },
					{ "Current Retry (", "รีทรายปัจจุบัน (" },
					{ "Safe Time (", "เวลาปลอดภัย (" },
					{ "Fail Safe At [", "ระบบกันพลาดที่ [" },
					{ "Current Streak (", "สตรีคปัจจุบัน (" },
					{ "Hold Time (", "เวลากดค้าง (" },
					{ "Press Delay (", "หน่วงเวลากด (" },
					{ "Defend Radius (", "รัศมีป้องกัน (" },
					{ "Skip Delay (", "หน่วงเวลาข้าม (" },
					{ "Leave After Waves Cleared (", "ออกหลังเคลียร์เวฟ (" },
					{ "Attack Range (", "ระยะโจมตี (" },
					{ "Min Gold To Visit NPC (", "ทองขั้นต่ำเพื่อไปหา NPC (" },
					{ "Left Priority (", "ลำดับซ้าย (" },
					{ "Middle Priority (", "ลำดับกลาง (" },
					{ "Right Priority (", "ลำดับขวา (" },
					{ "Select error: ", "เลือกผิดพลาด: " },
					{ "Selected Slot ", "เลือกสล็อต " },
					{ "Could not select Slot ", "เลือกสล็อตไม่ได้ " },
					{ "Join failed: ", "เข้าร่วมล้มเหลว: " },
					{ "Stored ", "เก็บแล้ว " },
					{ "Leaving... (", "กำลังออก... (" },
					{ "Leave sent (", "ส่งคำสั่งออกแล้ว (" },
					{ "Leave failed: ", "ออกไม่สำเร็จ: " },
					{ "Clicking Retry... (", "กำลังคลิก Retry... (" },
					{ "Retry click failed: ", "คลิก Retry ไม่สำเร็จ: " },
					{ "Retry clicked (", "คลิก Retry แล้ว (" },
					{ "Waiting for the mission to finish (", "รอให้มิชชั่นจบ (" },
					{ "Streak reset (", "รีเซ็ตสตรีค (" },
					{ "Using slot ", "ใช้สล็อต " },
					{ "Auto open failed: ", "เปิดอัตโนมัติไม่สำเร็จ: " },
					{
						"Live - your current family | ",
						"สด - ตระกูลปัจจุบันของคุณ | ",
					},
					{ "Roll #", "สุ่ม #" },
					{ "Auto Create off (", "Auto Create ปิด (" },
					{ "Create failed: ", "สร้างห้องไม่สำเร็จ: " },
					{ "Modify failed (", "แก้ไขไม่สำเร็จ (" },
					{ "Can't open tab ", "เปิดแท็บไม่ได้ " },
					{ "Could not open tab: ", "เปิดแท็บไม่ได้: " },
					{ "Opening ", "กำลังเปิด " },
					{ "Copied ", "คัดลอกแล้ว " },
					{ "Test failed: ", "ทดสอบล้มเหลว: " },
					{ "Updating to ", "กำลังอัปเดตเป็น " },
					{ "Failed: ", "ล้มเหลว: " },
					{ "Loaded: ", "โหลดแล้ว: " },
					{ "Deleted: ", "ลบแล้ว: " },
					{ "Saved to: ", "บันทึกที่: " },
					{ "Imported: ", "นำเข้าแล้ว: " },
					{ "Level not full (", "เลเวลยังไม่เต็ม (" },
					{ "Choosing ", "เลือกบัฟ " },
					{ "Boost card not found: ", "ไม่พบการ์ดบัฟ: " },
					{ "Picking card ", "เลือกการ์ด " },
					{ "Failed at: ", "ไม่สำเร็จที่: " },
					{ "Prestige done (", "จุติสำเร็จ (" },
					{ "Stopped: ", "หยุดแล้ว: " },
					{ "Error: ", "ผิดพลาด: " },
					{ "Selecting Slot ", "กำลังเลือกสล็อต " },
					{ "Storing ", "กำลังเก็บ " },
					{ "Rolling... (", "กำลังสุ่ม... (" },
					{ "Roll didn't register (", "สุ่มไม่บันทึก (" },
					{ "Win streak ", "สตรีคชนะ " },
					{ "Leaving old room... (", "กำลังออกจากห้องเก่า... (" },
					{ "Creating ", "กำลังสร้าง " },
					{ "Retrying ", "กำลังรีไตร " },
					{ "Modifier ", "ตัวแปร " },
					{ "Room created: ", "สร้างห้องแล้ว: " },
					{ "Defending Eren | ", "ปกป้อง Eren | " },
					{ "Phase 1: shooting Colossal | ", "เฟส 1: ยิง Colossal | " },
					{ "Waves (", "เวฟ (" },
					{ "Going to ", "ไปหา " },
					{ "Done: bought ", "เสร็จ: ซื้อแล้ว " },
					{ "Scanned ", "สแกนแล้ว " },
					{ "Wave ", "เวฟ " },
					{ "Healing... (", "กำลังรักษา... (" },
					{ "Done: healed ", "เสร็จ: รักษาแล้ว " },
					{ "Buying ", "กำลังซื้อ " },
					{ "Bought ", "ซื้อแล้ว " },
					{ "Pressing UPGRADE ALL (", "กด UPGRADE ALL (" },
					{ "Done: rolled ", "เสร็จ: สุ่มแล้ว " },
					{ "Waiting for gold (", "รอทอง (" },
					{ "Sent (match ", "ส่งแล้ว (แมตช์ " },
					{ "Send failed: ", "ส่งไม่สำเร็จ: " },
					{ "Waiting for your choice: ", "รอการตัดสินใจของคุณ: " },
					{ "Network Rate Limit (", "จำกัดรีควสต์เน็ต (" },
					{ "You rolled ", "คุณสุ่มได้ " },
				},
				ES = {
					{ "Set Start Farm (", "Iniciar Farmeo tras (" },
					{ "Fly Height (", "Altura de Vuelo (" },
					{ "Current Retry (", "Reintento Actual (" },
					{ "Safe Time (", "Tiempo Seguro (" },
					{ "Fail Safe At [", "Seguro de Fallo en [" },
					{ "Current Streak (", "Racha Actual (" },
					{ "Hold Time (", "Tiempo de Mantener (" },
					{ "Press Delay (", "Retraso de Pulsación (" },
					{ "Defend Radius (", "Radio de Defensa (" },
					{ "Skip Delay (", "Retraso de Salto (" },
					{ "Leave After Waves Cleared (", "Salir tras Oleadas Superadas (" },
					{ "Attack Range (", "Alcance de Ataque (" },
					{ "Min Gold To Visit NPC (", "Oro Mínimo para Visitar NPC (" },
					{ "Left Priority (", "Prioridad izquierda (" },
					{ "Middle Priority (", "Prioridad central (" },
					{ "Right Priority (", "Prioridad derecha (" },
					{ "Select error: ", "Error al seleccionar: " },
					{ "Selected Slot ", "Slot seleccionado: " },
					{ "Could not select Slot ", "No se pudo seleccionar el slot " },
					{ "Join failed: ", "Error al unirse: " },
					{ "Stored ", "Guardado " },
					{ "Leaving... (", "Saliendo... (" },
					{ "Leave sent (", "Salida enviada (" },
					{ "Leave failed: ", "Salida fallida: " },
					{ "Clicking Retry... (", "Pulsando Reintentar... (" },
					{ "Retry click failed: ", "El clic de reintento falló: " },
					{ "Retry clicked (", "Reintento pulsado (" },
					{ "Waiting for the mission to finish (", "Esperando a que termine la misión (" },
					{ "Streak reset (", "Racha reiniciada (" },
					{ "Using slot ", "Usando el slot " },
					{ "Auto open failed: ", "Apertura automática fallida: " },
					{ "Live - your current family | ", "En vivo: tu familia actual | " },
					{ "Roll #", "Tirada #" },
					{ "Auto Create off (", "Auto Create desactivado (" },
					{ "Create failed: ", "Creación fallida: " },
					{ "Modify failed (", "Modificación fallida (" },
					{ "Can't open tab ", "No se puede abrir la pestaña " },
					{ "Could not open tab: ", "No se pudo abrir la pestaña: " },
					{ "Opening ", "Abriendo " },
					{ "Copied ", "Copiado " },
					{ "Test failed: ", "Prueba fallida: " },
					{ "Updating to ", "Actualizando a " },
					{ "Failed: ", "Fallido: " },
					{ "Loaded: ", "Cargado: " },
					{ "Deleted: ", "Borrado: " },
					{ "Saved to: ", "Guardado en: " },
					{ "Imported: ", "Importado: " },
					{ "Level not full (", "Nivel no lleno (" },
					{ "Choosing ", "Eligiendo " },
					{ "Boost card not found: ", "Tarjeta de boost no encontrada: " },
					{ "Picking card ", "Eligiendo tarjeta " },
					{ "Failed at: ", "Falló en: " },
					{ "Prestige done (", "Prestigio hecho (" },
					{ "Stopped: ", "Detenido: " },
					{ "Error: ", "Error: " },
					{ "Selecting Slot ", "Seleccionando slot " },
					{ "Storing ", "Guardando " },
					{ "Rolling... (", "Tirando... (" },
					{ "Roll didn't register (", "La tirada no se registró (" },
					{ "Win streak ", "Racha de victorias " },
					{ "Leaving old room... (", "Saliendo de la sala anterior... (" },
					{ "Creating ", "Creando " },
					{ "Retrying ", "Reintentando " },
					{ "Modifier ", "Modificador " },
					{ "Room created: ", "Sala creada: " },
					{ "Defending Eren | ", "Defendiendo a Eren | " },
					{ "Phase 1: shooting Colossal | ", "Fase 1: disparando al Colosal | " },
					{ "Waves (", "Oleadas (" },
					{ "Going to ", "Yendo a " },
					{ "Done: bought ", "Hecho: comprados " },
					{ "Scanned ", "Escaneadas " },
					{ "Wave ", "Oleada " },
					{ "Healing... (", "Curando... (" },
					{ "Done: healed ", "Hecho: curadas " },
					{ "Buying ", "Comprando " },
					{ "Bought ", "Comprados " },
					{ "Pressing UPGRADE ALL (", "Pulsando UPGRADE ALL (" },
					{ "Done: rolled ", "Hecho: tiradas " },
					{ "Waiting for gold (", "Esperando oro (" },
					{ "Sent (match ", "Enviado (partida " },
					{ "Send failed: ", "Envío fallido: " },
					{ "Waiting for your choice: ", "Esperando tu decisión: " },
					{ "Network Rate Limit (", "Límite de peticiones de red (" },
					{ "You rolled ", "Has sacado " },
				},
				VI = {
					{ "Set Start Farm (", "Đặt thời gian bắt đầu farm (" },
					{ "Fly Height (", "Độ cao bay (" },
					{ "Current Retry (", "Số lần thử lại hiện tại (" },
					{ "Safe Time (", "Thời gian an toàn (" },
					{ "Fail Safe At [", "Fail Safe tại [" },
					{ "Current Streak (", "Chuỗi hiện tại (" },
					{ "Hold Time (", "Thời gian giữ (" },
					{ "Press Delay (", "Độ trễ nhấn (" },
					{ "Defend Radius (", "Bán kính phòng thủ (" },
					{ "Skip Delay (", "Độ trễ bỏ qua (" },
					{ "Leave After Waves Cleared (", "Rời sau khi dọn Wave (" },
					{ "Attack Range (", "Tầm tấn công (" },
					{ "Min Gold To Visit NPC (", "Vàng tối thiểu để gặp NPC (" },
					{ "Left Priority (", "Ưu tiên trái (" },
					{ "Middle Priority (", "Ưu tiên giữa (" },
					{ "Right Priority (", "Ưu tiên phải (" },
					{ "Select error: ", "Lỗi chọn: " },
					{ "Selected Slot ", "Đã chọn slot " },
					{ "Could not select Slot ", "Không chọn được slot " },
					{ "Join failed: ", "Vào thất bại: " },
					{ "Stored ", "Đã lưu " },
					{ "Leaving... (", "Đang rời đi... (" },
					{ "Leave sent (", "Đã gửi lệnh rời (" },
					{ "Leave failed: ", "Rời đi thất bại: " },
					{ "Clicking Retry... (", "Đang click Retry... (" },
					{ "Retry click failed: ", "Click retry thất bại: " },
					{ "Retry clicked (", "Đã click retry (" },
					{ "Waiting for the mission to finish (", "Đang chờ mission kết thúc (" },
					{ "Streak reset (", "Reset streak (" },
					{ "Using slot ", "Dùng slot " },
					{ "Auto open failed: ", "Tự mở thất bại: " },
					{ "Live - your current family | ", "Đang live - family của bạn | " },
					{ "Roll #", "Lần quay #" },
					{ "Auto Create off (", "Auto Create tắt (" },
					{ "Create failed: ", "Tạo phòng thất bại: " },
					{ "Modify failed (", "Sửa lỗi (" },
					{ "Can't open tab ", "Không mở được tab " },
					{ "Could not open tab: ", "Không mở được tab: " },
					{ "Opening ", "Đang mở " },
					{ "Copied ", "Đã sao chép " },
					{ "Test failed: ", "Test thất bại: " },
					{ "Updating to ", "Đang cập nhật lên " },
					{ "Failed: ", "Thất bại: " },
					{ "Loaded: ", "Đã nạp: " },
					{ "Deleted: ", "Đã xóa: " },
					{ "Saved to: ", "Đã lưu tới: " },
					{ "Imported: ", "Đã import: " },
					{ "Level not full (", "Level chưa đầy (" },
					{ "Choosing ", "Chọn buff " },
					{ "Boost card not found: ", "Không thấy card buff: " },
					{ "Picking card ", "Chọn card " },
					{ "Failed at: ", "Thất bại ở: " },
					{ "Prestige done (", "Prestige xong (" },
					{ "Stopped: ", "Đã dừng: " },
					{ "Error: ", "Lỗi: " },
					{ "Selecting Slot ", "Đang chọn slot " },
					{ "Storing ", "Đang cất " },
					{ "Rolling... (", "Đang quay... (" },
					{ "Roll didn't register (", "Lần quay không được ghi nhận (" },
					{ "Win streak ", "Chuỗi thắng " },
					{ "Leaving old room... (", "Đang rời phòng cũ... (" },
					{ "Creating ", "Đang tạo " },
					{ "Retrying ", "Đang retry " },
					{ "Modifier ", "Modifier " },
					{ "Room created: ", "Đã tạo phòng: " },
					{ "Defending Eren | ", "Bảo vệ Eren | " },
					{ "Phase 1: shooting Colossal | ", "Phase 1: bắn Colossal | " },
					{ "Waves (", "Wave (" },
					{ "Going to ", "Đi tới " },
					{ "Done: bought ", "Xong: đã mua " },
					{ "Scanned ", "Đã quét " },
					{ "Wave ", "Wave " },
					{ "Healing... (", "Đang hồi thương... (" },
					{ "Done: healed ", "Xong: đã trị " },
					{ "Buying ", "Đang mua " },
					{ "Bought ", "Đã mua " },
					{ "Pressing UPGRADE ALL (", "Đang bấm UPGRADE ALL (" },
					{ "Done: rolled ", "Xong: đã quay " },
					{ "Waiting for gold (", "Đang chờ gold (" },
					{ "Sent (match ", "Đã gửi (trận " },
					{ "Send failed: ", "Gửi thất bại: " },
					{ "Waiting for your choice: ", "Đang chờ bạn chọn: " },
					{ "Network Rate Limit (", "Giới hạn request (" },
					{ "You rolled ", "Bạn vừa roll được " },
				},
			}
			for rec, i2 in pairs(flag) do
				for i, v in pairs(i2) do
					if label[rec][i] == nil then
						label[rec][i] = v
					end
				end
			end
			for slot, value in pairs(buf) do
				kind[slot] = kind[slot] or {}
				for i, v in ipairs(value) do
					table.insert(kind[slot], v)
				end
			end
			for row, child in pairs(mode) do
				for i, v in pairs(child) do
					label[row][i] = v
				end
			end
			local list = uiKey.Load(ref)
			local cfg = "EN"
			if type(list) == "table" and (list.Lang == "TH" or list.Lang == "ES" or list.Lang == "VI") then
				cfg = list.Lang
			end
			local function update()
				for i, v in ipairs(frame) do
					if v == cfg then
						return i
					end
				end
				return 1
			end
			Hub.Lang = cfg
			function Hub.GetLang()
				return cfg
			end
			local function step(name)
				return (name:match("^%s*(.-)%s*$"))
			end
			local function handler(opts)
				if type(opts) ~= "string" or opts == "" then
					return nil
				end
				if opts:find("<", 1, true) then
					return nil
				end
				local tmp = label[cfg]
				if not tmp then
					return nil
				end
				local val = tmp[opts] or tmp[step(opts)]
				if val then
					return val
				end
				for i, v in ipairs(kind[cfg] or {}) do
					if opts:sub(1, #v[1]) == v[1] then
						return v[2] .. opts:sub(#v[1] + 1)
					end
				end
				return nil
			end
			function Hub.T(src)
				if type(src) ~= "string" or cfg == "EN" then
					return src
				end
				return handler(src) or src
			end
			local copy = setmetatable({}, { __mode = "k" })
			local entry = false
			local data, node = nil, nil
			local function isA(inst)
				return inst:IsA("TextLabel") or inst:IsA("TextButton")
			end
			local function cb(arg)
				local val = copy[arg]
				if not val then
					return
				end
				local cJyText = arg.Text
				if cJyText ~= val.shown then
					val.orig = cJyText
				end
				local cJzOrig = val.orig
				if cfg ~= "EN" then
					cJzOrig = handler(val.orig) or val.orig
				end
				val.shown = cJzOrig
				if cJyText ~= cJzOrig then
					entry = true
					pcall(function()
						arg.Text = cJzOrig
					end)
					entry = false
				end
			end
			local function onChange(text)
				if copy[text] or not isA(text) then
					return
				end
				local tbl = { orig = text.Text, shown = text.Text }
				copy[text] = tbl
				tbl.conn = text:GetPropertyChangedSignal("Text"):Connect(function()
					if entry then
						return
					end
					cb(text)
				end)
				if cfg ~= "EN" then
					cb(text)
				end
			end
			local function helper()
				local val = 0
				for i in pairs(copy) do
					if i.Parent then
						cb(i)
					end
					val += 1
					if val % 400 == 0 then
						task.wait()
					end
				end
			end
			local function service(input)
				local tmp
				pcall(function()
					if input and input.__instance then
						tmp = input.__instance:FindFirstAncestorOfClass("ScreenGui")
					end
				end)
				if not tmp then
					pcall(function()
						tmp = Window.__instance and Window.__instance:FindFirstAncestorOfClass("ScreenGui")
					end)
				end
				if not tmp then
					local val = {}
					if type(gethui) == "function" then
						pcall(function()
							table.insert(val, gethui())
						end)
					end
					pcall(function()
						table.insert(val, game:GetService("CoreGui"))
					end)
					for i, k in ipairs(val) do
						for i, v in ipairs(k:GetChildren()) do
							if
								v:IsA("ScreenGui")
								and (v.Name:find("AZ AOTR v2", 1, true) or v.Name:find("Cascade", 1, true))
								and v.Name ~= "AZ_AOTR_v2Toggle"
							then
								tmp = v
								break
							end
						end
						if tmp then
							break
						end
					end
				end
				return tmp
			end
			local function isUnwatch(obj)
				local res = service(obj)
				if not res then
					Hub.out("[AZ AOTR v2] Language: could not find the menu GUI, translation disabled")
					return
				end
				if res == data then
					return
				end
				if node then
					node:Disconnect()
				end
				data = res
				node = data.DescendantAdded:Connect(function(key)
					if not isAlive() then
						return
					end
					if isA(key) then
						onChange(key)
					end
				end)
				task.spawn(function()
					local val = 0
					for i, v in ipairs(data:GetDescendants()) do
						if isA(v) then
							onChange(v)
						end
						val += 1
						if val % 400 == 0 then
							task.wait()
						end
					end
				end)
			end
			local langTab = Hub.LangTab
			local out = langTab:PageSection({
				Title = "Language",
				Subtitle = "Switch the menu text between English, Thai, Spanish and Vietnamese. Game names and numbers stay as they are.",
			})
			local prev = out:Form()
			local cur = prev:Row()
			cur:Left()
				:TitleStack({ Title = "Interface Language", Subtitle = "Choose the language used by the AZ AOTR v2 menu." })
			local tmp = cur:Right():PullDownButton({
				Label = btn[update()],
				Options = btn,
				Value = update(),
				ValueChanged = function(key, item)
					local val = frame[item]
					if not val or val == cfg then
						return
					end
					cfg = val
					Hub.Lang = val
					key.Label = btn[item]
					uiKey.Write(ref, { Lang = val })
					if not data then
						isUnwatch(key)
					end
					task.spawn(helper)
				end,
			})
			pcall(stylePullDown, tmp)
			local res = prev:Row()
			res:Left()
				:TitleStack({ Title = "Current Language", Subtitle = "Saved automatically and restored next time." })
			res:Right():Label({ Text = "ENG / ไทย / ESP / VIE" })
			task.spawn(function()
				task.wait(0.5)
				if not isAlive() then
					return
				end
				isUnwatch(tmp)
				if cfg ~= "EN" then
					task.wait(0.5)
					helper()
				end
			end)
			local gAZ_AOTR_v2_Cleanup = _G.AZ_AOTR_v2_Cleanup
			_G.AZ_AOTR_v2_Cleanup = function()
				pcall(function()
					if node then
						node:Disconnect()
					end
				end)
				pcall(function()
					cfg = "EN"
					for i, v in pairs(copy) do
						if v.conn then
							v.conn:Disconnect()
						end
						if i.Parent and i.Text ~= v.orig then
							i.Text = v.orig
						end
					end
				end)
				if type(gAZ_AOTR_v2_Cleanup) == "function" then
					pcall(gAZ_AOTR_v2_Cleanup)
				end
			end
		end)
		task.wait()
		configTab = settingsSection:Tab({ Title = "Config", Icon = handler12("folderBadgeGearshape", "folderFill", "folder") })
		do
			local dst = configTab:PageSection({
				Title = "Configuration",
				Subtitle = "Save your settings under a name (e.g. FarmBoss).",
			})
			local panel = dst:Form()
			local part = ""
			local set = nil
			local map = { "---" }
			local count
			local state
			local function refresh(val3, val4)
				local res = panel:Row()
				res:Left():TitleStack({ Title = val3, Subtitle = val4 })
				return res:Right()
			end
			local function draw(key9, key10, key11, key12, val2)
				local val = refresh(key9, key10)
				local tbl = { Label = key11, Callback = function() end }
				if val2 then
					tbl.State = val2
				end
				local ok, res = pcall(function()
					return val:Button(tbl)
				end)
				if not ok then
					tbl.State = nil
					res = val:Button(tbl)
				end
				debounce(res, key12)
				return res
			end
			local slot =
				refresh("Status", "Result of the last action."):Label({ Text = hasFileIO and "Ready" or "Can't save files" })
			local function setConfigStatus(key8)
				pcall(function()
					slot.Text = tostring(key8)
				end)
			end
			local btn, ref
			local function parse()
				pcall(function()
					local res = ConfigStore.Active()
					if not res then
						btn.Text = "none"
						return
					end
					local dirty = ConfigStore.IsDirty(FeatureFlags)
					if ConfigStore.IsDefault(res) then
						btn.Text = dirty and (res .. "  (modified)") or res
					else
						btn.Text = dirty and (res .. "  (unsaved)") or res
					end
				end)
			end
			local function build()
				pcall(function()
					ref.Text = ConfigStore.Autoload() or "none"
				end)
			end
			local function send(key7)
				local text = tostring(key7 or "")
				text = text:gsub('[%c/\\:*?"<>|]', "")
				text = text:gsub("^%s+", "")
				text = text:gsub("%s+$", "")
				if #text == 0 or not utf8.len(text) then
					return nil
				end
				if utf8.len(text) > 40 then
					text = text:sub(1, utf8.offset(text, 41) - 1)
				end
				return text
			end
			local function save(key6)
				if type(key6) ~= "table" then
					return
				end
				local val = false
				if table.find(accentList, key6.Theme) and key6.Theme ~= tmp3 then
					tmp3 = key6.Theme
					val = true
				end
				if (key6.Accent == tmp2 or table.find(accentList, key6.Accent)) and key6.Accent ~= tmp4 then
					tmp4 = key6.Accent
					val = true
				end
				pcall(function()
					local res = table.find(val12, tmp3) or 1
					tmp6.Value = res
					tmp6.Label = val12[res]
				end)
				pcall(function()
					local res = table.find(tmp7, tmp4) or 1
					tmp8.Value = res
					tmp8.Label = tmp7[res]
				end)
				if val then
					pcall(tmp5)
				end
				if type(key6.UIBlur) == "boolean" then
					pcall(function()
						Window.UIBlur = key6.UIBlur
						Widgets.Blur.Value = key6.UIBlur
					end)
				end
				if type(key6.Dropshadow) == "boolean" then
					pcall(function()
						Window.Dropshadow = key6.Dropshadow
						Widgets.Shadow.Value = key6.Dropshadow
					end)
				end
				if type(key6.Keybind) == "string" then
					pcall(function()
						local keyCode = Enum.KeyCode[key6.Keybind]
						if keyCode then
							tmp9 = keyCode
							Widgets.Hotkey.Value = keyCode
						end
					end)
				end
			end
			ConfigStore.UIApplier = save
			ConfigStore.GetUI = function()
				return {
					Theme = tmp3,
					Accent = tmp4,
					UIBlur = Window.UIBlur and true or false,
					Dropshadow = Window.Dropshadow and true or false,
					Keybind = tmp9 and tmp9.Name or "LeftAlt",
				}
			end
			btn =
				refresh("Config in use", "The config you picked or created. Your changes belong to this config."):Label({
					Text = "none",
				})
			local frame = refresh(
				"Auto-save into config",
				"ON: every change is saved into the config in use by itself. OFF: only when you press Enter Save Config."
			):Toggle({
				Value = ConfigStore.AutoSync(),
				ValueChanged = function(key, target)
					target = target and true or false
					if target == ConfigStore.AutoSync() then
						return
					end
					ConfigStore.SetAutoSync(target)
					if target then
						ConfigStore.SyncActive(FeatureFlags)
					end
					parse()
					setConfigStatus(target and "Auto-save is ON" or "Auto-save is OFF - use Enter Save Config")
				end,
			})
			draw("Enter Save Config", "Save the current switches into the config in use.", "Save", function()
				local val = ConfigStore.Active()
				if not val then
					setConfigStatus("No config in use - Create or Load one first")
					return
				end
				if ConfigStore.IsDefault(val) then
					setConfigStatus("Default config is read-only - Create your own config")
					return
				end
				if not hasFileIO then
					setConfigStatus("Executor can't save files")
					return
				end
				local res = ConfigStore.SaveActive(FeatureFlags)
				parse()
				setConfigStatus(res and ("Saved to: " .. val) or "Save failed")
			end)
			refresh("Config name", "Type a name, then press Create."):TextField({
				Placeholder = "Config name",
				Value = "",
				TextChanged = function(key, item)
					part = item
				end,
				ValueChanged = function(key, val)
					part = val
				end,
			})
			draw("Create config", "Saves your current switches under the name above.", "Create", function()
				local val = send(part)
				if not val then
					setConfigStatus("Type a config name first")
					return
				end
				if ConfigStore.Exists(val) then
					setConfigStatus("That name already exists - pick another name")
					return
				end
				if not hasFileIO then
					setConfigStatus("Executor can't save files")
					return
				end
				ConfigStore.SyncActive(FeatureFlags)
				local res = ConfigStore.Put(val, ConfigStore.Snapshot(FeatureFlags))
				if res then
					ConfigStore.SetActive(val)
				end
				state(val)
				parse()
				setConfigStatus(res and ("Created: " .. val) or "Save failed")
			end)
			local label = panel:Row()
			label:Left():TitleStack({ Title = "Config list", Subtitle = "Choose a saved config." })
			count = label:Right():PullDownButton({
				Label = "---",
				Options = map,
				Value = 1,
				ValueChanged = function(key, item)
					local val = map[item]
					set = (item and item > 1) and val or nil
					key.Label = val or "---"
				end,
			})
			stylePullDown(count)
			state = function(key5)
				local val = { "---" }
				for i, v in ipairs(ConfigStore.Names()) do
					val[#val + 1] = v
				end
				map = val
				local res = (key5 and table.find(val, key5)) or 1
				set = res > 1 and val[res] or nil
				pcall(function()
					count.Options = val
					count.Value = res
					count.Label = val[res]
				end)
			end
			draw("Load config", "Switch to the selected config and apply its switches.", "Load", function()
				if not set then
					setConfigStatus("Select a config first")
					return
				end
				local val = ConfigStore.Get(set)
				if not val then
					setConfigStatus("Config not found - press Refresh list")
					return
				end
				local res = ConfigStore.Active() ~= nil and not ConfigStore.AutoSync() and ConfigStore.IsDirty(FeatureFlags)
				ConfigStore.SyncActive(FeatureFlags)
				ConfigStore.SetActive(set)
				ConfigStore.ApplyCfg(val)
				ConfigStore.ApplyHub(FeatureFlags, val)
				scheduleRefresh()
				Widgets.Refresh()
				ConfigStore.ApplyUI(val)
				parse()
				setConfigStatus("Loaded: " .. set .. (res and "  (unsaved changes dropped)" or ""))
			end)
			draw("Delete config", "Delete the selected config.", "Delete", function()
				if not set then
					setConfigStatus("Select a config first")
					return
				end
				local val = set
				if ConfigStore.IsDefault(val) then
					setConfigStatus("The default config can't be deleted")
					return
				end
				ConfigStore.Delete(val)
				state(nil)
				parse()
				build()
				setConfigStatus("Deleted: " .. val)
			end)
			draw("Refresh list", "Reload the saved configs from file.", "Refresh", function()
				ConfigStore.Reload()
				state(set)
				parse()
				build()
				pcall(function()
					frame.Value = ConfigStore.AutoSync()
				end)
				setConfigStatus("List refreshed")
			end)
			draw("Set as autoload", "Loads the selected config on every start.", "Set", function()
				if not set then
					setConfigStatus("Select a config first")
					return
				end
				local res = ConfigStore.SetAutoload(set)
				build()
				setConfigStatus(res and ("Autoload: " .. set) or "Save failed")
			end)
			draw("Reset autoload", "Stop loading a config automatically.", "Reset", function()
				ConfigStore.SetAutoload(nil)
				build()
				setConfigStatus("Autoload reset")
			end)
			ref = refresh("Current autoload config", "Loaded when the script starts."):Label({ Text = "none" })
			Hub.Guard("config-share", function()
				local kind = "SHCFG1:"
				local mode = "AZ_AOTR_v2/Share"
				local buf = 300000
				local list = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
				local cfg = {}
				for j = 1, #list do
					cfg[list:byte(j)] = j - 1
				end
				local function collect(key4)
					local inst = {}
					for i = 1, #key4, 3 do
						local b, out, data = key4:byte(i, i + 2)
						local prev = b * 65536 + (out or 0) * 256 + (data or 0)
						local cur = bit32.rshift(prev, 18) % 64
						local tmp = bit32.rshift(prev, 12) % 64
						local res = bit32.rshift(prev, 6) % 64
						local val = prev % 64
						inst[#inst + 1] = list:sub(cur + 1, cur + 1)
							.. list:sub(tmp + 1, tmp + 1)
							.. (out and list:sub(res + 1, res + 1) or "=")
							.. (data and list:sub(val + 1, val + 1) or "=")
					end
					return table.concat(inst)
				end
				local function scan(target3)
					target3 = (target3:gsub("[^%w%+/=]", ""))
					local entry = {}
					for i = 1, #target3, 4 do
						local b, data, inst, node = target3:byte(i, i + 3)
						local prev, out = cfg[b], cfg[data or 0]
						if not prev or not out then
							return nil
						end
						local cur = (inst and inst ~= 61) and cfg[inst] or nil
						local tmp = (node and node ~= 61) and cfg[node] or nil
						local val = prev * 262144 + out * 4096 + (cur or 0) * 64 + (tmp or 0)
						entry[#entry + 1] = string.char(bit32.rshift(val, 16) % 256)
						if cur then
							entry[#entry + 1] = string.char(bit32.rshift(val, 8) % 256)
						end
						if tmp then
							entry[#entry + 1] = string.char(val % 256)
						end
					end
					return table.concat(entry)
				end
				local function check(flag, key3)
					if type(flag) ~= type(key3) then
						return false
					end
					if type(flag) == "table" then
						if #flag ~= #key3 then
							return false
						end
						for i = 1, #flag do
							if flag[i] ~= key3[i] then
								return false
							end
						end
						return true
					end
					return flag == key3
				end
				local function wrap(key2, target2)
					local val = {}
					target2 = target2 or {}
					for i, v in pairs(key2 or {}) do
						if not check(v, target2[i]) then
							val[i] = v
						end
					end
					return val
				end
				local function loop(e)
					if type(e) ~= "table" then
						return e
					end
					local val = {}
					for i, v in ipairs(e) do
						val[i] = v
					end
					return val
				end
				local function retry()
					return ConfigStore.Get(ConfigStore.DEFAULT_NAME) or { Cfg = {}, Hub = {}, UI = {} }
				end
				local function resolve(d)
					local tmp = {}
					if type(d) ~= "table" then
						return tmp
					end
					for k, item in pairs(d) do
						if type(k) == "string" and #k <= 60 then
							local res = type(item)
							if
								res == "boolean"
								or (res == "number" and item == item and item > -1e12 and item < 1e12)
								or (res == "string" and #item <= 500)
							then
								tmp[k] = item
							elseif res == "table" and #item <= 50 then
								local val = {}
								for i, v in ipairs(item) do
									if type(v) == "string" and #v <= 100 then
										val[#val + 1] = v
									end
								end
								tmp[k] = val
							end
						end
					end
					return tmp
				end
				local function apply(c)
					local tmp = c and ConfigStore.Get(c)
					if not tmp then
						tmp = ConfigStore.Snapshot(FeatureFlags)
						c = ConfigStore.Active() or "Shared"
					end
					local val = retry()
					local tbl = { n = c, c = wrap(tmp.Cfg, val.Cfg), h = wrap(tmp.Hub, val.Hub), u = wrap(
						tmp.UI,
						val.UI
					) }
					local ok, res = pcall(function()
						return HttpService2:JSONEncode(tbl)
					end)
					if not ok then
						return nil
					end
					return kind .. collect(res), c
				end
				local function callback(b)
					b = tostring(b or ""):match("^%s*(.-)%s*$")
					if b == "" then
						return nil, "Paste a share code, link or file name first"
					end
					if b:match("^https?://") then
						local ok, res = pcall(function()
							return game:HttpGet(b)
						end)
						if not ok or type(res) ~= "string" or res == "" then
							return nil, "Download failed (check the link)"
						end
						return res
					end
					if b:find(kind, 1, true) then
						return b
					end
					if b:find("{", 1, true) and b:find("=", 1, true) then
						return b
					end
					if type(isfile) == "function" and type(readfile) == "function" then
						for i, v in ipairs({ mode .. "/" .. b, mode .. "/" .. b .. ".txt", b }) do
							local ok2, res = pcall(isfile, v)
							if ok2 and res then
								local ok, err = pcall(readfile, v)
								if ok and type(err) == "string" then
									return err
								end
							end
						end
					end
					return nil, "Not a valid share code, link or file"
				end
				local function run(target)
					target = (tostring(target):gsub("%s", ""))
					local tmp = target:find(kind, 1, true)
					if not tmp then
						return nil, "Not a AZ AOTR v2 share code"
					end
					target = target:sub(tmp + #kind)
					if #target > buf then
						return nil, "Code is too large"
					end
					local val = scan(target)
					if not val or val == "" then
						return nil, "Code is damaged"
					end
					local ok, res = pcall(function()
						return HttpService2:JSONDecode(val)
					end)
					if not ok or type(res) ~= "table" then
						return nil, "Code is damaged"
					end
					return res
				end
				local function update(t, x, a)
					for i, v in pairs(resolve(t)) do
						local val = x and x[i]
						if val ~= nil and type(val) == type(v) then
							a[i] = loop(v)
						end
					end
				end
				local function step(fn)
					local node, copy = callback(fn)
					if not node then
						return nil, copy
					end
					local inst = retry()
					local tbl = { Cfg = {}, Hub = {}, UI = {} }
					for row, entry in pairs(inst.Cfg or {}) do
						tbl.Cfg[row] = loop(entry)
					end
					for k, item in pairs(inst.Hub or {}) do
						tbl.Hub[k] = item
					end
					for i, v in pairs(inst.UI or {}) do
						tbl.UI[i] = v
					end
					local out, data
					if node:find(kind, 1, true) then
						local cur, prev = run(node)
						if not cur then
							return nil, prev
						end
						update(cur.c, inst.Cfg, tbl.Cfg)
						update(cur.h, inst.Hub, tbl.Hub)
						update(cur.u, inst.UI, tbl.UI)
						out = send(type(cur.n) == "string" and cur.n or "") or "Shared"
					else
						local val, tmp = Hub.Legacy.Parse(node)
						if not val then
							return nil, tmp
						end
						local res = Hub.Legacy.Translate(val)
						if #res.applied == 0 then
							return nil, "No supported settings found in that config"
						end
						update(res.cfg, inst.Cfg, tbl.Cfg)
						update(res.hub, inst.Hub, tbl.Hub)
						out = "Imported Config"
						data = Hub.Legacy.Summary(res)
						if #res.skipped > 0 then
							Hub.say("Not supported (skipped): " .. table.concat(res.skipped, ", "))
						end
					end
					local val, tmp = out, 1
					while ConfigStore.Exists(val) do
						tmp = tmp + 1
						val = out .. " (" .. tmp .. ")"
					end
					local res = ConfigStore.Put(val, tbl)
					return val, nil, res, data
				end
				local data = type(setclipboard) == "function"
					or type(toclipboard) == "function"
					or (syn and syn.write_clipboard ~= nil)
					or (Clipboard and Clipboard.set ~= nil)
				local out = configTab:PageSection({
					Title = "Share config",
					Subtitle = "Share your config with a short code, or import one.",
				}):Form()
				local function handler(opts, name)
					local res = out:Row()
					res:Left():TitleStack({ Title = opts, Subtitle = name })
					return res:Right()
				end
				local prev = handler("Share status", "Result of the last share / import."):Label({ Text = "Ready" })
				local function helper(src)
					setConfigStatus(src)
					pcall(function()
						prev.Text = tostring(src)
					end)
				end
				local function cb(key, obj, input, arg)
					local res = handler(key, obj):Button({ Label = input, Callback = function() end })
					debounce(res, arg)
					return res
				end
				cb(
					"Copy share code",
					"Copies the selected config (or your current switches if none is selected). Paste it in Discord.",
					"Copy",
					function()
						local res, tmp = apply(set)
						if not res then
							helper("Could not build the code")
							return
						end
						local val = false
						if hasFileIO and type(writefile) == "function" then
							pcall(function()
								if type(makefolder) == "function" and type(isfolder) == "function" then
									if not isfolder("AZ_AOTR_v2") then
										makefolder("AZ_AOTR_v2")
									end
									if not isfolder(mode) then
										makefolder(mode)
									end
								end
								local text = tostring(tmp):gsub("[^%w_%- ]", "_")
								writefile(mode .. "/" .. text .. ".txt", res)
								val = true
							end)
						end
						if data then
							copyToClipboard(res)
							helper(
								'Copied "'
									.. tostring(tmp)
									.. '" ('
									.. #res
									.. " chars)"
									.. (
										#res > 1900
											and " - too long for a normal Discord message, send as a .txt file"
										or ""
									)
							)
						elseif val then
							helper("No clipboard - saved to workspace/" .. mode .. "/")
						else
							helper("No clipboard and can't save files")
						end
					end
				)
				local cur = ""
				handler(
					"Import code / link / file",
					"Paste a share code, a getgenv().Configs text, a link to a .txt, or a file name from workspace/"
						.. mode
						.. "/"
				):TextField({
					Placeholder = "SHCFG1:...  |  getgenv().Configs = {...}  |  https://...  |  file.txt",
					Value = "",
					TextChanged = function(key, item)
						cur = tostring(item or "")
					end,
					ValueChanged = function(key, val)
						cur = tostring(val or "")
					end,
				})
				cb(
					"Import config",
					"Adds it to your Config list. Pick it in Config list and press Load to use it.",
					"Import",
					function()
						helper("Importing...")
						local ok, err, ok2, val, tmp = pcall(step, cur)
						if not ok then
							helper("Import failed")
							return
						end
						if not err then
							helper("Failed: " .. tostring(ok2))
							return
						end
						state(err)
						parse()
						helper(
							"Imported: "
								.. err
								.. (tmp and (" (" .. tmp .. ")") or "")
								.. (val == false and " (not saved to file)" or "")
								.. " - press Load"
						)
					end
				)
			end)
			build()
			parse()
			state(ConfigStore.Active())
			task.spawn(function()
				while isAlive() do
					if not ConfigStore.AutoSync() then
						parse()
					end
					task.wait(1)
				end
			end)
			function Widgets.ResetAll()
				ConfigStore.SyncActive(FeatureFlags)
				ConfigStore.SetActive(nil)
				parse()
				for k, item in pairs(Widgets.Defaults.Cfg) do
					if type(item) == "table" then
						local val = {}
						for i, v in ipairs(item) do
							val[i] = v
						end
						Settings[k] = val
					else
						Settings[k] = item
					end
				end
				for i, v in pairs(Widgets.Defaults.Hub) do
					FeatureFlags[i] = v
				end
				scheduleRefresh()
				Widgets.Refresh()
				pcall(FarmModule.Fps.Apply)
				save(ConfigStore.DEFAULT_LOOK)
			end
			local val = 0
			draw(
				"Reset to defaults",
				"Resets all switches and the window look. Saved configs stay.",
				"Reset",
				function()
					if os.clock() - val > 5 then
						val = os.clock()
						setConfigStatus("Press Reset again within 5s to confirm")
						return
					end
					val = 0
					Widgets.ResetAll()
					setConfigStatus("Everything is back to the default values")
				end,
				"Destructive"
			)
			uiKey.OnSaved = function()
				ConfigStore.SyncActive(FeatureFlags)
			end
		end
		uiKey.StartAutoSave("AOTR", function()
			return {
				Cfg = Settings,
				Hub = FeatureFlags,
				UI = {
					AccentFix = "AE40",
					Theme = tmp3,
					Accent = tmp4,
					UIBlur = Window.UIBlur,
					Dropshadow = Window.Dropshadow,
					Keybind = tmp9 and tmp9.Name or "LeftAlt",
				},
			}
		end)
		onSaveHook = function()
			uiKey.Flush("AOTR")
			ConfigStore.SyncActive(FeatureFlags)
		end
		UserInputService2.JumpRequest:Connect(function()
			if isAlive() and FeatureFlags.InfiniteJump then
				local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
				if hum then
					hum:ChangeState(Enum.HumanoidStateType.Jumping)
				end
			end
		end)
		LocalPlayer.Idled:Connect(function()
			if isAlive() and FeatureFlags.AntiAFK then
				pcall(function()
					local virtualUser = game:GetService("VirtualUser")
					virtualUser:CaptureController()
					virtualUser:ClickButton2(Vector2.new(0, 0))
				end)
			end
		end)
		pcall(function()
			local CoreGui = game:GetService("CoreGui"):FindFirstChild("RobloxPromptGui", true)
			if CoreGui then
				CoreGui.ChildAdded:Connect(function(name)
					if name.Name == "promptOverlay" then
						task.wait(1)
						if isAlive() and FeatureFlags.AutoRejoin then
							if Hub.KickGuard and not Hub.KickGuard.ShouldRejoin() then
								return
							end
							pcall(function()
								uiKey.Flush("AOTR")
							end)
							TeleportService:Teleport(placeId, LocalPlayer)
						end
					end
				end)
			end
		end)
		local function rankOf(flag)
			if flag == LocalPlayer or not FeatureFlags.AntiAdmin then
				return
			end
			pcall(function()
				if flag:GetRankInGroup(game.CreatorId) >= 250 or flag.UserId == game.CreatorId then
					val11()
				end
			end)
		end
		Players2.PlayerAdded:Connect(function(key)
			if isAlive() then
				rankOf(key)
			end
		end)
		task.spawn(function()
			while isAlive() do
				task.wait(3)
				if FeatureFlags.AntiAdmin then
					for i, v in ipairs(Players2:GetPlayers()) do
						rankOf(v)
					end
				end
			end
		end)
		task.spawn(function()
			while isAlive() do
				pcall(FarmModule.Fps.Reassert)
				task.wait(1)
			end
		end)
	end
	pcall(function()
		if Hub.LogoAsset then
			Hub.SetLogo(Hub.LogoAsset)
		end
	end)
	if Hub.DEV and getgenv and getgenv().__AZ_AOTR_v2AllowDevExports == true then
		_G.AZ_AOTR_v2Farm = Hub.Farm
		_G.AZ_AOTR_v2Spin = Hub.Spin
	end
	pcall(function()
		if not (Window and Window.__instance) then
			return
		end
		local windowInstance = Window.__instance
		if not windowInstance:IsA("GuiObject") then
			return
		end
		local list = {
			Window = 14,
			Body = 14,
			Content = 12,
			ContentBody = 12,
			Sidebar = 12,
			PageSection = 12,
			SectionHeader = 12,
			Form = 12,
			SidebarItem = 8,
			Button = 8,
			TextField = 8,
			Slider = 8,
			Dropdown = 8,
			Menu = 8,
			MenuBody = 8,
			PopUpMenu = 8,
			PullDownMenu = 8,
		}
		local tbl = { Exit = true, Minimize = true, Zoom = true, Back = true, Forward = true }
		local cfg = setmetatable({}, { __mode = "k" })
		local copy = setmetatable({}, { __mode = "k" })
		local entry = setmetatable({}, { __mode = "k" })
		local data, node = pcall(function()
			return game:GetService("TweenService")
		end)
		if not data or not node then
			return
		end
		local out = TweenInfo.new(0.16, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
		local info = TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
		local function getUICorner(arg)
			local huge = math.huge
			local parent = arg.Parent
			while parent do
				local uICorner = parent:FindFirstChildOfClass("UICorner")
				if uICorner and uICorner.CornerRadius.Offset < huge then
					huge = uICorner.CornerRadius.Offset
				end
				if parent == windowInstance then
					break
				end
				parent = parent.Parent
			end
			return huge
		end
		local function isFindClass(input)
			local val = list[input.Name]
			if not val then
				return true
			end
			local ok2, err = pcall(function()
				return input:FindFirstChildOfClass("UICorner")
			end)
			if not ok2 or not err then
				return false
			end
			local ok, res = pcall(function()
				return err.CornerRadius.Offset
			end)
			if not ok or type(res) ~= "number" then
				return true
			end
			if res >= val then
				return true
			end
			local n = math.min(val, getUICorner(input))
			if n > res then
				pcall(function()
					err.CornerRadius = UDim.new(0, n)
				end)
			end
			return true
		end
		local function getUIStroke(parent)
			local ok, res = pcall(function()
				return parent:FindFirstChildOfClass("UIStroke")
			end)
			if ok and res then
				pcall(function()
					if res.Thickness > 1 then
						res.Thickness = 1
					end
				end)
			end
		end
		local function handler(obj)
			local val = obj
			while val and val ~= windowInstance do
				if val.Name == "WindowControls" then
					return true
				end
				val = val.Parent
			end
			return false
		end
		local function isPlayAnim(name)
			if copy[name] then
				return
			end
			copy[name] = true
			if tbl[name.Name] or handler(name) then
				return
			end
			local ok, res = pcall(function()
				local uIScale = Instance.new("UIScale")
				uIScale.Name = "SH_MacSpring"
				uIScale.Scale = 1
				uIScale.Parent = name
				return uIScale
			end)
			if not ok or not res then
				return
			end
			local prev = false
			local cur = false
			local function playAnim()
				local tmp = 1
				if prev then
					tmp = 0.97
				elseif cur then
					tmp = 1.015
				end
				local val = prev and out or info
				pcall(function()
					node:Create(res, val, { Scale = tmp }):Play()
				end)
			end
			pcall(function()
				name.MouseEnter:Connect(function()
					cur = true
					if not prev then
						playAnim()
					end
				end)
				name.MouseLeave:Connect(function()
					cur = false
					if not prev then
						playAnim()
					end
				end)
				name.InputBegan:Connect(function(val)
					if
						val.UserInputType == Enum.UserInputType.MouseButton1
						or val.UserInputType == Enum.UserInputType.Touch
					then
						prev = true
						playAnim()
					end
				end)
				name.InputEnded:Connect(function(key)
					if
						key.UserInputType == Enum.UserInputType.MouseButton1
						or key.UserInputType == Enum.UserInputType.Touch
					then
						prev = false
						playAnim()
					end
				end)
			end)
		end
		local function helper(inst)
			if cfg[inst] then
				return true
			end
			local val = false
			pcall(function()
				val = inst:IsA("GuiObject")
			end)
			if not val then
				return true
			end
			local res = isFindClass(inst)
			getUIStroke(inst)
			pcall(function()
				if inst:IsA("GuiButton") then
					isPlayAnim(inst)
				end
			end)
			if res then
				cfg[inst] = true
			end
			return res
		end
		local tmp = false
		local function secs()
			tmp = false
			for i, v in pairs(entry) do
				if helper(i) then
					entry[i] = nil
				elseif v <= 0 then
					entry[i] = nil
				else
					entry[i] = v - 1
				end
			end
			if next(entry) and not tmp then
				tmp = true
				task.delay(0.5, secs)
			end
		end
		local function cb(item)
			if not helper(item) then
				entry[item] = 6
				if not tmp then
					tmp = true
					task.delay(0.5, secs)
				end
			end
		end
		local ok2, err = pcall(function()
			return windowInstance:GetDescendants()
		end)
		if ok2 and type(err) == "table" then
			for i, v in ipairs(err) do
				cb(v)
			end
		end
		pcall(function()
			windowInstance.DescendantAdded:Connect(function(key)
				task.defer(cb, key)
			end)
		end)
		local function isA()
			if not (ok2 and err) then
				return nil
			end
			for i, v in ipairs(err) do
				local val = false
				pcall(function()
					val = v:IsA("UIStroke") and v.Transparency < 0.8
				end)
				if val then
					local ok, res = pcall(function()
						return v.Color
					end)
					if ok and res ~= nil then
						return res
					end
				end
			end
			return nil
		end
		pcall(function()
			if windowInstance:FindFirstChild("SH_MacEdge") then
				return
			end
			local res = isA()
			if not res then
				return
			end
			local frame = Instance.new("Frame")
			frame.Name = "SH_MacEdge"
			frame.BorderSizePixel = 0
			frame.BackgroundTransparency = 0.8
			frame.Size = UDim2.new(1, -28, 0, 1)
			frame.Position = UDim2.new(0, 14, 0, 1)
			frame.ZIndex = (windowInstance.ZIndex or 1) + 60
			if pcall(function()
				frame.BackgroundColor3 = res
			end) then
				frame.Parent = windowInstance
			end
		end)
	end)
	pcall(function()
		local mac = Hub.Mac
		if not mac then
			return
		end
		local copy = mac.win()
		if not copy then
			return
		end
		local ok2, err = pcall(function()
			return game:GetService("TweenService")
		end)
		if not ok2 or not err then
			return
		end
		local function playAnim(fn, k, t, x, a, b)
			pcall(function()
				local info = TweenInfo.new(
					t or 0.2,
					x or Enum.EasingStyle.Quad,
					Enum.EasingDirection.Out,
					a or 0,
					b or false,
					0
				)
				err:Create(fn, info, k):Play()
			end)
		end
		local function update(class, src, opts)
			local obj = Instance.new(class)
			for i, v in pairs(src or {}) do
				if v ~= nil then
					pcall(function()
						obj[i] = v
					end)
				end
			end
			obj.Parent = opts
			return obj
		end
		local function step()
			local titleSubtitle = copy:FindFirstChild("TitleSubtitle", true)
			local cur = titleSubtitle and titleSubtitle.Parent
			if not cur then
				cur = copy:FindFirstChild("Leading", true)
			end
			if not (cur and cur:IsA("GuiObject")) then
				return nil
			end
			local val, tmp = cur, 0
			while val and tmp < 20 do
				tmp = tmp + 1
				if val.Name == "SidebarItem" then
					return nil
				end
				val = val.Parent
			end
			if not cur:FindFirstChildOfClass("UIListLayout") then
				return nil
			end
			return cur
		end
		local function handler()
			local entry = step()
			if not entry or entry:FindFirstChild("SH_MacMark") then
				return
			end
			local data, inst, node = mac.ink(), mac.hair(), mac.panel(entry)
			local out = update(
				"Frame",
				{
					Name = "SH_MacMark",
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Size = UDim2.fromOffset(28, 28),
					LayoutOrder = 0,
					ZIndex = 6,
				},
				entry
			)
			local prev = update("UIScale", { Scale = 1 }, out)
			local cur = update(
				"Frame",
				{ Name = "SH_CrestPlate", BorderSizePixel = 0, BackgroundColor3 = node, Size = UDim2.fromScale(1, 1), ZIndex = 6 },
				out
			)
			update("UICorner", { CornerRadius = UDim.new(0.25, 0) }, cur)
			if inst then
				update("UIStroke", { Thickness = 1, Color = inst, Transparency = 0.4 }, cur)
			end
			local tmp = update(
				"ImageLabel",
				{
					Name = "SH_MacCrest",
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					ScaleType = Enum.ScaleType.Fit,
					Image = "",
					Visible = false,
					Size = UDim2.fromScale(1, 1),
					ZIndex = 7,
				},
				out
			)
			update("UICorner", { CornerRadius = UDim.new(0.25, 0) }, tmp)
			if type(Hub.LogoTarget) == "function" then
				local res = Hub.LogoTarget(tmp)
				if res then
					pcall(function()
						tmp.Image = res
						tmp.Visible = true
						cur.Visible = false
					end)
				end
			end
			if data then
				local val = update(
					"Frame",
					{
						Name = "SH_MacGlare",
						BorderSizePixel = 0,
						BackgroundColor3 = data,
						BackgroundTransparency = 0.62,
						Size = UDim2.fromScale(1, 1),
						ZIndex = 8,
					},
					out
				)
				update("UICorner", { CornerRadius = UDim.new(0.25, 0) }, val)
				local res = update(
					"UIGradient",
					{
						Rotation = 62,
						Offset = Vector2.new(-1.6, 0),
						Transparency = NumberSequence.new({
							NumberSequenceKeypoint.new(0, 1),
							NumberSequenceKeypoint.new(0.4, 1),
							NumberSequenceKeypoint.new(0.5, 0.72),
							NumberSequenceKeypoint.new(0.6, 1),
							NumberSequenceKeypoint.new(1, 1),
						}),
					},
					val
				)
				playAnim(res, { Offset = Vector2.new(1.6, 0) }, 5.4, Enum.EasingStyle.Linear, -1, true)
			end
			playAnim(prev, { Scale = 1.035 }, 2.8, Enum.EasingStyle.Sine, -1, true)
		end
		local function findChild()
			local sidebar = copy:FindFirstChild("Sidebar", true)
			local margins = sidebar and sidebar:FindFirstChild("Margins") or sidebar
			local toolbar = margins and margins:FindFirstChild("Toolbar")
			if not toolbar or toolbar:FindFirstChild("SH_MacRule") then
				return
			end
			local res = mac.hair()
			if not res then
				return
			end
			update(
				"Frame",
				{
					Name = "SH_MacRule",
					BorderSizePixel = 0,
					BackgroundColor3 = res,
					BackgroundTransparency = 0.6,
					Position = UDim2.new(0, 12, 1, -1),
					Size = UDim2.new(1, -24, 0, 1),
					ZIndex = 4,
				},
				toolbar
			)
		end
		local out, data = {}, setmetatable({}, { __mode = "k" })
		local function helper(input, arg)
			local tmp = out[input]
			if tmp then
				playAnim(
					tmp,
					{ Size = UDim2.fromOffset(3, arg and 16 or 0), BackgroundTransparency = arg and 0.1 or 1 },
					0.22
				)
			end
			local val = data[input]
			if val then
				playAnim(val, { Transparency = arg and 0.6 or 1 }, 0.25)
			end
		end
		local prev = setmetatable({}, { __mode = "k" })
		local function onChange(item)
			if prev[item] or item.Name ~= "SidebarItem" then
				return
			end
			prev[item] = true
			local tmp = mac.accent()
			pcall(function()
				local folder = Instance.new("Folder")
				folder.Name = "SH_MacFx"
				folder.Parent = item
				if tmp then
					local val = update(
						"Frame",
						{
							Name = "SH_MacBar",
							BorderSizePixel = 0,
							BackgroundColor3 = tmp,
							BackgroundTransparency = 1,
							AnchorPoint = Vector2.new(0, 0.5),
							Position = UDim2.new(0, 3, 0.5, 0),
							Size = UDim2.fromOffset(3, 0),
							ZIndex = 12,
						},
						folder
					)
					update("UICorner", { CornerRadius = UDim.new(0.5, 0) }, val)
					out[item] = val
					local res = update(
						"UIStroke",
						{ Thickness = 1, Color = tmp, Transparency = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border },
						item
					)
					data[item] = res
				end
				pcall(function()
					item:GetPropertyChangedSignal("BackgroundTransparency"):Connect(function()
						helper(item, item.BackgroundTransparency < 0.9)
					end)
				end)
				helper(item, item.BackgroundTransparency < 0.9)
			end)
		end
		local obj = setmetatable({}, { __mode = "k" })
		local function findClass(parent)
			if obj[parent] then
				return
			end
			obj[parent] = true
			local cur = mac.ink()
			pcall(function()
				local folder = Instance.new("Folder")
				folder.Name = "SH_MacFx"
				folder.Parent = parent
				local uIStroke = parent:FindFirstChildOfClass("UIStroke")
				if cur then
					local tmp = update(
						"Frame",
						{
							Name = "SH_MacSheen",
							BorderSizePixel = 0,
							BackgroundColor3 = cur,
							BackgroundTransparency = 0.55,
							Size = UDim2.fromScale(1, 1),
							ZIndex = (parent.ZIndex or 1) + 1,
						},
						folder
					)
					local uICorner = parent:FindFirstChildOfClass("UICorner")
					local val = nil
					if uICorner then
						pcall(function()
							val = uICorner.CornerRadius
						end)
					end
					update("UICorner", { CornerRadius = val or UDim.new(0, 10) }, tmp)
					local res = update(
						"UIGradient",
						{
							Rotation = 78,
							Offset = Vector2.new(-1.6, 0),
							Transparency = NumberSequence.new({
								NumberSequenceKeypoint.new(0, 1),
								NumberSequenceKeypoint.new(0.42, 1),
								NumberSequenceKeypoint.new(0.5, 0.9),
								NumberSequenceKeypoint.new(0.58, 1),
								NumberSequenceKeypoint.new(1, 1),
							}),
						},
						tmp
					)
					parent.MouseEnter:Connect(function()
						res.Offset = Vector2.new(-1.6, 0)
						playAnim(res, { Offset = Vector2.new(1.6, 0) }, 0.62, Enum.EasingStyle.Linear)
					end)
				end
			end)
		end
		local function cb(name)
			if name.Name == "Form" then
				findClass(name)
			elseif name.Name == "SidebarItem" then
				onChange(name)
			end
		end
		local function isFindChild()
			local sHPlayerCard = copy:FindFirstChild("SH_PlayerCard", true)
			if not (sHPlayerCard and sHPlayerCard.Parent) then
				return
			end
			local tmp = sHPlayerCard:FindFirstChildOfClass("UICorner")
			if not tmp then
				return
			end
			local val = nil
			for i, v in ipairs(sHPlayerCard.Parent:GetChildren()) do
				if v.Name == "Form" then
					val = v
				end
			end
			local uICorner = val and val:FindFirstChildOfClass("UICorner")
			local ok, res = pcall(function()
				return uICorner and uICorner.CornerRadius
			end)
			if ok and res then
				pcall(function()
					tmp.CornerRadius = res
				end)
			end
		end
		pcall(function()
			findChild()
			for i, v in ipairs(copy:GetDescendants()) do
				cb(v)
			end
			copy.DescendantAdded:Connect(function(key)
				task.defer(cb, key)
			end)
			task.delay(0.6, isFindChild)
		end)
	end)
	Hub.DarkAmount = 0.3
	Hub.TileRich = 1.4
	pcall(function()
		local cur = MacUI and MacUI.Mac
		if not (cur and type(cur.AddTheme) == "function" and cur.Themes and cur.Themes.Dark) then
			return
		end
		local n = math.clamp(tonumber(Hub.DarkAmount) or 0, 0, 0.9)
		if n <= 0 then
			return
		end
		local tbl = {
			Text = true,
			SubText = true,
			Tertiary = true,
			SelectionText = true,
			Knob = true,
			Hover = true,
			Shadow = true,
			Dim = true,
			Destructive = true,
			WindowBorder = true,
			WindowHighlight = true,
			Scrollbar = true,
		}
		local tmp = {}
		for i, v in pairs(cur.Themes.Dark) do
			if typeof(v) == "Color3" and not tbl[i] then
				local res, val = v:ToHSV()
				if val < 0.28 then
					tmp[i] = v:Lerp(Color3.new(0, 0, 0), n)
				end
			end
		end
		cur:AddTheme("Dark", tmp)
	end)
	pcall(function()
		local mac = Hub.Mac
		local node = mac and mac.win()
		if not node then
			return
		end
		local n = math.clamp(tonumber(Hub.TileRich) or 0, 0, 2)
		if n <= 0 then
			return
		end
		local gui = node:FindFirstAncestorOfClass("ScreenGui") or node
		local function cb(input)
			local res, val, tmp = input:ToHSV()
			return Color3.fromHSV(res, math.min(1, val * (1 + 0.2 * n) + 0.03 * n), tmp * (1 - 0.06 * n))
		end
		local inst = setmetatable({}, { __mode = "k" })
		local data = setmetatable({}, { __mode = "k" })
		local function helper(item)
			local cRAColor = item.Color.Keypoints
			if #cRAColor < 2 then
				return
			end
			local prev, out = cRAColor[1].Value, cRAColor[#cRAColor].Value
			local cur = inst[item]
			if cur and prev == cur[1] and out == cur[2] then
				return
			end
			data[item] = (data[item] or 0) + 1
			if data[item] > 30 then
				return
			end
			local color = Color3.new(math.min(1, out.R / 0.92), math.min(1, out.G / 0.92), math.min(1, out.B / 0.92))
			local tmp = cb(color)
			local val = tmp:Lerp(Color3.new(1, 1, 1), 0.02)
			local res = tmp:Lerp(Color3.new(0, 0, 0), math.min(0.3, 0.08 + 0.07 * n))
			inst[item] = { val, res }
			item.Color = ColorSequence.new(val, res)
		end
		local obj = setmetatable({}, { __mode = "k" })
		local function getUIGradient(key)
			if obj[key] or key.Name ~= "Tile" or not key:IsA("Frame") then
				return
			end
			local uIGradient = key:FindFirstChildOfClass("UIGradient")
			if not uIGradient then
				return
			end
			obj[key] = true
			pcall(helper, uIGradient)
			pcall(function()
				uIGradient:GetPropertyChangedSignal("Color"):Connect(function()
					pcall(helper, uIGradient)
				end)
			end)
		end
		task.spawn(function()
			local val = {}
			pcall(function()
				val = gui:GetDescendants()
			end)
			for i, v in ipairs(val) do
				if not isAlive() then
					return
				end
				pcall(getUIGradient, v)
				if i % 200 == 0 then
					task.wait()
				end
			end
		end)
		pcall(function()
			gui.DescendantAdded:Connect(function(name)
				if name.Name == "Tile" then
					task.delay(0.2, function()
						pcall(getUIGradient, name)
					end)
				end
			end)
		end)
	end)
	Hub.Guard("warning-pause", function()
		local out = Hub.Warn
		local cRRPause = out.Pause
		local prev = 14916516914
		local cur = {
			"AutoFarm",
			"AutoFarmThunder",
			"AutoFarmSmart",
			"AutoClearWave",
			"AutoQuestThunder",
			"AutoQuestThunderR1",
			"AutoQuestThunderR2",
			"AutoQuestThunderR3",
			"AutoCannon",
			"AutoRetry",
			"AutoReady",
			"AutoVoteSkip",
			"AutoCreateMission",
			"AutoStartMission",
			"AdvAutoStartMission",
			"AutoCreateRaid",
			"AutoStartRaid",
			"AutoCreateWave",
			"AutoStartWave",
			"AutoRefillsBlade",
			"AutoRefillsThunder",
			"AutoRefillWave",
			"RefillEnabled",
			"AutoFailSafe",
		}
		local function applySetting(item, obj)
			Settings[item] = obj
			local toggles = FarmModule.Toggles and FarmModule.Toggles[item]
			if toggles then
				pcall(function()
					toggles.Value = obj
				end)
			end
		end
		local function handler()
			return not InLobby and game.PlaceId ~= prev
		end
		local function getPOST()
			local ok, res = pcall(function()
				return ReplicatedStorage2:WaitForChild("Assets", 5).Remotes:WaitForChild("POST", 5)
			end)
			if ok and res then
				pcall(function()
					Hub.Net.Fire(res, "Functions", "Teleport")
				end)
			end
		end
		local function helper()
			cRRPause.Saved = {}
			for i, k in ipairs(cur) do
				if Settings[k] == true then
					cRRPause.Saved[#cRRPause.Saved + 1] = k
				end
			end
			cRRPause.Active, cRRPause.Since = true, os.time()
			cRRPause.Save()
			for i, v in ipairs(cRRPause.Saved) do
				applySetting(v, false)
			end
			scheduleRefresh()
			pcall(Widgets.Refresh)
			Hub.say(
				("[Warning Pause] %d/%d warnings - farm stopped, waiting in the lobby"):format(out.Count(), out.MAX)
			)
		end
		local function cb(key)
			for i, v in ipairs(cRRPause.Saved) do
				applySetting(v, true)
			end
			cRRPause.Saved, cRRPause.Active = {}, false
			cRRPause.Save()
			scheduleRefresh()
			pcall(Widgets.Refresh)
			Hub.say("[Warning Pause] resumed (" .. tostring(key) .. ")")
		end
		function cRRPause.StatusText()
			if not cRRPause.Enabled and not cRRPause.Active then
				return "Off"
			end
			if cRRPause.Active then
				local res = out.NextExpiry()
				local text = res and ("%d:%02d"):format(math.floor(res / 60), math.floor(res % 60)) or "-"
				return ("Paused - waiting in lobby | next warning expires in %s"):format(text)
			end
			return ("Watching | warnings %d/%d, pause at %d"):format(out.Count(), out.MAX, cRRPause.Limit)
		end
		task.spawn(function()
			local tmp = 0
			task.wait(5)
			while isAlive() do
				task.wait(2)
				pcall(function()
					if cRRPause.Active then
						if not cRRPause.Enabled then
							cb("pause switched off")
							return
						end
						local val = false
						for i, v in ipairs(cur) do
							if Settings[v] == true then
								applySetting(v, false)
								val = true
							end
						end
						if val then
							scheduleRefresh()
							pcall(Widgets.Refresh)
						end
						if out.Count() < cRRPause.Limit then
							cb("a warning expired")
							return
						end
						if handler() and os.clock() - tmp > 20 then
							tmp = os.clock()
							getPOST()
						end
					elseif cRRPause.Enabled and out.Count() >= cRRPause.Limit then
						helper()
					end
				end)
			end
		end)
	end)
	Hub.prof("everything built")
	Hub.say("Loaded successfully (" .. (InLobby and "Lobby" or "In-game") .. ").")
	Hub.Built = true
end, function(key)
	return tostring(key) .. "\n" .. debug.traceback()
end, ...)
if not ok4 then
	warn("[AZ AOTR v2] script crashed: " .. tostring(ok5))
	pcall(function()
		if type(makefolder) == "function" and type(isfolder) == "function" and not isfolder("AZ_AOTR_v2") then
			makefolder("AZ_AOTR_v2")
		end
		if type(writefile) == "function" then
			writefile("AZ_AOTR_v2/LastError.txt", "AE25 crash\n" .. tostring(ok5))
		end
	end)
	pcall(function()
		if type(setclipboard) == "function" then
			setclipboard("[AZ AOTR v2 AE25 crash]\n" .. tostring(ok5))
		end
	end)
	pcall(function()
		game:GetService("StarterGui"):SetCore(
			"SendNotification",
			{
				Title = "AZ AOTR v2 - script crashed",
				Text = tostring(ok5):sub(1, 180) .. "  (copied to clipboard)",
				Duration = 30,
			}
		)
	end)
end
