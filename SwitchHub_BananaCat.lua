-- ╔══════════════════════════════════════════╗
-- ║      SWITCH HUB - Blox Fruit Style       ║
-- ║           Beta Build v1.0                ║
-- ╚══════════════════════════════════════════╝

local Players        = game:GetService("Players")
local TweenService   = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService     = game:GetService("RunService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui   = LocalPlayer:WaitForChild("PlayerGui")

-- ═══════════════════════════════
--           COLORS
-- ═══════════════════════════════
local C = {
    BG          = Color3.fromRGB(18, 18, 18),
    BG2         = Color3.fromRGB(26, 26, 26),
    BG3         = Color3.fromRGB(35, 35, 35),
    GOLD        = Color3.fromRGB(255, 200, 50),
    GOLD_DIM    = Color3.fromRGB(180, 130, 20),
    WHITE       = Color3.fromRGB(255, 255, 255),
    GRAY        = Color3.fromRGB(160, 160, 160),
    GRAY2       = Color3.fromRGB(90, 90, 90),
    SECTION_BG  = Color3.fromRGB(40, 35, 10),
    CHECK_BORDER= Color3.fromRGB(200, 155, 30),
    SLIDER_FILL = Color3.fromRGB(160, 120, 20),
    INPUT_BG    = Color3.fromRGB(50, 50, 50),
}

-- ═══════════════════════════════
--          SCREEN GUI
-- ═══════════════════════════════
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "SwitchHub"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = PlayerGui

-- ═══════════════════════════════
--      AVATAR TOGGLE BUTTON
-- ═══════════════════════════════
local ToggleHolder = Instance.new("Frame")
ToggleHolder.Size = UDim2.new(0, 52, 0, 52)
ToggleHolder.Position = UDim2.new(0, 8, 1, -68)
ToggleHolder.BackgroundTransparency = 1
ToggleHolder.Parent = ScreenGui

-- Pulse ring
local PulseRing = Instance.new("Frame")
PulseRing.Size = UDim2.new(1, 10, 1, 10)
PulseRing.Position = UDim2.new(0, -5, 0, -5)
PulseRing.BackgroundColor3 = C.GOLD
PulseRing.BackgroundTransparency = 0.6
PulseRing.ZIndex = 1
PulseRing.Parent = ToggleHolder
Instance.new("UICorner", PulseRing).CornerRadius = UDim.new(1, 0)

-- Avatar button
local AvatarBtn = Instance.new("ImageButton")
AvatarBtn.Size = UDim2.new(1, 0, 1, 0)
AvatarBtn.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
AvatarBtn.Image = "rbxassetid://16060333448"
AvatarBtn.ZIndex = 2
AvatarBtn.Parent = ToggleHolder
Instance.new("UICorner", AvatarBtn).CornerRadius = UDim.new(1, 0)

local AvatarStroke = Instance.new("UIStroke")
AvatarStroke.Color = C.WHITE
AvatarStroke.Thickness = 2
AvatarStroke.Parent = AvatarBtn

-- Status dot
local Dot = Instance.new("Frame")
Dot.Size = UDim2.new(0, 11, 0, 11)
Dot.Position = UDim2.new(1, -9, 1, -9)
Dot.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
Dot.ZIndex = 3
Dot.Parent = ToggleHolder
Instance.new("UICorner", Dot).CornerRadius = UDim.new(1, 0)

-- ═══════════════════════════════
--          MAIN FRAME
-- ═══════════════════════════════
local Main = Instance.new("Frame")
Main.Name = "SwitchHub_Main"
Main.Size = UDim2.new(0, 555, 0, 320)
Main.Position = UDim2.new(0.5, -277, 0.5, -160)
Main.BackgroundColor3 = C.BG
Main.BackgroundTransparency = 0.50
Main.ClipsDescendants = true
Main.Visible = false
Main.ZIndex = 5
Main.Parent = ScreenGui
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 6)

