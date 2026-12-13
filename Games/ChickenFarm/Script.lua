print("[Script] Chicken Farm Loaded")
local players = game:GetService("Players")
local rs = game:GetService("ReplicatedStorage")
local ws = game:GetService("Workspace")
local LocalPlayer = players.LocalPlayer

-- Remotes
local paper = rs:PfindFirstChild("Paper") and rs.Paper.Remotes
local evt = paper and paper:FindFirstChild("__remoteevent")
local func = paper and paper:FindFirstChild("__remotefunction")

-- UI Toggles
local frame = Instance.new("Frame", LocalPlayer:WaitForChild("PlayerGui"))
frame.Name = "CF_ScriptUI"; frame.Size = UDim2.new(0, 150, 0, 120);
frame.Position = UDim2.new(1, -160, 1, -130); frame.BackgroundColor3 = Color3.fromRGB(30,30,30); frame.BorderSizePixel = 0;
Instance.new("TextLabel", frame) do Size=UDim2.new(1, -10, 0, 25); Text="Chicken Controls"; TextColor3=Color3.fromRGB(255,255,255); BackgroundTransparency=1 end

-- Toggle State
local states = { collect = false, deposit = false, cash = false }

-- Button Helper
local function makeBtn(text, pos, var)
    local btn = Instance.new("TextButton", frame)
    btn.Text = text; btn.Size = UDim2.new(1, -10, 0, 25); btn.Position = UDim2.new(0, 5, 0, 40 + (pos*32));
    btn.TextSize = 12; btn.TextColor3 = Color3.fromRGB(255,255,255); btn.Font = Enum.Font.GothamMedium
    btn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    btn.Activated:Connect(function()
        var[1] = not var[1]
        btn.BackgroundColor3 = var[1] and Color3.fromRGB(50, 200, 50) or Color3.fromRGB(60, 60, 60)
    end)
end

makeBtn("Auto Collect", 0, states.collect)
makeBtn("Auto Deposit", 1, states.deposit)
makeBtn("Auto Cash", 2, states.cash)

-- Logic
spawn(function()
    local eggs = ws:FindFirstChild("Eggs") or ws:WaitForChild("Eggs", 15)
    local plot = ws:FindFirstChild(LocalPlayer.Name)
    local plotRef = nil
    
    while true do
        if plot then
            plotRef = plot:FindFirstChildWhichIsA("BasePart") or plot.PrimaryPart
            if not plotRef then plotRef = nil end
        end
        
        if states.collect[1] and eggs and plotRef then
            for _, egg in ipairs(eggs:GetChildren()) do
                if egg then
                    local pos = nil
                    if egg:IsA("Model") then 
                        local p = egg.PrimaryPart or egg:FindFirstChild("Hitbox")
                        if p then pos = p.Position end
                    elseif egg:IsA("BasePart") then pos = egg.Position end
                    
                    if pos and (pos - plotRef.Position).Magnitude < 60 then
                        if evt then evt:FireServer("Collect Egg", egg.Name) end
                        if egg.Parent then egg:Destroy() end
                        task.wait(0.1)
                    end
                end
            end
        elseif states.deposit[1] then
            if func then func:InvokeServer("Deposit Eggs") end
            task.wait(20) -- Wait longer for deposit
        elseif states.cash[1] then
            if func then func:InvokeServer("Collect Cash") end
            task.wait(20)
        end
        task.wait(0.1)
    end
end)
