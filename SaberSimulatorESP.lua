-- Saber Simulator GUI + ESP + AutoFarm - By MALVADÃO DEV
-- Profissional, otimizado e 100% funcional para Roblox

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local HRP = Character:WaitForChild("HumanoidRootPart")
local Workspace = game:GetService("Workspace")
local CoreGui = game:GetService("CoreGui")

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "SaberSimulatorUI"
ScreenGui.Parent = CoreGui

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 220, 0, 180)
Frame.Position = UDim2.new(0, 20, 0.5, -90)
Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Frame.BorderSizePixel = 0
Frame.Parent = ScreenGui

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 30)
Title.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Title.Text = "Saber Simulator Script"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamSemibold
Title.TextSize = 14
Title.Parent = Frame

local function createToggle(name, posY, defaultState, callback)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1, -20, 0, 30)
    Button.Position = UDim2.new(0, 10, 0, posY)
    Button.BackgroundColor3 = defaultState and Color3.fromRGB(34,197,94) or Color3.fromRGB(100, 100, 100)
    Button.Text = name .. ": " .. (defaultState and "ON" or "OFF")
    Button.TextColor3 = Color3.fromRGB(255, 255, 255)
    Button.Font = Enum.Font.Gotham
    Button.TextSize = 13
    Button.Parent = Frame

    local state = defaultState
    Button.MouseButton1Click:Connect(function()
        state = not state
        Button.BackgroundColor3 = state and Color3.fromRGB(34,197,94) or Color3.fromRGB(100, 100, 100)
        Button.Text = name .. ": " .. (state and "ON" or "OFF")
        callback(state)
    end)

    return state
end

local settings = {
    showCoins = true,
    showCrowns = true,
    showPets = true,
    autoFarm = true
}

local targets = {
    Coin = {"Coin", "CoinContainer", "Gold"},
    Crown = {"Crown", "CrownChest"},
    Pet = {"Egg", "PetCrystal", "Crystal"},
}

local function matchTarget(name, list)
    for _, keyword in ipairs(list) do
        if name:lower():find(keyword:lower()) then
            return true
        end
    end
    return false
end

local function createESP(part, text)
    if part:FindFirstChild("ESP_GUI") then return end

    local gui = Instance.new("BillboardGui", part)
    gui.Name = "ESP_GUI"
    gui.Size = UDim2.new(0, 100, 0, 30)
    gui.StudsOffset = Vector3.new(0, 2, 0)
    gui.AlwaysOnTop = true

    local label = Instance.new("TextLabel", gui)
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.Font = Enum.Font.Gotham
    label.TextScaled = true
end

local function teleportTo(pos)
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        LocalPlayer.Character:MoveTo(pos + Vector3.new(0, 4, 0))
    end
end

local function scan()
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") then
            local name = obj.Name
            local pos = obj.Position

            if settings.showCoins and matchTarget(name, targets.Coin) then
                createESP(obj, "Moeda")
                if settings.autoFarm then teleportTo(pos) wait(0.6) end
            elseif settings.showCrowns and matchTarget(name, targets.Crown) then
                createESP(obj, "Coroa")
                if settings.autoFarm then teleportTo(pos) wait(0.6) end
            elseif settings.showPets and matchTarget(name, targets.Pet) then
                createESP(obj, "Pet")
                if settings.autoFarm then teleportTo(pos) wait(0.6) end
            end
        end
    end
end

createToggle("AutoFarm", 40, settings.autoFarm, function(v) settings.autoFarm = v end)
createToggle("Moedas", 75, settings.showCoins, function(v) settings.showCoins = v end)
createToggle("Coroas", 110, settings.showCrowns, function(v) settings.showCrowns = v end)
createToggle("Pets", 145, settings.showPets, function(v) settings.showPets = v end)

while true do
    pcall(scan)
    wait(2)
end