-- Outer white border (inset ~5px)
local OuterBorder = Instance.new("Frame")
OuterBorder.Size = UDim2.new(1, -10, 1, -10)
OuterBorder.Position = UDim2.new(0, 5, 0, 5)
OuterBorder.BackgroundTransparency = 1
OuterBorder.ZIndex = 6
OuterBorder.Parent = Main
Instance.new("UICorner", OuterBorder).CornerRadius = UDim.new(0, 4)
local OBStroke = Instance.new("UIStroke")
OBStroke.Color = C.GOLD
OBStroke.Thickness = 1.5
OBStroke.Transparency = 0.3
OBStroke.Parent = OuterBorder

-- ═══════════════════════════════
--        TOP TITLE BAR
-- ═══════════════════════════════
local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 28)
TitleBar.BackgroundColor3 = C.BG2
TitleBar.BackgroundTransparency = 0.3
TitleBar.ZIndex = 7
TitleBar.Parent = Main
Instance.new("UICorner", TitleBar).CornerRadius = UDim.new(0, 6)

-- Fix bottom corners of title bar
local TitleFix = Instance.new("Frame")
TitleFix.Size = UDim2.new(1, 0, 0, 10)
TitleFix.Position = UDim2.new(0, 0, 1, -10)
TitleFix.BackgroundColor3 = C.BG2
TitleFix.BackgroundTransparency = 0.3
TitleFix.ZIndex = 7
TitleFix.Parent = TitleBar

-- Gold bottom line under title bar
local TitleLine = Instance.new("Frame")
TitleLine.Size = UDim2.new(1, 0, 0, 2)
TitleLine.Position = UDim2.new(0, 0, 1, -2)
TitleLine.BackgroundColor3 = C.GOLD
TitleLine.ZIndex = 8
TitleLine.Parent = TitleBar

-- Title text  "Switch Hub - Blox Fruit"
local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, -10, 1, 0)
TitleLabel.Position = UDim2.new(0, 10, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.ZIndex = 9
TitleLabel.Parent = TitleBar
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextSize = 13
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.TextColor3 = C.WHITE

-- "Switch" in gold, rest in white via RichText
TitleLabel.RichText = true
TitleLabel.Text = '<font color="rgb(255,200,50)">Switch Hub</font> <font color="rgb(180,180,180)">- Blox Fruit</font>'

-- Beta badge
local BetaTag = Instance.new("TextLabel")
BetaTag.Size = UDim2.new(0, 36, 0, 14)
BetaTag.Position = UDim2.new(1, -45, 0.5, -7)
BetaTag.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
BetaTag.Text = "BETA"
BetaTag.TextColor3 = C.WHITE
BetaTag.TextSize = 8
BetaTag.Font = Enum.Font.GothamBold
BetaTag.ZIndex = 10
BetaTag.Parent = TitleBar
Instance.new("UICorner", BetaTag).CornerRadius = UDim.new(1, 0)

-- Draggable title bar
local dragging, dragStart, startPos = false, nil, nil
TitleBar.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging, dragStart, startPos = true, i.Position, Main.Position
    end
end)
TitleBar.InputEnded:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
end)
UserInputService.InputChanged:Connect(function(i)
    if dragging and i.UserInputType == Enum.UserInputType.MouseMovement then
        local d = i.Position - dragStart
        Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
    end
end)

-- ═══════════════════════════════
--       LEFT PANEL (Tabs)
-- ═══════════════════════════════
local LeftPanel = Instance.new("Frame")
LeftPanel.Size = UDim2.new(0, 158, 1, -28)
LeftPanel.Position = UDim2.new(0, 0, 0, 28)
LeftPanel.BackgroundColor3 = Color3.fromRGB(12, 10, 2)
LeftPanel.BackgroundTransparency = 0.15
LeftPanel.ZIndex = 6
LeftPanel.Parent = Main

local LPStroke = Instance.new("UIStroke")
LPStroke.Color = C.GOLD
LPStroke.Thickness = 1
LPStroke.Transparency = 0.55
LPStroke.Parent = LeftPanel

-- Right border line
local LeftBorder = Instance.new("Frame")
LeftBorder.Size = UDim2.new(0, 1, 1, 0)
LeftBorder.Position = UDim2.new(1, 0, 0, 0)
LeftBorder.BackgroundColor3 = C.GOLD
LeftBorder.BackgroundTransparency = 0.6
LeftBorder.ZIndex = 7
LeftBorder.Parent = LeftPanel

