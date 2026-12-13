-- ==========================================
-- MAIN.LUA (Updated Error Handling)
-- ==========================================

local HttpService = game:GetService("HttpService")

-- Your GitHub URL
local ConfigURL = "https://raw.githubusercontent.com/ProjectUntitled-code/Ancient-Hub/refs/heads/main/Config.lua"

-- Helper to load scripts
local function LoadRemoteScript(url)
    local success, data = pcall(function()
        return game:HttpGet(url)
    end)

    if not success then warn("Failed to fetch script from: " .. url) return end
    if not data or #data == 0 then warn("Script data is empty.") return end

    local func, err = loadstring(data)
    if func then
        pcall(func)
        print("Script Loaded Successfully from: " .. url)
    else
        warn("Error running script: " .. tostring(err))
    end
end

print("Starting Main Loader...")

-- Debug: Check PlaceId
local CurrentPlaceId = tostring(game.PlaceId)
print("Detected PlaceId: " .. CurrentPlaceId)

-- Fetch Config
local success, data = pcall(function()
    return game:HttpGet(ConfigURL)
end)

if success and data then
    print("Config.lua fetched successfully. Checking syntax...")
    
    -- CRITICAL FIX: Wrap loadstring in pcall
    local configFunc, loadErr = loadstring(data)
    
    if not configFunc then
        warn("CONFIG SYNTAX ERROR:")
        warn("Your Config.lua has invalid code.")
        warn("Error: " .. tostring(loadErr))
        warn("Raw Config Content: " .. data)
        return
    end

    -- Run the Config function to get the table
    local configResult, configErr = pcall(configFunc)
    
    if configResult then
        local ConfigTable = configResult -- This is the result of the function call
        
        -- Check for PlaceId
        local TargetLink = ConfigTable[CurrentPlaceId] or ConfigTable["Default"]
        
        if TargetLink then
            print("Target Script Link Found: " .. TargetLink)
            LoadRemoteScript(TargetLink)
        else
            warn("No script URL found for PlaceId: " .. CurrentPlaceId)
            warn("Make sure Config.lua matches the PlaceId: " .. CurrentPlaceId)
        end
    else
        warn("Error running Config result: " .. tostring(configErr))
    end

else
    warn("Failed to fetch Config.lua from GitHub.")
    warn("Make sure your repo is PUBLIC.")
end
