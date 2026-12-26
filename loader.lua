-- Xoura Hub | Multi-Game Loader & PlaceId Router
-- Entry point: loadstring(game:HttpGet("https://raw.githubusercontent.com/Ernsci/test-script/main/loader.lua"))()

repeat
	task.wait()
until game:IsLoaded() and game:GetService("Players").LocalPlayer

local StarterGui = game:GetService("StarterGui")
local HttpService = game:GetService("HttpService")

local HUB_VERSION = "2.0.0"
local REPO_BASE = "https://raw.githubusercontent.com/Ernsci/test-script/main/"

-- Multi-Game Registry (keyed by game.GameId / UniverseId)
-- Add new Roblox games here by adding a new entry with its GameId, LobbyPlaces, and Script path.
local GAMES = {
	[4658598196] = {
		Name = "Attack on Titan Revolution",
		ShortName = "AOTR",
		Script = REPO_BASE .. "Xourav2.lua",
		LobbyPlaces = {
			[13379208636] = "Main Menu",
			[14916516914] = "Main Lobby",
		},
		MatchPlaces = {
			[13379349730] = "Match",
			[14012874501] = "Match",
			[13904207646] = "Match",
			[14638336319] = "Match",
			[15220308770] = "Match / Raid",
			[17688739434] = "Match",
			[15824912319] = "Match",
			[126678335159530] = "Match",
		},
	},

	-- Example slot for future games:
	-- [1234567890] = {
	-- 	Name = "Future Game Name",
	-- 	ShortName = "FG",
	-- 	Script = REPO_BASE .. "games/future_game.lua",
	-- 	LobbyPlaces = { [111111111] = "Lobby" },
	-- 	MatchPlaces = {},
	-- },
}

local function notify(title, text, duration)
	pcall(function()
		StarterGui:SetCore("SendNotification", {
			Title = title,
			Text = text,
			Duration = duration or 6,
		})
	end)
end

local function fetch(url)
	local req = (type(request) == "function" and request)
		or (type(http_request) == "function" and http_request)
		or (type(syn) == "table" and syn.request)
		or (type(fluxus) == "table" and fluxus.request)

	if type(req) == "function" then
		local ok, res = pcall(req, { Url = url, Method = "GET" })
		if ok and type(res) == "table" and type(res.Body) == "string" and #res.Body > 0 then
			return res.Body
		end
	end

	local ok, body = pcall(function()
		return game:HttpGet(url)
	end)
	if ok and type(body) == "string" and #body > 0 then
		return body
	end
	return nil
end

-- Resolve game entry by GameId (with fallback scan by PlaceId)
local gameId = game.GameId
local placeId = game.PlaceId
local entry = GAMES[gameId]

if not entry then
	for _, candidate in pairs(GAMES) do
		if (candidate.LobbyPlaces and candidate.LobbyPlaces[placeId])
			or (candidate.MatchPlaces and candidate.MatchPlaces[placeId])
		then
			entry = candidate
			break
		end
	end
end

if not entry then
	local msg = string.format(
		"Unsupported game (GameId=%s, PlaceId=%s). Add it to GAMES in loader.lua.",
		tostring(gameId),
		tostring(placeId)
	)
	warn("[Xoura Hub] " .. msg)
	notify("Xoura Hub", "Game not supported yet (GameId: " .. tostring(gameId) .. ")", 8)
	return
end

local lobbyLabel = entry.LobbyPlaces and entry.LobbyPlaces[placeId]
local matchLabel = entry.MatchPlaces and entry.MatchPlaces[placeId]
local isLobby = lobbyLabel ~= nil
local mode = isLobby and "LOBBY" or "MATCH"
local placeLabel = lobbyLabel or matchLabel or (isLobby and "Lobby" or "Match")

-- Publish shared Hub Context so game scripts know exact Lobby vs Match route
local ctx = {
	Version = HUB_VERSION,
	GameId = gameId,
	PlaceId = placeId,
	GameName = entry.Name,
	ShortName = entry.ShortName,
	Mode = mode,
	PlaceLabel = placeLabel,
	IsLobby = isLobby,
	LoadedAt = os.clock(),
	Router = "XouraHubLoader",
}
_G.XouraHubContext = ctx
if type(getgenv) == "function" then
	pcall(function()
		getgenv().XouraHubContext = ctx
	end)
end

print(string.format(
	"[Xoura Hub v%s] Routed %s | Mode=%s (%s) | PlaceId=%s",
	HUB_VERSION,
	entry.Name,
	mode,
	placeLabel,
	tostring(placeId)
))

local src = fetch(entry.Script)
if not src then
	warn("[Xoura Hub] Failed to fetch script: " .. tostring(entry.Script))
	notify("Xoura Hub", "Failed to download " .. entry.ShortName .. " module.", 8)
	return
end

local fn, compileErr = loadstring(src)
if type(fn) ~= "function" then
	warn("[Xoura Hub] Compile error: " .. tostring(compileErr))
	notify("Xoura Hub", "Failed to compile " .. entry.ShortName .. " module.", 8)
	return
end

local ok, runErr = pcall(fn)
if not ok then
	warn("[Xoura Hub] Runtime error: " .. tostring(runErr))
	notify("Xoura Hub", "Runtime error in " .. entry.ShortName .. " module.", 8)
end
