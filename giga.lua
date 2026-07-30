-- // GIGA SCRIPT | Candy & Chocolate
-- // Made by giga

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer

local NEON_COLOR = Color3.fromRGB(0, 170, 255)
local NEON_COLOR2 = Color3.fromRGB(120, 0, 255)
local CORRECT_KEY = "freeall1337"
local DISCORD_LINK = "https://discord.gg/SAGp6Xqa"

-- Удаляем прошлое GUI
pcall(function()
    if game:GetService("CoreGui"):FindFirstChild("GigaScript") then
        game:GetService("CoreGui").GigaScript:Destroy()
    end
    if game:GetService("CoreGui"):FindFirstChild("GigaKey") then
        game:GetService("CoreGui").GigaKey:Destroy()
    end
end)

-- ==================== KEY SYSTEM GUI ====================
local KeyGui = Instance.new("ScreenGui")
KeyGui.Name = "GigaKey"
KeyGui.ResetOnSpawn = false
KeyGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

pcall(function() KeyGui.Parent = game:GetService("CoreGui") end)
if not KeyGui.Parent then
    pcall(function() KeyGui.Parent = gethui and gethui() or player:WaitForChild("PlayerGui") end)
end

local KeyFrame = Instance.new("Frame")
KeyFrame.Size = UDim2.new(0, 380, 0, 260)
KeyFrame.Position = UDim2.new(0.5, -190, 0.5, -130)
KeyFrame.BackgroundColor3 = Color3.fromRGB(20, 25, 35)
KeyFrame.BorderSizePixel = 0
KeyFrame.Active = true
KeyFrame.Draggable = true
KeyFrame.Parent = KeyGui

local KeyCorner = Instance.new("UICorner")
KeyCorner.CornerRadius = UDim.new(0, 12)
KeyCorner.Parent = KeyFrame

local KeyStroke = Instance.new("UIStroke")
KeyStroke.Color = NEON_COLOR
KeyStroke.Thickness = 2
KeyStroke.Transparency = 0.2
KeyStroke.Parent = KeyFrame

local KeyStrokeGrad = Instance.new("UIGradient")
KeyStrokeGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, NEON_COLOR),
    ColorSequenceKeypoint.new(0.5, NEON_COLOR2),
    ColorSequenceKeypoint.new(1, NEON_COLOR),
})
KeyStrokeGrad.Parent = KeyStroke

task.spawn(function()
    while KeyGui.Parent do
        for i = 0, 360, 2 do
            KeyStrokeGrad.Rotation = i
            task.wait(0.03)
        end
    end
end)

-- Логотип
local KeyLogo = Instance.new("TextLabel")
KeyLogo.Size = UDim2.new(1, -40, 0, 40)
KeyLogo.Position = UDim2.new(0, 20, 0, 20)
KeyLogo.BackgroundTransparency = 1
KeyLogo.Text = "GIGA SCRIPT"
KeyLogo.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyLogo.Font = Enum.Font.GothamBold
KeyLogo.TextSize = 24
KeyLogo.Parent = KeyFrame

local logoGrad = Instance.new("UIGradient")
logoGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, NEON_COLOR),
    ColorSequenceKeypoint.new(1, NEON_COLOR2),
})
logoGrad.Parent = KeyLogo

local KeySub = Instance.new("TextLabel")
KeySub.Size = UDim2.new(1, -40, 0, 20)
KeySub.Position = UDim2.new(0, 20, 0, 55)
KeySub.BackgroundTransparency = 1
KeySub.Text = "Enter your key to continue"
KeySub.TextColor3 = Color3.fromRGB(150, 155, 170)
KeySub.Font = Enum.Font.Gotham
KeySub.TextSize = 12
KeySub.Parent = KeyFrame

-- Поле ввода
local KeyInputBg = Instance.new("Frame")
KeyInputBg.Size = UDim2.new(1, -40, 0, 40)
KeyInputBg.Position = UDim2.new(0, 20, 0, 90)
KeyInputBg.BackgroundColor3 = Color3.fromRGB(30, 35, 50)
KeyInputBg.BorderSizePixel = 0
KeyInputBg.Parent = KeyFrame

local KeyInputCorner = Instance.new("UICorner")
KeyInputCorner.CornerRadius = UDim.new(0, 8)
KeyInputCorner.Parent = KeyInputBg

