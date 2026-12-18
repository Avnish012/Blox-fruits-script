-- Blox Fruits Hub - interface de démonstration pour TON propre jeu Roblox.
-- À placer dans StarterPlayer > StarterPlayerScripts.
-- Cette interface ne pilote pas le jeu officiel Blox Fruits et n'effectue aucun farm/exploit.

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("BloxFruitsDemoHub")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "BloxFruitsDemoHub"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = playerGui

local panel = Instance.new("Frame")
panel.Name = "Panel"
panel.Size = UDim2.fromOffset(280, 310)
panel.Position = UDim2.new(0.5, -140, 0.5, -155)
panel.BackgroundColor3 = Color3.fromRGB(18, 22, 34)
panel.BorderSizePixel = 0
panel.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 16)
corner.Parent = panel

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(76, 110, 190)
stroke.Thickness = 1.5
stroke.Parent = panel

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -20, 0, 42)
title.Position = UDim2.fromOffset(10, 8)
title.BackgroundTransparency = 1
title.Text = "BLOX FRUITS HUB"
title.TextColor3 = Color3.fromRGB(245, 247, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 19
title.Parent = panel

local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, -20, 0, 20)
subtitle.Position = UDim2.fromOffset(10, 45)
subtitle.BackgroundTransparency = 1
subtitle.Text = "MOBILE DEMO  •  LOCAL UI ONLY"
subtitle.TextColor3 = Color3.fromRGB(145, 158, 185)
subtitle.Font = Enum.Font.Gotham
subtitle.TextSize = 10
subtitle.Parent = panel

local list = Instance.new("Frame")
list.Size = UDim2.new(1, -24, 0, 190)
list.Position = UDim2.fromOffset(12, 76)
list.BackgroundTransparency = 1
list.Parent = panel

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 8)
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Parent = list

local features = {
    { name = "Auto Farm", detail = "Démo d'interface uniquement" },
    { name = "Auto Quest", detail = "Démo d'interface uniquement" },
    { name = "Auto Chest", detail = "Démo d'interface uniquement" },
    { name = "Auto Boss", detail = "Démo d'interface uniquement" },
}

local states = {}

local function makeToggle(feature, order)
    local row = Instance.new("Frame")
    row.Name = feature.name:gsub("%s", "") .. "Row"
    row.Size = UDim2.new(1, 0, 0, 40)
    row.BackgroundColor3 = Color3.fromRGB(29, 35, 51)
    row.BorderSizePixel = 0
    row.LayoutOrder = order
    row.Parent = list

    local rowCorner = Instance.new("UICorner")
    rowCorner.CornerRadius = UDim.new(0, 10)
    rowCorner.Parent = row

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -88, 1, 0)
    label.Position = UDim2.fromOffset(12, 0)
    label.BackgroundTransparency = 1
    label.Text = feature.name
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.TextColor3 = Color3.fromRGB(235, 239, 250)
    label.Font = Enum.Font.GothamSemibold
    label.TextSize = 14
    label.Parent = row

    local button = Instance.new("TextButton")
    button.Size = UDim2.fromOffset(64, 28)
    button.Position = UDim2.new(1, -74, 0.5, -14)
    button.BackgroundColor3 = Color3.fromRGB(65, 72, 91)
    button.Text = "OFF"
    button.TextColor3 = Color3.fromRGB(255, 255, 255)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 12
    button.AutoButtonColor = true
    button.Parent = row

    local buttonCorner = Instance.new("UICorner")
    buttonCorner.CornerRadius = UDim.new(0, 8)
    buttonCorner.Parent = button

    states[feature.name] = false
    button.Activated:Connect(function()
        states[feature.name] = not states[feature.name]
        local enabled = states[feature.name]
        button.Text = enabled and "ON" or "OFF"
        button.BackgroundColor3 = enabled
            and Color3.fromRGB(28, 150, 103)
            or Color3.fromRGB(65, 72, 91)
        print(("[Hub démo] %s : %s"):format(feature.name, enabled and "ON" or "OFF"))
    end)
end

for index, feature in ipairs(features) do
    makeToggle(feature, index)
end

local note = Instance.new("TextLabel")
note.Size = UDim2.new(1, -20, 0, 30)
note.Position = UDim2.new(0, 10, 1, -36)
note.BackgroundTransparency = 1
note.Text = "Prototype UI — aucune action sur le jeu officiel"
note.TextColor3 = Color3.fromRGB(145, 158, 185)
note.Font = Enum.Font.Gotham
note.TextSize = 9
note.TextWrapped = true
note.Parent = panel

-- Déplacement tactile/souris du panneau.
local UserInputService = game:GetService("UserInputService")
local dragging = false
local dragStart
local startPosition

title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = panel.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        panel.Position = UDim2.new(
            startPosition.X.Scale, startPosition.X.Offset + delta.X,
            startPosition.Y.Scale, startPosition.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)
