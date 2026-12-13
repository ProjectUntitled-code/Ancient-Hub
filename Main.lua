-- ==========================================
-- MAIN.LUA (Updated & Fixed)
-- ==========================================

local HttpService = game:GetService("HttpService")

-- 1. Your GitHub Config URL (Provided by you)
local ConfigURL = "https://raw.githubusercontent.com/ProjectUntitled-code/Ancient-Hub/refs/heads/main/Config.lua"

-- 2. Function to load remote scripts safely
local function LoadRemoteScript(url)
    local success, data = pcall(function()
        return game:HttpGet(url)
    end)

    if not success then warn("Failed to fetch script from: " .. url) return end
    if not data or #data == 0 then warn("Script data is empty.") return end

    local func, err = loadstring(data)
    if func then
        pcall(func)
        print("Script Executed Successfully!")
    else
        warn("Failed to load script: " .. tostring(err))
    end
end

-- 3. Get Current Game PlaceId (Built-in, no need for GameChecker file)
local CurrentPlaceId = tostring(game.PlaceId)
print("PlaceId Detected: " .. CurrentPlaceId)

-- 4. Load Config from GitHub
local ConfigSuccess, ConfigData = pcall(function()
    return game:HttpGet(ConfigURL)
end)

if ConfigSuccess and ConfigData then
    -- Execute Config.lua to get the table
    local ConfigTable = loadstring(ConfigData)()
    
    -- Match PlaceId to Link
    local TargetScriptUrl = ConfigTable[CurrentPlaceId] or ConfigTable["Default"]
    
    if TargetScriptUrl then
        print("Loading Script for: " .. CurrentPlaceId)
        LoadRemoteScript(TargetScriptUrl)
    else
        warn("No script found for PlaceId: " .. CurrentPlaceId)
        print("Check Config.lua to add this game.")
    end
else
    warn("Failed to load Config.lua. Check URL or Repository Permissions.")
end