-- Search box
local SearchFrame = Instance.new("Frame")
SearchFrame.Size = UDim2.new(1, -12, 0, 26)
SearchFrame.Position = UDim2.new(0, 6, 0, 6)
SearchFrame.BackgroundColor3 = Color3.fromRGB(20, 16, 3)
SearchFrame.ZIndex = 7
SearchFrame.Parent = LeftPanel
Instance.new("UICorner", SearchFrame).CornerRadius = UDim.new(0, 5)

local SFStroke = Instance.new("UIStroke")
SFStroke.Color = C.GOLD
SFStroke.Thickness = 1
SFStroke.Transparency = 0.5
SFStroke.Parent = SearchFrame

local SearchBox = Instance.new("TextBox")
SearchBox.Size = UDim2.new(1, -8, 1, 0)
SearchBox.Position = UDim2.new(0, 8, 0, 0)
SearchBox.BackgroundTransparency = 1
SearchBox.PlaceholderText = "Search section or Func..."
SearchBox.PlaceholderColor3 = C.GRAY2
SearchBox.Text = ""
SearchBox.TextColor3 = C.GRAY
SearchBox.TextSize = 10
SearchBox.Font = Enum.Font.Gotham
SearchBox.TextXAlignment = Enum.TextXAlignment.Left
SearchBox.ZIndex = 8
SearchBox.Parent = SearchFrame

-- Tab scroll frame
local TabScroll = Instance.new("ScrollingFrame")
TabScroll.Size = UDim2.new(1, 0, 1, -38)
TabScroll.Position = UDim2.new(0, 0, 0, 38)
TabScroll.BackgroundTransparency = 1
TabScroll.ScrollBarThickness = 2
TabScroll.ScrollBarImageColor3 = C.GOLD
TabScroll.ZIndex = 7
TabScroll.Parent = LeftPanel

local TabLayout = Instance.new("UIListLayout")
TabLayout.Padding = UDim.new(0, 4)
TabLayout.Parent = TabScroll

local TabPad = Instance.new("UIPadding")
TabPad.PaddingLeft = UDim.new(0, 4)
TabPad.PaddingRight = UDim.new(0, 4)
TabPad.PaddingTop = UDim.new(0, 4)
TabPad.Parent = TabScroll

-- ═══════════════════════════════
--      RIGHT PANEL (Content)
-- ═══════════════════════════════
local RightPanel = Instance.new("Frame")
RightPanel.Size = UDim2.new(1, -158, 1, -28)
RightPanel.Position = UDim2.new(0, 158, 0, 28)
RightPanel.BackgroundTransparency = 1
RightPanel.ZIndex = 6
RightPanel.Parent = Main

-- ═══════════════════════════════
--        WIDGET BUILDERS
-- ═══════════════════════════════

