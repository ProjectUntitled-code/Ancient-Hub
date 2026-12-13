-- ==========================================
-- Main.lua (FIXED VERSION)
-- Paste this into your executor
-- ==========================================

local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")

-- Helper to fetch scripts safely
local function LoadRemoteScript(url)
    local success, data = pcall(function()
        return game:HttpGet(url)
    end)

    if not success or not data or #data == 0 then
        warn("Error loading script from: " .. url)
        warn("Reason: " .. tostring(success) .. " / " .. tostring(data))
        return nil
    end

    local func, err = loadstring(data)
    if func then
        pcall(func)
    else
        warn("Script loadstring error: " .. tostring(err))
    end
end

-- 1. Define your GitHub Links
local ConfigURL = "https://raw.githubusercontent.com/YourUsername/Exploit_Repository/main/Config.lua"
local GameCheckerURL = "https://raw.githubusercontent.com/YourUsername/Exploit_Repository/main/GameChecker.lua"

-- 2. Check if PlaceId Logic works
local function GetGameIdentifier()
    return tostring(game.PlaceId)
end
local currentId = GetGameIdentifier()
print("Current Game PlaceId: " .. currentId)

-- 3. Load Config Logic
local ConfigSuccess, ConfigData = pcall(function()
    return game:HttpGet(ConfigURL)
end)

if ConfigSuccess and ConfigData then
    local Config = loadstring(ConfigData)()
    
    -- Find script for this game
    local TargetScript = Config[currentId] or Config["Default"]
    
    if TargetScript then
        print("Found script for PlaceId: " .. currentId)
        LoadRemoteScript(TargetScript)
    else
        warn("No script found for PlaceId: " .. currentId)
    end
else
    warn("Failed to load Config.lua from GitHub.")
    print("Make sure your repo is PUBLIC.")
end
