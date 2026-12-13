local USER = "ProjectUntitled-code"   -- CHANGE THIS
local REPO = "Ancient-Hub"       -- CHANGE THIS

local fetch = function(path) return loadstring(game:HttpGet("https://raw.githubusercontent.com/" .. USER .. "/" .. REPO .. "/" .. path)) end

-- Load Modules
-- We fetch config first, then pass it to UI
local Config = fetch("config.lua")()
local UI = fetch("ui.lua")(Config, USER, REPO, game.PlaceId)

print("[Ancient] Hub Loaded Successfully!")