local KeyInputStroke = Instance.new("UIStroke")
KeyInputStroke.Color = NEON_COLOR
KeyInputStroke.Thickness = 1
KeyInputStroke.Transparency = 0.6
KeyInputStroke.Parent = KeyInputBg

local KeyInput = Instance.new("TextBox")
KeyInput.Size = UDim2.new(1, -20, 1, 0)
KeyInput.Position = UDim2.new(0, 10, 0, 0)
KeyInput.BackgroundTransparency = 1
KeyInput.Text = ""
KeyInput.PlaceholderText = "Введите ключ..."
KeyInput.PlaceholderColor3 = Color3.fromRGB(100, 105, 120)
KeyInput.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyInput.Font = Enum.Font.GothamSemibold
KeyInput.TextSize = 14
KeyInput.ClearTextOnFocus = false
KeyInput.Parent = KeyInputBg

KeyInput.Focused:Connect(function()
    TweenService:Create(KeyInputStroke, TweenInfo.new(0.2), {Transparency = 0}):Play()
end)
KeyInput.FocusLost:Connect(function()
    TweenService:Create(KeyInputStroke, TweenInfo.new(0.2), {Transparency = 0.6}):Play()
end)

-- Кнопка Check
local CheckBtn = Instance.new("TextButton")
CheckBtn.Size = UDim2.new(1, -40, 0, 40)
CheckBtn.Position = UDim2.new(0, 20, 0, 145)
CheckBtn.BackgroundColor3 = NEON_COLOR
CheckBtn.Text = "Check Key"
CheckBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CheckBtn.Font = Enum.Font.GothamBold
CheckBtn.TextSize = 14
CheckBtn.AutoButtonColor = false
CheckBtn.Parent = KeyFrame

local CheckCorner = Instance.new("UICorner")
CheckCorner.CornerRadius = UDim.new(0, 8)
CheckCorner.Parent = CheckBtn

-- Кнопка Discord
local DiscordBtn = Instance.new("TextButton")
DiscordBtn.Size = UDim2.new(1, -40, 0, 35)
DiscordBtn.Position = UDim2.new(0, 20, 0, 195)
DiscordBtn.BackgroundColor3 = Color3.fromRGB(88, 101, 242)
DiscordBtn.Text = "Get Key on Discord"
DiscordBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
DiscordBtn.Font = Enum.Font.GothamSemibold
DiscordBtn.TextSize = 13
DiscordBtn.AutoButtonColor = false
DiscordBtn.Parent = KeyFrame

local DiscordCorner = Instance.new("UICorner")
DiscordCorner.CornerRadius = UDim.new(0, 8)
DiscordCorner.Parent = DiscordBtn

local DiscordStroke = Instance.new("UIStroke")
DiscordStroke.Color = Color3.fromRGB(88, 101, 242)
DiscordStroke.Thickness = 1
DiscordStroke.Transparency = 0.3
DiscordStroke.Parent = DiscordBtn

-- Статус
local StatusLbl = Instance.new("TextLabel")
StatusLbl.Size = UDim2.new(1, -40, 0, 15)
StatusLbl.Position = UDim2.new(0, 20, 1, -20)
StatusLbl.BackgroundTransparency = 1
StatusLbl.Text = "by giga"
StatusLbl.TextColor3 = NEON_COLOR
StatusLbl.Font = Enum.Font.GothamBold
StatusLbl.TextSize = 11
StatusLbl.Parent = KeyFrame

-- Discord клик — копировать ссылку
DiscordBtn.MouseButton1Click:Connect(function()
    local copied = false
    pcall(function()
        if setclipboard then
            setclipboard(DISCORD_LINK)
            copied = true
        elseif toclipboard then
            toclipboard(DISCORD_LINK)
            copied = true
        end
    end)
    
    if copied then
        StatusLbl.Text = "Discord ссылка скопирована!"
        StatusLbl.TextColor3 = Color3.fromRGB(0, 255, 100)
    else
        StatusLbl.Text = DISCORD_LINK
        StatusLbl.TextColor3 = Color3.fromRGB(88, 101, 242)
    end
    
    task.wait(3)
    StatusLbl.Text = "by giga"
    StatusLbl.TextColor3 = NEON_COLOR
end)

-- Проверка ключа
local function LoadScript()
    KeyGui:Destroy()
    LoadMainScript()
end

