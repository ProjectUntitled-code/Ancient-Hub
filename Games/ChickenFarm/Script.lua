print("[ChickenFarm] Loading UI...")
local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local WS = game:GetService("Workspace")
local LocalPlayer = Players.LocalPlayer

-- 1. Find Remotes
local Paper = RS:PfindFirstChild("Paper") and RS.Paper.Remotes
local CollectEvent = Paper and Paper:FindFirstChild("__remoteevent")
local DepositFunc = Paper and Paper:FindFirstChild("__remotefunction")
local CashFunc = Paper and Paper:FindFirstChild("__remotefunction")

-- 2. Create Game-Specific UI
local UI = Instance.new("ScreenGui", LocalPlayer:WaitForChild("PlayerGui"))
UI.Name = "CF_Hub"
UI.ResetOnSpawn = false

local Frame = Instance.new("Frame", UI)
Frame.Size = UDim2.new(0, 200, 0, 150)
Frame.Position = UDim2.new(1, -210, 0.5, -75) -- Center Left
Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Frame.BorderSizePixel = 0

local Header = Instance.new("TextLabel", Frame)
Header.Size = UDim2.new(1, -10, 0, 25)
Header.BackgroundTransparency = 1
Header.Text = "🐔 Chicken Farm V1"
Header.TextColor3 = Color3.fromRGB(255, 255, 255)
Header.Font = Enum.Font.GothamBold
Header.Size = UDim2.new(1, -10, 0, 25)
Header.Position = UDim2.new(0, 5, 0, 5)

-- 3. Logic Toggles
local states = {
    collect = true,
    deposit = false,
    cash = false
}

local function CreateBtn(text, pos, on/off)
    local b = Instance.new("TextButton", Frame)
    b.Size = UDim2.new(1, -10, 0, 25)
    b.Position = UDim2.new(0, 5, 0, 40 + (pos * 30))
    b.Text = text
    b.TextSize = 12
    b.TextColor3 = Color3.fromRGB(255, 255, 255)
    b.BackColor = Color3.fromRGB(60, 60, 60)
    b.Font = Enum.Font.GothamMedium
    
    -- Logic
    b.Activated:Connect(function()
        states[on/off] = not states[on/off]
        b.BackColor = states[on/off] and Color3.fromRGB(50, 200, 50) or Color3.fromRGB(60, 60, 60)
    end)
end

CreateBtn("Auto Collect", 0, "collect")
CreateBtn("Auto Deposit", 1, "deposit")
CreateBtn("Auto Cash", 2, "cash")

-- 4. Game Loop
spawn(function()
    while task.wait(1) do
        if states.collect or states.deposit or states.cash then
            -- Collect Logic
            if states.collect then
                local Eggs = WS:FindFirstChild("Eggs")
                if Eggs then
                    for _, egg in ipairs(Eggs:GetChildren()) do
                        if egg:IsA("Model") or egg:IsA("BasePart") then
                            -- Add Collection Code Here
                        end
                    end
                end
            end
            
            -- Deposit Logic
            if states.deposit and DepositFunc then
                DepositFunc:InvokeServer("Deposit Eggs")
            end
            
            -- Cash Logic
            if states.cash and CashFunc then
                CashFunc:InvokeServer("Collect Cash")
            end
        end
    end
end)
