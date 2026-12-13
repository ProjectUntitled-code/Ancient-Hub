local USER = "ProjectUntitled-code"   -- Change this
local REPO = "Ancient-Hub"       -- Change this

-- This loads the GameChecker
local function Init()
    local url = "https://raw.githubusercontent.com/" .. USER .. "/" .. REPO .. "/GameChecker.lua"
    -- Note: You add ?token=YOUR_TOKEN in your executor, not here, so you don't have to update this file every time
    local loader = game:HttpGet(url)
    local status, err = pcall(loadstring, loader)
    if not status then 
        print("[ERROR] Loaded GameChecker failed: " .. err)
        return 
    end
    loadstring(loader)()
end

Init()