CheckBtn.MouseButton1Click:Connect(function()
    if KeyInput.Text == CORRECT_KEY then
        StatusLbl.Text = "Ключ верный! Загрузка..."
        StatusLbl.TextColor3 = Color3.fromRGB(0, 255, 100)
        TweenService:Create(CheckBtn, TweenInfo.new(0.3), {BackgroundColor3 = Color3.fromRGB(0, 200, 100)}):Play()
        task.wait(1)
        LoadScript()
    else
        StatusLbl.Text = "Неверный ключ!"
        StatusLbl.TextColor3 = Color3.fromRGB(255, 60, 60)
        TweenService:Create(CheckBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(255, 60, 60)}):Play()
        task.wait(1)
        TweenService:Create(CheckBtn, TweenInfo.new(0.3), {BackgroundColor3 = NEON_COLOR}):Play()
        task.wait(2)
        StatusLbl.Text = "by giga"
        StatusLbl.TextColor3 = NEON_COLOR
    end
end)

KeyInput.FocusLost:Connect(function(enter)
    if enter and KeyInput.Text == CORRECT_KEY then
        CheckBtn.MouseButton1Click:Fire()
    end
end)

-- ==================== ОСНОВНОЙ СКРИПТ ====================
function LoadMainScript()

local flySpeed = 60
local speedHackEnabled = false
local speedValue = 100
local flying = false
local noclipping = false
local infJump = false
local flyBV, flyBG

local function getChar() return player.Character or player.CharacterAdded:Wait() end
local function getHum() 
    local c = getChar()
    return c:FindFirstChildOfClass("Humanoid")
end
local function getHRP() 
    local c = getChar()
    return c:FindFirstChild("HumanoidRootPart")
end

-- Обход античита
pcall(function()
    if hookmetamethod and getnamecallmethod and checkcaller then
        local oldNamecall
        oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
            local method = getnamecallmethod()
            if not checkcaller() then
                if method == "Kick" and self:IsA("Player") then
                    return nil
                end
                if method == "FireServer" or method == "InvokeServer" then
                    local name = tostring(self.Name):lower()
                    if name:find("anticheat") or name:find("detect") or name:find("report") or name:find("kick") or name:find("ban") then
                        return nil
                    end
                end
            end
            return oldNamecall(self, ...)
        end)
    end
end)

local function applySpeed(v)
    pcall(function()
        local hum = getHum()
        if hum then hum.WalkSpeed = v end
    end)
end

local function AddNeon(parent, color, thickness)
    local stroke = Instance.new("UIStroke")
    stroke.Color = color or NEON_COLOR
    stroke.Thickness = thickness or 1.5
    stroke.Transparency = 0.3
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke.Parent = parent
    return stroke
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "GigaScript"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local parented = false
pcall(function()
    ScreenGui.Parent = game:GetService("CoreGui")
    parented = true
end)
if not parented then
    pcall(function()
        ScreenGui.Parent = gethui and gethui() or player:WaitForChild("PlayerGui")
    end)
end

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 720, 0, 500)
Main.Position = UDim2.new(0.5, -360, 0.5, -250)
Main.BackgroundColor3 = Color3.fromRGB(20, 25, 35)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 10)
MainCorner.Parent = Main

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = NEON_COLOR
MainStroke.Thickness = 2
MainStroke.Transparency = 0.2
MainStroke.Parent = Main

local strokeGradient = Instance.new("UIGradient")
strokeGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, NEON_COLOR),
    ColorSequenceKeypoint.new(0.5, NEON_COLOR2),
    ColorSequenceKeypoint.new(1, NEON_COLOR),
})
strokeGradient.Parent = MainStroke

task.spawn(function()
    while ScreenGui.Parent do
        for i = 0, 360, 2 do
            strokeGradient.Rotation = i
            task.wait(0.03)
        end
    end
end)

local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 180, 1, 0)
Sidebar.BackgroundColor3 = Color3.fromRGB(15, 20, 30)
Sidebar.BorderSizePixel = 0
Sidebar.Parent = Main

local SidebarCorner = Instance.new("UICorner")
SidebarCorner.CornerRadius = UDim.new(0, 10)
SidebarCorner.Parent = Sidebar