-- Checkbox (BananaCat style - gold border square)
local function createCheckbox(parent, label, default)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -8, 0, 34)
    row.BackgroundColor3 = Color3.fromRGB(15, 12, 3)
    row.BackgroundTransparency = 0.2
    row.ZIndex = 9
    row.Parent = parent
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 5)

    local rowStroke = Instance.new("UIStroke")
    rowStroke.Color = C.GOLD
    rowStroke.Thickness = 1.2
    rowStroke.Transparency = 0.45
    rowStroke.Parent = row

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -44, 1, 0)
    lbl.Position = UDim2.new(0, 12, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = label
    lbl.TextColor3 = C.WHITE
    lbl.TextSize = 11
    lbl.Font = Enum.Font.GothamBold
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.ZIndex = 10
    lbl.Parent = row

    -- Gold border checkbox
    local box = Instance.new("Frame")
    box.Size = UDim2.new(0, 18, 0, 18)
    box.Position = UDim2.new(1, -28, 0.5, -9)
    box.BackgroundColor3 = C.BG
    box.BackgroundTransparency = 0.1
    box.ZIndex = 10
    box.Parent = row
    Instance.new("UICorner", box).CornerRadius = UDim.new(0, 3)

    local boxStroke = Instance.new("UIStroke")
    boxStroke.Color = C.CHECK_BORDER
    boxStroke.Thickness = 1.8
    boxStroke.Parent = box

    local checkMark = Instance.new("TextLabel")
    checkMark.Size = UDim2.new(1, 0, 1, 0)
    checkMark.BackgroundTransparency = 1
    checkMark.Text = "✓"
    checkMark.TextColor3 = C.GOLD
    checkMark.TextSize = 12
    checkMark.Font = Enum.Font.GothamBold
    checkMark.ZIndex = 11
    checkMark.Visible = default or false
    checkMark.Parent = box

    local state = default or false
    local clickBtn = Instance.new("TextButton")
    clickBtn.Size = UDim2.new(1, 0, 1, 0)
    clickBtn.BackgroundTransparency = 1
    clickBtn.Text = ""
    clickBtn.ZIndex = 12
    clickBtn.Parent = row

    clickBtn.MouseButton1Click:Connect(function()
        state = not state
        checkMark.Visible = state
        TweenService:Create(boxStroke, TweenInfo.new(0.1), {
            Color = state and C.GOLD or C.CHECK_BORDER
        }):Play()
    end)

    clickBtn.MouseEnter:Connect(function()
        TweenService:Create(rowStroke, TweenInfo.new(0.1), {Transparency = 0.1}):Play()
    end)
    clickBtn.MouseLeave:Connect(function()
        TweenService:Create(rowStroke, TweenInfo.new(0.1), {Transparency = 0.45}):Play()
    end)

    return row
end

-- Slider (BananaCat style - gold fill, value on right)
local function createSlider(parent, label, minV, maxV, defaultV)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -8, 0, 50)
    row.BackgroundColor3 = Color3.fromRGB(15, 12, 3)
    row.BackgroundTransparency = 0.2
    row.ZIndex = 9
    row.Parent = parent
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 5)

    local rowStroke = Instance.new("UIStroke")
    rowStroke.Color = C.GOLD
    rowStroke.Thickness = 1.2
    rowStroke.Transparency = 0.45
    rowStroke.Parent = row

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -70, 0, 22)
    lbl.Position = UDim2.new(0, 14, 0, 2)
    lbl.BackgroundTransparency = 1
    lbl.Text = label
    lbl.TextColor3 = C.WHITE
    lbl.TextSize = 11
    lbl.Font = Enum.Font.GothamBold
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.ZIndex = 10
    lbl.Parent = row

    -- Value display box (right side like in image)
    local valBox = Instance.new("Frame")
    valBox.Size = UDim2.new(0, 60, 0, 22)
    valBox.Position = UDim2.new(1, -72, 0, 2)
    valBox.BackgroundColor3 = C.INPUT_BG
    valBox.ZIndex = 10
    valBox.Parent = row
    Instance.new("UICorner", valBox).CornerRadius = UDim.new(0, 3)

    local valLbl = Instance.new("TextLabel")
    valLbl.Size = UDim2.new(1, 0, 1, 0)
    valLbl.BackgroundTransparency = 1
    valLbl.Text = tostring(defaultV)
    valLbl.TextColor3 = C.WHITE
    valLbl.TextSize = 11
    valLbl.Font = Enum.Font.GothamBold
    valLbl.ZIndex = 11
    valLbl.Parent = valBox

    -- Track background
    local trackBG = Instance.new("Frame")
    trackBG.Size = UDim2.new(1, -14, 0, 6)
    trackBG.Position = UDim2.new(0, 7, 0, 30)
    trackBG.BackgroundColor3 = C.BG3
    trackBG.ZIndex = 10
    trackBG.Parent = row
    Instance.new("UICorner", trackBG).CornerRadius = UDim.new(1, 0)

    local pct = (defaultV - minV) / (maxV - minV)
    local fill = Instance.new("Frame")
    fill.Size = UDim2.new(pct, 0, 1, 0)
    fill.BackgroundColor3 = C.GOLD_DIM
    fill.ZIndex = 11
    fill.Parent = trackBG
    Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

    -- Drag
    local draggingSlider = false
    local dragArea = Instance.new("TextButton")
    dragArea.Size = UDim2.new(1, 0, 0, 14)
    dragArea.Position = UDim2.new(0, 0, 0, 24)
    dragArea.BackgroundTransparency = 1
    dragArea.Text = ""
    dragArea.ZIndex = 12
    dragArea.Parent = row

    dragArea.MouseButton1Down:Connect(function() draggingSlider = true end)
    UserInputService.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 then draggingSlider = false end
    end)
    RunService.RenderStepped:Connect(function()
        if draggingSlider then
            local mX = UserInputService:GetMouseLocation().X
            local tX = trackBG.AbsolutePosition.X
            local tW = trackBG.AbsoluteSize.X
            local r = math.clamp((mX - tX) / tW, 0, 1)
            fill.Size = UDim2.new(r, 0, 1, 0)
            valLbl.Text = tostring(math.floor(minV + r * (maxV - minV)))
        end
    end)

    return row
