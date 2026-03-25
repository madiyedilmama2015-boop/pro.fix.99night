print("MADI DIAMOND HUB PRO Loaded - VOIDWARE STYLE")

local plr = game.Players.LocalPlayer
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

repeat task.wait() until plr and plr.Character

-- SETTINGS
local settings = {
    bringEnabled = false,
    bringRange = 5,
    resourceType = "Flower",
    autoEnabled = false,
    autoCampfire = false,
    autoFood = false,
    autoBolts = false,
    teleportEnabled = false,
    rgbTheme = false,
}

local resources = {
    Flower = "Flower",
    Gold = "GoldStack",
    Wood = "WoodLog",
    Stone = "Stone",
    Berry = "Berry",
    Mushroom = "Mushroom",
}

-- GUI
local gui = Instance.new("ScreenGui")
gui.Parent = plr:WaitForChild("PlayerGui")
gui.ResetOnSpawn = false

-- SPLASH PRO VOIDWARE
local splashFrame = Instance.new("Frame", gui)
splashFrame.Size = UDim2.new(0, 400, 0, 150)
splashFrame.Position = UDim2.new(0.5, -200, 0.5, -75)
splashFrame.BackgroundColor3 = Color3.fromRGB(20, 5, 30)
splashFrame.BackgroundTransparency = 0.2
splashFrame.BorderSizePixel = 0
Instance.new("UICorner", splashFrame).CornerRadius = UDim.new(0, 25)

local splashText = Instance.new("TextLabel", splashFrame)
splashText.Size = UDim2.new(1, 0, 1, 0)
splashText.BackgroundTransparency = 1
splashText.Text = "💎 MADI DIAMOND HUB PRO 💎"
splashText.TextColor3 = Color3.fromRGB(200,100,255)
splashText.TextSize = 28
splashText.Font = Enum.Font.GothamBold
splashText.TextScaled = true

local subText = Instance.new("TextLabel", splashFrame)
subText.Size = UDim2.new(1, 0, 0, 30)
subText.Position = UDim2.new(0, 0, 1, -35)
subText.BackgroundTransparency = 1
subText.Text = "💎 VOIDWARE PRO EDITION 💎"
subText.TextColor3 = Color3.fromRGB(255,180,255)
subText.TextSize = 14
subText.Font = Enum.Font.Gotham

task.wait(1)
splashFrame:Destroy()

-- OPEN BUTTON
local openBtn = Instance.new("TextButton", gui)
openBtn.Size = UDim2.new(0,50,0,50)
openBtn.Position = UDim2.new(0,20,0.5,-25)
openBtn.Text = "+"
openBtn.BackgroundColor3 = Color3.fromRGB(120,40,80)
openBtn.TextColor3 = Color3.new(1,1,1)
openBtn.Visible = false
openBtn.TextSize = 24
Instance.new("UICorner", openBtn)

-- MAIN
local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0,650,0,550)
main.Position = UDim2.new(0.5,-325,0.5,-275)
main.BackgroundColor3 = Color3.fromRGB(30,5,40)
main.BackgroundTransparency = 0.05
Instance.new("UICorner", main)

-- TOP
local top = Instance.new("Frame", main)
top.Size = UDim2.new(1,0,0,45)
top.BackgroundColor3 = Color3.fromRGB(70,10,70)
Instance.new("UICorner", top)

local title = Instance.new("TextLabel", top)
title.Size = UDim2.new(1,0,1,0)
title.BackgroundTransparency = 1
title.Text = "💎 MADI DIAMOND HUB | PRO"
title.TextColor3 = Color3.fromRGB(220,120,255)
title.Font = Enum.Font.GothamBold
title.TextSize = 16

-- HIDE BUTTON
local hide = Instance.new("TextButton", top)
hide.Size = UDim2.new(0,40,0,30)
hide.Position = UDim2.new(1,-45,0.5,-15)
hide.Text = "-"
hide.BackgroundColor3 = Color3.fromRGB(120,40,80)
hide.TextColor3 = Color3.new(1,1,1)
hide.TextSize = 20
Instance.new("UICorner", hide)

-- DRAG LOGIC
local dragging=false
local dragStart,startPos

top.InputBegan:Connect(function(input)
    if input.UserInputType==Enum.UserInputType.MouseButton1 then
        dragging=true
        dragStart=input.Position
        startPos=main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging then
        local delta=input.Position-dragStart
        main.Position=UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset+delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset+delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType==Enum.UserInputType.MouseButton1 then
        dragging=false
    end
end)

