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
-- Tween Farm
-- =========================
local TweenCfg = {
	HeightAboveNape = 250,
	BackOffset = 0, -- positive = behind nape (relative to nape look)
	TweenStyle = "Slow", -- VerySlow/Slow/Medium/Fast
	TweenSpeedVerySlow = 45,
	TweenSpeedSlow = 70,
	TweenSpeedMedium = 120,
	TweenSpeedFast = 180,
	MovementMode = "BodyVelocity", -- BodyVelocity (reference) / CFrame (smooth)
	NoClip = true,
	AttackMode = "All",
	HitCooldown = 0.35,
	HitDistance = 180,
	DamageFactor = 1.0,
	UseM1Click = true,
	RetargetSeconds = 0.15,
	AutoUnstuck = true,
	StuckSeconds = 1.25,
	StuckMoveDistance = 2,
}
local tweenState = { target=nil, lastScan=0, lastHit=0, lastNoTargetLog=0, lastPos=nil, lastMovedAt=now(), bv=nil, bp=nil, collisionBackup=_G.__AOTR_TWEEN_COLLISION_BACKUP or {} }
_G.__AOTR_TWEEN_COLLISION_BACKUP = tweenState.collisionBackup

local function restoreCollisions() for part,can in pairs(tweenState.collisionBackup) do if part and part.Parent then pcall(function() part.CanCollide=can end) end end table.clear(tweenState.collisionBackup) end
local function disableCollisions(c) c=c or getChar(); if not c then return end for _,part in ipairs(c:GetDescendants()) do if part:IsA("BasePart") then if tweenState.collisionBackup[part]==nil then tweenState.collisionBackup[part]=part.CanCollide==true end pcall(function() part.CanCollide=false end) end end end
local function cleanupTweenBV()
	pcall(function() if tweenState.bv then tweenState.bv:Destroy() end end)
	pcall(function() if tweenState.bp then tweenState.bp:Destroy() end end)
	tweenState.bv=nil; tweenState.bp=nil
end
local function ensureTweenBV(r)
	if not r or not r.Parent then return nil,nil end
	if not tweenState.bp or not tweenState.bp.Parent then
		local bp = Instance.new("BodyPosition")
		bp.MaxForce = Vector3.new(0, math.huge, 0)
		bp.D = 1000
		bp.P = 1000
		bp.Name = "BP"
		bp.Parent = r
		tweenState.bp = bp
	end
	if not tweenState.bv or not tweenState.bv.Parent then
		local bv = r:FindFirstChildOfClass("BodyVelocity") or Instance.new("BodyVelocity")
		bv.MaxForce = Vector3.new(5500, 5500, 5500)
		bv.P = 1250
		bv.Name = "BV"
		bv.Parent = r
		tweenState.bv = bv
	end
	return tweenState.bv, tweenState.bp
end
local function cleanupTweenFarm() cleanupTweenBV(); restoreCollisions(); tweenState.target=nil; tweenState.lastPos=nil; tweenState.lastMovedAt=now() end

local function findNape(model)
	if not model or not model.Parent then return nil end
	local hitboxes=model:FindFirstChild("Hitboxes")
	if hitboxes then
		local hit=hitboxes:FindFirstChild("Hit")
		local n=(hit and hit:FindFirstChild("Nape")) or hitboxes:FindFirstChild("Nape")
		if n and n:IsA("BasePart") then return n end
	end
	local n=model:FindFirstChild("Nape", true)
	if n and n:IsA("BasePart") then return n end
	return nil
end
local function titanAlive(model,nape)
	if not model or not model.Parent then return false end
	if nape and (not nape.Parent or not nape:IsDescendantOf(model)) then return false end
	local h=model:FindFirstChildOfClass("Humanoid")
	if h and h.Health<=0 then return false end
	return true
