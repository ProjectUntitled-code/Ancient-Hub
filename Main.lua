-- ==========================================
-- MAIN.LUA (Final Fixed Version)
-- ==========================================

local HttpService = game:GetService("HttpService")

-- 1. Your GitHub Config URL
local ConfigURL = "https://raw.githubusercontent.com/ProjectUntitled-code/Ancient-Hub/refs/heads/main/Config.lua"

-- 2. Helper to load scripts
local function LoadRemoteScript(url)
    local success, data = pcall(function()
        return game:HttpGet(url)
    end)

    if not success then warn("Failed to fetch script from: " .. url) return end
    if not data or #data == 0 then warn("Script data is empty.") return end

    local func, err = loadstring(data)
    if func then
        pcall(func)
        print("✅ Script Loaded Successfully")
    else
        warn("Error running script: " .. tostring(err))
    end
end

print("🚀 Starting Main Loader...")

-- Debug: Check PlaceId
local CurrentPlaceId = tostring(game.PlaceId)
print("🆔 Detected PlaceId: " .. CurrentPlaceId)

-- Fetch Config from GitHub
local httpSuccess, httpData = pcall(function()
    return game:HttpGet(ConfigURL)
end)

if httpSuccess and httpData then
    print("📄 Config.lua fetched successfully.")
    
    local configFunc, loadErr = loadstring(httpData)
    
    if configFunc then
        print("⚙️ Config syntax is valid.")
        
        local pcallSuccess, configResult = pcall(configFunc)
        
        if pcallSuccess then
            -- FIX IS HERE: We now use the SECOND argument (configResult)
            local ConfigTable = configResult 
            
            if type(ConfigTable) ~= "table" then
                warn("⚠️ Warning: Config.lua did not return a table.")
                print("Raw return value: " .. tostring(ConfigTable))
            else
                -- Check for PlaceId
                local TargetLink = ConfigTable[CurrentPlaceId] or ConfigTable["Default"]
                
                if TargetLink then
                    print("🔗 Target Script Link Found.")
                    LoadRemoteScript(TargetLink)
                else
                    warn("❌ No script URL found for PlaceId: " .. CurrentPlaceId)
                    print("Please add the PlaceId: " .. CurrentPlaceId .. " to your Config.lua on GitHub")
                end
            end
        else
            warn("🛑 Error running Config: " .. tostring(configResult))
        end
    else
        warn("🛑 Syntax Error in Config.lua:")
        warn(loadErr)
    end
else
    warn("🛑 Failed to fetch Config.lua from GitHub.")
end
