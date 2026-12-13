return function(ConfigModule, User, Repo, CurrentPlaceId)
    local Player = game.Players.LocalPlayer
    local PlayerGui = Player:WaitForChild("PlayerGui")
    
    -- 1. Fetch Game List from index.lua
    local gameListModule = loadstring(game:HttpGet("https://raw.githubusercontent.com/" .. User .. "/" .. Repo .. "/Games/index.lua"))()
    local games = gameListModule
    
    -- 2. Create Main Hub UI
    local ScreenGui = Instance.new("ScreenGui", PlayerGui)
    ScreenGui.Name = "AncientHub"
    
    local Frame = Instance.new("Frame", ScreenGui)
    Frame.Size = UDim2.new(0, 400, 0, 350)
    Frame.Position = UDim2.new(0.5, -200, 0.5, -175)
    Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    Frame.BorderSizePixel = 0
    
    -- Title
    Instance.new("TextLabel", Frame) do
        Size = UDim2.new(1, -10, 0, 25); Position = UDim2.new(0, 5, 0, 5);
        BackgroundTransparency = 1; Text = "🐔 Ancient Hub"; 
        TextColor3 = Color3.fromRGB(255, 255, 255); Font = Enum.Font.GothamBold;
    end
    
    -- Current Game Indicator
    local StatusLabel = Instance.new("TextLabel", Frame)
    StatusLabel.Size = UDim2.new(1, -10, 0, 20); StatusLabel.Position = UDim2.new(0, 5, 0, 45);
    StatusLabel.BackgroundTransparency = 1; StatusLabel.Text = "Current Game: Unknown"; 
    StatusLabel.TextColor3 = Color3.fromRGB(150, 150, 150); StatusLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    StatusLabel.Font = Enum.Font.GothamLight;

    -- 3. Auto Detect Game
    for _, game in ipairs(games) do
        if game.gameId == CurrentPlaceId then
            StatusLabel.Text = "Current Game: " .. game.name
            StatusLabel.TextColor3 = Color3.fromRGB(50, 200, 50)
            break
        end
    end

    -- 4. Create Buttons for Each Game
    local Y_Position = 80
    for _, game in ipairs(games) do
        local btn = Instance.new("TextButton", Frame)
        btn.Size = UDim2.new(1, -20, 0, 30)
        btn.Position = UDim2.new(0, 10, 0, Y_Position)
        btn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        btn.BorderSizePixel = 0
        btn.Text = game.name .. " (ID: " .. game.gameId .. ")"
        btn.TextColor3 = Color3.fromRGB(200, 200, 200)
        btn.Font = Enum.Font.GothamMedium
        btn.TextSize = 12
        
        btn.Activated:Connect(function()
            -- Highlight button
            for _, b in ipairs(Frame:GetChildren()) do if b:IsA("TextButton") and b.BackgroundColor3 == Color3.fromRGB(40,40,40) then b.BackgroundColor3 = Color3.fromRGB(40,40,40) end end
            btn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
            
            print("[Ancient] Loading script for " .. game.name .. "...")
            
            -- ✅ UPDATED: Fetching "Script.lua" now
            local scriptUrl = "https://raw.githubusercontent.com/" .. User .. "/" .. Repo .. "/Games/" .. game.folder .. "/Script.lua"
            local loadedScript = loadstring(game:HttpGet(scriptUrl))
            if loadedScript then loadedScript() end
        end)
        
        Y_Position += 40
    end
    
    -- 5. Config Buttons
    Instance.new("TextButton", Frame) do
        Size = UDim2.new(1, -20, 0, 30); Position = UDim2.new(0, 10, 1, -45);
        BackgroundColor3 = Color3.fromRGB(50, 50, 50); TextSize = 12; Text = "Save Config"; TextColor3 = Color3.fromRGB(255,255,255);
        Activated:Connect(function() ConfigModule.save() end)
    end
    
    Instance.new("TextButton", Frame) do
        Size = UDim2.new(1, -20, 0, 30); Position = UDim2.new(0, 10, 1, -75);
        BackgroundColor3 = Color3.fromRGB(50, 50, 50); TextSize = 12; Text = "Load Config"; TextColor3 = Color3.fromRGB(255,255,255);
        Activated:Connect(function() ConfigModule.load() end)
    end
end