end

-- Arrow row (like "Select Method Farm >")
local function createArrowRow(parent, label)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -8, 0, 34)
    row.BackgroundColor3 = Color3.fromRGB(15, 12, 3)
    row.BackgroundTransparency = 0.2
    row.ZIndex = 9
    row.Parent = parent
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 5)

    local rowStroke = Instance.new("UIStroke")
    rowStroke.Color = C.GOLD
    rowStroke.Thickness = 1.2
    rowStroke.Transparency = 0.45
    rowStroke.Parent = row

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -34, 1, 0)
    lbl.Position = UDim2.new(0, 12, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = label
    lbl.TextColor3 = C.WHITE
    lbl.TextSize = 11
    lbl.Font = Enum.Font.GothamBold
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.ZIndex = 10
    lbl.Parent = row

    local arrow = Instance.new("TextLabel")
    arrow.Size = UDim2.new(0, 20, 1, 0)
    arrow.Position = UDim2.new(1, -24, 0, 0)
    arrow.BackgroundTransparency = 1
    arrow.Text = ">"
    arrow.TextColor3 = C.GOLD
    arrow.TextSize = 14
    arrow.Font = Enum.Font.GothamBold
    arrow.ZIndex = 10
    arrow.Parent = row

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 1, 0)
    btn.BackgroundTransparency = 1
    btn.Text = ""
    btn.ZIndex = 12
    btn.Parent = row
    btn.MouseEnter:Connect(function()
        TweenService:Create(rowStroke, TweenInfo.new(0.1), {Transparency = 0.1}):Play()
    end)
    btn.MouseLeave:Connect(function()
        TweenService:Create(rowStroke, TweenInfo.new(0.1), {Transparency = 0.45}):Play()
    end)
    return row
end

