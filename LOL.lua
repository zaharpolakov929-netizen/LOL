-- +1 Speed Keyboard Escape - Простая версия для Delta (Планшет)

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local root = nil

-- Обновление root
local function getRoot()
    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        root = player.Character.HumanoidRootPart
    end
end

player.CharacterAdded:Connect(getRoot)
if player.Character then getRoot() end

local autoEnabled = false
local connection = nil

local function getTrophyValue(obj)
    if not obj then return 0 end
    local gui = obj:FindFirstChildWhichIsA("BillboardGui") or obj:FindFirstChildWhichIsA("SurfaceGui")
    if gui then
        local label = gui:FindFirstChildWhichIsA("TextLabel")
        if label and
