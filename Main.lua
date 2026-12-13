-- ==========================================
-- Main.lua (Hub Loader)
-- ==========================================

print("🚀 Ancient Hub Loading...")

local HttpService = game:GetService("HttpService")
local baseRepo = "https://raw.githubusercontent.com/ProjectUntitled-code/Ancient-Hub/main/"

-- Helper to load remote scripts
local function loadRemote(url)
    local success, data = pcall(function() return game:HttpGet(url) end)
    if success and data then
        local func = loadstring(data)
        if func then pcall(func) end
    end
end

-- 1. Load init.lua (Setup)
loadRemote(baseRepo .. "init.lua")

-- 2. Load GameChecker
local checkerFunc = loadstring(game:HttpGet(baseRepo .. "GameChecker.lua"))()
local PlaceId = checkerFunc.getPlaceId()
print("🆔 Detected PlaceId: " .. PlaceId)

-- 3. Load Config
local configFunc = loadstring(game:HttpGet(baseRepo .. "Config.lua"))()
local LinkConfig = configFunc.ConfigMap

-- 4. Load Specific Game Script
local TargetScript = LinkConfig[PlaceId] or LinkConfig["Default"]

if TargetScript and TargetScript ~= "" then
    print("🎮 Loading Script for: " .. PlaceId)
    loadRemote(TargetScript)
else
    warn("⚠️ No script found for PlaceId: " .. PlaceId)
end
