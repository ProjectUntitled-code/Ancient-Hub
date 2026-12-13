local function CheckGame()
    -- ⚙️ GAME LIST
    local Games = {
        {
            name = "Chicken Farm",
            placeId = 123456789,  -- Change to REAL PlaceID
            folder = "ChickenFarm",
            file = "Script.lua"   -- Standard script name
        }
        -- ADD MORE GAMES BELOW:
        -- {
        --     name = "Jailbreak",
        --     placeId = 663886458,
        --     folder = "Jailbreak",
        --     file = "Script.lua"
        -- }
    }

    local CurrentPlaceId = game.PlaceId
    print("[Checker] Searching for game... ID: " .. CurrentPlaceId)

    local Found = false
    for _, game in ipairs(Games) do
        if game.placeId == CurrentPlaceId then
            print("[Checker] Found: " .. game.name)
            Found = true
            LoadScript(game.folder, game.file)
            break
        end
    end

    if not Found then
        print("[Checker] No script found for this game.")
    end
end

-- Helper to fetch Script.lua
function LoadScript(folder, file)
    local User = "YOUR_USERNAME" -- Same as Main.lua
    local Repo = "YOUR_REPO"     -- Same as Main.lua
    
    -- Construct URL
    local url = "https://raw.githubusercontent.com/" .. User .. "/" .. Repo .. "/Games/" .. folder .. "/" .. file
    
    local success, response = pcall(function()
        return game:HttpGet(url)
    end)

    if success then
        print("[Checker] Loading Script for folder: " .. folder)
        loadstring(response)()
    else
        print("[ERROR] Failed to load script from GitHub.")
    end
end

CheckGame()