-- SIDEBAR & TABS
local sidebar = Instance.new("Frame", main)
sidebar.Size = UDim2.new(0,170,1,-45)
sidebar.Position = UDim2.new(0,0,0,45)
sidebar.BackgroundColor3 = Color3.fromRGB(55,10,55)

local content = Instance.new("Frame", main)
content.Size = UDim2.new(1,-170,1,-45)
content.Position = UDim2.new(0,170,0,45)
content.BackgroundTransparency = 1

local function tab(name,y)
    local b = Instance.new("TextButton", sidebar)
    b.Size = UDim2.new(1,0,0,50)
    b.Position = UDim2.new(0,0,0,y)
    b.Text = name
    b.BackgroundColor3 = Color3.fromRGB(100,20,100)
    b.TextColor3 = Color3.fromRGB(255,200,255)
    b.Font = Enum.Font.Gotham
    Instance.new("UICorner", b)
    b.MouseEnter:Connect(function()
        TweenService:Create(b, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(150,50,150)}):Play()
    end)
    b.MouseLeave:Connect(function()
        TweenService:Create(b, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(100,20,100)}):Play()
    end)
    return b
end

local tabs = {
    Main = tab("MAIN", 0),
    Bring = tab("BRING", 55),
    Auto = tab("AUTO", 110),
    Teleport = tab("TELEPORT", 165),
    Settings = tab("SETTINGS", 220)
}

local pages = {}
for k,_ in pairs(tabs) do
    local p = Instance.new("ScrollingFrame", content)
    p.Size = UDim2.new(1,-20,1,-20)
    p.Position = UDim2.new(0,10,0,10)
    p.BackgroundTransparency = 1
    p.Visible = false
    p.CanvasSize = UDim2.new(0,0,0,0)
    p.ScrollBarThickness = 4
    pages[k] = p
end
pages.Main.Visible = true

for name,btn in pairs(tabs) do
    btn.MouseButton1Click:Connect(function()
        for _,p in pairs(pages) do p.Visible=false end
        pages[name].Visible=true
    end)
end

-- BUTTON / TOGGLE / DROPDOWN FUNCTIONS (Voidware Colors)
local function button(parent,text,y, callback)
    local b = Instance.new("TextButton", parent)
    b.Size = UDim2.new(0.8,0,0,45)
    b.Position = UDim2.new(0.1,0,0,y)
    b.Text = text
    b.BackgroundColor3 = Color3.fromRGB(130,30,180)
    b.TextColor3 = Color3.fromRGB(255,200,255)
    b.Font = Enum.Font.Gotham
    b.TextSize = 14
    Instance.new("UICorner", b)
    if callback then b.MouseButton1Click:Connect(callback) end
    return b
end

local function toggle(parent,text,y,settingName)
    local t = false
    local b = button(parent,text,y,function()
        t = not t
        settings[settingName] = t
        b.BackgroundColor3 = t and Color3.fromRGB(200,60,255) or Color3.fromRGB(130,30,180)
    end)
    return b
end

-- MAIN PAGE
button(pages.Main,"💜 Rainbow Theme",0,function() settings.rgbTheme = not settings.rgbTheme end)

-- BRING PAGE
toggle(pages.Bring,"Bring Enabled",0,"bringEnabled")
slider(pages.Bring,"Bring Range",1,50,5,55,function(val) settings.bringRange = val end)

-- AUTO PAGE
toggle(pages.Auto,"Auto Enabled",0,"autoEnabled")
toggle(pages.Auto,"Auto Campfire",55,"autoCampfire")
toggle(pages.Auto,"Auto Food",110,"autoFood")
toggle(pages.Auto,"Auto Bolts",165,"autoBolts")

-- TELEPORT PAGE
toggle(pages.Teleport,"Teleport Enabled",0,"teleportEnabled")

-- SETTINGS PAGE
dropdown(pages.Settings,"Resource Type",{"Flower","GoldStack","WoodLog","Stone","Berry","Mushroom"},"Flower",0,function(val)
    settings.resourceType = val
end)

-- AUTO FUNCTIONS (Voidware Pro)
RunService.RenderStepped:Connect(function()
    if settings.autoEnabled then
        for _, obj in pairs(workspace:GetChildren()) do
            if obj.Name == settings.resourceType then
                obj.CFrame = plr.Character.HumanoidRootPart.CFrame
            end
        end
    end
    if settings.bringEnabled then
        for _, plrObj in pairs(game.Players:GetPlayers()) do
            if plrObj.Character and plrObj ~= plr then
                local root = plrObj.Character:FindFirstChild("HumanoidRootPart")
                if root then
                    root.CFrame = plr.Character.HumanoidRootPart.CFrame * CFrame.new(0,0,settings.bringRange)
                end
            end
        end
    end
end)