-- Section header (gold bg style)
local function createSectionHeader(parent, label)
    local hdr = Instance.new("Frame")
    hdr.Size = UDim2.new(1, -8, 0, 28)
    hdr.BackgroundColor3 = Color3.fromRGB(40, 32, 5)
    hdr.BackgroundTransparency = 0.15
    hdr.ZIndex = 9
    hdr.Parent = parent
    Instance.new("UICorner", hdr).CornerRadius = UDim.new(0, 5)

    local hdrStroke = Instance.new("UIStroke")
    hdrStroke.Color = C.GOLD
    hdrStroke.Thickness = 1.4
    hdrStroke.Transparency = 0.25
    hdrStroke.Parent = hdr

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -12, 1, 0)
    lbl.Position = UDim2.new(0, 10, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = "  ▸  " .. label
    lbl.TextColor3 = C.GOLD
    lbl.TextSize = 12
    lbl.Font = Enum.Font.GothamBold
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.ZIndex = 10
    lbl.Parent = hdr

    return hdr
end

-- Sub section label (e.g., "Mastery Farm" button-like footer)
local function createSubSection(parent, label)
    local hdr = Instance.new("Frame")
    hdr.Size = UDim2.new(1, -8, 0, 26)
    hdr.BackgroundColor3 = Color3.fromRGB(25, 20, 5)
    hdr.BackgroundTransparency = 0.2
    hdr.ZIndex = 9
    hdr.Parent = parent
    Instance.new("UICorner", hdr).CornerRadius = UDim.new(0, 5)

    local hdrStroke = Instance.new("UIStroke")
    hdrStroke.Color = C.GOLD_DIM
    hdrStroke.Thickness = 1.2
    hdrStroke.Transparency = 0.3
    hdrStroke.Parent = hdr

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -12, 1, 0)
    lbl.Position = UDim2.new(0, 10, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = "── " .. label
    lbl.TextColor3 = C.GOLD
    lbl.TextSize = 11
    lbl.Font = Enum.Font.GothamBold
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.ZIndex = 10
    lbl.Parent = hdr

    return hdr
end

-- ═══════════════════════════════
--          TAB SYSTEM
-- ═══════════════════════════════

local tabList = {
    {name = "Shop"},
    {name = "Status And Server"},
    {name = "LocalPlayer"},
    {name = "Setting Farm"},
    {name = "Hold and Select Skill"},
    {name = "Farming"},
    {name = "Stack Farming"},
    {name = "Farming Other"},
    {name = "Fruit and Raid"},
    {name = "Sea Event"},
    {name = "Dungeon"},
    {name = "Auto Raid"},
}

local pages = {}
local tabBtns = {}
local activeTab = nil

-- Create scrollable content page
local function makePage(tabName)
    local scroll = Instance.new("ScrollingFrame")
    scroll.Size = UDim2.new(1, 0, 1, 0)
    scroll.BackgroundTransparency = 1
    scroll.ScrollBarThickness = 3
    scroll.ScrollBarImageColor3 = C.GOLD
    scroll.Visible = false
    scroll.ZIndex = 8
    scroll.Parent = RightPanel

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 4)
    layout.Parent = scroll

    local pad = Instance.new("UIPadding")
    pad.PaddingLeft = UDim.new(0, 4)
    pad.PaddingRight = UDim.new(0, 4)
    pad.PaddingTop = UDim.new(0, 4)
    pad.Parent = scroll

    layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        scroll.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 8)
    end)

    return scroll
end

-- Build tab button
local function makeTabBtn(data)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -8, 0, 30)
    row.BackgroundColor3 = Color3.fromRGB(15, 12, 3)
    row.BackgroundTransparency = 0.2
    row.ZIndex = 8
    row.Parent = TabScroll
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 5)

    local rowStroke = Instance.new("UIStroke")
    rowStroke.Color = C.GOLD
    rowStroke.Thickness = 1.2
    rowStroke.Transparency = 0.45
    rowStroke.Parent = row

    -- Active gold bar (left side indicator)
    local bar = Instance.new("Frame")
    bar.Size = UDim2.new(0, 3, 0.65, 0)
    bar.Position = UDim2.new(0, 2, 0.175, 0)
    bar.BackgroundColor3 = C.GOLD
    bar.Visible = false
    bar.ZIndex = 9
    bar.Parent = row
    Instance.new("UICorner", bar).CornerRadius = UDim.new(1, 0)

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -12, 1, 0)
    lbl.Position = UDim2.new(0, 12, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = data.name
    lbl.TextColor3 = C.GRAY
    lbl.TextSize = 11
    lbl.Font = Enum.Font.Gotham
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.ZIndex = 9
    lbl.Parent = row

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 1, 0)
    btn.BackgroundTransparency = 1
    btn.Text = ""
    btn.ZIndex = 10
    btn.Parent = row

    btn.MouseEnter:Connect(function()
        TweenService:Create(rowStroke, TweenInfo.new(0.12), {Transparency = 0.1}):Play()
    end)
    btn.MouseLeave:Connect(function()
        TweenService:Create(rowStroke, TweenInfo.new(0.12), {Transparency = 0.45}):Play()
    end)

    return {row = row, bar = bar, lbl = lbl, btn = btn}
end

-- Select tab function
local function selectTab(name)
    for _, t in pairs(tabBtns) do
        t.bar.Visible = false
        TweenService:Create(t.lbl, TweenInfo.new(0.12), {TextColor3 = C.GRAY}):Play()
        t.lbl.Font = Enum.Font.Gotham
    end
    for pName, page in pairs(pages) do
        page.Visible = (pName == name)
    end
    local found = tabBtns[name]
    if found then
        found.bar.Visible = true
        TweenService:Create(found.lbl, TweenInfo.new(0.12), {TextColor3 = C.WHITE}):Play()
        found.lbl.Font = Enum.Font.GothamBold
    end
    activeTab = name
