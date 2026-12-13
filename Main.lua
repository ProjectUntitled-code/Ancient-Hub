-- Main.lua
-- The Loader

local HttpService = game:GetService("HttpService")

-- 1. Load GameChecker
local function LoadScript(url)
    pcall(function()
        local script = game:HttpGet(url)
        loadstring(script)()
    end)
end

-- 2. Get the URLs for Config and Checker from GitHub
local CheckerURL = "https://raw.githubusercontent.com/ProjectUntitled-code/Ancient-Hub/refs/heads/main/GameChecker.lua"
local ConfigURL = "https://raw.githubusercontent.com/ProjectUntitled-code/Ancient-Hub/refs/heads/main/Config.lua"

-- 3. Fetch Config Data
local Data = pcall(function()
    return game:HttpGet(ConfigURL)
end)

local CheckerModule = pcall(function()
    return loadstring(game:HttpGet(CheckerURL))()
end)

if Data and CheckerModule then
    -- Load the config data
    local Config = loadstring(Data)()
    
    -- Get Current PlaceID
    local PlaceId = CheckerModule.getPlaceId()
    
    -- Find matching link
    local TargetScriptLink = Config[PlaceId] or Config["Default"]
    
    if TargetScriptLink then
        print("Game Detected: " .. PlaceId)
        print("Loading Script from GitHub...")
        
        -- Load the specific game script
        LoadScript(TargetScriptLink)
    else
        print("Game Script not found for ID: " .. PlaceId)
    end
else
    warn("Failed to load Config or Checker from GitHub.")
end
