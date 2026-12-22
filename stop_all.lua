--[[
	AZ-AOTR test scripts :: stop/cleanup
	Run this to stop running test scripts before loading another one.
]]

local stopped = {}

local function stopFlag(name)
	if _G[name] ~= nil then
		_G[name] = false
		table.insert(stopped, name .. "=false")
	end
end

local function stopFunc(name)
	local fn = _G[name]
	if type(fn) == "function" then
		local ok, err = pcall(fn)
		table.insert(stopped, name .. "() " .. (ok and "ok" or ("err:" .. tostring(err))))
	end
end

-- Tween farm
stopFlag("AOTR_TWEEN_FARM")
stopFunc("AOTR_TweenFarmStop")
stopFlag("__AOTR_TWEEN_FARM_RUNNING")

-- Auto reload/refill
stopFlag("AOTR_AUTO_RELOAD")
stopFlag("AOTR_AUTO_REFILL")
stopFlag("__AOTR_AUTO_RELOAD_RUNNING")

-- Generic cleanup for known mover names
local Players = game:GetService("Players")
local lp = Players.LocalPlayer
local char = lp and lp.Character
local root = char and char:FindFirstChild("HumanoidRootPart")

for _, parent in ipairs({ root, char }) do
	if parent then
		for _, name in ipairs({ "AOTR_TweenBP", "AOTR_TweenBV" }) do
			local obj = parent:FindFirstChild(name)
			if obj then
				pcall(function() obj:Destroy() end)
				table.insert(stopped, "destroyed " .. name)
			end
		end
	end
end

-- Restore collision if a script left noclip state in a known global backup
if type(_G.__AOTR_TWEEN_COLLISION_BACKUP) == "table" then
	for part, canCollide in pairs(_G.__AOTR_TWEEN_COLLISION_BACKUP) do
		if part and part.Parent then
			pcall(function() part.CanCollide = canCollide end)
		end
	end
	_G.__AOTR_TWEEN_COLLISION_BACKUP = nil
	table.insert(stopped, "restored collision backup")
end

print("[AOTR-Stop] stopped:")
for _, line in ipairs(stopped) do
	print(" -", line)
end
if #stopped == 0 then
	print(" - nothing to stop (no known running flags)")
end

return stopped