end

-- Create all tabs + pages
for _, data in ipairs(tabList) do
    local page = makePage(data.name)
    pages[data.name] = page

    local t = makeTabBtn(data)
    tabBtns[data.name] = t

    t.btn.MouseButton1Click:Connect(function()
        selectTab(data.name)
    end)
end

-- ═══════════════════════════════
--         POPULATE PAGES
-- ═══════════════════════════════

-- FARMING page (matches the screenshot)
do
    local p = pages["Farming"]
    createSectionHeader(p, "Setting Farm")
    createArrowRow(p, "Select Method Farm:")
    createSlider(p, "Distance Farm Aura", 50, 1000, 300)
    createCheckbox(p, "Ignore Attack Katakuri", false)
    createCheckbox(p, "Hop Find Katakuri", false)
    createCheckbox(p, "Auto Quest [Katakuri/Bone/Tyrant]", false)
    createCheckbox(p, "Start Farm", false)
    createSubSection(p, "Mastery Farm")
    createSlider(p, "Distance Mastery Aura", 50, 800, 200)
    createCheckbox(p, "Auto Mastery Farm", false)
    createCheckbox(p, "Start Mastery Farm", false)
end

-- SHOP page
do
    local p = pages["Shop"]
    createSectionHeader(p, "Auto Shop")
    createCheckbox(p, "Auto Buy Items", false)
    createCheckbox(p, "Auto Buy Fragments", false)
    createArrowRow(p, "Select Item to Buy:")
    createSlider(p, "Buy Amount", 1, 100, 10)
    createSubSection(p, "Quick Shop")
    createCheckbox(p, "Buy Boat", false)
    createCheckbox(p, "Buy Sword", false)
end

-- STATUS AND SERVER page
do
    local p = pages["Status And Server"]
    createSectionHeader(p, "Server Info")
    createArrowRow(p, "Server Region:")
    createCheckbox(p, "Show Ping Display", true)
    createCheckbox(p, "Auto Rejoin on Kick", false)
    createSubSection(p, "Player Status")
    createArrowRow(p, "Teleport to Player:")
    createCheckbox(p, "Show Player List", false)
end

-- LOCALPLAYER page
do
    local p = pages["LocalPlayer"]
    createSectionHeader(p, "Stats")
    createSlider(p, "WalkSpeed", 16, 500, 16)
    createSlider(p, "JumpPower", 50, 500, 50)
    createCheckbox(p, "Infinite Jump", false)
    createCheckbox(p, "No Clip", false)
    createSubSection(p, "Visual")
    createCheckbox(p, "Fullbright", false)
    createCheckbox(p, "Anti AFK", true)
end

-- SETTING FARM page
do
    local p = pages["Setting Farm"]
    createSectionHeader(p, "Farm Config")
    createArrowRow(p, "Select Boss Target:")
    createArrowRow(p, "Select Island:")
    createSlider(p, "Farm Range", 50, 600, 150)
    createCheckbox(p, "Use Fruit Skills", false)
    createCheckbox(p, "Auto Eat Fruit", false)
    createCheckbox(p, "Auto Use Ken Haki", true)
end

-- HOLD AND SELECT SKILL page
do
    local p = pages["Hold and Select Skill"]
    createSectionHeader(p, "Skill Selector")
    createArrowRow(p, "Sword Skill Slot:")
    createArrowRow(p, "Gun Skill Slot:")
    createArrowRow(p, "Fruit Skill Slot:")
    createCheckbox(p, "Auto Select Best Skill", false)
    createCheckbox(p, "Hold Skill During Farm", true)
end

-- STACK FARMING page
do
    local p = pages["Stack Farming"]
    createSectionHeader(p, "Stack Config")
    createSlider(p, "Stack Count", 1, 50, 5)
    createCheckbox(p, "Auto Stack Enemies", false)
    createCheckbox(p, "Teleport Stack", false)
    createArrowRow(p, "Stack Target Method:")
    createSubSection(p, "Start")
    createCheckbox(p, "Start Stack Farm", false)
end