local SidebarFix = Instance.new("Frame")
SidebarFix.Size = UDim2.new(0, 15, 1, 0)
SidebarFix.Position = UDim2.new(1, -15, 0, 0)
SidebarFix.BackgroundColor3 = Color3.fromRGB(15, 20, 30)
SidebarFix.BorderSizePixel = 0
SidebarFix.Parent = Sidebar

local Divider = Instance.new("Frame")
Divider.Size = UDim2.new(0, 2, 1, -20)
Divider.Position = UDim2.new(1, -2, 0, 10)
Divider.BackgroundColor3 = NEON_COLOR
Divider.BorderSizePixel = 0
Divider.Parent = Sidebar

local dividerGradient = Instance.new("UIGradient")
dividerGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, NEON_COLOR),
    ColorSequenceKeypoint.new(1, NEON_COLOR2),
})
dividerGradient.Rotation = 90
dividerGradient.Parent = Divider

local Logo = Instance.new("TextLabel")
Logo.Size = UDim2.new(1, -20, 0, 50)
Logo.Position = UDim2.new(0, 20, 0, 15)
Logo.BackgroundTransparency = 1
Logo.Text = "GIGA SCRIPT"
Logo.TextColor3 = Color3.fromRGB(255, 255, 255)
Logo.Font = Enum.Font.GothamBold
Logo.TextSize = 20
Logo.TextXAlignment = Enum.TextXAlignment.Left
Logo.Parent = Sidebar

local logoGradient = Instance.new("UIGradient")
logoGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, NEON_COLOR),
    ColorSequenceKeypoint.new(1, NEON_COLOR2),
})
logoGradient.Parent = Logo

local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, -180, 0, 65)
TopBar.Position = UDim2.new(0, 180, 0, 0)
TopBar.BackgroundColor3 = Color3.fromRGB(25, 30, 45)
TopBar.BorderSizePixel = 0
TopBar.Parent = Main

local TopBarCorner = Instance.new("UICorner")
TopBarCorner.CornerRadius = UDim.new(0, 10)
TopBarCorner.Parent = TopBar

local TopBarFix = Instance.new("Frame")
TopBarFix.Size = UDim2.new(1, 0, 0, 15)
TopBarFix.Position = UDim2.new(0, 0, 1, -15)
TopBarFix.BackgroundColor3 = Color3.fromRGB(25, 30, 45)
TopBarFix.BorderSizePixel = 0
TopBarFix.Parent = TopBar

local TopBarLeftFix = Instance.new("Frame")
TopBarLeftFix.Size = UDim2.new(0, 15, 1, 0)
TopBarLeftFix.BackgroundColor3 = Color3.fromRGB(25, 30, 45)
TopBarLeftFix.BorderSizePixel = 0
TopBarLeftFix.Parent = TopBar

local TopLine = Instance.new("Frame")
TopLine.Size = UDim2.new(1, -30, 0, 1)
TopLine.Position = UDim2.new(0, 15, 1, -1)
TopLine.BackgroundColor3 = NEON_COLOR
TopLine.BorderSizePixel = 0
TopLine.Parent = TopBar

local topLineGradient = Instance.new("UIGradient")
topLineGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, NEON_COLOR),
    ColorSequenceKeypoint.new(1, NEON_COLOR2),
})
topLineGradient.Parent = TopLine

local SaveBtn = Instance.new("TextButton")
SaveBtn.Size = UDim2.new(0, 90, 0, 35)
SaveBtn.Position = UDim2.new(0, 15, 0.5, -17)
SaveBtn.BackgroundColor3 = Color3.fromRGB(35, 40, 55)
SaveBtn.Text = "  Save"
SaveBtn.TextColor3 = Color3.fromRGB(200, 200, 210)
SaveBtn.Font = Enum.Font.GothamSemibold
SaveBtn.TextSize = 13
SaveBtn.Parent = TopBar

local SaveCorner = Instance.new("UICorner")
SaveCorner.CornerRadius = UDim.new(0, 6)
SaveCorner.Parent = SaveBtn
AddNeon(SaveBtn, NEON_COLOR, 1)

local CategoryBtn = Instance.new("TextButton")
CategoryBtn.Size = UDim2.new(0, 150, 0, 35)
CategoryBtn.Position = UDim2.new(0, 115, 0.5, -17)
CategoryBtn.BackgroundColor3 = Color3.fromRGB(35, 40, 55)
CategoryBtn.Text = "  Main         v"
CategoryBtn.TextColor3 = Color3.fromRGB(200, 200, 210)
CategoryBtn.Font = Enum.Font.GothamSemibold
CategoryBtn.TextSize = 13
CategoryBtn.TextXAlignment = Enum.TextXAlignment.Left
CategoryBtn.Parent = TopBar

