--[[
	AZ-AOTR GUI (WindUI)
	Tabs: Main, Premium (key required), Settings/Etc

	Load after stopping old scripts:
	loadstring(game:HttpGet("https://raw.githubusercontent.com/Ernsci/test-script/main/stop_all.lua"))()
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local VIM = game:GetService("VirtualInputManager")

local LP = Players.LocalPlayer

-- =========================
-- UI
-- =========================
local WindUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/Ernsci/WindUI/main/dist/main.lua"))()

local Window = WindUI:CreateWindow({
	Title = "AZ-AOTR | Test GUI",
	Folder = "AZ-AOTR",
	Icon = "rbxassetid://4483345998",
	NewElements = true,
	HideSearchBar = false,
	OpenButton = {
		Title = "AZ-AOTR",
		CornerRadius = UDim.new(1, 0),
		StrokeThickness = 2,
		Enabled = true,
		Draggable = true,
		OnlyMobile = false,
		Scale = 0.5,
	},
})

-- tabs created in UI wiring section

-- =========================
-- Shared helpers
-- =========================
local function now() return os.clock() end
local function getChar() return LP and LP.Character end
local function getRoot(c) c=c or getChar(); return c and c:FindFirstChild("HumanoidRootPart") end
local function getHum(c) c=c or getChar(); return c and c:FindFirstChildOfClass("Humanoid") end
local function getUI() local pg=LP and LP:FindFirstChildOfClass("PlayerGui"); return pg and (pg:FindFirstChild("Interface") or pg) end

local state = {
	running = { fastFarm=false, reload=false, retry=false, safety=false, tweenFarm=false, autoSkip=false },
	conns = {}, seenNapes = {}, collisionBackup = {},
	lastReload=0, lastRefill=0, lastHit=0, lastScan=0, lastRemote=0, lastEscape=0, lastUnstuck=0, lastPos=nil, lastMovedAt=now(), lastNoTargetLog=0, target=nil,
}

local WebhookCfg = { Enabled=false, URL="" }
local LogBuffer = {}
local function pushLog(line)
	LogBuffer[#LogBuffer+1] = os.date("%H:%M:%S") .. " " .. tostring(line)
	if #LogBuffer > 300 then table.remove(LogBuffer, 1) end
end
local function httpPost(url, body)
	local req = (syn and syn.request) or (http and http.request) or http_request or request
	if not req then return false, "no-http-request" end
	local ok,res = pcall(function()
		return req({Url=url, Method="POST", Headers={["Content-Type"]="application/json"}, Body=body})
	end)
	if not ok then return false, res end
	return true, res
end
local function sendWebhook(msg)
	if not WebhookCfg.Enabled or not WebhookCfg.URL or WebhookCfg.URL == "" then return end
	local payload = game:GetService("HttpService"):JSONEncode({content=tostring(msg)})
	task.spawn(function() pcall(httpPost, WebhookCfg.URL, payload) end)
end
local function log(...)
	local parts={}
	for i=1,select("#",...) do parts[#parts+1]=tostring(select(i,...)) end
	local msg=table.concat(parts," ")
	local line="[AZ-AOTR] "..msg
	pushLog(line)
	print("[AZ-AOTR]", msg)
	pcall(sendWebhook, line)
end
local function warnf(...)
	local parts={}
	for i=1,select("#",...) do parts[#parts+1]=tostring(select(i,...)) end
	local msg=table.concat(parts," ")
	local line="[AZ-AOTR][WARN] "..msg
	pushLog(line)
	warn("[AZ-AOTR]", msg)
	pcall(sendWebhook, line)
end

-- Remotes
local postRemote,getRemote,resolvedAt=nil,nil,0
local function findRemote(name)
	local assets = ReplicatedStorage:FindFirstChild("Assets")
	for _, container in ipairs({assets and assets:FindFirstChild("Remotes"), ReplicatedStorage:FindFirstChild("Remotes")}) do
		if container then local r=container:FindFirstChild(name); if r and (r:IsA("RemoteEvent") or r:IsA("RemoteFunction")) then return r end end
	end
	for _,d in ipairs(ReplicatedStorage:GetDescendants()) do if d.Name==name and (d:IsA("RemoteEvent") or d:IsA("RemoteFunction")) then return d end end
end
local function resolveRemotes(force)
	if not force and postRemote and (now()-resolvedAt) < 30 then return postRemote,getRemote end
	postRemote=findRemote("POST"); getRemote=findRemote("GET"); resolvedAt=now(); return postRemote,getRemote
end
local function callRemote(remote,...)
	if not remote then return nil,false end
	local args=table.pack(...)
	if remote:IsA("RemoteFunction") then local ok,res=pcall(function() return remote:InvokeServer(table.unpack(args,1,args.n)) end) return res,ok end
	local ok=pcall(function() remote:FireServer(table.unpack(args,1,args.n)) end) return nil,ok
end
local function post(...) local p=resolveRemotes(); return select(2,callRemote(p,...)) end
local function get(...) local _,g=resolveRemotes(); return select(2,callRemote(g or postRemote,...)) end

-- =========================
-- Tween Farm (free.luau orbit style)
-- =========================
local TweenCfg = {
	HeightAboveTitan = 100,
	OrbitRadius = 45,
	OrbitSpeed = 650,
	RadialGain = 6,
	VerticalGain = 6,
	MaxSpeed = 900,
	HitCooldown = 0.9,
	HitDistance = 150,
	DamageFactorMin = 0.10,
	DamageFactorMax = 1.00,
	NoClip = true,
	UseM1Click = true,
	RetargetSeconds = 0.15,
	AutoReloadRefill = true,
}
local tweenState = { target=nil, lastScan=0, lastHit=0, lastNoTargetLog=0, collisionBackup=_G.__AOTR_TWEEN_COLLISION_BACKUP or {} }
_G.__AOTR_TWEEN_COLLISION_BACKUP = tweenState.collisionBackup

local function restoreCollisions() for part,can in pairs(tweenState.collisionBackup) do if part and part.Parent then pcall(function() part.CanCollide=can end) end end table.clear(tweenState.collisionBackup) end
local function disableCollisions(c) c=c or getChar(); if not c then return end for _,part in ipairs(c:GetDescendants()) do if part:IsA("BasePart") then if tweenState.collisionBackup[part]==nil then tweenState.collisionBackup[part]=part.CanCollide==true end pcall(function() part.CanCollide=false end) end end end
local function cleanupTweenFarm()
	restoreCollisions(); tweenState.target=nil
	local r=getRoot(); if r then pcall(function() r.AssemblyLinearVelocity=Vector3.zero; r.AssemblyAngularVelocity=Vector3.zero end) end
end

local function findNape(model)
	if not model or not model.Parent then return nil end
	local hitboxes=model:FindFirstChild("Hitboxes")
	local hit=hitboxes and hitboxes:FindFirstChild("Hit")
	local nape = (hit and hit:FindFirstChild("Nape")) or (hitboxes and hitboxes:FindFirstChild("Nape")) or model:FindFirstChild("Nape", true)
	if nape and nape:IsA("BasePart") then return nape end
	return nil
end
local function titanAlive(model)
	if not model or not model.Parent then return false end
	local h=model:FindFirstChildOfClass("Humanoid")
	if h and h.Health<=0 then return false end
	return true
end
local function pickTarget()
	local r=getRoot(); local titans=Workspace:FindFirstChild("Titans")
	local best,bestDist=nil,math.huge
	if not titans then return nil end
	for _,m in ipairs(titans:GetChildren()) do
		if m:IsA("Model") and titanAlive(m) then
			local tr=m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart", true)
			local n=findNape(m)
			if tr and n then
				local d = r and (r.Position-tr.Position).Magnitude or math.huge
				if d < bestDist then bestDist=d; best={model=m,nape=n,rootPart=tr,dist=d} end
			end
		end
	end
	return best
end

local function moveOrbitAboveTarget(target)
	local c=getChar(); local r=getRoot(c); local h=getHum(c)
	if not c or not r or not h or h.Health<=0 or not target or not target.rootPart or not target.rootPart.Parent then return false end
	local finalpos = target.rootPart.Position + Vector3.new(0, tonumber(TweenCfg.HeightAboveTitan) or 100, 0)
	local toTarget = finalpos - r.Position
	local flat = Vector3.new(toTarget.X, 0, toTarget.Z)
	local dist = flat.Magnitude
	local vertical = Vector3.new(0, (finalpos.Y - r.Position.Y) * (tonumber(TweenCfg.VerticalGain) or 6), 0)
	local vel
	local radius = tonumber(TweenCfg.OrbitRadius) or 45
	if dist > 0.01 then
		local radial = flat / dist
		local tangent = Vector3.new(-radial.Z, 0, radial.X)
		vel = tangent * (tonumber(TweenCfg.OrbitSpeed) or 650) + radial * ((dist - radius) * (tonumber(TweenCfg.RadialGain) or 6)) + vertical
	else
		vel = vertical
	end
	if vel.X ~= vel.X or vel.Y ~= vel.Y or vel.Z ~= vel.Z then vel = vertical end
	local cap = tonumber(TweenCfg.MaxSpeed) or 900
	if vel.Magnitude > cap then vel = vel.Unit * cap end
	r.AssemblyLinearVelocity = vel
	r.AssemblyAngularVelocity = Vector3.zero
	if TweenCfg.NoClip then disableCollisions(c) end
	return true, (finalpos-r.Position).Magnitude
end

local function simulateM1Click()
	local c=getChar(); local tool=c and c:FindFirstChildOfClass("Tool")
	if tool then pcall(function() tool:Activate() end) end
	pcall(function()
		VIM:SendMouseButtonEvent(0,0,0,true,game,0)
		task.delay(0.03, function() pcall(function() VIM:SendMouseButtonEvent(0,0,0,false,game,0) end) end)
	end)
end
local function doHit(nape)
	if not (nape and nape.Parent) then return false end
	resolveRemotes()
	if TweenCfg.UseM1Click then pcall(simulateM1Click) end
	post("Attacks","Slash",true)
	task.wait(0.1)
	local minf = tonumber(TweenCfg.DamageFactorMin) or 0.10
	local maxf = tonumber(TweenCfg.DamageFactorMax) or 1.00
	local factor = minf + (math.random() * math.max(0, maxf-minf))
	local ok = post("Hitboxes","Register",nape,math.clamp(factor,0.1,1))
	task.wait(0.1)
	post("Attacks","Slash",false)
	return ok ~= false
end

-- =========================
-- Fast Farm (Ripper)
-- =========================
local FarmCfg = {
	UseFakeHead = true,
	FollowPlayerIfNoFakeHead = true,
	PlayerOffset = Vector3.new(0,8,0),
	NapeSize = Vector3.new(10000,10000,10000),
	NapeTransparency = 1,
	NapeCanCollide = false,
	EnableRetryRemote = false,
	EnableSkillRemotes = false,
	RemoteInterval = 1.0,
}

local function getTitans() local t=state.cachedTitans; if t and t.Parent then return t end t=Workspace:FindFirstChild("Titans"); state.cachedTitans=t; return t end
local function getFakeHead() local fh=state.cachedFakeHead; if fh and fh.Parent then return fh end fh=Workspace:FindFirstChild("Fake_Head"); state.cachedFakeHead=fh; return fh end
local function targetCF()
	if FarmCfg.UseFakeHead then local fh=getFakeHead(); if fh then if fh:IsA("BasePart") then return fh.CFrame end if fh:IsA("Model") then local ok,cf=pcall(function() return fh:GetPivot() end) if ok then return cf end end end end
	if FarmCfg.FollowPlayerIfNoFakeHead then local r=getRoot(); if r then return r.CFrame + FarmCfg.PlayerOffset end end
end
local function processTitans(cf)
	local titans=getTitans(); if not titans then return 0 end
	local count=0
	for _,titan in ipairs(titans:GetChildren()) do
		local nape = state.seenNapes[titan]
		if nape and not (nape.Parent and nape:IsDescendantOf(titan)) then nape=nil; state.seenNapes[titan]=nil end
		if not nape then
			local hitboxes=titan:FindFirstChild("Hitboxes"); local hit=hitboxes and hitboxes:FindFirstChild("Hit"); nape=hit and hit:FindFirstChild("Nape")
			if nape and nape:IsA("BasePart") then state.seenNapes[titan]=nape else nape=nil end
		end
		if nape then
			pcall(function()
				if nape.Size ~= FarmCfg.NapeSize then nape.Size = FarmCfg.NapeSize end
				if nape.CanCollide ~= FarmCfg.NapeCanCollide then nape.CanCollide = FarmCfg.NapeCanCollide end
				if nape.Transparency ~= FarmCfg.NapeTransparency then nape.Transparency = FarmCfg.NapeTransparency end
				nape:PivotTo(cf)
			end)
			count += 1
		end
	end
	return count
end
local function farmRemotes()
	local t=now(); if (t-state.lastRemote) < FarmCfg.RemoteInterval then return end; state.lastRemote=t
	local g=getRemote or resolveRemotes() and select(2,resolveRemotes()); g=getRemote
	if not g then return end
	if FarmCfg.EnableSkillRemotes then pcall(function() g:InvokeServer("S_Skills","Usage","23") end) pcall(function() g:InvokeServer("S_Skills","Usage","14") end) end
	if FarmCfg.EnableRetryRemote then pcall(function() g:InvokeServer("Functions","Retry","Add") end) end
end

-- =========================
-- Reload / Refill
-- =========================
local ReloadCfg = { AutoReload=true, AutoRefill=false, ReloadCooldown=1.0, RefillCooldown=2.0, MoveToStation=true, UseStationReload=true, StationKeywords={"refill","supply","supplies","station","gastank","gas tank","horse","resupply","depot"}, StationPartKeywords={"refill","gastank","supplystation"} }
state.refillMode = false
state.lastStationRemote = 0
state.lastStationCheck = 0
state.cachedStation = nil

local function findByBracketPath(root,path)
	if not root then return nil end
	local node=root; local i=1
	while i<=#path do local c=string.sub(path,i,i)
		if c=="." then i+=1
		elseif c=="[" then local quote=string.sub(path,i+1,i+1); local value,nextIndex
			if quote=='"' or quote=="'" then local close=string.find(path,quote.."]",i+2,true); if not close then return nil end; value=string.sub(path,i+2,close-1); nextIndex=close+2
			else local close=string.find(path,"]",i+1,true); if not close then return nil end; value=string.sub(path,i+1,close-1); nextIndex=close+1 end
			local nextNode=node:FindFirstChild(value); if not nextNode then return nil end; node=nextNode; i=nextIndex
		else local j=i; while j<=#path do local cj=string.sub(path,j,j); if cj=="." or cj=="[" then break end; j+=1 end local seg=string.sub(path,i,j-1); if seg~="" then local nextNode=node:FindFirstChild(seg); if not nextNode then return nil end node=nextNode end i=j end
	end
	return node
end
local function getBladeSetCount()
	local ui=getUI(); if not ui then return nil end
	local setsLabel=findByBracketPath(ui,"HUD.Main.Top.Blades.Sets")
	if not setsLabel then local top=findByBracketPath(ui,"HUD.Main.Top"); local sr=(top and top:FindFirstChild("Blades")) or ui:FindFirstChild("HUD") or ui; for _,d in ipairs(sr:GetDescendants()) do if d.Name=="Sets" and (d:IsA("TextLabel") or d:IsA("TextButton")) then setsLabel=d break end end end
	local function parse(t) local a,b=string.match(t,"(%d+)%s*/%s*(%d+)"); if a then return tonumber(a),tonumber(b),t end local n=string.match(t,"(%d+)"); if n then return tonumber(n),nil,t end end
	if setsLabel and (setsLabel:IsA("TextLabel") or setsLabel:IsA("TextButton")) then local a,b,t=parse(tostring(setsLabel.Text or "")); if a~=nil then return a,b,t end end
	local hud=ui:FindFirstChild("HUD") or ui
	for _,d in ipairs(hud:GetDescendants()) do if d:IsA("TextLabel") or d:IsA("TextButton") then local text=tostring(d.Text or ""); local a,b=string.match(text,"^(%d+)%s*/%s*(%d+)$"); if a and b then return tonumber(a),tonumber(b),text end end end
end
local function bladeParts(c) c=c or getChar(); local t={}; if not c then return t end for _,n in ipairs(c:GetDescendants()) do if n:IsA("BasePart") and string.match(n.Name,"^Blade_%d+$") then table.insert(t,n) end end return t end
local function getRigBlade(c)
	c=c or getChar(); if not c or not LP then return nil end
	local rig = c:FindFirstChild("Rig_" .. LP.Name)
	if not rig then
		for _,d in ipairs(c:GetChildren()) do if string.sub(d.Name,1,4)=="Rig_" then rig=d break end end
	end
	if not rig then return nil end
	local left = rig:FindFirstChild("LeftHand")
	local right = rig:FindFirstChild("RightHand")
	local b1 = left and left:FindFirstChild("Blade_1")
	local b2 = right and right:FindFirstChild("Blade_1")
	return b1 or b2
end
local function isBroken(c)
	c=c or getChar(); if not c then return false,"no-char" end
	if c:GetAttribute("BladesBroken")==true or c:GetAttribute("Broken")==true or c:GetAttribute("BladeBroken")==true then return true,"char-attr" end

	local anyIntact = false
	local anyBroken = false

	local rigBlade = getRigBlade(c)
	if rigBlade then
		local broken = rigBlade:GetAttribute("Broken")==true or rigBlade.Transparency>=1
		if broken then anyBroken = true else anyIntact = true end
	end

	for _,blade in ipairs(bladeParts(c)) do
		local broken = blade:GetAttribute("Broken")==true or blade.Transparency>=1
		if broken then anyBroken = true else anyIntact = true end
	end

	if anyIntact then return false,"intact" end
	if anyBroken then return true,"rig-blade" end
	-- no blade parts found at all: likely out of blades
	if rigBlade == nil and #bladeParts(c) == 0 then return true,"no-blades" end
	return false,"unknown"
end
local function shouldAutoReload(c)
	c=c or getChar(); local sets,maxSets,raw=getBladeSetCount(); local broken,why=isBroken(c)
	if type(sets)=="number" then
		-- 0/3: refill
		if sets<=0 then return true,"refill",broken,why,sets,maxSets end
		-- 1/3-2/3: normal reload when broken
		if (sets==1 or sets==2) and broken then return true,"reload",broken,why,sets,maxSets end
		-- 3/3 full: allow reload if blades are broken, but not right after refill/equip (prevents loop)
		if type(maxSets)=="number" and sets>=maxSets then
			local last = state.lastReloadAction
			local recentRefill = last and (last.mode=="refill" or last.mode=="post-refill-equip") and (now()-(last.time or 0)) < 8
			if broken and not recentRefill then return true,"reload",broken,why,sets,maxSets end
			return false,"none",broken,why,sets,maxSets
		end
		if broken then return true,"reload",broken,why,sets,maxSets end
		return false,"none",broken,why,sets,maxSets
	end
	if broken then return true,"reload",broken,why,sets,maxSets end
	return false,"none",broken,why,sets,maxSets
end
local function getGasStationPart()
	-- free.luau style: tallest GasTanks/Refill (y>=0)
	if (now() - (state.lastStationCheck or 0)) < 2 and state.cachedStation and state.cachedStation.Parent then
		return state.cachedStation
	end
	state.lastStationCheck = now()
	local tallest = -math.huge
	local best = nil
	for _, desc in ipairs(Workspace:GetDescendants()) do
		if desc.Name == "GasTanks" then
			local refill = desc:FindFirstChild("Refill")
			if refill and refill:IsA("BasePart") then
				local y = refill.Position.Y
				if y >= 0 and y >= tallest then
					tallest = y
					best = refill
				end
			end
		end
	end
	state.cachedStation = best
	return best
end

local function collectStations()
	local stations,seen={},{}; local r=getRoot()
	local gas = getGasStationPart()
	if gas then table.insert(stations,{prompt=nil,part=gas,position=gas.Position,distance=r and (gas.Position-r.Position).Magnitude or math.huge,source="gas"}) end
	for _,obj in ipairs(Workspace:GetDescendants()) do
		if obj:IsA("ProximityPrompt") then
			local hay=string.lower(obj.Name.." "..tostring(obj.ActionText).." "..tostring(obj.ObjectText))
			local match=false; for _,kw in ipairs(ReloadCfg.StationKeywords) do if string.find(hay,kw,1,true) then match=true break end end
			if match then local parent=obj.Parent; local pos,part
				if parent and parent:IsA("BasePart") then pos=parent.Position; part=parent elseif parent and parent:IsA("Model") then pos=parent:GetPivot().Position; part=parent.PrimaryPart or parent:FindFirstChildWhichIsA("BasePart",true) end
				if pos then local key=tostring(part or obj)..math.floor(pos.X)..math.floor(pos.Z); if not seen[key] then seen[key]=true; table.insert(stations,{prompt=obj,part=part,position=pos,distance=r and (pos-r.Position).Magnitude or math.huge,source="prompt"}) end end
			end
		end
	end
	return stations
end
local function pickStation()
	local gas = getGasStationPart()
	if gas then
		local r=getRoot(); return {prompt=nil,part=gas,position=gas.Position,distance=r and (gas.Position-r.Position).Magnitude or math.huge,source="gas"}
	end
	local s=collectStations(); if #s==0 then return nil end; local best=s[1]; for i=2,#s do if s[i].distance<best.distance then best=s[i] end end; return best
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
	if not force and (now()-state.lastReload) < ReloadCfg.ReloadCooldown then return false end
	state.lastReload = now()

	local should, mode, broken, why, sets, maxSets = shouldAutoReload()
	local isRefill = (mode == "refill") or (type(sets)=="number" and sets==0)
	-- forced/manual: if we can't tell sets but blades are broken, prefer full refill to be safe
	if force and not isRefill and (sets == nil) and broken then
		isRefill = true
	end

	-- prevent rapid repeated reloads when blade state stays "broken" after reload
	if not force and state.lastReloadAction then
		local last = state.lastReloadAction
		if (now() - (last.time or 0)) < 2.5 then
			if last.mode == mode and last.sets == sets and last.broken == broken then
				log("skip duplicate", mode, "sets=", tostring(sets).."/"..tostring(maxSets), "broken=", tostring(broken))
				state.lastReload = now() + 1.5
				return false
			end
		end
	end

	if isRefill then
		-- 0/3 refill path only (do NOT do station/gastank refill on normal 1/3-2/3 reloads)
		pcall(doSupplyRefill)
		local station = pickStation()
		if station and ReloadCfg.UseStationReload then
			pcall(function() if type(fireproximityprompt)=="function" and station.prompt then fireproximityprompt(station.prompt) end end)
			pcall(function() doStationReload(station) end)
		end
		local gasTanks = Workspace:FindFirstChild("Unclimbable"); gasTanks = gasTanks and gasTanks:FindFirstChild("Reloads"); gasTanks = gasTanks and gasTanks:FindFirstChild("GasTanks")
		if gasTanks then local refillPart=gasTanks:FindFirstChild("Refill") or gasTanks:FindFirstChildWhichIsA("BasePart"); if refillPart then pcall(function() get("Attacks","Reload",refillPart) end) end end

		local l,r=doFullReload()
		state.lastReload = now()+1.5
		state.lastReloadAction = {time=now(), mode="refill", sets=sets, broken=broken}
		-- After refill, blades may still be broken/not equipped. Do ONE equip reload after short delay.
		-- This usually results in 3/3 -> 2/3, which is normal game behavior.
		task.delay(0.15, function()
			pcall(function()
				local sets2,max2 = getBladeSetCount()
				local broken2 = select(1, isBroken())
				if (type(sets2)=="number" and sets2 > 0) and broken2 then
					local okEquip = doReloadBlade()
					state.lastReload = now()+1
					state.lastReloadAction = {time=now(), mode="post-refill-equip", sets=sets2, broken=broken2}
					log("post-refill equip reload", tostring(okEquip), "setsBefore=", tostring(sets2).."/"..tostring(max2))
				end
			end)
		end)
		log("refill 0/3/full", "left=",tostring(l),"right=",tostring(r),"sets=",tostring(sets).."/"..tostring(maxSets),"broken=",tostring(broken),"why=",tostring(why))
		return true
	end

	-- 1/3-2/3: normal reload only
	local ok=doReloadBlade()
	state.lastReload = now()+1.5
	state.lastReloadAction = {time=now(), mode="reload", sets=sets, broken=broken}
	log("reload", tostring(ok), "sets=",tostring(sets).."/"..tostring(maxSets),"broken=",tostring(broken),"why=",tostring(why))
	return ok
end

-- =========================
-- Retry / Mission / Auto Skip
-- =========================
local RetryCfg = { Enabled=false, RetryDelay=1.0, RetryCooldown=3.0, UseRetryRemote=false }
local AutoSkipCfg = { Enabled=false, CheckInterval=1.0, OpenChests=false, LastRun=0 }
local lastRewardsVisible=false; local lastRetry=0
local function rewardsVisible()
	local ui=getUI(); if not ui then return false end
	local r = ui:FindFirstChild("Rewards")
	return r and r:IsA("GuiObject") and r.Visible == true
end
local function findRetryButton()
	local ui=getUI(); if not ui then return nil end
	local btn = ui:FindFirstChild("Rewards",true)
	if btn then
		local p = ui:FindFirstChild("Rewards")
		local b = p and p:FindFirstChild("Main") and p.Main:FindFirstChild("Info") and p.Main.Info:FindFirstChild("Main") and p.Main.Info.Main:FindFirstChild("Buttons") and p.Main.Info.Main.Buttons:FindFirstChild("Retry")
		if b then return b end
	end
	local rewards = ui:FindFirstChild("Rewards", true)
	if not rewards then return nil end
	for _,d in ipairs(rewards:GetDescendants()) do if d:IsA("GuiButton") then local n=string.lower(d.Name); local t=""; pcall(function() t=string.lower(d.Text) end) if string.find(n,"retry",1,true) or string.find(t,"retry",1,true) then return d end end end
end
local function clickGui(obj)
	if not obj then return false end
	pcall(function() if typeof(firesignal)=="function" then if obj.Activated then firesignal(obj.Activated) end if obj.MouseButton1Click then firesignal(obj.MouseButton1Click) end end end)
	pcall(function()
		if obj:IsA("GuiButton") then
			local abs=obj.AbsolutePosition; local size=obj.AbsoluteSize
			local x,y=abs.X+size.X/2, abs.Y+size.Y/2
			VIM:SendMouseButtonEvent(x,y,0,true,game,0)
			task.delay(0.03, function()
				pcall(function() VIM:SendMouseButtonEvent(x,y,0,false,game,0) end)
			end)
		end
	end)
	return true
end
local function doRetry()
	if (now()-lastRetry) < RetryCfg.RetryCooldown then return end
	lastRetry=now()
	local btn=findRetryButton(); if btn then clickGui(btn); log("retry clicked") else log("retry button not found") end
	if RetryCfg.UseRetryRemote then resolveRemotes(); callRemote(getRemote or postRemote, "Functions","Retry","Add") end
end

local function findSkipButton()
	local ui=getUI(); if not ui then return nil end
	local skip = ui:FindFirstChild("Skip", true)
	if skip then
		local interact = skip:FindFirstChild("Interact")
		if interact and interact:IsA("GuiButton") then return interact end
		if skip:IsA("GuiButton") then return skip end
	end
	for _,d in ipairs((ui:GetDescendants())) do
		if d:IsA("GuiButton") then
			local n=string.lower(d.Name)
			local t=""; pcall(function() t=string.lower(tostring(d.Text)) end)
			if string.find(n,"skip",1,true) or string.find(t,"skip",1,true) then
				return d
			end
		end
	end
	return nil
end

local function tryOpenRewardChests()
	resolveRemotes()
	local g = getRemote or postRemote
	if not g then return end
	pcall(function() callRemote(g, "S_Rewards", "Chest", "Free") end)
	pcall(function() callRemote(g, "S_Rewards", "Chest", "Premium") end)
end

local function doAutoSkip()
	if (now() - AutoSkipCfg.LastRun) < AutoSkipCfg.CheckInterval then return end
	AutoSkipCfg.LastRun = now()
	if AutoSkipCfg.OpenChests then pcall(tryOpenRewardChests) end
	local skipBtn = findSkipButton()
	if skipBtn then
		local visible = true
		pcall(function() visible = skipBtn.Visible ~= false end)
		if visible then clickGui(skipBtn); log("skip clicked") end
	end
end


-- =========================
-- Safety
-- =========================
local SafetyCfg = { AntiAFK=true, AntiGrab=false, AutoUnstuck=false, StuckSeconds=4, StuckMoveDistance=2.5, UnstuckCooldown=5, UnstuckHeight=120 }
local function pressEscapePrompts()
	-- AOTR grab escape prompts appear under Interface.Buttons (reference: EscapeTitan.txt)
	local ui = getUI()
	if not ui then return 0 end
	local buttons = ui:FindFirstChild("Buttons")
	if not buttons then return 0 end
	local pressed = 0
	for _,v in ipairs(buttons:GetChildren()) do
		if v and v.Name ~= "" then
			local keyName = string.sub(tostring(v.Name), 1, 1)
			local keyCode = Enum.KeyCode[keyName]
			if not keyCode then
				local okKC, kc = pcall(function() return Enum.KeyCode[v.Name] end)
				if okKC then keyCode = kc end
			end
			if keyCode then
				pcall(function()
					VIM:SendKeyEvent(true, keyCode, false, game)
					task.delay(0.03, function()
						pcall(function() VIM:SendKeyEvent(false, keyCode, false, game) end)
					end)
				end)
				pressed += 1
				state._lastEscapeKey = keyName
				state._lastEscapeBtn = tostring(v.Name)
			end
		end
	end
	return pressed
end

local function doEscape(reason)
	if (now() - (state.lastEscape or 0)) < 0.1 then return end
	local pressed = pressEscapePrompts()
	if pressed > 0 then
		state.lastEscape = now()
		log("escape", tostring(reason), "pressedPrompts=", pressed, "key=", tostring(state._lastEscapeKey), "button=", tostring(state._lastEscapeBtn))
	end
end
local function doUnstuck(reason)
	if (now()-state.lastUnstuck) < SafetyCfg.UnstuckCooldown then return end; state.lastUnstuck=now()
	local r=getRoot(); local h=getHum(); if not r then return end
	pcall(function() r.CFrame=r.CFrame+Vector3.new(0,SafetyCfg.UnstuckHeight,0); r.AssemblyLinearVelocity=Vector3.zero end)
	pcall(function() if h then h.Sit=false; h.PlatformStand=false; h:ChangeState(Enum.HumanoidStateType.GettingUp) end end)
	log("unstuck", tostring(reason))
end

local antiAfkConn
local function setupAntiAfk()
	if antiAfkConn then antiAfkConn:Disconnect(); antiAfkConn=nil end
	if not SafetyCfg.AntiAFK or not LP then return end
	antiAfkConn = LP.Idled:Connect(function()
		pcall(function() local vu=game:GetService("VirtualUser"); vu:Button2Down(Vector2.new(0,0), Workspace.CurrentCamera.CFrame); task.wait(0.05); vu:Button2Up(Vector2.new(0,0), Workspace.CurrentCamera.CFrame) end)
	end)
end

-- =========================
-- Main loop
-- =========================
setupAntiAfk()
resolveRemotes(true)

if _G.__AOTR_GUI_RUNNING then
	log("GUI already running - stopping old instance flag; reload after stop_all if needed")
end

local function cleanupFarmNapes()
	table.clear(state.seenNapes)
	state.cachedTitans=nil; state.cachedFakeHead=nil
end

_G.__AOTR_GUI_RUNNING = true
_G.AOTR_GUI_Stop = function()
	_G.__AOTR_GUI_RUNNING = false
	state.running.fastFarm=false; state.running.reload=false; state.running.retry=false; state.running.tweenFarm=false; state.running.autoSkip=false
	SafetyCfg.AntiGrab=false; SafetyCfg.AutoUnstuck=false
	state.refillMode=false
	cleanupFarmNapes(); cleanupTweenFarm()
	log("GUI stopped")
end

task.spawn(function()
	local last=now()
	while _G.__AOTR_GUI_RUNNING do
		local dt = now()-last; last=now()
		local ok,err = pcall(function()
			-- Fast farm
			if state.running.fastFarm then
				local cf = targetCF()
				if cf then processTitans(cf); farmRemotes() end
			end
		end)
		if not ok then warnf("fastfarm:", err) end

		local okTween, errTween = pcall(function()
			-- Tween farm
			if state.running.tweenFarm then
				local c=getChar(); local r=getRoot(c); local h=getHum(c)
				if c and r and h and h.Health>0 then
					-- Refill mode (free.luau style): go to station and call Attacks/Reload(station) until refilled
					if state.refillMode then
						local station = pickStation()
						if station and station.part and station.part.Parent then
							local finalpos = station.position + Vector3.new(0, 10, 0)
							local toTarget = finalpos - r.Position
							local dist = toTarget.Magnitude
							local dir = dist > 0.01 and (toTarget / dist) or Vector3.zero
							local speed = math.clamp(dist * 10, 0, tonumber(TweenCfg.MaxSpeed) or 900)
							r.AssemblyLinearVelocity = dir * speed
							r.AssemblyAngularVelocity = Vector3.zero
							if TweenCfg.NoClip then disableCollisions(c) end
							if (now() - (state.lastStationRemote or 0)) >= 4 then
								state.lastStationRemote = now()
								local ok = get("Attacks","Reload", station.part)
								log("refill station reload", tostring(ok), "dist=", string.format("%.1f", dist), "station=", station.part:GetFullName())
							end
							if (now() - (state.lastRefillMoveLog or 0)) > 2 then
								state.lastRefillMoveLog = now()
								log("refill moving to station", "dist=", string.format("%.1f", dist))
							end
						else
							if (now()-(state.lastNoTargetLog or 0))>3 then log("refill: no station found"); state.lastNoTargetLog=now() end
						end
						return
					end

					local retargetEvery = tonumber(TweenCfg.RetargetSeconds) or 0.15
					if (now()-tweenState.lastScan) >= retargetEvery or not tweenState.target or not tweenState.target.model or not tweenState.target.model.Parent or not titanAlive(tweenState.target.model, tweenState.target.nape) then
						tweenState.lastScan = now()
						local nt = pickTarget()
						if nt then
							if not tweenState.target or tweenState.target.model ~= nt.model then log("tween target:", nt.model.Name) end
							tweenState.target = nt
						else
							if (now()-tweenState.lastNoTargetLog)>3 then log("tween: no titan target found"); tweenState.lastNoTargetLog=now() end
							tweenState.target=nil
							pcall(function() r.AssemblyLinearVelocity=Vector3.zero end)
						end
					elseif not tweenState.target.nape or not tweenState.target.nape.Parent then
						tweenState.target.nape = findNape(tweenState.target.model)
					end
					local target=tweenState.target
					if target and target.nape and target.nape.Parent and target.rootPart and target.rootPart.Parent then
						local _, distToDesired = moveOrbitAboveTarget(target)
						local dist = distToDesired or (target.rootPart.Position-r.Position).Magnitude
						local napeDist = (target.nape.Position-r.Position).Magnitude
						local canHit = (dist <= (tonumber(TweenCfg.HitDistance) or 150)) or (napeDist <= (tonumber(TweenCfg.HitDistance) or 150))
						local hitCd = tonumber(TweenCfg.HitCooldown) or 0.9
						if canHit and (now()-tweenState.lastHit) >= hitCd then
							tweenState.lastHit=now()
							local did=doHit(target.nape)
							log("tween hit", tostring(did), "dist=", string.format("%.1f",dist), "napeDist=", string.format("%.1f",napeDist), "target=", target.model.Name)
						end
					end
				else
					cleanupTweenFarm()
				end
			else
				if next(tweenState.collisionBackup) ~= nil then cleanupTweenFarm() end
			end
		end)
		if not okTween then warnf("tween:", errTween) end

		local okReload, errReload = pcall(function()
			-- Reload/refill: Tween Farm has built-in reload/refill; standalone toggle works when Tween Farm is off.
			local tweenReloadActive = state.running.tweenFarm and TweenCfg.AutoReloadRefill
			local standaloneReloadActive = state.running.reload and (not state.running.tweenFarm)
			if tweenReloadActive or standaloneReloadActive then
				local setsNow,maxNow = getBladeSetCount()
				if setsNow ~= nil then
					local key = tostring(setsNow).."/"..tostring(maxNow)
					if state.lastSeenSetsKey ~= key then
						log("SETS", tostring(state.lastSeenSetsKey or "nil"), "->", key)
						state.lastSeenSetsKey = key
						if setsNow > 0 and state.refillMode then
							state.refillMode = false
							log("refill complete, sets=", key)
						end
					end
					-- clear refill mode once we have blades
					if setsNow > 0 then
						state.refillMode = false
					end
				end
				-- periodic supply refill intentionally not auto-run here (it can reset blade sets to 3/3)
				if ReloadCfg.AutoReload then
					local should,mode,broken,why,sets,maxSets = shouldAutoReload()
					if should then
						local nowt = now()
						if (nowt - (state.lastAutoLog or 0)) > 1.0 or state.lastAutoLogKey ~= (tostring(mode)..tostring(sets)..tostring(broken)) then
							state.lastAutoLog = nowt
							state.lastAutoLogKey = tostring(mode)..tostring(sets)..tostring(broken)
							log("auto",mode,"sets=",tostring(sets).."/"..tostring(maxSets),"broken=",tostring(broken),"why=",tostring(why))
						end
						if mode == "refill" then
							-- free.luau style: enter refill mode; tween loop will travel to station and call Attacks/Reload.
							if not state.refillMode then
								state.refillMode = true
								state.lastStationRemote = 0
								log("refill mode ON (go to station)")
								-- one initial full reload attempt (safe, non-blocking)
								task.spawn(function() pcall(doFullReload) end)
							end
							-- If tween farm is not running, do a fallback remote attempt (no movement possible).
							if not state.running.tweenFarm then
								performReload(false)
							end
						else
							state.refillMode = false
							performReload(false)
						end
					else
						-- no refill/reload needed
						if type(sets)=="number" and sets>0 then state.refillMode=false end
					end
				end
			end
		end)
		if not okReload then warnf("reload:", errReload) end

		local okAuto, errAuto = pcall(function()
			-- Retry
			if state.running.retry then
				local visible = rewardsVisible()
				if visible and not lastRewardsVisible then
					state.pendingRetryAt = now() + (tonumber(RetryCfg.RetryDelay) or 1)
				end
				if visible and state.pendingRetryAt and now() >= state.pendingRetryAt then
					state.pendingRetryAt = nil
					doRetry()
				end
				if not visible then state.pendingRetryAt = nil end
				lastRewardsVisible = visible
			end

			-- Auto skip/chests
			if state.running.autoSkip then
				doAutoSkip()
			end
		end)
		if not okAuto then warnf("automation:", errAuto) end

		local okSafe, errSafe = pcall(function()
			-- Safety
			if SafetyCfg.AntiGrab then
				doEscape("auto")
			end
			if SafetyCfg.AutoUnstuck then
				local h=getHum(); local r=getRoot()
				if r and h and h.Health>0 then
					local pos=r.Position
					if not state.lastPos then state.lastPos=pos; state.lastMovedAt=now()
					else local moved=(pos-state.lastPos).Magnitude; if moved>=SafetyCfg.StuckMoveDistance then state.lastPos=pos; state.lastMovedAt=now() elseif (now()-state.lastMovedAt)>=SafetyCfg.StuckSeconds then doUnstuck("no-movement"); state.lastPos=r.Position; state.lastMovedAt=now() end end
				end
			end
		end)
		if not okSafe then warnf("safety:", errSafe) end
		task.wait(0.03)
	end
end)

-- =========================
-- UI wiring (WindUI)
-- =========================
-- Premium gate (client-side). Executor Lua cannot be made truly secure; this only adds basic friction.
local PREMIUM_KEY_HASH = 1768158639 -- replace with djb2 hash of your own key
local premiumUnlocked = true
local premiumBuilt = true
local premiumAttempts = 0
local premiumLockedUntil = 0

local function djb2(str)
	local hash = 5381
	for i = 1, #str do
		hash = ((hash * 33) + string.byte(str, i)) % 4294967296
	end
	return hash
end

local MainTab = Window:Tab({ Title = "Main", Icon = "sword" })
local CombatTab = Window:Tab({ Title = "Combat", Icon = "target" })
local AutomationTab = Window:Tab({ Title = "Automation", Icon = "repeat" })
local SafetyTab = Window:Tab({ Title = "Safety", Icon = "shield" })
local SettingsTab = Window:Tab({ Title = "Settings", Icon = "settings" })

-- ========== MAIN ==========
local TweenSection = MainTab:Section({ Title = "Tween Farm (free.luau orbit)", Opened = true })
TweenSection:Toggle({
	Title = "Enable Tween Farm",
	Desc = "Orbit above nearest titan root and auto hit nape (free.luau style)",
	Default = false,
	Callback = function(v)
		state.running.tweenFarm = v
		if not v then
			cleanupTweenFarm(); state.refillMode=false
		else
			if state.running.reload then
				state.running.reload = false
				WindUI:Notify({
					Title = "Auto Reload/Refill",
					Content = "Tween Farm has built-in auto reload/refill. Standalone Auto Reload was turned off to avoid conflict.",
					Duration = 5
				})
				log("standalone Auto Reload disabled because Tween Farm is on")
			end
		end
		log("Tween Farm:", v)
	end
})
TweenSection:Slider({
	Title = "Height Above Titan",
	Value = { Min = 20, Max = 300, Default = 100 },
	Callback = function(v) TweenCfg.HeightAboveTitan = tonumber(v) or 100 end
})
TweenSection:Slider({
	Title = "Orbit Speed",
	Value = { Min = 100, Max = 1200, Default = 650 },
	Callback = function(v) TweenCfg.OrbitSpeed = tonumber(v) or 650 end
})
TweenSection:Slider({
	Title = "Orbit Radius",
	Value = { Min = 0, Max = 150, Default = 45 },
	Callback = function(v) TweenCfg.OrbitRadius = tonumber(v) or 45 end
})
TweenSection:Slider({
	Title = "Max Speed Cap",
	Value = { Min = 100, Max = 1500, Default = 900 },
	Callback = function(v) TweenCfg.MaxSpeed = tonumber(v) or 900 end
})
TweenSection:Slider({
	Title = "Hit Distance",
	Value = { Min = 50, Max = 400, Default = 150 },
	Callback = function(v) TweenCfg.HitDistance = tonumber(v) or 150 end
})
TweenSection:Slider({
	Title = "Hit Cooldown (s)",
	Value = { Min = 0.1, Max = 2, Default = 0.9, Step = 0.05 },
	Callback = function(v) TweenCfg.HitCooldown = tonumber(v) or 0.9 end
})
TweenSection:Toggle({
	Title = "Noclip",
	Default = true,
	Callback = function(v) TweenCfg.NoClip = v; if not v then restoreCollisions() end end
})
TweenSection:Toggle({
	Title = "Use M1 Click",
	Default = true,
	Callback = function(v) TweenCfg.UseM1Click = v end
})
TweenSection:Toggle({
	Title = "Auto Reload / Refill (built-in)",
	Desc = "Tween Farm handles refill (go to station on 0/3) and reload (1/3-2/3) automatically.",
	Default = true,
	Callback = function(v)
		TweenCfg.AutoReloadRefill = v
		if not v then state.refillMode = false end
		log("Tween Farm Auto Reload/Refill:", v)
	end
})

local FastFarmLocked = MainTab:Section({ Title = "Fast Farm (Ripper)", Opened = false })
local fastFarmLockedPara = FastFarmLocked:Paragraph({
	Title = "Locked",
	Desc = "Enter the premium key in Settings to unlock Fast Farm."
})

local function buildFastFarmPremium()
	if not premiumBuilt then return end
	pcall(function() if fastFarmLockedPara and fastFarmLockedPara.Destroy then fastFarmLockedPara:Destroy() end end)
	FastFarmLocked:Toggle({
		Title = "Enable Fast Farm",
		Desc = "Move titan napes to target (Fake_Head / above player)",
		Default = false,
		Callback = function(v)
			state.running.fastFarm = v
			if not v then cleanupFarmNapes() end
			log("Fast Farm:", v)
		end
	})
	FastFarmLocked:Toggle({
		Title = "Use Fake_Head",
		Default = true,
		Callback = function(v) FarmCfg.UseFakeHead = v end
	})
	FastFarmLocked:Toggle({
		Title = "Fallback Above Player",
		Default = true,
		Callback = function(v) FarmCfg.FollowPlayerIfNoFakeHead = v end
	})
	FastFarmLocked:Slider({
		Title = "Nape Size",
		Value = { Min = 100, Max = 10000, Default = 10000 },
		Callback = function(v)
			local n = tonumber(v) or 10000
			FarmCfg.NapeSize = Vector3.new(n,n,n)
		end
	})
end

-- ========== COMBAT ==========
local ReloadSection = CombatTab:Section({ Title = "Auto Reload / Refill", Opened = true })
ReloadSection:Toggle({
	Title = "Enable Auto Reload/Refill (standalone)",
	Desc = "Use when Tween Farm is OFF. 0/3 refill, 1/3-2/3 reload (when broken).",
	Default = false,
	Callback = function(v)
		if v and state.running.tweenFarm and TweenCfg.AutoReloadRefill then
			state.running.reload = false
			WindUI:Notify({
				Title = "Auto Reload/Refill",
				Content = "Auto reload/refill is already ON inside Tween Farm. Turn it off there first if you want standalone control.",
				Duration = 5
			})
			log("standalone Auto Reload blocked: Tween Farm already handles reload/refill")
			return
		end
		state.running.reload = v
		log("Auto Reload:", v)
	end
})
ReloadSection:Toggle({
	Title = "Auto Refill Supplies (Gas/Supplies)",
	Desc = "Periodically sends supply refill remotes (can reset blade sets in some cases). Keep OFF for normal blade reload.",
	Default = false,
	Callback = function(v) ReloadCfg.AutoRefill = v end
})
ReloadSection:Button({
	Title = "Reload Now",
	Desc = "Force one reload/refill attempt",
	Callback = function() performReload(true) end
})
ReloadSection:Button({
	Title = "Refill Supplies Now",
	Callback = function() pcall(doSupplyRefill); log("manual supply refill sent") end
})

local CombatSection = CombatTab:Section({ Title = "Attack / Hit (free.luau style)", Opened = true })
CombatSection:Paragraph({
	Title = "Tween Farm Hit",
	Desc = "Tween Farm now uses free.luau style: M1/click + Slash + Register (random factor) + Slash. Adjust cooldown/distance in Main tab."
})
CombatSection:Toggle({
	Title = "Use M1 Click",
	Default = true,
	Callback = function(v) TweenCfg.UseM1Click = v end
})

-- ========== AUTOMATION ==========
local RetrySection = AutomationTab:Section({ Title = "Auto Retry / Mission End", Opened = true })
local retryLockedPara = RetrySection:Paragraph({
	Title = "Locked",
	Desc = "Enter the premium key in Settings to unlock Auto Retry."
})
local function buildRetryPremium()
	if not premiumBuilt then return end
	pcall(function() if retryLockedPara and retryLockedPara.Destroy then retryLockedPara:Destroy() end end)
	RetrySection:Toggle({
		Title = "Auto Retry (Rewards Screen)",
		Desc = "Detect Rewards screen and click Retry",
		Default = false,
		Callback = function(v)
			state.running.retry = v; RetryCfg.Enabled = v
			log("Auto Retry:", v)
		end
	})
	RetrySection:Slider({
		Title = "Retry Delay (s)",
		Value = { Min = 0.1, Max = 5, Default = 1, Step = 0.1 },
		Callback = function(v) RetryCfg.RetryDelay = tonumber(v) or 1 end
	})
	RetrySection:Toggle({
		Title = "Use Retry Remote (extra)",
		Default = false,
		Callback = function(v) RetryCfg.UseRetryRemote = v end
	})
end

local SkipSection = AutomationTab:Section({ Title = "Auto Skip / Chests", Opened = true })
SkipSection:Toggle({
	Title = "Auto Skip / Chest Claim",
	Desc = "Presses Skip/Interact and can claim reward chests (from AOTR refs)",
	Default = false,
	Callback = function(v) state.running.autoSkip = v; AutoSkipCfg.Enabled = v; log("Auto Skip:", v) end
})
SkipSection:Toggle({
	Title = "Open Reward Chests (Free/Premium)",
	Default = false,
	Callback = function(v) AutoSkipCfg.OpenChests = v end
})
SkipSection:Slider({
	Title = "Skip Check Interval (s)",
	Value = { Min = 0.2, Max = 5, Default = 1, Step = 0.1 },
	Callback = function(v) AutoSkipCfg.CheckInterval = tonumber(v) or 1 end
})

-- ========== SAFETY ==========
local SafetySection = SafetyTab:Section({ Title = "Anti-Grab / Escape", Opened = true })
local safetyLockedPara = SafetySection:Paragraph({
	Title = "Locked",
	Desc = "Enter the premium key in Settings to unlock Anti-Grab/Escape."
})
local function buildSafetyPremium()
	if not premiumBuilt then return end
	pcall(function() if safetyLockedPara and safetyLockedPara.Destroy then safetyLockedPara:Destroy() end end)
	SafetySection:Toggle({
		Title = "Anti-Grab / Auto Escape",
		Desc = "Presses AOTR grab prompt keys + cleanup",
		Default = false,
		Callback = function(v)
			SafetyCfg.AntiGrab = v
			log("Anti-Grab:", v)
		end
	})
	SafetySection:Button({
		Title = "Escape Now",
		Callback = function() doEscape("manual") end
	})
end

local UnstuckSection = SafetyTab:Section({ Title = "Movement Safety", Opened = true })
UnstuckSection:Toggle({
	Title = "Anti-AFK",
	Default = true,
	Callback = function(v) SafetyCfg.AntiAFK = v; if v then setupAntiAfk() end end
})
local unstuckLockedPara = UnstuckSection:Paragraph({
	Title = "Premium Locked",
	Desc = "Unlock key in Settings for Auto Unstuck."
})
local function buildUnstuckPremium()
	if not premiumBuilt then return end
	pcall(function() if unstuckLockedPara and unstuckLockedPara.Destroy then unstuckLockedPara:Destroy() end end)
	UnstuckSection:Toggle({
		Title = "Auto Unstuck",
		Default = false,
		Callback = function(v) SafetyCfg.AutoUnstuck = v end
	})
	UnstuckSection:Slider({
		Title = "Stuck Seconds",
		Value = { Min = 2, Max = 15, Default = 4, Step = 0.5 },
		Callback = function(v) SafetyCfg.StuckSeconds = tonumber(v) or 4 end
	})
	UnstuckSection:Button({
		Title = "Unstuck Now",
		Callback = function() doUnstuck("manual") end
	})
end

-- ========== SETTINGS / PREMIUM KEY ==========
-- Premium gate disabled for testing (all features unlocked)
pcall(function()
	buildFastFarmPremium()
	buildRetryPremium()
	buildSafetyPremium()
	buildUnstuckPremium()
end)

local WebhookSection = SettingsTab:Section({ Title = "Webhook Logs", Opened = false })
WebhookSection:Input({
	Title = "Discord Webhook URL",
	Desc = "Optional: send [AZ-AOTR] logs to a Discord webhook",
	Placeholder = "https://discord.com/api/webhooks/...",
	Callback = function(v) WebhookCfg.URL = tostring(v or "") end
})
WebhookSection:Toggle({
	Title = "Enable Webhook Logs",
	Default = false,
	Callback = function(v) WebhookCfg.Enabled = v; if v then log("Webhook logs enabled") end end
})
WebhookSection:Button({
	Title = "Test Webhook",
	Callback = function() sendWebhook("[AZ-AOTR] webhook test") end
})
WebhookSection:Button({
	Title = "Copy Logs",
	Desc = "Copies recent logs to clipboard (setclipboard)",
	Callback = function()
		local text = table.concat(LogBuffer, "\n")
		if text == "" then text = "[AZ-AOTR] no logs yet" end
		local clip = setclipboard or toclipboard
		if clip then
			pcall(clip, text)
			WindUI:Notify({Title="AZ-AOTR",Content="Logs copied to clipboard",Duration=3})
		else
			WindUI:Notify({Title="AZ-AOTR",Content="No clipboard function found",Duration=3})
		end
	end
})
WebhookSection:Button({
	Title = "Clear Logs",
	Callback = function() table.clear(LogBuffer); WindUI:Notify({Title="AZ-AOTR",Content="Logs cleared",Duration=2}) end
})

local ConfigSection = SettingsTab:Section({ Title = "Config / Controls", Opened = true })
ConfigSection:Paragraph({
	Title = "Config",
	Desc = "WindUI config folder: AZ-AOTR. (Save/Load depends on WindUI config system.)"
})
ConfigSection:Button({
	Title = "Stop All / Cleanup",
	Desc = "Stops farm, reload, retry, skip and cleans napes cache",
	Callback = function()
		state.running.fastFarm=false; state.running.reload=false; state.running.retry=false; state.running.tweenFarm=false; state.running.autoSkip=false
		SafetyCfg.AntiGrab=false; SafetyCfg.AutoUnstuck=false
		cleanupFarmNapes(); cleanupTweenFarm()
		log("Stopped all")
	end
})
ConfigSection:Button({
	Title = "Destroy UI",
	Callback = function()
		if type(_G.AOTR_GUI_Stop) == "function" then pcall(_G.AOTR_GUI_Stop) end
		pcall(function() WindUI:Destroy() end)
	end
})

WindUI:Notify({ Title = "AZ-AOTR", Content = "GUI loaded v2026-06-27p (tween farm has built-in reload/refill, all unlocked)", Duration = 4 })
log("GUI loaded v2026-06-27p (tween farm has built-in reload/refill, all unlocked)")
