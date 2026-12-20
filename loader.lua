getgenv().ZenithLoader = getgenv().ZenithLoader or false
if getgenv().ZenithLoader then return end
getgenv().ZenithLoader = true

local GAMES_BY_PLACE = {
    ["13772394625"]     = "bladeball.lua",
    ["142823291"]       = "mm2z.lua",
    ["80469437126309"]  = "mm2z.lua",
    ["920587237"]       = "adoptme.lua",
    ["109983668079237"] = "sab.lua",
    ["99606176102979"]  = "sab.lua",
    ["79906538690694"]  = "sab.lua",
    ["119594317142884"] = "sab.lua",
    ["126884695634066"] = "gag2.lua",
    ["8737899170"]      = "ps99.lua",
}

local GAMES_BY_ID = {
    [66654135] = "mm2z.lua",
}

local placeId = tostring(game.PlaceId)
local gameId = tonumber(game.GameId)

local scriptName = GAMES_BY_PLACE[placeId] or GAMES_BY_ID[gameId]
if not scriptName then
    warn("[Zenith] Unsupported place: " .. placeId .. " | gameId: " .. tostring(gameId))
    return
end

local body = game:HttpGet("https://raw.githubusercontent.com/PreZ-z/Zen/main/" .. scriptName, true)
if not body or #body == 0 then
    warn("[Zenith] Failed to fetch " .. scriptName)
    return
end

local chunk, err = loadstring(body, "@zenith_" .. scriptName)
if not chunk then
    warn("[Zenith] Compile error: " .. tostring(err))
    return
end

pcall(chunk)
print("[Zenith] " .. scriptName .. " loaded")