-- FARMING OTHER page
do
    local p = pages["Farming Other"]
    createSectionHeader(p, "Other Farms")
    createCheckbox(p, "Auto Flower Farm", false)
    createCheckbox(p, "Auto Chest Farm", false)
    createCheckbox(p, "Auto Ship Farm", false)
    createSlider(p, "Chest Range", 50, 400, 150)
end

-- FRUIT AND RAID page
do
    local p = pages["Fruit and Raid"]
    createSectionHeader(p, "Fruit")
    createCheckbox(p, "Auto Eat Fruit", false)
    createCheckbox(p, "Fruit Sniper", false)
    createArrowRow(p, "Select Fruit Priority:")
    createSubSection(p, "Raid")
    createCheckbox(p, "Auto Raid Start", false)
    createSlider(p, "Raid Level Min", 1, 6, 3)
end

-- SEA EVENT page
do
    local p = pages["Sea Event"]
    createSectionHeader(p, "Sea Events")
    createCheckbox(p, "Auto Rumble Storm", false)
    createCheckbox(p, "Auto Terrorshark", false)
    createCheckbox(p, "Auto Sea Beast", false)
    createCheckbox(p, "Auto Pirate Raid", false)
    createSubSection(p, "Config")
    createSlider(p, "Event Range", 100, 2000, 500)
end

-- DUNGEON page
do
    local p = pages["Dungeon"]
    createSectionHeader(p, "Dungeon Auto")
    createCheckbox(p, "Auto Enter Dungeon", false)
    createCheckbox(p, "Auto Clear Dungeon", false)
    createArrowRow(p, "Select Dungeon Floor:")
    createCheckbox(p, "Auto Open Reward", true)
end

-- AUTO RAID page
do
    local p = pages["Auto Raid"]
    createSectionHeader(p, "Raid Settings")
    createCheckbox(p, "Auto Start Raid", false)
    createArrowRow(p, "Select Raid Fruit:")
    createSlider(p, "Min Raid Level", 1, 6, 3)
    createCheckbox(p, "Auto Finish Raid", false)
    createCheckbox(p, "Collect Fragments", true)
end

-- Select first tab
selectTab("Farming")

-- Search filter
SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
    local q = SearchBox.Text:lower()
    for _, data in ipairs(tabList) do
        local t = tabBtns[data.name]
        if t then
            t.row.Visible = q == "" or data.name:lower():find(q, 1, true) ~= nil
        end
    end
end)

-- Update TabScroll canvas
TabLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    TabScroll.CanvasSize = UDim2.new(0, 0, 0, TabLayout.AbsoluteContentSize.Y)
end)

-- ═══════════════════════════════
--      TOGGLE OPEN / CLOSE
-- ═══════════════════════════════
local isOpen = false

local function setOpen(val)
    isOpen = val
    if isOpen then
        Main.Visible = true
        Main.Size = UDim2.new(0, 555, 0, 0)
        TweenService:Create(Main, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Size = UDim2.new(0, 555, 0, 320)
        }):Play()
        TweenService:Create(Dot, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(80, 220, 100)}):Play()
        TweenService:Create(AvatarStroke, TweenInfo.new(0.2), {Color = C.GOLD}):Play()
    else
        TweenService:Create(Main, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Size = UDim2.new(0, 555, 0, 0)
        }):Play()
        TweenService:Create(Dot, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(200, 50, 50)}):Play()
        TweenService:Create(AvatarStroke, TweenInfo.new(0.2), {Color = C.WHITE}):Play()
        task.delay(0.18, function()
            if not isOpen then Main.Visible = false end
        end)
    end
end

AvatarBtn.MouseButton1Click:Connect(function() setOpen(not isOpen) end)

-- Avatar pulse animation
task.spawn(function()
    while true do
        TweenService:Create(PulseRing, TweenInfo.new(1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            BackgroundTransparency = 0.3
        }):Play()
        task.wait(1.2)
        TweenService:Create(PulseRing, TweenInfo.new(1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            BackgroundTransparency = 0.75
        }):Play()
        task.wait(1.2)
    end
end)

print("[SwitchHub] ✅ Loaded | Beta v1.0 | Blox Fruit")