local CategoryCorner = Instance.new("UICorner")
CategoryCorner.CornerRadius = UDim.new(0, 6)
CategoryCorner.Parent = CategoryBtn
AddNeon(CategoryBtn, NEON_COLOR, 1)

-- Кнопка Discord справа в TopBar
local DiscordTopBtn = Instance.new("TextButton")
DiscordTopBtn.Size = UDim2.new(0, 100, 0, 35)
DiscordTopBtn.Position = UDim2.new(1, -115, 0.5, -17)
DiscordTopBtn.BackgroundColor3 = Color3.fromRGB(88, 101, 242)
DiscordTopBtn.Text = "Discord"
DiscordTopBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
DiscordTopBtn.Font = Enum.Font.GothamBold
DiscordTopBtn.TextSize = 13
DiscordTopBtn.AutoButtonColor = false
DiscordTopBtn.Parent = TopBar

local DiscordTopCorner = Instance.new("UICorner")
DiscordTopCorner.CornerRadius = UDim.new(0, 6)
DiscordTopCorner.Parent = DiscordTopBtn

local DiscordTopStroke = Instance.new("UIStroke")
DiscordTopStroke.Color = Color3.fromRGB(88, 101, 242)
DiscordTopStroke.Thickness = 1
DiscordTopStroke.Transparency = 0.3
DiscordTopStroke.Parent = DiscordTopBtn

DiscordTopBtn.MouseButton1Click:Connect(function()
    local copied = false
    pcall(function()
        if setclipboard then
            setclipboard(DISCORD_LINK)
            copied = true
        elseif toclipboard then
            toclipboard(DISCORD_LINK)
            copied = true
        end
    end)
    
    pcall(function()
        game.StarterGui:SetCore("SendNotification", {
            Title = "GIGA SCRIPT",
            Text = copied and "Discord ссылка скопирована!" or DISCORD_LINK,
            Duration = 4
        })
    end)
end)

local Categories = {
    {name = "Exploits", header = true},
    {name = "Main", icon = "*"},
    {name = "Info", header = true},
    {name = "About", icon = "i"},
}

local yPos = 85
local Tabs = {}

for _, cat in ipairs(Categories) do
    if cat.header then
        local header = Instance.new("TextLabel")
        header.Size = UDim2.new(1, -30, 0, 20)
        header.Position = UDim2.new(0, 20, 0, yPos)
        header.BackgroundTransparency = 1
        header.Text = cat.name
        header.TextColor3 = Color3.fromRGB(90, 100, 120)
        header.Font = Enum.Font.Gotham
        header.TextSize = 11
        header.TextXAlignment = Enum.TextXAlignment.Left
        header.Parent = Sidebar
        yPos = yPos + 25
    else
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(1, -30, 0, 30)
        btn.Position = UDim2.new(0, 15, 0, yPos)
        btn.BackgroundTransparency = 1
        btn.Text = "  " .. cat.icon .. "   " .. cat.name
        btn.TextColor3 = Color3.fromRGB(150, 155, 170)
        btn.Font = Enum.Font.GothamSemibold
        btn.TextSize = 13
        btn.TextXAlignment = Enum.TextXAlignment.Left
        btn.Parent = Sidebar
        Tabs[cat.name] = btn
        yPos = yPos + 32
    end
end

local UserFrame = Instance.new("Frame")
UserFrame.Size = UDim2.new(1, -35, 0, 50)
UserFrame.Position = UDim2.new(0, 10, 1, -65)
UserFrame.BackgroundColor3 = Color3.fromRGB(25, 30, 45)
UserFrame.BorderSizePixel = 0
UserFrame.Parent = Sidebar

local UserCorner = Instance.new("UICorner")
UserCorner.CornerRadius = UDim.new(0, 8)
UserCorner.Parent = UserFrame
AddNeon(UserFrame, NEON_COLOR2, 1)