end
local function collectTitans()
	local models,seen={},{}
	local function addFolder(folder)
		if not folder then return end
		for _,child in ipairs(folder:GetChildren()) do
			if child:IsA("Model") and not seen[child] then
				seen[child]=true
				table.insert(models,child)
			end
		end
	end
	addFolder(Workspace:FindFirstChild("Titans"))
	return models
end
local function getTitanTarget(model)
	-- Prior script prioritized Attack_Titan's Marker target; fall back to nape.
	if model and model.Name == "Attack_Titan" then
		local marker = model:FindFirstChild("Marker")
		if marker then
			local t = marker:FindFirstChild("Text")
			if t and t:IsA("BasePart") then return t, true end
			if t and t:IsA("Model") then return t.PrimaryPart or t:FindFirstChildWhichIsA("BasePart", true), true end
		end
	end
	return findNape(model), false
end
local function pickTarget()
	local r=getRoot(); local best,bestDist=nil,math.huge
	for _,m in ipairs(collectTitans()) do
		local n,isAttack = getTitanTarget(m)
		if n and titanAlive(m,n) then
			local d=r and (n.Position-r.Position).Magnitude or math.huge
			-- prioritize Attack_Titan
			local score = d - (isAttack and 100000 or 0)
			if score < bestDist then bestDist=score; best={model=m,nape=n,dist=d,isAttack=isAttack} end
		end
	end
	return best
end
local function getTweenSpeed()
	local style = tostring(TweenCfg.TweenStyle or "Slow")
	if style == "VerySlow" then return TweenCfg.TweenSpeedVerySlow end
	if style == "Medium" then return TweenCfg.TweenSpeedMedium end
	if style == "Fast" then return TweenCfg.TweenSpeedFast end
	return TweenCfg.TweenSpeedSlow
end
local function desiredNapeCFrame(nape)
	local napePos = nape.Position
	local back = tonumber(TweenCfg.BackOffset) or 0
	local offset = Vector3.new(0, tonumber(TweenCfg.HeightAboveNape) or 45, 0)
	if back ~= 0 then
		-- behind nape relative to nape facing direction
		offset += (-nape.CFrame.LookVector * back)
	end
	local desired = napePos + offset
	return desired, napePos
end
local function moveAboveNape(target,dt)
	local c=getChar(); local r=getRoot(c); local h=getHum(c)
	if not c or not r or not h or h.Health<=0 or not target or not target.nape or not target.nape.Parent then return false end
	local desired,napePos = desiredNapeCFrame(target.nape)
	local dist=(desired-r.Position).Magnitude

	if tostring(TweenCfg.MovementMode) == "BodyVelocity" then
		local bv,bp = ensureTweenBV(r)
		if bp then
			bp.MaxForce = Vector3.new(0, math.huge, 0)
			bp.Position = Vector3.new(r.Position.X, napePos.Y + (tonumber(TweenCfg.HeightAboveNape) or 250), r.Position.Z)
		end
		if bv then
			bv.MaxForce = Vector3.new(5500, 5500, 5500)
			local dir = (desired - r.Position)
			local mag = dir.Magnitude
			if mag > 1 then
				bv.Velocity = dir.Unit * math.clamp(mag * 10, 0, getTweenSpeed() + 120)
			else
				bv.Velocity = Vector3.zero
			end
		end
	else
		cleanupTweenBV()
		local speed=getTweenSpeed()
		local dtt = math.clamp(dt or 0.03, 0.01, 0.08)
		local alpha = math.clamp(dtt * (speed / math.max(dist, 12)), 0.02, 0.35)
		local nextPos = (dist > 0.15) and r.Position:Lerp(desired, alpha) or desired
		local lookAt = CFrame.lookAt(nextPos, napePos)
		r.CFrame = r.CFrame:Lerp(lookAt, math.clamp(dtt * 8, 0.05, 0.45))
		r.AssemblyLinearVelocity = Vector3.zero
		r.AssemblyAngularVelocity = Vector3.zero
	end

	if TweenCfg.NoClip then disableCollisions(c) end

	-- tween-side unstuck (light)
	if TweenCfg.AutoUnstuck then
		local pos = r.Position
		if not tweenState.lastPos then tweenState.lastPos=pos; tweenState.lastMovedAt=now()
		else
			local moved=(pos-tweenState.lastPos).Magnitude
			if moved >= (tonumber(TweenCfg.StuckMoveDistance) or 2) then
				tweenState.lastPos=pos; tweenState.lastMovedAt=now()
			elseif (now()-(tweenState.lastMovedAt or now())) >= (tonumber(TweenCfg.StuckSeconds) or 1.25) then
				pcall(function() r.CFrame = r.CFrame + Vector3.new(0,25,0); r.AssemblyLinearVelocity=Vector3.zero end)
				tweenState.lastPos=r.Position; tweenState.lastMovedAt=now()
				log("tween unstuck")
			end
		end
	end
	return true, dist
