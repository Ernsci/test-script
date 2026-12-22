--[[
	AZ-AOTR test scripts :: stop/cleanup
	Run this to stop running test scripts before loading another one.
]]

print("[AOTR-Stop] stopping...")

local function safe(name, fn)
	local ok, err = pcall(fn)
	if ok then
		print("[AOTR-Stop] ok:", name)
	else
		warn("[AOTR-Stop] err:", name, err)
	end
end

-- Stop loops
safe("AOTR_AUTO_RELOAD=false", function() _G.AOTR_AUTO_RELOAD = false end)
safe("AOTR_AUTO_REFILL=false", function() _G.AOTR_AUTO_REFILL = false end)
safe("__AOTR_AUTO_RELOAD_RUNNING=false", function() _G.__AOTR_AUTO_RELOAD_RUNNING = false end)

safe("AOTR_TWEEN_FARM=false", function() _G.AOTR_TWEEN_FARM = false end)
safe("__AOTR_TWEEN_FARM_RUNNING=false", function() _G.__AOTR_TWEEN_FARM_RUNNING = false end)

safe("AOTR_TweenFarmStop()", function()
	if type(_G.AOTR_TweenFarmStop) == "function" then
		_G.AOTR_TweenFarmStop()
	end
end)

-- Fast farm
safe("AOTR_FAST_FARM=false", function() _G.AOTR_FAST_FARM = false end)
safe("__AOTR_FAST_FARM_RUNNING=false", function() _G.__AOTR_FAST_FARM_RUNNING = false end)
safe("AOTR_FastFarmStop()", function()
	if type(_G.AOTR_FastFarmStop) == "function" then
		_G.AOTR_FastFarmStop()
	end
end)

-- Auto retry / mission
safe("AOTR_AUTO_RETRY=false", function() _G.AOTR_AUTO_RETRY = false end)
safe("__AOTR_AUTO_RETRY_RUNNING=false", function() _G.__AOTR_AUTO_RETRY_RUNNING = false end)

-- Safety / misc
safe("AOTR_SAFETY=false", function() _G.AOTR_SAFETY = false end)
safe("AOTR_ANTIGRAB=false", function() _G.AOTR_ANTIGRAB = false end)
safe("__AOTR_SAFETY_RUNNING=false", function() _G.__AOTR_SAFETY_RUNNING = false end)

-- GUI
safe("AOTR_GUI_Stop()", function() if type(_G.AOTR_GUI_Stop) == "function" then _G.AOTR_GUI_Stop() end end)
safe("__AOTR_GUI_RUNNING=false", function() _G.__AOTR_GUI_RUNNING = false end)

-- Cleanup movers
safe("cleanup movers", function()
	local Players = game:GetService("Players")
	local lp = Players.LocalPlayer
	local char = lp and lp.Character
	local root = char and char:FindFirstChild("HumanoidRootPart")
	for _, parent in ipairs({ root, char }) do
		if parent then
			for _, obj in ipairs(parent:GetChildren()) do
				if obj.Name == "AOTR_TweenBP" or obj.Name == "AOTR_TweenBV" then
					pcall(function() obj:Destroy() end)
				end
			end
		end
	end
end)

-- Restore collisions if backup exists
safe("restore collisions", function()
	local backup = _G.__AOTR_TWEEN_COLLISION_BACKUP
	if type(backup) == "table" then
		for part, canCollide in pairs(backup) do
			if part and part.Parent then
				pcall(function() part.CanCollide = canCollide end)
			end
		end
		table.clear(backup)
	end
end)

print("[AOTR-Stop] done. You can load another script now.")
