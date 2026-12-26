
-- @Liamthegoat09.JAILBREAK
-- RED COMMAND PANEL v4.0
-- Authorized Roblox Studio project

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CollectionService = game:GetService("CollectionService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local remote = ReplicatedStorage:WaitForChild("CommandRequest")

local RED = Color3.fromRGB(255, 25, 55)
local DARK = Color3.fromRGB(10, 10, 13)
local PANEL = Color3.fromRGB(25, 20, 24)
local WHITE = Color3.fromRGB(255, 255, 255)

local old = playerGui:FindFirstChild("RedCommandPanel")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "RedCommandPanel"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(390, 465)
main.Position = UDim2.new(0.5, -195, 0.5, -232)
main.BackgroundColor3 = DARK
main.BorderSizePixel = 0
main.Parent = gui

Instance.new("UICorner", main).CornerRadius =
    UDim.new(0, 13)

local outline = Instance.new("UIStroke", main)
outline.Color = RED
outline.Thickness = 2

-- Header

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 52)
header.BackgroundColor3 = PANEL
header.BorderSizePixel = 0
header.Parent = main

Instance.new("UICorner", header).CornerRadius =
    UDim.new(0, 13)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -60, 1, 0)
title.Position = UDim2.fromOffset(14, 0)
title.BackgroundTransparency = 1
title.Text = "RED COMMAND PANEL"
title.TextColor3 = RED
title.Font = Enum.Font.GothamBold
title.TextSize = 19
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(35, 32)
close.Position = UDim2.new(1, -44, 0, 10)
close.Text = "X"
close.TextColor3 = WHITE
close.BackgroundColor3 = RED
close.Font = Enum.Font.GothamBold
close.Parent = header

Instance.new("UICorner", close).CornerRadius =
    UDim.new(0, 7)

close.MouseButton1Click:Connect(function()
    main.Visible = false
end)

-- Dragging

local drag = Instance.new("UIDragDetector")
drag.Parent = header

-- Status

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -20, 0, 27)
status.Position = UDim2.fromOffset(10, 57)
status.BackgroundTransparency = 1
status.Text = "SYSTEM ONLINE"
status.TextColor3 = RED
status.Font = Enum.Font.GothamBold
status.TextSize = 12
status.Parent = main

-- Navigation

local sidebar = Instance.new("Frame")
sidebar.Size = UDim2.fromOffset(120, 355)
sidebar.Position = UDim2.fromOffset(10, 91)
sidebar.BackgroundColor3 = PANEL
sidebar.BorderSizePixel = 0
sidebar.Parent = main

Instance.new("UICorner", sidebar).CornerRadius =
    UDim.new(0, 8)

local navLayout = Instance.new("UIListLayout")
navLayout.Padding = UDim.new(0, 7)
navLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
navLayout.Parent = sidebar

local navPadding = Instance.new("UIPadding")
navPadding.PaddingTop = UDim.new(0, 9)
navPadding.Parent = sidebar

-- Content

local content = Instance.new("ScrollingFrame")
content.Size = UDim2.fromOffset(240, 355)
content.Position = UDim2.fromOffset(140, 91)
content.BackgroundColor3 = PANEL
content.BorderSizePixel = 0
content.ScrollBarThickness = 4
content.ScrollBarImageColor3 = RED
content.CanvasSize = UDim2.new()
content.AutomaticCanvasSize = Enum.AutomaticSize.Y
content.Parent = main

Instance.new("UICorner", content).CornerRadius =
    UDim.new(0, 8)

local contentLayout = Instance.new("UIListLayout")
contentLayout.Padding = UDim.new(0, 9)
contentLayout.Parent = content

local contentPadding = Instance.new("UIPadding")
contentPadding.PaddingTop = UDim.new(0, 12)
contentPadding.PaddingLeft = UDim.new(0, 10)
contentPadding.PaddingRight = UDim.new(0, 10)
contentPadding.PaddingBottom = UDim.new(0, 12)
contentPadding.Parent = content

local enabled = {}
local markers = {}

local function notify(message)
    status.Text = message
end

local function clearContent()
    for _, item in ipairs(content:GetChildren()) do
        if item:IsA("GuiObject") and
            item ~= contentLayout and
            item ~= contentPadding then
            item:Destroy()
        end
    end
end

local function heading(text)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 0, 35)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = RED
    label.Font = Enum.Font.GothamBold
    label.TextSize = 17
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = content
end

local function makeButton(text, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 0, 42)
    button.BackgroundColor3 = Color3.fromRGB(145, 5, 30)
    button.Text = text
    button.TextColor3 = WHITE
    button.Font = Enum.Font.GothamBold
    button.TextSize = 13
    button.AutoButtonColor = false
    button.Parent = content

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 8)

    local stroke = Instance.new("UIStroke", button)
    stroke.Color = RED
    stroke.Thickness = 1.5

    button.MouseEnter:Connect(function()
        TweenService:Create(button,
            TweenInfo.new(0.15),
            {BackgroundColor3 = Color3.fromRGB(255, 0, 45)}
        ):Play()
    end)

    button.MouseLeave:Connect(function()
        TweenService:Create(button,
            TweenInfo.new(0.15),
            {BackgroundColor3 = Color3.fromRGB(145, 5, 30)}
        ):Play()
    end)

    button.MouseButton1Click:Connect(callback)

    return button
