-- Blox Fruits Hub - interface locale de démonstration pour une expérience Roblox contrôlée.
-- À placer dans StarterPlayer > StarterPlayerScripts comme LocalScript.
-- Les interrupteurs changent uniquement l'état de l'interface : aucune action n'est
-- exécutée dans le jeu officiel Blox Fruits et aucun mécanisme de sécurité n'est contourné.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local playerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
local previous = playerGui:FindFirstChild("BloxFruitsDemoHub")
if previous then previous:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "BloxFruitsDemoHub"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 20
gui.Parent = playerGui

local panel = Instance.new("Frame")
panel.Name = "Panel"
panel.Size = UDim2.fromOffset(300, 370)
panel.Position = UDim2.new(0.5, -150, 0.5, -185)
panel.BackgroundColor3 = Color3.fromRGB(17, 22, 35)
panel.BorderSizePixel = 0
panel.Parent = gui

local panelCorner = Instance.new("UICorner")
panelCorner.CornerRadius = UDim.new(0, 16)
panelCorner.Parent = panel

local panelStroke = Instance.new("UIStroke")
panelStroke.Color = Color3.fromRGB(68, 103, 180)
panelStroke.Thickness = 1.4
panelStroke.Parent = panel

local header = Instance.new("Frame")
header.Name = "Header"
header.Size = UDim2.new(1, 0, 0, 66)
header.BackgroundTransparency = 1
header.Parent = panel

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -66, 0, 30)
title.Position = UDim2.fromOffset(15, 8)
title.BackgroundTransparency = 1
title.Text = "BLOX FRUITS HUB"
title.TextColor3 = Color3.fromRGB(245, 247, 255)
title.TextXAlignment = Enum.TextXAlignment.Left
title.Font = Enum.Font.GothamBold
title.TextSize = 18
title.Parent = header

local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, -30, 0, 18)
subtitle.Position = UDim2.fromOffset(15, 38)
subtitle.BackgroundTransparency = 1
subtitle.Text = "MOBILE CONTROL PANEL"
subtitle.TextColor3 = Color3.fromRGB(145, 158, 185)
subtitle.TextXAlignment = Enum.TextXAlignment.Left
subtitle.Font = Enum.Font.Gotham
subtitle.TextSize = 10
subtitle.Parent = header

local minimize = Instance.new("TextButton")
minimize.Name = "Minimize"
minimize.Size = UDim2.fromOffset(34, 32)
minimize.Position = UDim2.new(1, -47, 0, 12)
minimize.BackgroundColor3 = Color3.fromRGB(38, 48, 70)
minimize.Text = "—"
minimize.TextColor3 = Color3.fromRGB(255, 255, 255)
minimize.Font = Enum.Font.GothamBold
minimize.TextSize = 18
minimize.Parent = header
Instance.new("UICorner", minimize).CornerRadius = UDim.new(0, 8)

local content = Instance.new("Frame")
content.Name = "Content"
content.Size = UDim2.new(1, -24, 1, -82)
content.Position = UDim2.fromOffset(12, 72)
content.BackgroundTransparency = 1
content.Parent = panel

local featureList = Instance.new("Frame")
featureList.Name = "FeatureList"
featureList.Size = UDim2.new(1, 0, 0, 184)
featureList.BackgroundTransparency = 1
featureList.Parent = content

local featureLayout = Instance.new("UIListLayout")
featureLayout.Padding = UDim.new(0, 7)
featureLayout.SortOrder = Enum.SortOrder.LayoutOrder
featureLayout.Parent = featureList

local logTitle = Instance.new("TextLabel")
logTitle.Size = UDim2.new(1, 0, 0, 22)
logTitle.Position = UDim2.fromOffset(2, 193)
logTitle.BackgroundTransparency = 1
logTitle.Text = "ACTIVITY"
logTitle.TextColor3 = Color3.fromRGB(175, 190, 220)
logTitle.TextXAlignment = Enum.TextXAlignment.Left
logTitle.Font = Enum.Font.GothamBold
logTitle.TextSize = 10
logTitle.Parent = content

