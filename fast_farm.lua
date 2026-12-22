--[[
	AZ-AOTR :: Fast Farm test script (from scratch)
	Tween above titan nape + auto hit + auto reload/refill.

	Features:
	- Finds nearest titan nape
	- Smooth tween above nape (Slow/Fast toggle)
	- Noclip
	- Auto M1/Register hit
	- Auto reload: 1/3 or 2/3 when broken
	- Auto refill: 0/3 (direct remotes, no station teleport)

	Controls:
	- RightAlt: toggle farm
	- _G.AOTR_FAST_FARM = true/false
	- _G.AOTR_TWEEN_STYLE = "Slow" or "Fast"
	- _G.AOTR_FastFarmStop()
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local UIS = game:GetService("UserInputService")

local LP = Players.LocalPlayer

_G.AOTR_FAST_FARM = _G.AOTR_FAST_FARM ~= false
_G.AOTR_TWEEN_STYLE = _G.AOTR_TWEEN_STYLE or "Fast"

local CONFIG = {
	Debug = true,
	-- Tween
	HeightAboveNape = 45,
	TweenSpeedSlow = 70,
	TweenSpeedFast = 180,
	NoClip = true,
	-- Attack
	AttackMode = "All", -- All | Register | M1 | SlashRelease | Both
	HitCooldown = 0.35,
	HitDistance = 160,
	DamageFactor = 1.0,
	UseM1Click = true,
	-- Reload/refill
	AutoReload = true,
	AutoRefill = true,
	CheckInterval = 0.03,
	ReloadCooldown = 1.0,
	RefillCooldown = 2.0,
	MoveToStation = false,
	UseStationReload = true,
	StationKeywords = { "refill", "supply", "supplies", "station", "gastank", "gas tank", "horse", "resupply", "depot" },
	StationPartKeywords = { "refill", "gastank", "supplystation" },
}

local state = {
	target = nil, lastScan = 0, lastHit = 0, lastReload = 0, lastRefill = 0,
	bp = nil, bv = nil, root = nil, collisionBackup = {}, lastNoTargetLog = 0,
}
_G.__AOTR_TWEEN_COLLISION_BACKUP = state.collisionBackup

local function log(...) if CONFIG.Debug then print("[AOTR-FastFarm]", ...) end end
local function warnf(...) warn("[AOTR-FastFarm]", ...) end
local function now() return os.clock() end
local function getChar() return LP and LP.Character end
local function getRoot(c) c = c or getChar(); return c and c:FindFirstChild("HumanoidRootPart") end
local function getHum(c) c = c or getChar(); return c and c:FindFirstChildOfClass("Humanoid") end
local function getUI() local pg = LP and LP:FindFirstChildOfClass("PlayerGui"); return pg and (pg:FindFirstChild("Interface") or pg) end

-- remotes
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
		if d.Name == name and (d:IsA("RemoteEvent") or d:IsA("RemoteFunction")) then return d end
	end
end
local function resolveRemotes(force)
	if not force and postRemote and (now() - resolvedAt) < 30 then return postRemote, getRemote end
	postRemote = findRemote("POST"); getRemote = findRemote("GET"); resolvedAt = now(); return postRemote, getRemote
end
local function callRemote(remote, ...)
	if not remote then return nil, false end
	local args = table.pack(...)
	if remote:IsA("RemoteFunction") then
		local ok, res = pcall(function() return remote:InvokeServer(table.unpack(args, 1, args.n)) end)
		return res, ok
	end
	local ok = pcall(function() remote:FireServer(table.unpack(args, 1, args.n)) end)
	return nil, ok
end
local function post(...) local p = resolveRemotes(); return select(2, callRemote(p, ...)) end
local function get(...) local _, g = resolveRemotes(); return select(2, callRemote(g or postRemote, ...)) end

-- paths/ui
local function findByBracketPath(root, path)
	if not root then return nil end
	local node = root; local i = 1
	while i <= #path do
		local c = string.sub(path,i,i)
		if c == "." then i += 1
		elseif c == "[" then
			local quote = string.sub(path,i+1,i+1)
			local value, nextIndex
			if quote == '"' or quote == "'" then
				local close = string.find(path, quote .. "]", i+2, true); if not close then return nil end
				value = string.sub(path,i+2,close-1); nextIndex = close+2
			else
				local close = string.find(path, "]", i+1, true); if not close then return nil end
				value = string.sub(path,i+1,close-1); nextIndex = close+1
			end
			local nextNode = node:FindFirstChild(value); if not nextNode then return nil end
			node = nextNode; i = nextIndex
		else
			local j=i; while j <= #path do local cj=string.sub(path,j,j); if cj=="." or cj=="[" then break end; j+=1 end
			local seg = string.sub(path,i,j-1)
			if seg ~= "" then local nextNode=node:FindFirstChild(seg); if not nextNode then return nil end; node=nextNode end
			i=j
		end
	end
	return node
end

local function getBladeSetCount()
	local ui = getUI(); if not ui then return nil end
	local setsLabel = findByBracketPath(ui, "HUD.Main.Top.Blades.Sets")
	if not setsLabel then
		local top = findByBracketPath(ui, "HUD.Main.Top")
		local searchRoot = (top and top:FindFirstChild("Blades")) or ui:FindFirstChild("HUD") or ui
		for _, d in ipairs(searchRoot:GetDescendants()) do
			if d.Name == "Sets" and (d:IsA("TextLabel") or d:IsA("TextButton")) then setsLabel = d break end
		end
	end
	local function parse(t)
		local a,b = string.match(t, "(%d+)%s*/%s*(%d+)")
		if a then return tonumber(a), tonumber(b), t end
		local n = string.match(t, "(%d+)"); if n then return tonumber(n), nil, t end
	end
	if setsLabel and (setsLabel:IsA("TextLabel") or setsLabel:IsA("TextButton")) then
		local a,b,t = parse(tostring(setsLabel.Text or "")); if a ~= nil then return a,b,t end
	end
	local hud = ui:FindFirstChild("HUD") or ui
	for _, d in ipairs(hud:GetDescendants()) do
		if d:IsA("TextLabel") or d:IsA("TextButton") then
			local text = tostring(d.Text or ""); local a,b = string.match(text, "^(%d+)%s*/%s*(%d+)$")
			if a and b then return tonumber(a), tonumber(b), text end
		end
	end
	return nil
end

local function bladeParts(c) c=c or getChar(); local t={}; if not c then return t end; for _,n in ipairs(c:GetDescendants()) do if n:IsA("BasePart") and string.match(n.Name,"^Blade_%d+$") then table.insert(t,n) end end; return t end
local function isBroken(c)
	c=c or getChar(); if not c then return false,"no-char" end
	if c:GetAttribute("BladesBroken")==true or c:GetAttribute("Broken")==true or c:GetAttribute("BladeBroken")==true then return true,"char-attr" end
	local dur = c:GetAttribute("Durability") or c:GetAttribute("BladeDurability"); if type(dur)=="number" and dur<=2 then return true,"char-dur" end
	local intact=false
	for _, blade in ipairs(bladeParts(c)) do
		local broken = blade:GetAttribute("Broken")==true
		local bd = blade:GetAttribute("Durability") or blade:GetAttribute("Dur")
		if type(bd)=="number" and bd<=0 then broken=true end
		if blade.Transparency >= 1 then broken=true end
		if broken then return true,"blade:"..blade.Name end
		intact=true
	end
	if intact then return false,"intact" end
	return false,"unknown"
end

local function shouldAutoReload(c)
	c=c or getChar()
	local sets,maxSets,raw = getBladeSetCount()
	local broken,why = isBroken(c)
	if type(sets)=="number" then
		if sets <= 0 then return true,"refill",broken,why,sets,maxSets end
		if (sets==1 or sets==2) and broken then return true,"reload",broken,why,sets,maxSets end
		if type(maxSets)=="number" and sets>=maxSets then return false,"none",broken,why,sets,maxSets end
		if broken then return true,"reload",broken,why,sets,maxSets end
		return false,"none",broken,why,sets,maxSets
	end
	if broken then return true,"reload",broken,why,sets,maxSets end
	return false,"none",broken,why,sets,maxSets
end

-- stations/refill
local function collectStations()
	local stations,seen = {},{}
	local r = getRoot()
	for _,obj in ipairs(Workspace:GetDescendants()) do
		if obj:IsA("ProximityPrompt") then
			local hay = string.lower(obj.Name.." "..tostring(obj.ActionText).." "..tostring(obj.ObjectText))
			local match=false; for _,kw in ipairs(CONFIG.StationKeywords) do if string.find(hay,kw,1,true) then match=true break end end
			if match then
				local parent=obj.Parent; local pos,part
				if parent and parent:IsA("BasePart") then pos=parent.Position; part=parent
				elseif parent and parent:IsA("Model") then pos=parent:GetPivot().Position; part=parent.PrimaryPart or parent:FindFirstChildWhichIsA("BasePart",true) end
				if pos then local key=tostring(part or obj)..math.floor(pos.X)..math.floor(pos.Z); if not seen[key] then seen[key]=true; table.insert(stations,{prompt=obj,part=part,position=pos,distance=r and (pos-r.Position).Magnitude or math.huge}) end end
			end
		end
	end
	return stations
end
local function pickStation()
	local stations=collectStations(); if #stations==0 then return nil end
	local best=stations[1]; for i=2,#stations do if stations[i].distance < best.distance then best=stations[i] end end; return best
end
local function doSupplyRefill() post("S_Equipment","Refill"); post("Equipment","Refill"); post("Character","Refill"); post("Attacks","Refill") end
local function doReloadBlade() return get("Blades","Reload") end
local function doFullReload() local l=get("Blades","Full_Reload","Left"); local r=get("Blades","Full_Reload","Right"); return l,r end
local function doStationReload(station)
	if not station then return false end
	if station.part then local ok=get("Attacks","Reload",station.part); if ok then return true end end
	if station.prompt and station.prompt.Parent then local ok=get("Attacks","Reload",station.prompt.Parent); if ok then return true end end
	return false
end

local function performReload(force)
	if not force and (now()-state.lastReload) < CONFIG.ReloadCooldown then return false end
	state.lastReload = now()
	local station = pickStation()
	if station and CONFIG.UseStationReload then pcall(function() if type(fireproximityprompt)=="function" and station.prompt then fireproximityprompt(station.prompt) end end); doStationReload(station) end
	local gasTanks = Workspace:FindFirstChild("Unclimbable"); gasTanks = gasTanks and gasTanks:FindFirstChild("Reloads"); gasTanks = gasTanks and gasTanks:FindFirstChild("GasTanks")
	if gasTanks then local refillPart = gasTanks:FindFirstChild("Refill") or gasTanks:FindFirstChildWhichIsA("BasePart"); if refillPart then pcall(function() get("Attacks","Reload",refillPart) end) end end

	local sets,maxSets = getBladeSetCount()
	if type(sets)=="number" and sets<=0 then
		pcall(doSupplyRefill)
		local l,r = doFullReload()
		state.lastReload = now() + 2.5
		log("0/3 refill", "left=",tostring(l),"right=",tostring(r),"sets=",tostring(sets).."/"..tostring(maxSets))
		return true
	else
		local ok = doReloadBlade()
		log("reload 1/3-2/3", tostring(ok), "sets=",tostring(sets).."/"..tostring(maxSets))
		return ok
	end
end

-- target
local function findNape(model)
	if not model or not model.Parent then return nil end
	local hitboxes = model:FindFirstChild("Hitboxes")
	if hitboxes then local hit=hitboxes:FindFirstChild("Hit"); local n=(hit and hit:FindFirstChild("Nape")) or hitboxes:FindFirstChild("Nape"); if n and n:IsA("BasePart") then return n end end
	local n = model:FindFirstChild("Nape", true); if n and n:IsA("BasePart") then return n end
	return nil
end
local function isAlive(model, nape)
	if not model or not model.Parent then return false end
	if nape and (not nape.Parent or not nape:IsDescendantOf(model)) then return false end
	local h = model:FindFirstChildOfClass("Humanoid"); if h and h.Health <= 0 then return false end
	return true
end
local function collectTitans()
	local models, seen = {}, {}
	local function addFolder(folder)
		if not folder then return end
		for _, child in ipairs(folder:GetChildren()) do if child:IsA("Model") and not seen[child] then seen[child]=true table.insert(models,child) end end
		for _, desc in ipairs(folder:GetDescendants()) do if desc:IsA("Model") and not seen[desc] and desc:FindFirstChild("Hitboxes") then seen[desc]=true table.insert(models,desc) end end
	end
	for _, name in ipairs({"Titans","Enemies","Boss","Bosses","Raid","RaidTitans","Spawns","Entities","Living","Targets"}) do addFolder(Workspace:FindFirstChild(name)) end
	local map = Workspace:FindFirstChild("Map"); if map then for _,c in ipairs(map:GetChildren()) do if c:IsA("Folder") or c:IsA("Model") then addFolder(c) end end end
	return models
end
local function pickTarget()
	local r=getRoot(); local best,bestDist=nil,math.huge
	for _,m in ipairs(collectTitans()) do local n=findNape(m); if n and isAlive(m,n) then local d=r and (n.Position-r.Position).Magnitude or 0; if d<bestDist then bestDist=d; best={model=m,nape=n,dist=d} end end end
	return best
end

-- movement
local function restoreCollisions() for part,can in pairs(state.collisionBackup) do if part and part.Parent then pcall(function() part.CanCollide=can end) end end table.clear(state.collisionBackup) end
local function disableCollisions(c) c=c or getChar(); if not c then return end; for _,part in ipairs(c:GetDescendants()) do if part:IsA("BasePart") then if state.collisionBackup[part]==nil then state.collisionBackup[part]=part.CanCollide==true end pcall(function() part.CanCollide=false end) end end end
local function cleanupTween()
	if state.bp then pcall(function() state.bp:Destroy() end) end
	if state.bv then pcall(function() state.bv:Destroy() end) end
	state.bp,state.bv=nil,nil
	if state.root and state.root.Parent then for _,name in ipairs({"AOTR_TweenBP","AOTR_TweenBV"}) do local old=state.root:FindFirstChild(name); if old then pcall(function() old:Destroy() end) end end end
	state.root=nil; restoreCollisions()
end
local function getTweenSpeed()
	local style=string.lower(tostring(_G.AOTR_TWEEN_STYLE or CONFIG.TweenStyle or "Fast"))
	if style=="slow" then return tonumber(CONFIG.TweenSpeedSlow) or 70 end
	return tonumber(CONFIG.TweenSpeedFast) or 180
end
local function moveAboveNape(target, dt)
	local c=getChar(); local r=getRoot(c); local h=getHum(c)
	if not c or not r or not h or h.Health<=0 or not target or not target.nape or not target.nape.Parent then return false end
	local napePos=target.nape.Position
	local desired=napePos + Vector3.new(0, CONFIG.HeightAboveNape, 0)
	local speed=getTweenSpeed()
	local lookAt = CFrame.lookAt(desired, napePos)
	-- CFrame smooth mode (reliable)
	if state.bp or state.bv then if state.bp then pcall(function() state.bp:Destroy() end) end if state.bv then pcall(function() state.bv:Destroy() end) end state.bp,state.bv,state.root=nil,nil,nil end
	local delta = desired - r.Position
	local dist = delta.Magnitude
	local step = math.min(dist, speed * math.clamp(dt or 0.03, 0.01, 0.05))
	if dist > 0.25 then
		local nextPos = r.Position + (delta.Unit * step)
		r.CFrame = r.CFrame:Lerp(CFrame.lookAt(nextPos, napePos), math.clamp((dt or 0.03) * 10, 0, 1))
	else
		r.CFrame = r.CFrame:Lerp(lookAt, math.clamp((dt or 0.03) * 10, 0, 1))
	end
	r.AssemblyLinearVelocity = Vector3.zero
	if CONFIG.NoClip then disableCollisions(c) end
	return true
end

-- attack
local function simulateM1Click()
	local vim = game:GetService("VirtualInputManager")
	local c = getChar(); local tool = c and c:FindFirstChildOfClass("Tool")
	if tool then pcall(function() tool:Activate() end) end
	pcall(function() vim:SendMouseButtonEvent(0,0,0,true,game,0); task.wait(0.03); vim:SendMouseButtonEvent(0,0,0,false,game,0) end)
end
local function doHit(nape)
	resolveRemotes(); local mode=CONFIG.AttackMode; local did=false
	local function doRegister()
		if not (nape and nape.Parent) then return false end
		post("Attacks","Slash",true)
		local factor = math.clamp(tonumber(CONFIG.DamageFactor) or 1, 0.1, 1)
		local ok = post("Hitboxes","Register",nape,factor)
		post("Attacks","Slash",false)
		return ok ~= false
	end
	if mode=="M1" or mode=="Both" or mode=="All" then did = post("Attacks","M1") or did end
	if mode=="SlashRelease" or mode=="Both" or mode=="All" then did = post("Attacks","Slash_Release") or did end
	if mode=="Register" or mode=="All" then did = doRegister() or did end
	if CONFIG.UseM1Click then pcall(simulateM1Click); did=true end
	return did
end

-- controls
_G.AOTR_FastFarmStop = function() _G.AOTR_FAST_FARM=false; cleanupTween(); log("stopped") end
UIS.InputBegan:Connect(function(input,gp) if gp then return end; if input.KeyCode==Enum.KeyCode.RightAlt then _G.AOTR_FAST_FARM = not _G.AOTR_FAST_FARM; log("FAST_FARM=",_G.AOTR_FAST_FARM); if not _G.AOTR_FAST_FARM then cleanupTween() end end end)

if _G.__AOTR_FAST_FARM_RUNNING then log("already running") return end
_G.__AOTR_FAST_FARM_RUNNING = true
resolveRemotes(true)
log("loaded. FAST_FARM=",_G.AOTR_FAST_FARM,"style=",tostring(_G.AOTR_TWEEN_STYLE),"POST=",postRemote and postRemote:GetFullName() or "nil","GET=",getRemote and getRemote:GetFullName() or "nil")

task.spawn(function()
	local last=now()
	-- startup reload/refill check
	pcall(function()
		if CONFIG.AutoRefill then pcall(doSupplyRefill) end
		local should,mode,broken,why,sets,maxSets = shouldAutoReload()
		if should then log("startup",mode,"sets=",tostring(sets).."/"..tostring(maxSets),"broken=",tostring(broken),"why=",tostring(why)); performReload(false) end
	end)
	while _G.__AOTR_FAST_FARM_RUNNING do
		local dt = now()-last; last=now()
		local ok,err = pcall(function()
			if not _G.AOTR_FAST_FARM then
				if state.bp or state.bv or next(state.collisionBackup)~=nil then cleanupTween() end
				state.target=nil
				return
			end
			local c=getChar(); local r=getRoot(c); local h=getHum(c)
			if not c or not r or not h or h.Health<=0 then cleanupTween(); state.target=nil; return end
			if CONFIG.NoClip then disableCollisions(c) end

			-- reload/refill
			if CONFIG.AutoRefill and (now()-state.lastRefill) >= CONFIG.RefillCooldown then state.lastRefill=now(); pcall(doSupplyRefill) end
			if CONFIG.AutoReload then
				local should,mode,broken,why,sets,maxSets = shouldAutoReload()
				if should then log("auto",mode,"sets=",tostring(sets).."/"..tostring(maxSets),"broken=",tostring(broken),"why=",tostring(why)); performReload(false) end
			end

			-- target
			if (now()-state.lastScan) >= 0.2 or not state.target or not state.target.model or not state.target.model.Parent or not isAlive(state.target.model,state.target.nape) then
				state.lastScan=now()
				local newTarget=pickTarget()
				if newTarget then
					if not state.target or state.target.model ~= newTarget.model then log("target:", newTarget.model.Name, "dist=", string.format("%.1f", newTarget.dist or 0)) end
					state.target=newTarget
				else
					if (now()-state.lastNoTargetLog)>3 then log("no titan target found"); state.lastNoTargetLog=now() end
					state.target=nil
				end
			elseif not state.target.nape or not state.target.nape.Parent then
				state.target.nape = findNape(state.target.model)
			end

			local target=state.target
			if not target or not target.nape or not target.nape.Parent then return end
			moveAboveNape(target, dt)
			local dist=(target.nape.Position-r.Position).Magnitude
			if dist <= CONFIG.HitDistance and (now()-state.lastHit) >= CONFIG.HitCooldown then
				state.lastHit=now()
				local did=doHit(target.nape)
				log("hit",tostring(did),"dist=",string.format("%.1f",dist),"target=",target.model.Name)
			end
		end)
		if not ok then warnf("loop error:",err) end
		task.wait(CONFIG.CheckInterval)
	end
	cleanupTween()
end)

return { Config=CONFIG, State=state, Stop=_G.AOTR_FastFarmStop }
