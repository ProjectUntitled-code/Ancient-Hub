-- Games/Blox_Fruits/MainScript.lua
print("=================================")
print("Blox Exploit Loaded Successfully")
print("=================================")

-- Example: Change WalkSpeed
local player = game:GetService("Players").LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local human = char:WaitForChild("Humanoid")
human.WalkSpeed = 300

print("Speed Boost Active!")