local logBox = Instance.new("ScrollingFrame")
logBox.Name = "ActivityLog"
logBox.Size = UDim2.new(1, 0, 0, 78)
logBox.Position = UDim2.fromOffset(0, 218)
logBox.BackgroundColor3 = Color3.fromRGB(25, 32, 48)
logBox.BorderSizePixel = 0
logBox.ScrollBarThickness = 3
logBox.CanvasSize = UDim2.fromOffset(0, 0)
logBox.Parent = content
Instance.new("UICorner", logBox).CornerRadius = UDim.new(0, 9)

local logLayout = Instance.new("UIListLayout")
logLayout.Padding = UDim.new(0, 3)
logLayout.SortOrder = Enum.SortOrder.LayoutOrder
logLayout.Parent = logBox

local footer = Instance.new("TextLabel")
footer.Size = UDim2.new(1, 0, 0, 18)
footer.Position = UDim2.new(0, 0, 1, -19)
footer.BackgroundTransparency = 1
footer.Text = "Interface locale • aucun contrôle du jeu officiel"
footer.TextColor3 = Color3.fromRGB(130, 145, 172)
footer.Font = Enum.Font.Gotham
footer.TextSize = 9
footer.Parent = content

local function addLog(message)
    local line = Instance.new("TextLabel")
    line.Size = UDim2.new(1, -12, 0, 17)
    line.BackgroundTransparency = 1
    line.Text = os.date("%H:%M:%S") .. "  " .. message
    line.TextColor3 = Color3.fromRGB(195, 207, 229)
    line.TextXAlignment = Enum.TextXAlignment.Left
    line.Font = Enum.Font.Code
    line.TextSize = 10
    line.LayoutOrder = #logBox:GetChildren()
    line.Parent = logBox
    task.defer(function()
        logBox.CanvasSize = UDim2.fromOffset(0, logLayout.AbsoluteContentSize.Y + 8)
        logBox.CanvasPosition = Vector2.new(0, math.max(0, logBox.CanvasSize.Y.Offset))
    end)
    print("[Blox Fruits Hub] " .. message)
end

local features = { "Auto Farm", "Auto Quest", "Auto Chest", "Auto Boss" }
local states = {}

for index, featureName in ipairs(features) do
    local row = Instance.new("Frame")
    row.Name = featureName:gsub("%s", "") .. "Row"
    row.Size = UDim2.new(1, 0, 0, 40)
    row.BackgroundColor3 = Color3.fromRGB(29, 37, 55)
    row.BorderSizePixel = 0
    row.LayoutOrder = index
    row.Parent = featureList
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 9)

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -94, 1, 0)
    label.Position = UDim2.fromOffset(12, 0)
    label.BackgroundTransparency = 1
    label.Text = featureName
    label.TextColor3 = Color3.fromRGB(235, 239, 250)
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Font = Enum.Font.GothamSemibold
    label.TextSize = 13
    label.Parent = row

    local toggle = Instance.new("TextButton")
    toggle.Name = "Toggle"
    toggle.Size = UDim2.fromOffset(66, 28)
    toggle.Position = UDim2.new(1, -76, 0.5, -14)
    toggle.BackgroundColor3 = Color3.fromRGB(65, 73, 92)
    toggle.Text = "OFF"
    toggle.TextColor3 = Color3.fromRGB(255, 255, 255)
    toggle.Font = Enum.Font.GothamBold
    toggle.TextSize = 11
    toggle.Parent = row
    Instance.new("UICorner", toggle).CornerRadius = UDim.new(0, 8)

    states[featureName] = false
    toggle.Activated:Connect(function()
        states[featureName] = not states[featureName]
        local enabled = states[featureName]
        toggle.Text = enabled and "ON" or "OFF"
        toggle.BackgroundColor3 = enabled
            and Color3.fromRGB(28, 145, 100)
            or Color3.fromRGB(65, 73, 92)
        addLog(featureName .. " : " .. (enabled and "ON" or "OFF"))
    end)
end

local expandedSize = panel.Size
local collapsed = false
minimize.Activated:Connect(function()
    collapsed = not collapsed
    content.Visible = not collapsed
    panel.Size = collapsed and UDim2.fromOffset(300, 66) or expandedSize
    minimize.Text = collapsed and "+" or "—"
end)

-- Déplacement à la souris et au toucher depuis l'en-tête.
local dragging = false
local dragInput
local dragStart
local startPosition

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = panel.Position
        dragInput = input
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
    if input == dragInput or input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
        dragInput = nil
    end
end)

addLog("Interface chargée")