end
local function simulateM1Click()
	local c=getChar(); local tool=c and c:FindFirstChildOfClass("Tool")
	if tool then pcall(function() tool:Activate() end) end
	pcall(function()
		VIM:SendMouseButtonEvent(0,0,0,true,game,0)
		task.delay(0.03, function()
			pcall(function() VIM:SendMouseButtonEvent(0,0,0,false,game,0) end)
		end)
	end)
end
local function doHit(nape)
	resolveRemotes(); local mode=TweenCfg.AttackMode; local did=false
	local function doRegister()
		if not (nape and nape.Parent) then return false end
		post("Attacks","Slash",true)
		local factor=math.clamp(tonumber(TweenCfg.DamageFactor) or 1,0.1,1)
		local ok=post("Hitboxes","Register",nape,factor)
		post("Attacks","Slash",false)
		return ok ~= false
	end
	-- fewer redundant calls for reliability
	if mode=="M1" then did = post("Attacks","M1") or did
	elseif mode=="SlashRelease" then did = post("Attacks","Slash_Release") or did
	elseif mode=="Register" then did = doRegister() or did
	elseif mode=="Both" then
		did = post("Attacks","M1") or did
		did = post("Attacks","Slash_Release") or did
	else -- All (default)
		did = post("Attacks","M1") or did
		did = doRegister() or did
	end
	if TweenCfg.UseM1Click then pcall(simulateM1Click); did=true end
	return did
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
local ReloadCfg = { AutoReload=true, AutoRefill=false, ReloadCooldown=1.0, RefillCooldown=2.0, MoveToStation=false, UseStationReload=true, StationKeywords={"refill","supply","supplies","station","gastank","gas tank","horse","resupply","depot"}, StationPartKeywords={"refill","gastank","supplystation"} }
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
local function collectStations()
	local stations,seen={},{}; local r=getRoot()
	for _,obj in ipairs(Workspace:GetDescendants()) do
		if obj:IsA("ProximityPrompt") then
			local hay=string.lower(obj.Name.." "..tostring(obj.ActionText).." "..tostring(obj.ObjectText))
			local match=false; for _,kw in ipairs(ReloadCfg.StationKeywords) do if string.find(hay,kw,1,true) then match=true break end end
			if match then local parent=obj.Parent; local pos,part
				if parent and parent:IsA("BasePart") then pos=parent.Position; part=parent elseif parent and parent:IsA("Model") then pos=parent:GetPivot().Position; part=parent.PrimaryPart or parent:FindFirstChildWhichIsA("BasePart",true) end
				if pos then local key=tostring(part or obj)..math.floor(pos.X)..math.floor(pos.Z); if not seen[key] then seen[key]=true; table.insert(stations,{prompt=obj,part=part,position=pos,distance=r and (pos-r.Position).Magnitude or math.huge}) end end
			end
		end
	end
	return stations