end

-- Feature toggle

local function makeToggle(name, callback)
    enabled[name] = false

    local button

    button = makeButton(name .. " : OFF", function()
        enabled[name] = not enabled[name]

        button.Text = name ..
            (enabled[name] and " : ON" or " : OFF")

        callback(enabled[name])
    end)

    return button
end

-- Object marker system

local function clearMarkers()
    for object, marker in pairs(markers) do
        marker:Destroy()
        markers[object] = nil
    end
end

local function showTaggedObjects(tag, color)
    clearMarkers()

    local count = 0

    for _, object in ipairs(
        CollectionService:GetTagged(tag)
    ) do
        if object:IsDescendantOf(workspace) then
            local part = object:IsA("BasePart") and object
                or object:IsA("Model") and
                (object.PrimaryPart or
                object:FindFirstChildWhichIsA("BasePart", true))

            if part then
                local marker = Instance.new("Highlight")
                marker.Adornee = object
                marker.FillColor = color
                marker.OutlineColor = RED
                marker.FillTransparency = 0.75
                marker.Parent = gui

                markers[object] = marker
                count += 1
            end
        end
    end

    return count
end

-- Discovery system

local function findTagged(tag, description)
    local found = {}

    for _, object in ipairs(
        CollectionService:GetTagged(tag)
    ) do
        if object:IsDescendantOf(workspace) then
            table.insert(found, object)
        end
    end

    notify(description .. ": " .. #found .. " FOUND")

    for _, object in ipairs(found) do
        print(description, object:GetFullName())
    end

    return found
end

-- Dashboard

local function dashboard()
    clearContent()

    heading("COMMAND DASHBOARD")

    makeButton("SYSTEM STATUS", function()
        notify("ALL INTERFACE SYSTEMS ONLINE")
    end)

    makeButton("PLAYER INFORMATION", function()
        notify("PLAYER: " .. player.Name)
    end)

    makeButton("RESET MARKERS", function()
        clearMarkers()
        notify("MARKERS CLEARED")
    end)
end

-- Main feature page

local function features()
    clearContent()
    heading("EIGHT FEATURE MODULES")

    makeToggle("AUTO FARM", function(on)
        remote:FireServer("AutoFarm", on)
        notify(on and "FARM MODE REQUESTED"
            or "FARM MODE STOPPED")
    end)

    makeToggle("ESP", function(on)
        if on then
            local count = showTaggedObjects(
                "Trackable",
                Color3.fromRGB(255, 35, 55)
            )
            notify("OBJECTS MARKED: " .. count)
        else
            clearMarkers()
            notify("ESP DISABLED")
        end
    end)

    makeToggle("AIM TRAINING", function(on)
        remote:FireServer("AimTraining", on)
        notify(on and "TRAINING ENABLED"
            or "TRAINING DISABLED")
    end)

    makeButton("FIND SEA EVENTS", function()
        findTagged("SeaEvent", "SEA EVENTS")
    end)

    makeToggle("AUTO V4", function(on)
        remote:FireServer("V4Training", on)
        notify(on and "V4 TRAINING REQUESTED"
            or "V4 TRAINING STOPPED")
    end)

    makeToggle("AUTO RAID", function(on)
        remote:FireServer("RaidMode", on)
        notify(on and "RAID MODE REQUESTED"
            or "RAID MODE STOPPED")
    end)

    makeButton("FIND LEVIATHAN", function()
        findTagged("Leviathan", "LEVIATHAN")
    end)

    makeButton("FIND MIRAGE ISLAND", function()
        findTagged("MirageIsland", "MIRAGE ISLAND")
    end)
end

-- Settings page

local function settings()
    clearContent()
    heading("PANEL SETTINGS")

    makeButton("RED THEME", function()
        outline.Color = Color3.fromRGB(255, 25, 55)
        title.TextColor3 = RED
        notify("RED THEME SELECTED")
    end)

    makeButton("PURPLE THEME", function()
        local purple = Color3.fromRGB(170, 50, 255)
        outline.Color = purple
        title.TextColor3 = purple
        notify("PURPLE THEME SELECTED")
    end)

    makeButton("RESET MARKERS", function()
        clearMarkers()
        notify("MARKERS RESET")
    end)
end

-- Navigation buttons

local function navButton(text, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -12, 0, 43)
    button.BackgroundColor3 = Color3.fromRGB(120, 5, 25)
    button.Text = text
    button.TextColor3 = WHITE
    button.TextSize = 11
    button.Font = Enum.Font.GothamBold
    button.Parent = sidebar

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 7)

    button.MouseButton1Click:Connect(callback)
end

navButton("DASHBOARD", dashboard)
navButton("FEATURES", features)
navButton("SETTINGS", settings)

dashboard()

-- RightShift opens/closes the GUI

UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end

    if input.KeyCode == Enum.KeyCode.RightShift then
        main.Visible = not main.Visible
    end
end)

print("RED COMMAND PANEL v4.0 LOADED")