local UserName = Instance.new("TextLabel")
UserName.Size = UDim2.new(1, -10, 0, 20)
UserName.Position = UDim2.new(0, 10, 0, 5)
UserName.BackgroundTransparency = 1
UserName.Text = player.Name
UserName.TextColor3 = Color3.fromRGB(255, 255, 255)
UserName.Font = Enum.Font.GothamBold
UserName.TextSize = 13
UserName.TextXAlignment = Enum.TextXAlignment.Left
UserName.Parent = UserFrame

local UserSub = Instance.new("TextLabel")
UserSub.Size = UDim2.new(1, -10, 0, 15)
UserSub.Position = UDim2.new(0, 10, 0, 25)
UserSub.BackgroundTransparency = 1
UserSub.Text = "by giga"
UserSub.TextColor3 = NEON_COLOR
UserSub.Font = Enum.Font.GothamBold
UserSub.TextSize = 11
UserSub.TextXAlignment = Enum.TextXAlignment.Left
UserSub.Parent = UserFrame

local ContentArea = Instance.new("Frame")
ContentArea.Size = UDim2.new(1, -200, 1, -80)
ContentArea.Position = UDim2.new(0, 195, 0, 75)
ContentArea.BackgroundTransparency = 1
ContentArea.Parent = Main

local Pages = {}

local function CreatePage(name)
    local page = Instance.new("Frame")
    page.Size = UDim2.new(1, 0, 1, 0)
    page.BackgroundTransparency = 1
    page.Visible = false
    page.Parent = ContentArea
    Pages[name] = page
    return page
end

local function CreateSection(parent, title, xPos, yPos, width, height)
    local section = Instance.new("Frame")
    section.Size = UDim2.new(0, width, 0, height)
    section.Position = UDim2.new(0, xPos, 0, yPos)
    section.BackgroundColor3 = Color3.fromRGB(25, 30, 45)
    section.BorderSizePixel = 0
    section.Parent = parent
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = section
    AddNeon(section, NEON_COLOR, 1)
    
    local titleLbl = Instance.new("TextLabel")
    titleLbl.Size = UDim2.new(1, -20, 0, 30)
    titleLbl.Position = UDim2.new(0, 15, 0, 8)
    titleLbl.BackgroundTransparency = 1
    titleLbl.Text = title
    titleLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
    titleLbl.Font = Enum.Font.GothamBold
    titleLbl.TextSize = 15
    titleLbl.TextXAlignment = Enum.TextXAlignment.Left
    titleLbl.Parent = section
    
    local sepLine = Instance.new("Frame")
    sepLine.Size = UDim2.new(1, -30, 0, 1)
    sepLine.Position = UDim2.new(0, 15, 0, 40)
    sepLine.BackgroundColor3 = NEON_COLOR
    sepLine.BackgroundTransparency = 0.5
    sepLine.BorderSizePixel = 0
    sepLine.Parent = section
    
    return section
end

local function CreateToggle(parent, text, yPos, callback)
    local holder = Instance.new("Frame")
    holder.Size = UDim2.new(1, -30, 0, 30)
    holder.Position = UDim2.new(0, 15, 0, yPos)
    holder.BackgroundTransparency = 1
    holder.Parent = parent
    
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -50, 1, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = Color3.fromRGB(200, 200, 210)
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 13
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = holder
    
    local togBg = Instance.new("TextButton")
    togBg.Size = UDim2.new(0, 36, 0, 18)
    togBg.Position = UDim2.new(1, -40, 0.5, -9)
    togBg.BackgroundColor3 = Color3.fromRGB(45, 50, 65)
    togBg.Text = ""
    togBg.AutoButtonColor = false
    togBg.Parent = holder
    
    local togBgCorner = Instance.new("UICorner")
    togBgCorner.CornerRadius = UDim.new(1, 0)
    togBgCorner.Parent = togBg
    
    local togStroke = Instance.new("UIStroke")
    togStroke.Color = Color3.fromRGB(60, 65, 80)
    togStroke.Thickness = 1
    togStroke.Parent = togBg
    
    local circle = Instance.new("Frame")
    circle.Size = UDim2.new(0, 14, 0, 14)
    circle.Position = UDim2.new(0, 2, 0.5, -7)
    circle.BackgroundColor3 = Color3.fromRGB(120, 125, 140)
    circle.BorderSizePixel = 0
    circle.Parent = togBg
    
    local circleCorner = Instance.new("UICorner")
    circleCorner.CornerRadius = UDim.new(1, 0)
    circleCorner.Parent = circle
    
    local state = false
    togBg.MouseButton1Click:Connect(function()
        state = not state
        if state then
            TweenService:Create(togBg, TweenInfo.new(0.2), {BackgroundColor3 = NEON_COLOR}):Play()
            TweenService:Create(togStroke, TweenInfo.new(0.2), {Color = NEON_COLOR, Transparency = 0}):Play()
            TweenService:Create(circle, TweenInfo.new(0.2), {Position = UDim2.new(1, -16, 0.5, -7), BackgroundColor3 = Color3.fromRGB(255,255,255)}):Play()
        else
            TweenService:Create(togBg, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(45, 50, 65)}):Play()
            TweenService:Create(togStroke, TweenInfo.new(0.2), {Color = Color3.fromRGB(60, 65, 80), Transparency = 0}):Play()
            TweenService:Create(circle, TweenInfo.new(0.2), {Position = UDim2.new(0, 2, 0.5, -7), BackgroundColor3 = Color3.fromRGB(120, 125, 140)}):Play()
        end
        pcall(callback, state)
    end)