end
local function pickStation() local s=collectStations(); if #s==0 then return nil end; local best=s[1]; for i=2,#s do if s[i].distance<best.distance then best=s[i] end end; return best end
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
local function getConstraintParts(d)
	local p0,p1
	pcall(function() p0 = d.Part0 end)
	pcall(function() p1 = d.Part1 end)
	if p0 or p1 then return p0,p1 end
	local a0,a1
	pcall(function() a0 = d.Attachment0 end)
	pcall(function() a1 = d.Attachment1 end)
	pcall(function() p0 = a0 and a0.Parent end)
	pcall(function() p1 = a1 and a1.Parent end)
	return p0,p1
end

local function isGrabbed()
	local c=getChar(); local h=getHum(c); local r=getRoot(c); if not c or not h or not r then return false,"no-char" end
	local titans=Workspace:FindFirstChild("Titans")
	-- any external weld/constraint connecting root to outside character
	for _,d in ipairs(r:GetChildren()) do
		if d:IsA("WeldConstraint") or d:IsA("Weld") or d:IsA("Motor6D") or d:IsA("BallSocketConstraint") or d:IsA("HingeConstraint") then
			local p0,p1 = getConstraintParts(d)
			local other=((p0==r and p1) or (p1==r and p0) or nil)
			if other and not other:IsDescendantOf(c) then
				if titans and other:IsDescendantOf(titans) then return true,"weld-to-titan" end
				local n=string.lower(d.Name.." "..other.Name)
				if string.find(n,"grab",1,true) or string.find(n,"hand",1,true) or string.find(n,"hold",1,true) then return true,"grab-weld" end
				return true,"external-weld:"..other.Name
			end
		end
	end
	if h.Sit==true and (h:GetState()==Enum.HumanoidStateType.Physics or h:GetState()==Enum.HumanoidStateType.Seated) then
		return true,"sit-physics"
	end
	if h.PlatformStand == true then return true,"platformstand" end
	return false,"none"
end
local function breakGrabConstraints()
	local c=getChar(); local r=getRoot(c); if not c or not r then return 0 end
	local titans=Workspace:FindFirstChild("Titans"); local removed=0
	for _,d in ipairs(c:GetDescendants()) do
		if d:IsA("WeldConstraint") or d:IsA("Weld") or d:IsA("Motor6D") or d:IsA("BallSocketConstraint") or d:IsA("HingeConstraint") or d:IsA("AlignPosition") or d:IsA("AlignOrientation") or d:IsA("LinearVelocity") then
			local n=string.lower(d.Name)
			local should = string.find(n,"grab",1,true) or string.find(n,"hold",1,true) or string.find(n,"capture",1,true)
			local p0,p1
			if d:IsA("WeldConstraint") or d:IsA("Weld") or d:IsA("Motor6D") or d:IsA("BallSocketConstraint") or d:IsA("HingeConstraint") then
				p0,p1 = getConstraintParts(d)
			end
			local other = (p0 == r and p1) or (p1 == r and p0) or nil
			-- don't break normal rig joints/constraints inside character
			local internalRig = (p0 and p1 and p0:IsDescendantOf(c) and p1:IsDescendantOf(c))
			if internalRig then
				should = string.find(n,"grab",1,true) or string.find(n,"hold",1,true) or string.find(n,"capture",1,true)
			else
				if other and not other:IsDescendantOf(c) then
					should = true
				end
				if titans and other and other:IsDescendantOf(titans) then
					should = true
				end
				if other and (string.find(string.lower(other.Name),"hand",1,true) or string.find(string.lower(other.Name),"grab",1,true)) then
					should = true
				end
			end
			if should then pcall(function() d:Destroy() end) removed+=1 end
		end
		-- also remove body movers/forces injected during grab
		if d:IsA("BodyVelocity") or d:IsA("BodyPosition") or d:IsA("BodyGyro") or d:IsA("LinearVelocity") then
			if d.Name ~= "AOTR_TweenBP" and d.Name ~= "AOTR_TweenBV" then
				pcall(function() d:Destroy() end) removed+=1
			end
		end
	end
	return removed
end
local function pressEscapePrompts()
	-- AOTR grab escape prompts appear under Interface.Buttons (key name/button)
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
			end
		end
	end
	return pressed
end

local function doEscape(reason)
	if (now()-state.lastEscape) < 0.2 then return end; state.lastEscape=now()
	local c=getChar(); local h=getHum(c); local r=getRoot(c)

	local pressed = pressEscapePrompts()
	log("escape", tostring(reason), "pressedPrompts=", pressed)

	if not c or not h or not r then return end
	pcall(function() h.Sit=false; h.PlatformStand=false; h.AutoRotate=true; h.Jump=true end)
	pcall(function() h:ChangeState(Enum.HumanoidStateType.GettingUp) end)
	pcall(function() h:ChangeState(Enum.HumanoidStateType.Running) end)

	local removed = breakGrabConstraints()

	-- if still stuck to titan model, move character back to workspace
	pcall(function() if c.Parent ~= Workspace and LP and c.Parent ~= nil then c.Parent = Workspace end end)

	pcall(function()
		r.AssemblyLinearVelocity = Vector3.zero
		r.AssemblyAngularVelocity = Vector3.zero
		r.CFrame = r.CFrame + Vector3.new(0, 12, 0)
	end)

	-- repeat prompt press + cleanup briefly (grab can persist)
	task.spawn(function()
		for _=1,8 do
			pressEscapePrompts()
			local cc=getChar(); local hh=getHum(cc); local rr=getRoot(cc)
			if cc and hh then pcall(function() hh.Sit=false; hh.PlatformStand=false; hh:ChangeState(Enum.HumanoidStateType.GettingUp) end) end
			breakGrabConstraints()
			if rr then pcall(function() rr.AssemblyLinearVelocity = Vector3.new(0,20,0) end) end
			task.wait(0.08)
		end
	end)

	log("escape done. removed=", removed)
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
						end
					elseif not tweenState.target.nape or not tweenState.target.nape.Parent then
						tweenState.target.nape = findNape(tweenState.target.model)
					end
					local target=tweenState.target
					if target and target.nape and target.nape.Parent then
						local _, distToDesired = moveAboveNape(target, dt)
						local dist = distToDesired or (target.nape.Position-r.Position).Magnitude
						local napeDist = (target.nape.Position-r.Position).Magnitude
						local canHit = (dist <= (tonumber(TweenCfg.HitDistance) or 140)) or (napeDist <= (tonumber(TweenCfg.HitDistance) or 140))
						local hitCd = tonumber(TweenCfg.HitCooldown) or 0.35
						if target.isAttack then hitCd = math.min(hitCd, 0.35) end
						if canHit and (now()-tweenState.lastHit) >= hitCd then
							tweenState.lastHit=now()
							local did=doHit(target.nape)
							log("tween hit", tostring(did), "dist=", string.format("%.1f",dist), "napeDist=", string.format("%.1f",napeDist), "target=", target.model.Name, target.isAttack and "(Attack_Titan)" or "")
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
			-- Reload/refill (runs when Auto Reload toggle is on, or when Tween Farm is on)
			if state.running.reload or state.running.tweenFarm then
				local setsNow,maxNow = getBladeSetCount()
				if setsNow ~= nil then
					local key = tostring(setsNow).."/"..tostring(maxNow)
					if state.lastSeenSetsKey ~= key then
						log("SETS", tostring(state.lastSeenSetsKey or "nil"), "->", key)
						state.lastSeenSetsKey = key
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
						performReload(false)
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
			local h=getHum(); local r=getRoot()
			if SafetyCfg.AntiGrab then
				local ui=getUI(); local buttons=ui and ui:FindFirstChild("Buttons")
				if buttons and #buttons:GetChildren() > 0 then
					doEscape("escape-prompt")
				else
					local grabbed,reason=isGrabbed(); if grabbed then doEscape(reason) end
				end
			end
			if SafetyCfg.AutoUnstuck and r and h and h.Health>0 then
				local pos=r.Position
				if not state.lastPos then state.lastPos=pos; state.lastMovedAt=now()
				else local moved=(pos-state.lastPos).Magnitude; if moved>=SafetyCfg.StuckMoveDistance then state.lastPos=pos; state.lastMovedAt=now() elseif (now()-state.lastMovedAt)>=SafetyCfg.StuckSeconds then doUnstuck("no-movement"); state.lastPos=r.Position; state.lastMovedAt=now() end end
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
local premiumUnlocked = false
local premiumBuilt = false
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
local TweenSection = MainTab:Section({ Title = "Tween Farm", Opened = true })
TweenSection:Toggle({
	Title = "Enable Tween Farm",
	Desc = "Tween above nearest titan nape and auto hit",
	Default = false,
	Callback = function(v)
		state.running.tweenFarm = v
		if not v then cleanupTweenFarm() end
		log("Tween Farm:", v)
	end
})
TweenSection:Dropdown({
	Title = "Movement Mode",
	Desc = "BodyVelocity (reference) or CFrame (smooth)",
	Values = { "BodyVelocity", "CFrame" },
	Value = "BodyVelocity",
	Callback = function(v)
		local val=v; if type(v)=="table" then val=v[1] or v.Value or "BodyVelocity" end
		TweenCfg.MovementMode = tostring(val)
		if TweenCfg.MovementMode ~= "BodyVelocity" then cleanupTweenBV() end
	end
})
TweenSection:Dropdown({
	Title = "Tween Style",
	Desc = "Movement speed preset",
	Values = { "VerySlow", "Slow", "Medium", "Fast" },
	Value = "Slow",
	Callback = function(v)
		local val = v
		if type(v) == "table" then val = v[1] or v.Value or "Slow" end
		TweenCfg.TweenStyle = tostring(val)
		_G.AOTR_TWEEN_STYLE = TweenCfg.TweenStyle
	end
})
TweenSection:Slider({
	Title = "Height Above Nape",
	Value = { Min = 10, Max = 400, Default = 250 },
	Callback = function(v) TweenCfg.HeightAboveNape = tonumber(v) or 250 end
})
TweenSection:Slider({
	Title = "Back Offset (behind nape)",
	Value = { Min = 0, Max = 60, Default = 0 },
	Callback = function(v) TweenCfg.BackOffset = tonumber(v) or 0 end
})
TweenSection:Slider({
	Title = "Tween Speed (Slow)",
	Value = { Min = 20, Max = 200, Default = 70 },
	Callback = function(v) TweenCfg.TweenSpeedSlow = tonumber(v) or 70 end
})
TweenSection:Slider({
	Title = "Tween Speed (Fast)",
	Value = { Min = 60, Max = 350, Default = 180 },
	Callback = function(v) TweenCfg.TweenSpeedFast = tonumber(v) or 180 end
})
TweenSection:Slider({
	Title = "Retarget Speed (s)",
	Value = { Min = 0.05, Max = 1, Default = 0.15, Step = 0.05 },
	Callback = function(v) TweenCfg.RetargetSeconds = tonumber(v) or 0.15 end
})
TweenSection:Toggle({
	Title = "Noclip",
	Default = true,
	Callback = function(v) TweenCfg.NoClip = v; if not v then restoreCollisions() end end
})
TweenSection:Toggle({
	Title = "Tween Auto-Unstuck",
	Default = true,
	Callback = function(v) TweenCfg.AutoUnstuck = v end
})