end

local function CreateTextBox(parent, text, yPos, default, callback)
    local holder = Instance.new("Frame")
    holder.Size = UDim2.new(1, -30, 0, 35)
    holder.Position = UDim2.new(0, 15, 0, yPos)
    holder.BackgroundTransparency = 1
    holder.Parent = parent
    
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(0.5, 0, 1, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = Color3.fromRGB(200, 200, 210)
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 13
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = holder
    
    local boxBg = Instance.new("Frame")
    boxBg.Size = UDim2.new(0, 90, 0, 26)
    boxBg.Position = UDim2.new(1, -95, 0.5, -13)
    boxBg.BackgroundColor3 = Color3.fromRGB(45, 50, 65)
    boxBg.BorderSizePixel = 0
    boxBg.Parent = holder
    
    local boxCorner = Instance.new("UICorner")
    boxCorner.CornerRadius = UDim.new(0, 6)
    boxCorner.Parent = boxBg
    
    local boxStroke = Instance.new("UIStroke")
    boxStroke.Color = NEON_COLOR
    boxStroke.Thickness = 1
    boxStroke.Transparency = 0.5
    boxStroke.Parent = boxBg
    
    local box = Instance.new("TextBox")
    box.Size = UDim2.new(1, -10, 1, 0)
    box.Position = UDim2.new(0, 5, 0, 0)
    box.BackgroundTransparency = 1
    box.Text = tostring(default)
    box.PlaceholderText = tostring(default)
    box.TextColor3 = Color3.fromRGB(255, 255, 255)
    box.Font = Enum.Font.GothamSemibold
    box.TextSize = 13
    box.ClearTextOnFocus = false
    box.Parent = boxBg
    
    box.Focused:Connect(function()
        TweenService:Create(boxStroke, TweenInfo.new(0.2), {Transparency = 0, Color = NEON_COLOR}):Play()
    end)
    
    box.FocusLost:Connect(function()
        TweenService:Create(boxStroke, TweenInfo.new(0.2), {Transparency = 0.5}):Play()
        local num = tonumber(box.Text)
        if num then
            pcall(callback, num)
        else
            box.Text = tostring(default)
        end
    end)
end

local MainPage = CreatePage("Main")

local ExploitsSection = CreateSection(MainPage, "Exploits", 0, 0, 280, 280)
CreateToggle(ExploitsSection, "Speed Hack", 55, function(state)
    speedHackEnabled = state
    if state then applySpeed(speedValue) else applySpeed(16) end
end)
CreateToggle(ExploitsSection, "Noclip", 90, function(state) noclipping = state end)
CreateToggle(ExploitsSection, "Infinite Jump", 125, function(state) infJump = state end)
CreateToggle(ExploitsSection, "Fly", 160, function(state)
    flying = state
    if state then
        local hrp = getHRP()
        if not hrp then return end
        flyBV = Instance.new("BodyVelocity")
        flyBV.MaxForce = Vector3.new(9e9, 9e9, 9e9)
        flyBV.Velocity = Vector3.new(0,0,0)
        flyBV.Parent = hrp
        flyBG = Instance.new("BodyGyro")
        flyBG.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
        flyBG.P = 9999
        flyBG.Parent = hrp
    else
        if flyBV then flyBV:Destroy() flyBV = nil end
        if flyBG then flyBG:Destroy() flyBG = nil end
    end
end)

local ValuesSection = CreateSection(MainPage, "Values", 295, 0, 280, 280)
CreateTextBox(ValuesSection, "Walk Speed", 60, 100, function(v)
    speedValue = v
    if speedHackEnabled then applySpeed(v) end
end)
CreateTextBox(ValuesSection, "Fly Speed", 105, 60, function(v)
    flySpeed = v
end)

local AboutPage = CreatePage("About")

local InfoSection = CreateSection(AboutPage, "Info", 0, 0, 575, 280)
local infoTxt = Instance.new("TextLabel")
infoTxt.Size = UDim2.new(1, -30, 1, -60)
infoTxt.Position = UDim2.new(0, 15, 0, 55)
infoTxt.BackgroundTransparency = 1
infoTxt.Text = "• Escape - +15 Speed\n• RightShift - Toggle GUI\n• WASD - движение при Fly\n• Space/Ctrl - вверх/вниз при Fly\n\n• Anti-Cheat Bypass: активен\n• Discord: " .. DISCORD_LINK .. "\n• Made by giga\n• Game: Candy & Chocolate"
infoTxt.TextColor3 = Color3.fromRGB(180, 185, 200)
infoTxt.Font = Enum.Font.Gotham
infoTxt.TextSize = 14
infoTxt.TextXAlignment = Enum.TextXAlignment.Left
infoTxt.TextYAlignment = Enum.TextYAlignment.Top
infoTxt.Parent = InfoSection

local function SwitchTab(name)
    for _, page in pairs(Pages) do page.Visible = false end
    if Pages[name] then Pages[name].Visible = true end
    for tabName, btn in pairs(Tabs) do
        btn.TextColor3 = (tabName == name) and NEON_COLOR or Color3.fromRGB(150, 155, 170)
    end
    CategoryBtn.Text = "  " .. name .. "         v"
end

for tabName, btn in pairs(Tabs) do
    btn.MouseButton1Click:Connect(function()
        if Pages[tabName] then SwitchTab(tabName) end
    end)
end

SwitchTab("Main")

task.spawn(function()
    while task.wait(0.1) do
        if speedHackEnabled then
            pcall(function()
                local hum = getHum()
                if hum and hum.WalkSpeed ~= speedValue then
                    hum.WalkSpeed = speedValue
                end
            end)
        end
    end
end)

player.CharacterAdded:Connect(function(char)
    task.wait(1)
    if speedHackEnabled then
        pcall(function() char:WaitForChild("Humanoid").WalkSpeed = speedValue end)
    end
end)

RunService.Stepped:Connect(function()
    if noclipping then
        local char = player.Character
        if char then
            for _, v in pairs(char:GetDescendants()) do
                if v:IsA("BasePart") and v.CanCollide then v.CanCollide = false end
            end
        end
    end
end)

UserInputService.JumpRequest:Connect(function()
    if infJump then 
        pcall(function() 
            local hum = getHum()
            if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
        end) 
    end
end)

RunService.RenderStepped:Connect(function()
    if flying and flyBV and flyBG then
        local cam = workspace.CurrentCamera
        local moveDir = Vector3.new()
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveDir = moveDir + cam.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveDir = moveDir - cam.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveDir = moveDir - cam.CFrame.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveDir = moveDir + cam.CFrame.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then moveDir = moveDir + Vector3.new(0,1,0) end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then moveDir = moveDir - Vector3.new(0,1,0) end
        if moveDir.Magnitude > 0 then
            flyBV.Velocity = moveDir.Unit * flySpeed
        else
            flyBV.Velocity = Vector3.new(0,0,0)
        end
        flyBG.CFrame = cam.CFrame
    end
end)

UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.Escape then
        speedValue = speedValue + 15
        if speedHackEnabled then applySpeed(speedValue) end
        pcall(function()
            game.StarterGui:SetCore("SendNotification", {Title = "Giga Script", Text = "Speed +15 | Now: " .. speedValue, Duration = 1})
        end)
    end
    if input.KeyCode == Enum.KeyCode.RightShift then Main.Visible = not Main.Visible end
end)

pcall(function()
    game.StarterGui:SetCore("SendNotification", {Title = "GIGA SCRIPT", Text = "Загружен | by giga", Duration = 5})
end)
print("[GIGA SCRIPT] Loaded | by giga")

end -- конец LoadMainScript