local FastFarmLocked = MainTab:Section({ Title = "Fast Farm (Ripper) [Premium]", Opened = false })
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
	Title = "Enable Auto Reload/Refill",
	Desc = "0/3 refill, 1/3-2/3 reload (when broken)",
	Default = false,
	Callback = function(v) state.running.reload = v; log("Auto Reload:", v) end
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

local CombatSection = CombatTab:Section({ Title = "Attack / Hit", Opened = true })
CombatSection:Dropdown({
	Title = "Attack Mode (Tween Farm)",
	Desc = "How tween farm hits napes",
	Values = { "All", "M1", "SlashRelease", "Register", "Both" },
	Value = "All",
	Callback = function(v)
		local val=v; if type(v)=="table" then val=v[1] or v.Value or "All" end
		TweenCfg.AttackMode = tostring(val)
	end
})
CombatSection:Slider({
	Title = "Hit Cooldown (s)",
	Value = { Min = 0.1, Max = 2, Default = 0.45, Step = 0.05 },
	Callback = function(v) TweenCfg.HitCooldown = tonumber(v) or 0.45 end
})
CombatSection:Slider({
	Title = "Hit Distance",
	Value = { Min = 20, Max = 400, Default = 160 },
	Callback = function(v) TweenCfg.HitDistance = tonumber(v) or 160 end
})
CombatSection:Slider({
	Title = "Damage Factor",
	Value = { Min = 0.1, Max = 1, Default = 1, Step = 0.05 },
	Callback = function(v) TweenCfg.DamageFactor = tonumber(v) or 1 end
})
CombatSection:Toggle({
	Title = "Use M1 Click Fallback",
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
local PremiumLock = SettingsTab:Section({ Title = "Premium Key", Opened = true })
local premiumDesc = PremiumLock:Paragraph({
	Title = "Premium",
	Desc = "Enter key to unlock: Fast Farm (Ripper), Auto Retry, Anti-Grab/Escape, Auto Unstuck."
})
local keyValue = ""
local keyInput = PremiumLock:Input({
	Title = "Key",
	Desc = "Enter premium key",
	Placeholder = "key...",
	Callback = function(v) keyValue = tostring(v or "") end
})
local unlockBtn
unlockBtn = PremiumLock:Button({
	Title = "Unlock Premium",
	Callback = function()
		if premiumBuilt then return end
		if now() < premiumLockedUntil then
			local waitSec = math.ceil(premiumLockedUntil - now())
			WindUI:Notify({ Title = "AZ-AOTR", Content = "Too many attempts. Try again in " .. tostring(waitSec) .. "s", Duration = 3 })
			return
		end
		local entered = string.gsub(tostring(keyValue or ""), "^%s*(.-)%s*$", "%1")
		if entered == "" then
			WindUI:Notify({ Title = "AZ-AOTR", Content = "Enter a key first", Duration = 2 })
			return
		end
		if djb2(entered) == PREMIUM_KEY_HASH then
			premiumUnlocked = true
			premiumBuilt = true
			premiumAttempts = 0
			log("Premium unlocked")
			-- hide key UI
			pcall(function() if keyInput and keyInput.Destroy then keyInput:Destroy() end end)
			pcall(function() if unlockBtn and unlockBtn.Destroy then unlockBtn:Destroy() end end)
			pcall(function() if premiumDesc and premiumDesc.Destroy then premiumDesc:Destroy() end end)
			pcall(function() PremiumLock:Paragraph({ Title = "Premium Unlocked", Desc = "Premium features are now available in Main/Automation/Safety tabs." }) end)
			-- show premium features
			buildFastFarmPremium()
			buildRetryPremium()
			buildSafetyPremium()
			buildUnstuckPremium()
			WindUI:Notify({ Title = "AZ-AOTR", Content = "Premium unlocked. Features added.", Duration = 4 })
		else
			premiumAttempts += 1
			local delay = math.min(30, premiumAttempts * 2)
			premiumLockedUntil = now() + delay
			WindUI:Notify({ Title = "AZ-AOTR", Content = "Wrong key (" .. tostring(premiumAttempts) .. ") - wait " .. tostring(delay) .. "s", Duration = 3 })
		end
	end
})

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

WindUI:Notify({ Title = "AZ-AOTR", Content = "GUI loaded v2026-06-27h", Duration = 4 })
log("GUI loaded v2026-06-27h")
