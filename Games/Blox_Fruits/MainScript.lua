-- ANCIENT HUB | Royal Gold v8.0 (new Features layout)

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("AncientHub")
if old then old:Destroy() end

----------------------------------------------------------------
-- YOUR FUNCTIONS: put your own code inside these
----------------------------------------------------------------
local Hub = {} -- use Hub.notify("Title", "Message") inside your functions

local Functions = {
    Button1 = function(on)
        print("Button 1:", on)
        Hub.setTask(on and "Running Button 1" or nil) -- shows on Home > Current task
    end,
    Button2 = function(on) print("Button 2:", on) end,
    Button3 = function(on) print("Button 3:", on) end,
    Button4 = function(on) print("Button 4:", on) end,
    SliderA = function(value) print("Slider A:", value) end,
    SliderB = function(value) print("Slider B:", value) end,
    Dropdown = function(choice) print("Dropdown:", choice) end,
}

-- First line is the version heading, the rest are the log lines
local UPDATE_LOGS = {
    "v8.0",
    "+ New Home dashboard",
    "+ Session, server and task info",
    "+ Upcoming events countdown",
    "+ Loading intro, notifications",
    "+ Sliding tab highlight",
    "+ 36 colour themes",
    "+ New cinematic loading screen",
}

-- Upcoming events (times are UTC). Edit these or add your own.
local EVENTS = {
    { name = "Weekend event",   at = os.time({ year = 2026, month = 12, day = 19, hour = 12, min = 0, sec = 0 }) },
    { name = "Christmas update", at = os.time({ year = 2026, month = 12, day = 25, hour = 0, min = 0, sec = 0 }) },
    { name = "New Year event",  at = os.time({ year = 2027, month = 1, day = 1, hour = 0, min = 0, sec = 0 }) },
}
local MENU_KEY = Enum.KeyCode.RightShift -- shows / hides the hub

----------------------------------------------------------------
-- Theme
----------------------------------------------------------------
local WHITE = Color3.fromRGB(240, 240, 245)
local GREY = Color3.fromRGB(145, 145, 158)

local THEMES = {
    Gold     = { accent = Color3.fromRGB(222, 180, 60), accent2 = Color3.fromRGB(255, 140, 50), light = Color3.fromRGB(255, 228, 140) },
    Rose     = { accent = Color3.fromRGB(230, 85, 130), accent2 = Color3.fromRGB(170, 90, 230), light = Color3.fromRGB(255, 165, 195) },
    Emerald  = { accent = Color3.fromRGB(50, 190, 130), accent2 = Color3.fromRGB(40, 160, 190), light = Color3.fromRGB(145, 240, 195) },
    Sapphire = { accent = Color3.fromRGB(75, 135, 250), accent2 = Color3.fromRGB(140, 90, 240), light = Color3.fromRGB(160, 200, 255) },
    Sunset   = { accent = Color3.fromRGB(255, 120, 70), accent2 = Color3.fromRGB(225, 60, 150), light = Color3.fromRGB(255, 190, 150) },
    Ocean    = { accent = Color3.fromRGB(30, 200, 220), accent2 = Color3.fromRGB(50, 100, 230), light = Color3.fromRGB(150, 235, 245) },
    Aurora   = { accent = Color3.fromRGB(70, 230, 160), accent2 = Color3.fromRGB(150, 90, 240), light = Color3.fromRGB(185, 250, 220) },
    Galaxy   = { accent = Color3.fromRGB(160, 90, 250), accent2 = Color3.fromRGB(60, 110, 240), light = Color3.fromRGB(210, 180, 255) },
    Inferno  = { accent = Color3.fromRGB(245, 60, 50), accent2 = Color3.fromRGB(255, 170, 30), light = Color3.fromRGB(255, 175, 130) },
    Candy    = { accent = Color3.fromRGB(255, 105, 180), accent2 = Color3.fromRGB(80, 200, 255), light = Color3.fromRGB(255, 190, 225) },
    Black    = { accent = Color3.fromRGB(85, 85, 95), accent2 = Color3.fromRGB(35, 35, 42), light = Color3.fromRGB(215, 215, 225) },
    Ruby     = { accent = Color3.fromRGB(220, 30, 75), accent2 = Color3.fromRGB(130, 20, 70), light = Color3.fromRGB(255, 135, 165) },
    Lime     = { accent = Color3.fromRGB(150, 220, 40), accent2 = Color3.fromRGB(40, 180, 90), light = Color3.fromRGB(215, 250, 140) },
    Lavender = { accent = Color3.fromRGB(170, 140, 240), accent2 = Color3.fromRGB(230, 150, 220), light = Color3.fromRGB(220, 205, 255) },
    Mint     = { accent = Color3.fromRGB(90, 220, 190), accent2 = Color3.fromRGB(120, 200, 240), light = Color3.fromRGB(195, 250, 230) },
    Coral    = { accent = Color3.fromRGB(255, 110, 100), accent2 = Color3.fromRGB(255, 160, 120), light = Color3.fromRGB(255, 195, 180) },
    Ice      = { accent = Color3.fromRGB(130, 200, 255), accent2 = Color3.fromRGB(190, 225, 255), light = Color3.fromRGB(220, 242, 255) },
    Red      = { accent = Color3.fromRGB(230, 30, 40), accent2 = Color3.fromRGB(150, 10, 35), light = Color3.fromRGB(255, 140, 140) },
    Forest   = { accent = Color3.fromRGB(46, 160, 80), accent2 = Color3.fromRGB(18, 100, 70), light = Color3.fromRGB(160, 235, 160) },
    ["Candy Cane"] = { accent = Color3.fromRGB(230, 40, 60), accent2 = Color3.fromRGB(250, 225, 230), light = Color3.fromRGB(255, 170, 180) },
    ["Cotton Candy"] = { accent = Color3.fromRGB(255, 150, 210), accent2 = Color3.fromRGB(130, 210, 255), light = Color3.fromRGB(255, 225, 245) },
    Bubblegum = { accent = Color3.fromRGB(255, 120, 200), accent2 = Color3.fromRGB(150, 100, 255), light = Color3.fromRGB(255, 200, 240) },
    Neon     = { accent = Color3.fromRGB(57, 255, 120), accent2 = Color3.fromRGB(0, 200, 255), light = Color3.fromRGB(190, 255, 210) },
    Midnight = { accent = Color3.fromRGB(70, 90, 200), accent2 = Color3.fromRGB(25, 30, 90), light = Color3.fromRGB(150, 170, 255) },
    Vaporwave = { accent = Color3.fromRGB(190, 90, 255), accent2 = Color3.fromRGB(0, 230, 230), light = Color3.fromRGB(235, 190, 255) },
    Peach    = { accent = Color3.fromRGB(255, 150, 110), accent2 = Color3.fromRGB(255, 100, 150), light = Color3.fromRGB(255, 215, 190) },
    Sakura   = { accent = Color3.fromRGB(255, 150, 190), accent2 = Color3.fromRGB(255, 205, 220), light = Color3.fromRGB(255, 225, 235) },
    Magma    = { accent = Color3.fromRGB(255, 90, 20), accent2 = Color3.fromRGB(170, 20, 20), light = Color3.fromRGB(255, 190, 100) },
    Cyber    = { accent = Color3.fromRGB(0, 240, 255), accent2 = Color3.fromRGB(255, 0, 170), light = Color3.fromRGB(160, 250, 255) },
    Royal    = { accent = Color3.fromRGB(120, 60, 220), accent2 = Color3.fromRGB(220, 170, 50), light = Color3.fromRGB(200, 170, 255) },
    Steel    = { accent = Color3.fromRGB(130, 150, 175), accent2 = Color3.fromRGB(70, 85, 110), light = Color3.fromRGB(200, 215, 235) },
    Autumn   = { accent = Color3.fromRGB(230, 120, 30), accent2 = Color3.fromRGB(160, 50, 30), light = Color3.fromRGB(255, 200, 120) },
    Sunrise  = { accent = Color3.fromRGB(255, 190, 60), accent2 = Color3.fromRGB(255, 90, 120), light = Color3.fromRGB(255, 225, 150) },
    Nebula   = { accent = Color3.fromRGB(200, 80, 255), accent2 = Color3.fromRGB(255, 80, 140), light = Color3.fromRGB(235, 185, 255) },
    Rainbow  = { accent = Color3.fromRGB(255, 80, 80), accent2 = Color3.fromRGB(90, 120, 255), light = Color3.fromRGB(200, 255, 120) },
    -- White turns the whole hub light, so its accents are silver and its "light" shade is dark
    White    = { accent = Color3.fromRGB(125, 130, 150), accent2 = Color3.fromRGB(180, 185, 205), light = Color3.fromRGB(60, 62, 78), lightMode = true },
}
local THEME_NAMES = {
    "Gold", "Rose", "Emerald", "Sapphire", "Sunset", "Ocean", "Aurora", "Galaxy", "Inferno",
    "Candy", "White", "Black", "Ruby", "Lime", "Lavender", "Mint", "Coral", "Ice",
    "Red", "Forest", "Candy Cane", "Cotton Candy", "Bubblegum", "Neon", "Midnight", "Vaporwave", "Peach",
    "Sakura", "Magma", "Cyber", "Royal", "Steel", "Autumn", "Sunrise", "Nebula", "Rainbow" }
local theme = THEMES.Gold

----------------------------------------------------------------
-- Saved settings: theme, background effect and font are remembered
-- between runs when your executor supports files
----------------------------------------------------------------
local Saved = { file = "AncientHub_settings.json", data = {} }
function Saved.canSave()
    return type(writefile) == "function" and type(readfile) == "function" and type(isfile) == "function"
end
function Saved.save()
    if Saved.canSave() then
        pcall(function()
            writefile(Saved.file, game:GetService("HttpService"):JSONEncode(Saved.data))
        end)
    end
end
if Saved.canSave() then
    pcall(function()
        if isfile(Saved.file) then
            local data = game:GetService("HttpService"):JSONDecode(readfile(Saved.file))
            if type(data) == "table" then Saved.data = data end
        end
    end)
end

local BG = Color3.fromRGB(12, 12, 15) -- these five change with the White theme
local SIDE = Color3.fromRGB(17, 17, 21)
local CARD = Color3.fromRGB(23, 23, 28)
local FIELD = Color3.fromRGB(33, 33, 40)
local BORDER = Color3.fromRGB(50, 50, 60)

local connections = {}
local flowing = {} -- gradients whose colours keep moving
local repaint = {} -- runs again whenever the theme changes

local function onTheme(update)
    table.insert(repaint, update)
    update()
end

local function paint(object, property, key)
    onTheme(function() object[property] = theme[key] end)
    return object
end

local function setTheme(name)
    theme = THEMES[name]
    for _, update in ipairs(repaint) do update() end
end

local gui = Instance.new("ScreenGui")
gui.Name = "AncientHub"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = playerGui

----------------------------------------------------------------
-- Helpers
----------------------------------------------------------------
local function make(class, props, parent)
    local object = Instance.new(class)
    for key, value in pairs(props) do
        object[key] = value
    end
    object.Parent = parent
    return object
end

local function connect(signal, callback)
    table.insert(connections, signal:Connect(callback))
end

local function corner(parent, radius)
    return make("UICorner", { CornerRadius = UDim.new(0, radius or 8) }, parent)
end

local function stroke(parent, color, thickness)
    return make("UIStroke", {
        Color = color or BORDER,
        Thickness = thickness or 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, parent)
end

local function list(parent, padding)
    return make("UIListLayout", {
        Padding = UDim.new(0, padding),
        SortOrder = Enum.SortOrder.LayoutOrder,
    }, parent)
end

local function padding(parent, amount)
    return make("UIPadding", {
        PaddingTop = UDim.new(0, amount), PaddingBottom = UDim.new(0, amount),
        PaddingLeft = UDim.new(0, amount), PaddingRight = UDim.new(0, amount),
    }, parent)
end

local function label(parent, text, size, position, textSize, color, font)
    return make("TextLabel", {
        BackgroundTransparency = 1,
        Size = size,
        Position = position or UDim2.new(),
        Text = text,
        TextSize = textSize,
        TextColor3 = color or WHITE,
        Font = font or Enum.Font.GothamMedium,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, parent)
end

local function blend(object)
    local gradient = make("UIGradient", {}, object)
    table.insert(flowing, gradient)
    return gradient
end

-- Outline with a band of light sweeping across it, in the theme colour
local function shine(object)
    local edge = stroke(object, Color3.new(1, 1, 1), 1.5)
    local gradient = make("UIGradient", { Rotation = 20 }, edge)
    table.insert(flowing, gradient)
end

local function tween(object, time, props)
    local t = TweenService:Create(object, TweenInfo.new(time, Enum.EasingStyle.Quint), props)
    t:Play()
    return t
end

local function isPress(input)
    return input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch
end

local function isMove(input)
    return input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
end

local function makeDraggable(handle, target, onClick)
    local dragging, moved, dragStart, startPosition = false, false, nil, nil

    handle.InputBegan:Connect(function(input)
        if isPress(input) then
            dragging, moved = true, false
            dragStart, startPosition = input.Position, target.Position
        end
    end)

    connect(UserInputService.InputChanged, function(input)
        if dragging and isMove(input) then
            local delta = input.Position - dragStart
            if delta.Magnitude > 5 then moved = true end
            if moved then
                target.Position = UDim2.new(
                    startPosition.X.Scale, startPosition.X.Offset + delta.X,
                    startPosition.Y.Scale, startPosition.Y.Offset + delta.Y)
            end
        end
    end)

    connect(UserInputService.InputEnded, function(input)
        if dragging and isPress(input) then
            dragging = false
            if not moved and onClick then onClick() end
        end
    end)
end

----------------------------------------------------------------
-- Window
----------------------------------------------------------------
local WIDTH, HEIGHT = 720, 480

local window = make("Frame", {
    Name = "MainWindow",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(WIDTH, HEIGHT),
    BorderSizePixel = 0,
    Active = true,
}, gui)
corner(window, 12)
window.BackgroundColor3 = BG

-- Animated accent border
local border = make("UIGradient", { Rotation = 0 }, stroke(window, Color3.new(1, 1, 1), 1.5))
table.insert(flowing, border)

-- Soft glow around the window: faint outlines, each a bit wider
for i = 1, 3 do
    local halo = make("Frame", {
        Position = UDim2.fromOffset(-i * 3, -i * 3),
        Size = UDim2.new(1, i * 6, 1, i * 6),
        BackgroundTransparency = 1,
    }, window)
    corner(halo, 12 + i * 3)
    local edge = stroke(halo, nil, 3)
    edge.Transparency = 0.72 + i * 0.07
    paint(edge, "Color", "accent")
end

local viewport = workspace.CurrentCamera.ViewportSize
local fit = math.min(1, (viewport.X - 40) / WIDTH, (viewport.Y - 40) / HEIGHT)
local userScale = 1
local scale = make("UIScale", { Scale = fit }, window)

local isOpen = true
local function setOpen(open)
    isOpen = open
    if open then
        window.Visible = true
        scale.Scale = fit * userScale * 0.9
        tween(scale, 0.3, { Scale = fit * userScale })
    else
        tween(scale, 0.15, { Scale = fit * userScale * 0.9 }).Completed:Connect(function()
            if not isOpen then window.Visible = false end
        end)
    end
end

----------------------------------------------------------------
-- Sidebar
----------------------------------------------------------------
local sidebar = make("Frame", {
    Size = UDim2.new(0, 170, 1, 0),
    BackgroundColor3 = SIDE,
    BorderSizePixel = 0,
}, window)
corner(sidebar, 12)

local badge = label(sidebar, "A", UDim2.fromOffset(36, 36), UDim2.fromOffset(12, 12),
    24, nil, Enum.Font.Antique)
paint(badge, "TextColor3", "light")
badge.BackgroundTransparency = 0
badge.BackgroundColor3 = FIELD
badge.TextXAlignment = Enum.TextXAlignment.Center
corner(badge)

local title = label(sidebar, "ANCIENT", UDim2.fromOffset(110, 20), UDim2.fromOffset(56, 12),
    19, Color3.new(1, 1, 1), Enum.Font.Antique)
local titleShine = make("UIGradient", { Rotation = 20 }, title)
table.insert(flowing, titleShine)
label(sidebar, "v8.0", UDim2.fromOffset(100, 14), UDim2.fromOffset(56, 33), 11, GREY)
label(sidebar, "Main", UDim2.fromOffset(100, 14), UDim2.fromOffset(16, 68), 11, GREY)

-- Highlight that glides to the selected tab
local highlight = make("Frame", {
    Position = UDim2.fromOffset(8, 88),
    Size = UDim2.new(1, -16, 0, 32),
    BackgroundColor3 = FIELD,
    BorderSizePixel = 0,
}, sidebar)
corner(highlight)
local marker = make("Frame", {
    Position = UDim2.new(0, 0, 0.5, -8),
    Size = UDim2.fromOffset(3, 16),
    BorderSizePixel = 0,
}, highlight)
corner(marker, 2)
paint(marker, "BackgroundColor3", "accent")

local tabList = make("Frame", {
    BackgroundTransparency = 1,
    Position = UDim2.fromOffset(8, 88),
    Size = UDim2.new(1, -16, 1, -156),
}, sidebar)
list(tabList, 4)

-- Profile at the bottom
make("Frame", {
    Position = UDim2.new(0, 12, 1, -60),
    Size = UDim2.new(1, -24, 0, 1),
    BackgroundColor3 = BORDER,
    BorderSizePixel = 0,
}, sidebar)

local avatar = make("ImageLabel", {
    Position = UDim2.new(0, 12, 1, -48),
    Size = UDim2.fromOffset(36, 36),
    BackgroundColor3 = FIELD,
    BorderSizePixel = 0,
}, sidebar)
corner(avatar, 18)
task.spawn(function()
    local ok, image = pcall(function()
        return Players:GetUserThumbnailAsync(player.UserId,
            Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
    end)
    if ok then avatar.Image = image end
end)

local nameLabel = label(sidebar, player.DisplayName, UDim2.fromOffset(108, 16),
    UDim2.new(0, 56, 1, -47), 12, WHITE, Enum.Font.GothamBold)
nameLabel.TextTruncate = Enum.TextTruncate.AtEnd
paint(label(sidebar, "Ancient member", UDim2.fromOffset(108, 14), UDim2.new(0, 56, 1, -29), 10),
    "TextColor3", "accent")

----------------------------------------------------------------
-- Header
----------------------------------------------------------------
local header = make("Frame", {
    Position = UDim2.fromOffset(170, 0),
    Size = UDim2.new(1, -170, 0, 46),
    BackgroundTransparency = 1,
    Active = true,
}, window)
makeDraggable(header, window)

local pageTitle = label(header, "", UDim2.new(0, 200, 1, 0), UDim2.fromOffset(12, 0),
    15, WHITE, Enum.Font.GothamBold)

local search = make("TextBox", {
    Position = UDim2.new(1, -250, 0, 9),
    Size = UDim2.fromOffset(170, 28),
    BackgroundColor3 = CARD,
    BorderSizePixel = 0,
    ClearTextOnFocus = false,
    PlaceholderText = "search...",
    PlaceholderColor3 = GREY,
    Text = "",
    TextSize = 12,
    TextColor3 = WHITE,
    Font = Enum.Font.Gotham,
    TextXAlignment = Enum.TextXAlignment.Left,
}, header)
corner(search)
make("UIPadding", { PaddingLeft = UDim.new(0, 10) }, search)

local function headerButton(text, right, callback)
    local button = make("TextButton", {
        Position = UDim2.new(1, -right, 0, 9),
        Size = UDim2.fromOffset(28, 28),
        BackgroundTransparency = 1,
        Text = text,
        TextSize = 14,
        TextColor3 = GREY,
        Font = Enum.Font.GothamBold,
    }, header)
    button.Activated:Connect(callback)
end
headerButton("–", 68, function() setOpen(false) end)
headerButton("X", 36, function() gui:Destroy() end)

----------------------------------------------------------------
-- Pages
----------------------------------------------------------------
local pages, rows = {}, {}
local currentPage

local tabCount = 0

local function selectPage(name)
    currentPage = name
    pageTitle.Text = name
    for pageName, page in pairs(pages) do
        local selected = pageName == name
        page.holder.Visible = selected
        tween(page.text, 0.2, { TextColor3 = selected and WHITE or GREY })
        for _, part in ipairs(page.icon) do
            tween(part, 0.2, { BackgroundColor3 = selected and theme.accent or GREY })
        end
    end
    tween(highlight, 0.35, { Position = UDim2.fromOffset(8, 88 + (pages[name].index - 1) * 36) })
    local holder = pages[name].holder
    holder.Position = UDim2.fromOffset(170, 70)
    tween(holder, 0.4, { Position = UDim2.fromOffset(170, 46) })
    if pages[name].onShow then task.spawn(pages[name].onShow) end
end

-- Icons are drawn from small frames, so no image uploads are needed
local function drawIcon(parent, kind)
    local parts = {}
    local function part(x, y, w, h, round, rotation)
        local piece = make("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromOffset(x, y),
            Size = UDim2.fromOffset(w, h),
            Rotation = rotation or 0,
            BackgroundColor3 = GREY,
            BorderSizePixel = 0,
        }, parent)
        corner(piece, round or 1)
        table.insert(parts, piece)
    end

    if kind == "home" then
        part(20, 13, 10, 10, 1, 45)   -- roof
        part(20, 19, 12, 9, 2)        -- walls
    elseif kind == "grid" then
        part(17, 13, 6, 6, 2)
        part(24, 13, 6, 6, 2)
        part(17, 20, 6, 6, 2)
        part(24, 20, 6, 6, 2)
    elseif kind == "palette" then -- four colour dots
        part(20, 9, 6, 6, 3)
        part(13, 16, 6, 6, 3)
        part(27, 16, 6, 6, 3)
        part(20, 23, 6, 6, 3)
    else -- settings: three little sliders
        for i, knobX in ipairs({ 23, 17, 21 }) do
            local y = 5 + i * 6
            part(20, y, 14, 2)
            part(knobX, y, 5, 5, 3)
        end
    end
    return parts
end

local function createPage(name, icon)
    tabCount += 1
    local button = make("TextButton", {
        Size = UDim2.new(1, 0, 0, 32),
        BackgroundTransparency = 1,
        AutoButtonColor = false,
        Text = "",
        LayoutOrder = tabCount,
    }, tabList)

    local iconParts = drawIcon(button, icon)
    local text = label(button, name, UDim2.new(1, -40, 1, 0), UDim2.fromOffset(40, 0), 13, GREY)

    local holder = make("Frame", {
        Position = UDim2.fromOffset(170, 46),
        Size = UDim2.new(1, -170, 1, -46),
        BackgroundTransparency = 1,
        Visible = false,
    }, window)

    local columns = {}
    for i = 1, 2 do
        local column = make("ScrollingFrame", {
            Position = UDim2.new((i - 1) * 0.5, i == 1 and 8 or 4, 0, 0),
            Size = UDim2.new(0.5, -12, 1, -8),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ScrollBarThickness = 2,
            CanvasSize = UDim2.new(),
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ScrollingDirection = Enum.ScrollingDirection.Y,
        }, holder)
        paint(column, "ScrollBarImageColor3", "accent")
        list(column, 8)
        padding(column, 2)
        columns[i] = column
    end

    pages[name] = { icon = iconParts, text = text, holder = holder, index = tabCount }
    button.Activated:Connect(function() selectPage(name) end)
    return columns[1], columns[2]
end

----------------------------------------------------------------
-- Cards and controls
----------------------------------------------------------------
local order = 0
local function nextOrder()
    order += 1
    return order
end

local function card(column, name, icon)
    local frame = make("Frame", {
        Size = UDim2.new(1, -4, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = CARD,
        BackgroundTransparency = 0.2,
        BorderSizePixel = 0,
        LayoutOrder = nextOrder(),
    }, column)
    corner(frame, 10)
    stroke(frame)
    list(frame, 0)

    local head = make("TextButton", {
        Size = UDim2.new(1, 0, 0, 40),
        BackgroundTransparency = 1,
        Text = "",
        LayoutOrder = 1,
    }, frame)

    local tile = label(head, icon, UDim2.fromOffset(24, 24), UDim2.fromOffset(10, 8), 13)
    paint(tile, "TextColor3", "accent")
    tile.BackgroundTransparency = 0
    tile.BackgroundColor3 = FIELD
    tile.TextXAlignment = Enum.TextXAlignment.Center
    corner(tile, 6)

    label(head, name, UDim2.new(1, -70, 1, 0), UDim2.fromOffset(44, 0), 13, WHITE, Enum.Font.GothamBold)
    local arrow = label(head, "v", UDim2.fromOffset(16, 40), UDim2.new(1, -26, 0, 0), 12, GREY)

    local body = make("Frame", {
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        LayoutOrder = 2,
    }, frame)
    list(body, 6)
    make("UIPadding", {
        PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12),
        PaddingBottom = UDim.new(0, 12),
    }, body)

    head.Activated:Connect(function()
        body.Visible = not body.Visible
        arrow.Text = body.Visible and "v" or ">"
    end)
    return body
end

local function row(body, height, searchName)
    local frame = make("Frame", {
        Size = UDim2.new(1, 0, 0, height),
        BackgroundTransparency = 1,
        LayoutOrder = nextOrder(),
    }, body)
    if searchName then
        table.insert(rows, { frame = frame, name = searchName:lower() })
    end
    return frame
end

local function button(body, name, callback)
    local holder = row(body, 28, name)
    local b = make("TextButton", {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = FIELD,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Text = name,
        TextSize = 12,
        TextColor3 = WHITE,
        Font = Enum.Font.GothamMedium,
    }, holder)
    corner(b, 6)
    shine(b)
    b.MouseEnter:Connect(function() tween(b, 0.2, { BackgroundColor3 = BORDER }) end)
    b.MouseLeave:Connect(function() tween(b, 0.2, { BackgroundColor3 = FIELD }) end)
    b.Activated:Connect(function() task.spawn(callback) end)
end

local function slider(body, name, min, max, default, suffix, callback)
    local holder = row(body, 40, name)
    label(holder, name, UDim2.new(1, -60, 0, 18), nil, 12, WHITE)
    local valueLabel = label(holder, default .. suffix, UDim2.fromOffset(56, 18),
        UDim2.new(1, -56, 0, 0), 11)
    paint(valueLabel, "TextColor3", "light")
    valueLabel.TextXAlignment = Enum.TextXAlignment.Right

    local hit = make("TextButton", {
        Position = UDim2.fromOffset(0, 20), Size = UDim2.new(1, 0, 0, 20),
        BackgroundTransparency = 1, Text = "",
    }, holder)
    local bar = make("Frame", {
        Position = UDim2.new(0, 0, 0.5, -3), Size = UDim2.new(1, 0, 0, 6),
        BackgroundColor3 = FIELD, BorderSizePixel = 0,
    }, hit)
    corner(bar, 3)

    local start = (default - min) / (max - min)
    local fill = make("Frame", {
        Size = UDim2.fromScale(start, 1),
        BorderSizePixel = 0,
    }, bar)
    corner(fill, 3)
    fill.BackgroundColor3 = Color3.new(1, 1, 1)
    blend(fill)
    local knob = make("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(start, 0.5),
        Size = UDim2.fromOffset(12, 12),
        BackgroundColor3 = WHITE, BorderSizePixel = 0,
    }, bar)
    corner(knob, 6)

    local sliding, value = false, default
    local column = body.Parent.Parent

    local function update(x)
        local percent = math.clamp((x - bar.AbsolutePosition.X) / math.max(bar.AbsoluteSize.X, 1), 0, 1)
        value = math.floor(min + (max - min) * percent + 0.5)
        local shown = (value - min) / (max - min)
        fill.Size = UDim2.fromScale(shown, 1)
        knob.Position = UDim2.fromScale(shown, 0.5)
        valueLabel.Text = value .. suffix
    end

    hit.InputBegan:Connect(function(input)
        if isPress(input) then
            sliding = true
            column.ScrollingEnabled = false
            update(input.Position.X)
        end
    end)
    connect(UserInputService.InputChanged, function(input)
        if sliding and isMove(input) then update(input.Position.X) end
    end)
    connect(UserInputService.InputEnded, function(input)
        if sliding and isPress(input) then
            sliding = false
            column.ScrollingEnabled = true
            task.spawn(callback, value) -- runs when you let go
        end
    end)
end

local function dropdown(body, name, options, callback, default)
    local holder = row(body, 0, name)
    holder.AutomaticSize = Enum.AutomaticSize.Y
    list(holder, 4)
    label(holder, name, UDim2.new(1, 0, 0, 16), nil, 12, WHITE).LayoutOrder = 1

    local selected = make("TextButton", {
        Size = UDim2.new(1, 0, 0, 28), BackgroundColor3 = FIELD, BorderSizePixel = 0,
        AutoButtonColor = false, Text = "--   v", TextSize = 12,
        TextColor3 = GREY, Font = Enum.Font.GothamMedium, LayoutOrder = 2,
    }, holder)
    corner(selected, 6)
    shine(selected)
    if default then
        selected.Text = default .. "   v"
        selected.TextColor3 = WHITE
    end

    local tall = #options > 8 -- long lists (like the themes) scroll instead of growing forever
    local menu = make(tall and "ScrollingFrame" or "Frame", {
        Size = tall and UDim2.new(1, 0, 0, 8 * 24) or UDim2.new(1, 0, 0, 0),
        AutomaticSize = tall and Enum.AutomaticSize.None or Enum.AutomaticSize.Y,
        BackgroundColor3 = SIDE, BorderSizePixel = 0, Visible = false, LayoutOrder = 3,
    }, holder)
    if tall then
        menu.ScrollBarThickness = 2
        menu.CanvasSize = UDim2.new()
        menu.AutomaticCanvasSize = Enum.AutomaticSize.Y
        paint(menu, "ScrollBarImageColor3", "accent")
    end
    corner(menu, 6)
    list(menu, 0)

    for index, option in ipairs(options) do
        local choice = make("TextButton", {
            Size = UDim2.new(1, 0, 0, 24), BackgroundTransparency = 1, Text = option,
            TextSize = 12, TextColor3 = WHITE, Font = Enum.Font.Gotham, LayoutOrder = index,
        }, menu)
        choice.Activated:Connect(function()
            selected.Text = option .. "   v"
            selected.TextColor3 = WHITE
            menu.Visible = false
            task.spawn(callback, option)
        end)
    end

    selected.Activated:Connect(function() menu.Visible = not menu.Visible end)
    return selected
end

local function text(body, value, height, color)
    local l = label(row(body, height), value, UDim2.fromScale(1, 1), nil, 12, color or GREY)
    l.TextYAlignment = Enum.TextYAlignment.Top
    l.TextWrapped = true
    return l
end

----------------------------------------------------------------
-- Home (dashboard)
----------------------------------------------------------------
do -- keeps the Home page variables out of the way of later code
local homeLeft, homeRight = createPage("Home", "home")

local sessionStart = os.clock()
local currentTask, taskStart = nil, os.clock()

local function clock(seconds)
    seconds = math.max(0, math.floor(seconds))
    return string.format("%02d:%02d:%02d", seconds // 3600, seconds % 3600 // 60, seconds % 60)
end

local function countdown(seconds)
    seconds = math.floor(seconds)
    if seconds <= 0 then return "Started" end
    if seconds >= 86400 then
        return string.format("In %dd %02dh %02dm",
            seconds // 86400, seconds % 86400 // 3600, seconds % 3600 // 60)
    end
    return "In " .. clock(seconds)
end

-- Grey name on the left and a live value on the right (or one big value)
local function statRow(body, name, big)
    local holder = row(body, big and 36 or 20, name)
    if big then
        local value = label(holder, "--", UDim2.fromScale(1, 1), nil, 26, WHITE, Enum.Font.GothamBold)
        paint(value, "TextColor3", "light")
        return value
    end
    label(holder, name, UDim2.new(0.5, 0, 1, 0), nil, 12, GREY)
    local value = label(holder, "--", UDim2.new(0.5, 0, 1, 0), UDim2.fromScale(0.5, 0),
        12, WHITE, Enum.Font.GothamBold)
    value.TextXAlignment = Enum.TextXAlignment.Right
    return value
end

---- Update Logs: bold lines that slide in one by one, colours keep flowing
local logLines, logToken = {}, 0
local logsBody = card(homeLeft, "Update Logs", "!")
local pill, pillStroke

for index, line in ipairs(UPDATE_LOGS) do
    local header = index == 1
    local holder = row(logsBody, header and 24 or 18)
    local entry = label(holder, line, UDim2.fromScale(1, 1), nil, header and 16 or 12,
        Color3.new(1, 1, 1), header and Enum.Font.GothamBlack or Enum.Font.GothamBold)
    entry.TextTruncate = Enum.TextTruncate.AtEnd
    blend(entry) -- text takes the moving theme colours
    table.insert(logLines, entry)

    if header then
        pill = make("TextLabel", {
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.fromScale(1, 0.5),
            Size = UDim2.fromOffset(54, 16),
            BackgroundColor3 = FIELD,
            BorderSizePixel = 0,
            Text = "LATEST",
            TextSize = 9,
            Font = Enum.Font.GothamBold,
        }, holder)
        corner(pill, 8)
        paint(pill, "TextColor3", "light")
        pillStroke = stroke(pill, nil, 1)
        paint(pillStroke, "Color", "accent")
    end
end

local function playLogs()
    logToken += 1
    local token = logToken
    for _, entry in ipairs(logLines) do
        entry.TextTransparency = 1
        entry.Position = UDim2.fromOffset(-12, 0)
    end
    for index, entry in ipairs(logLines) do
        task.delay((index - 1) * 0.1, function()
            if token ~= logToken or not entry.Parent then return end
            tween(entry, 0.5, { TextTransparency = 0, Position = UDim2.new() })
        end)
    end
end
pages.Home.onShow = playLogs
Hub.playLogs = playLogs

---- Upcoming events
local eventsBody = card(homeLeft, "Upcoming events", "☰")
local eventRows = {}
table.sort(EVENTS, function(a, b) return a.at < b.at end)

if #EVENTS == 0 then
    text(eventsBody, "No events scheduled", 16)
end
for _, event in ipairs(EVENTS) do
    local holder = row(eventsBody, 34, "event " .. event.name)
    label(holder, event.name, UDim2.new(1, 0, 0, 16), nil, 12, WHITE, Enum.Font.GothamBold)
    local timer = label(holder, "--", UDim2.new(1, 0, 0, 14), UDim2.fromOffset(0, 18), 11)
    paint(timer, "TextColor3", "light")
    table.insert(eventRows, { event = event, label = timer })
end

---- Session time
local sessionBody = card(homeRight, "Session time", "◎")
local sessionValue = statRow(sessionBody, "session time", true)
text(sessionBody, "Time since the hub loaded", 16)

---- Current task
local taskBody = card(homeRight, "Current task", "✦")
local taskHolder = row(taskBody, 26, "current task")
local statusDot = make("Frame", {
    Position = UDim2.fromOffset(2, 9),
    Size = UDim2.fromOffset(8, 8),
    BackgroundColor3 = GREY,
    BorderSizePixel = 0,
}, taskHolder)
corner(statusDot, 4)
local taskName = label(taskHolder, "Idle", UDim2.new(1, -18, 1, 0), UDim2.fromOffset(18, 0),
    14, WHITE, Enum.Font.GothamBold)
taskName.TextTruncate = Enum.TextTruncate.AtEnd
local taskTimer = statRow(taskBody, "Running for")

---- Server
local serverBody = card(homeRight, "Server", "≡")
local serverClock = statRow(serverBody, "Server time (UTC)")
local serverUptime = statRow(serverBody, "Uptime")
local serverPlayers = statRow(serverBody, "Players")

local function refreshStats()
    local now = math.floor(workspace:GetServerTimeNow())
    sessionValue.Text = clock(os.clock() - sessionStart)
    taskName.Text = currentTask or "Idle"
    taskTimer.Text = currentTask and clock(os.clock() - taskStart) or "--:--:--"
    serverClock.Text = os.date("!%H:%M:%S", now)
    serverUptime.Text = clock(workspace.DistributedGameTime)
    serverPlayers.Text = #Players:GetPlayers() .. " / " .. Players.MaxPlayers
    for _, item in ipairs(eventRows) do
        item.label.Text = countdown(item.event.at - now)
    end
end

-- Call Hub.setTask("Farming") from your functions; Hub.setTask(nil) goes back to Idle
function Hub.setTask(name)
    currentTask = name
    taskStart = os.clock()
    refreshStats()
end

do
    local sinceRefresh = 1
    connect(RunService.RenderStepped, function(dt)
        if not window.Visible then return end
        sinceRefresh += dt
        if sinceRefresh >= 0.25 then
            sinceRefresh = 0
            refreshStats()
        end

        local now = os.clock()
        if currentTask then
            statusDot.BackgroundColor3 = Color3.fromRGB(80, 220, 130)
            statusDot.BackgroundTransparency = 0.35 + 0.3 * math.sin(now * 5)
        else
            statusDot.BackgroundColor3 = GREY
            statusDot.BackgroundTransparency = 0.2
        end
        pillStroke.Transparency = 0.4 + 0.3 * math.sin(now * 3)
    end)
end
refreshStats()
end

----------------------------------------------------------------
-- Features (row style: name, description, control on the right)
-- Bigger buttons and text
----------------------------------------------------------------
-- Rounded row: bold name, grey description, space on the right for a control
local function styledBox(parent, name, desc, height, controlWidth)
    local box = make("Frame", {
        Size = UDim2.new(1, 0, 0, height),
        BackgroundColor3 = FIELD,
        BackgroundTransparency = 0.45,
        BorderSizePixel = 0,
    }, parent)
    corner(box, 10)
    stroke(box)
    label(box, name, UDim2.new(1, -(controlWidth + 24), 0, 20), UDim2.fromOffset(12, 10),
        14, WHITE, Enum.Font.GothamBold)
    local d = label(box, desc, UDim2.new(1, -(controlWidth + 24), 0, 28), UDim2.fromOffset(12, 31),
        12, GREY)
    d.TextWrapped = true
    d.TextYAlignment = Enum.TextYAlignment.Top
    return box
end

local function switch(body, name, desc, callback)
    local box = styledBox(row(body, 68, name), name, desc, 68, 60)

    local track = make("Frame", {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -12, 0.5, 0),
        Size = UDim2.fromOffset(46, 24),
        BackgroundColor3 = BORDER,
        BorderSizePixel = 0,
    }, box)
    corner(track, 12)
    local knob = make("Frame", {
        Position = UDim2.fromOffset(3, 3),
        Size = UDim2.fromOffset(18, 18),
        BackgroundColor3 = WHITE,
        BorderSizePixel = 0,
    }, track)
    corner(knob, 9)

    local trackBlend = blend(track)
    trackBlend.Enabled = false -- colour only shows while switched on

    local hit = make("TextButton", {
        Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "",
    }, box)

    local on = false
    hit.Activated:Connect(function()
        on = not on
        trackBlend.Enabled = on
        tween(track, 0.2, { BackgroundColor3 = on and Color3.new(1, 1, 1) or BORDER })
        tween(knob, 0.2, {
            Position = UDim2.fromOffset(on and 25 or 3, 3),
            BackgroundColor3 = on and BG or WHITE,
        })
        Hub.notify(name, on and "Turned on" or "Turned off")
        task.spawn(callback, on)
    end)
end

local function sliderBox(body, name, desc, min, max, default, suffix, callback)
    local box = styledBox(row(body, 92, name), name, desc, 92, 80)

    local valueBox = make("TextLabel", {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -12, 0, 10),
        Size = UDim2.fromOffset(64, 26),
        BackgroundColor3 = BG,
        BorderSizePixel = 0,
        Text = default .. suffix,
        TextSize = 13,
        TextColor3 = WHITE,
        Font = Enum.Font.GothamMedium,
    }, box)
    corner(valueBox, 8)
    stroke(valueBox)

    local hit = make("TextButton", {
        Position = UDim2.fromOffset(12, 62), Size = UDim2.new(1, -24, 0, 24),
        BackgroundTransparency = 1, Text = "",
    }, box)
    local bar = make("Frame", {
        Position = UDim2.new(0, 0, 0.5, -4), Size = UDim2.new(1, 0, 0, 8),
        BackgroundColor3 = BORDER, BorderSizePixel = 0,
    }, hit)
    corner(bar, 4)

    local start = (default - min) / (max - min)
    local fill = make("Frame", {
        Size = UDim2.fromScale(start, 1), BorderSizePixel = 0,
        BackgroundColor3 = Color3.new(1, 1, 1),
    }, bar)
    corner(fill, 4)
    blend(fill)
    local knob = make("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(start, 0.5),
        Size = UDim2.fromOffset(16, 16),
        BackgroundColor3 = WHITE, BorderSizePixel = 0,
    }, bar)
    corner(knob, 8)

    local sliding, value = false, default
    local column = body.Parent.Parent

    local function update(x)
        local percent = math.clamp((x - bar.AbsolutePosition.X) / math.max(bar.AbsoluteSize.X, 1), 0, 1)
        value = math.floor(min + (max - min) * percent + 0.5)
        local shown = (value - min) / (max - min)
        fill.Size = UDim2.fromScale(shown, 1)
        knob.Position = UDim2.fromScale(shown, 0.5)
        valueBox.Text = value .. suffix
    end

    hit.InputBegan:Connect(function(input)
        if isPress(input) then
            sliding = true
            column.ScrollingEnabled = false
            update(input.Position.X)
        end
    end)
    connect(UserInputService.InputChanged, function(input)
        if sliding and isMove(input) then update(input.Position.X) end
    end)
    connect(UserInputService.InputEnded, function(input)
        if sliding and isPress(input) then
            sliding = false
            column.ScrollingEnabled = true
            task.spawn(callback, value)
        end
    end)
end

local function selectBox(body, name, desc, options, callback, default)
    local holder = row(body, 0, name)
    holder.AutomaticSize = Enum.AutomaticSize.Y
    list(holder, 4)

    local box = styledBox(holder, name, desc, 68, 110)
    box.LayoutOrder = 1

    local selected = make("TextButton", {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -12, 0.5, 0),
        Size = UDim2.fromOffset(100, 32),
        BackgroundColor3 = BG,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Text = (default or options[1]) .. "  v",
        TextSize = 13,
        TextColor3 = WHITE,
        Font = Enum.Font.GothamMedium,
    }, box)
    corner(selected, 8)
    shine(selected)

    local menu = make("Frame", {
        Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = SIDE, BorderSizePixel = 0, Visible = false, LayoutOrder = 2,
    }, holder)
    corner(menu, 8)
    list(menu, 0)

    for index, option in ipairs(options) do
        local choice = make("TextButton", {
            Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1, Text = option,
            TextSize = 13, TextColor3 = WHITE, Font = Enum.Font.Gotham, LayoutOrder = index,
        }, menu)
        choice.Activated:Connect(function()
            selected.Text = option .. "  v"
            menu.Visible = false
            task.spawn(callback, option)
        end)
    end

    selected.Activated:Connect(function() menu.Visible = not menu.Visible end)
end

local left, right = createPage("Features", "grid")

-- Left column
local section1 = card(left, "Section 1", "◎")
sliderBox(section1, "Slider A", "This is slider A", 0, 100, 30, "%", Functions.SliderA)

local section2 = card(left, "Section 2", "⛨")
switch(section2, "Button 1", "This is button 1", Functions.Button1)
switch(section2, "Button 2", "This is button 2", Functions.Button2)

local section3 = card(left, "Section 3", "≡")
switch(section3, "Button 3", "This is button 3", Functions.Button3)

-- Right column
local section4 = card(right, "Section 4", "☰")
selectBox(section4, "Dropdown", "This is the dropdown",
    { "Option 1", "Option 2", "Option 3" }, Functions.Dropdown, "Option 1")
switch(section4, "Button 4", "This is button 4", Functions.Button4)
sliderBox(section4, "Slider B", "This is slider B", 1, 50, 10, "s", Functions.SliderB)

----------------------------------------------------------------
-- Settings
----------------------------------------------------------------
local themesLeft, themesRight = createPage("Themes", "palette")
local settingsLeft, settingsRight = createPage("Settings", "gear")

local menuCard = card(settingsLeft, "Menu", "⚙")
slider(menuCard, "UI scale", 60, 150, 100, "%", function(value)
    userScale = value / 100
    tween(scale, 0.2, { Scale = fit * userScale })
end)
text(menuCard, "Show / hide key: " .. MENU_KEY.Name, 16)
button(menuCard, "Unload hub", function() gui:Destroy() end)

local themeCard = card(themesLeft, "Theme", "✦")
local codeBox -- shows the current colour code; type a new one here
local themeButton

local function toCode(color)
    return string.format("#%02X%02X%02X",
        math.floor(color.R * 255 + 0.5),
        math.floor(color.G * 255 + 0.5),
        math.floor(color.B * 255 + 0.5))
end

local function applyTheme(name, silent)
    setTheme(name)
    for _, part in ipairs(pages[currentPage].icon) do
        part.BackgroundColor3 = theme.accent
    end
    codeBox.Text = toCode(theme.accent)
    Saved.data.theme = name
    Saved.save()
    if not silent then Hub.notify("Theme", name .. " applied") end
end

themeButton = dropdown(themeCard, "Colour theme", THEME_NAMES, applyTheme, "Gold")

local codeRow = row(themeCard, 48, "color code")
label(codeRow, "Color code", UDim2.new(1, 0, 0, 16), nil, 12, WHITE)
codeBox = make("TextBox", {
    Position = UDim2.fromOffset(0, 20),
    Size = UDim2.new(1, 0, 0, 28),
    BackgroundColor3 = FIELD,
    BorderSizePixel = 0,
    ClearTextOnFocus = false,
    PlaceholderText = "#FF8800",
    PlaceholderColor3 = GREY,
    Text = toCode(theme.accent),
    TextSize = 12,
    TextColor3 = WHITE,
    Font = Enum.Font.Code,
}, codeRow)
corner(codeBox, 6)
shine(codeBox)

local function applyCode(raw, silent)
    local hex = raw:gsub("[#%s]", "")
    if #hex ~= 6 or not hex:match("^%x+$") then
        codeBox.Text = toCode(theme.accent)
        if not silent then Hub.notify("Color code", "Use 6 characters, like #FF8800") end
        return
    end

    local hue, saturation, value = Color3.fromRGB(
        tonumber(hex:sub(1, 2), 16),
        tonumber(hex:sub(3, 4), 16),
        tonumber(hex:sub(5, 6), 16)):ToHSV()
    value = math.max(value, 0.4) -- very dark colours would vanish on the background
    local accent = Color3.fromHSV(hue, saturation, value)
    if not silent and toCode(accent) == toCode(theme.accent) then return end

    THEMES.Custom = {
        accent = accent,
        accent2 = Color3.fromHSV((hue + 0.1) % 1, saturation, value),
        light = accent:Lerp(Color3.new(1, 1, 1), 0.45),
    }
    themeButton.Text = "Custom   v"
    Saved.data.custom = hex
    applyTheme("Custom", silent)
end

codeBox.FocusLost:Connect(function() applyCode(codeBox.Text) end)

----------------------------------------------------------------
-- Search, logo, keys and animation
----------------------------------------------------------------
search:GetPropertyChangedSignal("Text"):Connect(function()
    local query = search.Text:lower()
    for _, entry in ipairs(rows) do
        entry.frame.Visible = entry.name:find(query, 1, true) ~= nil
    end
end)

local logo = make("TextButton", {
    Name = "AncientLogo",
    Position = UDim2.new(0, 18, 0.5, -28),
    Size = UDim2.fromOffset(56, 56),
    BackgroundColor3 = SIDE,
    AutoButtonColor = false,
    Text = "A",
    TextSize = 32,
    Font = Enum.Font.Antique,
    Visible = false,
}, gui)
corner(logo, 28)
paint(logo, "TextColor3", "light")
shine(logo)
makeDraggable(logo, logo, function() setOpen(not isOpen) end)

connect(UserInputService.InputBegan, function(input, processed)
    if not processed and input.KeyCode == MENU_KEY then
        setOpen(not isOpen)
    end
end)

----------------------------------------------------------------
-- Notifications (bottom right)
----------------------------------------------------------------
local tray = make("Frame", {
    AnchorPoint = Vector2.new(1, 1),
    Position = UDim2.new(1, -14, 1, -14),
    Size = UDim2.fromOffset(230, 300),
    BackgroundTransparency = 1,
}, gui)
list(tray, 8).VerticalAlignment = Enum.VerticalAlignment.Bottom

local noteCount = 0

function Hub.notify(heading, message)
    noteCount += 1
    local slot = make("Frame", {
        Size = UDim2.new(1, 0, 0, 52),
        BackgroundTransparency = 1,
        LayoutOrder = noteCount,
    }, tray)
    local note = make("Frame", {
        Position = UDim2.fromScale(1.2, 0),
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = CARD,
        BorderSizePixel = 0,
    }, slot)
    corner(note)
    stroke(note)
    label(note, heading, UDim2.new(1, -20, 0, 18), UDim2.fromOffset(12, 7),
        12, WHITE, Enum.Font.GothamBold)
    label(note, message, UDim2.new(1, -20, 0, 16), UDim2.fromOffset(12, 26), 11, GREY)

    local timer = make("Frame", {
        Position = UDim2.new(0, 10, 1, -4),
        Size = UDim2.new(1, -20, 0, 2),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BorderSizePixel = 0,
    }, note)
    make("UIGradient", { Color = ColorSequence.new(theme.accent, theme.accent2) }, timer)

    tween(note, 0.35, { Position = UDim2.new() })
    TweenService:Create(timer, TweenInfo.new(2.5, Enum.EasingStyle.Linear),
        { Size = UDim2.fromOffset(0, 2) }):Play()

    task.delay(2.5, function()
        tween(note, 0.3, { Position = UDim2.fromScale(1.2, 0) })
        task.delay(0.3, function() slot:Destroy() end)
    end)
end

-- Colours wrap around, so the movement never jumps back to the start
local function flow(phase)
    local palette = { theme.accent, theme.light, theme.accent2 }
    local keys = {}
    for i = 0, 10 do
        local x = ((i / 10 - phase) % 1) * 3
        local n = math.floor(x)
        keys[i + 1] = ColorSequenceKeypoint.new(i / 10,
            palette[n % 3 + 1]:Lerp(palette[(n + 1) % 3 + 1], x - n))
    end
    return ColorSequence.new(keys)
end

connect(RunService.RenderStepped, function(dt)
    border.Rotation = (border.Rotation + dt * 40) % 360
    local colors = flow((os.clock() * 0.35) % 1)
    for _, gradient in ipairs(flowing) do
        gradient.Color = colors
    end
end)

----------------------------------------------------------------
-- Background effects: choose one under Themes > Background
----------------------------------------------------------------
do
    local W, H = WIDTH - 182, HEIGHT - 12
    local random = Random.new()

    local layer = make("Frame", {
        Position = UDim2.fromOffset(176, 6),
        Size = UDim2.fromOffset(W, H),
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        ZIndex = 0, -- stays behind the cards and text
    }, window)

    local function dot(parent, size)
        local frame = make("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromOffset(size, size),
            BorderSizePixel = 0,
        }, parent)
        corner(frame, size)
        return frame
    end

    local function streak(parent) -- thin line, rotated as needed
        return make("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            BorderSizePixel = 0,
        }, parent)
    end

    -- Each effect builds its pieces and returns a function that moves them
    local effects = {}

    effects["Droplets"] = function(root)
        local drops = {}
        for i = 1, 40 do
            local length = random:NextInteger(14, 34)
            local holder = make("Frame", {
                Size = UDim2.fromOffset(4, length),
                BackgroundTransparency = 1,
            }, root)
            local tail = make("Frame", {
                Position = UDim2.fromOffset(1, 0),
                Size = UDim2.new(0, 2, 1, -2),
                BorderSizePixel = 0,
            }, holder)
            make("UIGradient", { Rotation = 90, Transparency = NumberSequence.new(1, 0.25) }, tail)
            local head = dot(holder, 4)
            head.Position = UDim2.new(0.5, 0, 1, -2)
            drops[i] = {
                holder = holder, tail = tail, head = head, length = length,
                x = random:NextNumber(0, W), y = random:NextNumber(-40, H),
                speed = random:NextNumber(50, 140), mix = random:NextNumber(),
            }
        end

        return function(dt)
            for _, d in ipairs(drops) do
                d.y += d.speed * dt
                if d.y > H then
                    d.y, d.x = -d.length, random:NextNumber(0, W)
                end
                d.holder.Position = UDim2.fromOffset(d.x, d.y)
                d.tail.BackgroundColor3 = theme.accent:Lerp(theme.accent2, d.mix)
                d.head.BackgroundColor3 = theme.light
            end
        end
    end

    effects["Sparkle stars"] = function(root)
        local sparkles = {}
        for i = 1, 50 do
            local isStar = i <= 14
            local spark
            if isStar then
                local size = random:NextInteger(12, 26)
                spark = make("TextLabel", {
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Size = UDim2.fromOffset(size, size),
                    BackgroundTransparency = 1,
                    Text = "✦",
                    TextSize = size,
                    Font = Enum.Font.GothamBold,
                }, root)
            else
                spark = dot(root, random:NextInteger(2, 4))
            end
            spark.Position = UDim2.fromOffset(random:NextNumber(0, W), random:NextNumber(0, H))
            sparkles[i] = {
                object = spark, isStar = isStar,
                phase = random:NextNumber(0, 6), speed = random:NextNumber(1, 3),
            }
        end

        return function(_, now)
            for _, sp in ipairs(sparkles) do
                local fade = 0.55 + 0.4 * math.sin(now * sp.speed + sp.phase)
                if sp.isStar then
                    sp.object.TextColor3 = theme.light
                    sp.object.TextTransparency = fade
                else
                    sp.object.BackgroundColor3 = theme.light
                    sp.object.BackgroundTransparency = fade
                end
            end
        end
    end

    effects["Constellation"] = function(root)
        local LINK = 105 -- dots closer than this are joined by a line
        local dots, lines = {}, {}
        for i = 1, 24 do
            dots[i] = {
                frame = dot(root, random:NextInteger(3, 6)),
                x = random:NextNumber(0, W), y = random:NextNumber(0, H),
                vx = random:NextNumber(-18, 18), vy = random:NextNumber(-18, 18),
            }
        end
        for i = 1, 60 do
            lines[i] = streak(root)
            lines[i].Visible = false
        end

        return function(dt)
            for _, d in ipairs(dots) do
                if (d.x <= 0 and d.vx < 0) or (d.x >= W and d.vx > 0) then d.vx = -d.vx end
                if (d.y <= 0 and d.vy < 0) or (d.y >= H and d.vy > 0) then d.vy = -d.vy end
                d.x += d.vx * dt
                d.y += d.vy * dt
                d.frame.Position = UDim2.fromOffset(d.x, d.y)
                d.frame.BackgroundColor3 = theme.light
            end

            local used = 0
            for i = 1, #dots - 1 do
                for j = i + 1, #dots do
                    local dx, dy = dots[j].x - dots[i].x, dots[j].y - dots[i].y
                    local distance = math.sqrt(dx * dx + dy * dy)
                    if distance < LINK and used < #lines then
                        used += 1
                        local line = lines[used]
                        line.Position = UDim2.fromOffset(dots[i].x + dx / 2, dots[i].y + dy / 2)
                        line.Size = UDim2.fromOffset(distance, 1)
                        line.Rotation = math.deg(math.atan2(dy, dx))
                        line.BackgroundColor3 = theme.accent
                        line.BackgroundTransparency = 0.35 + 0.65 * distance / LINK
                        line.Visible = true
                    end
                end
            end
            for i = used + 1, #lines do
                lines[i].Visible = false
            end
        end
    end

    effects["Snowflakes"] = function(root)
        local flakes = {}
        for i = 1, 34 do
            local size = random:NextInteger(7, 16)
            local holder = make("Frame", {
                AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.fromOffset(size, size),
                BackgroundTransparency = 1,
            }, root)
            local arms = {}
            for a = 1, 3 do -- three crossed lines make six points
                arms[a] = streak(holder)
                arms[a].Position = UDim2.fromScale(0.5, 0.5)
                arms[a].Size = UDim2.fromOffset(size, 1)
                arms[a].Rotation = (a - 1) * 60
                arms[a].BackgroundTransparency = random:NextNumber(0.1, 0.5)
            end
            flakes[i] = {
                holder = holder, arms = arms, size = size,
                x = random:NextNumber(0, W), y = random:NextNumber(0, H),
                speed = size * 2.5, phase = random:NextNumber(0, 6),
            }
        end

        return function(dt, now)
            for _, f in ipairs(flakes) do
                f.y += f.speed * dt
                if f.y > H then
                    f.y, f.x = 0, random:NextNumber(0, W)
                end
                f.holder.Position = UDim2.fromOffset(f.x + math.sin(now + f.phase) * 12, f.y)
                -- rotated lines ignore clipping, so hide flakes at the edges
                f.holder.Visible = f.y > f.size and f.y < H - f.size
                local color = theme.light:Lerp(Color3.new(1, 1, 1), 0.5)
                for _, arm in ipairs(f.arms) do
                    arm.BackgroundColor3 = color
                end
            end
        end
    end

    effects["Fireworks"] = function(root)
        local rockets, sparks = {}, {}
        local wait = 0

        local function explode(x, y, color)
            for i = 1, 26 do
                local angle = i / 26 * math.pi * 2
                local power = random:NextNumber(45, 105)
                local frame = dot(root, random:NextInteger(3, 5))
                frame.BackgroundColor3 = color
                frame.Position = UDim2.fromOffset(x, y)
                table.insert(sparks, {
                    frame = frame, x = x, y = y, age = 0,
                    vx = math.cos(angle) * power, vy = math.sin(angle) * power,
                })
            end
        end

        return function(dt)
            wait -= dt
            if wait <= 0 then
                wait = random:NextNumber(0.5, 1.2)
                local colors = { theme.accent, theme.accent2, theme.light }
                local rocket = {
                    frame = dot(root, 5),
                    x = random:NextNumber(70, W - 70), y = H,
                    target = random:NextNumber(70, H * 0.6),
                    color = colors[random:NextInteger(1, 3)],
                }
                rocket.frame.BackgroundColor3 = rocket.color
                rocket.frame.Position = UDim2.fromOffset(rocket.x, rocket.y)
                table.insert(rockets, rocket)
            end

            for i = #rockets, 1, -1 do
                local r = rockets[i]
                r.y -= 260 * dt
                r.frame.Position = UDim2.fromOffset(r.x, r.y)
                if r.y <= r.target then
                    explode(r.x, r.y, r.color)
                    r.frame:Destroy()
                    table.remove(rockets, i)
                end
            end

            for i = #sparks, 1, -1 do
                local p = sparks[i]
                p.age += dt
                p.vy += 45 * dt -- gravity
                p.x += p.vx * dt
                p.y += p.vy * dt
                p.frame.Position = UDim2.fromOffset(p.x, p.y)
                p.frame.BackgroundTransparency = math.min(p.age / 1.4, 1)
                if p.age >= 1.4 then
                    p.frame:Destroy()
                    table.remove(sparks, i)
                end
            end
        end
    end

    local root, step

    local function setBackground(name)
        if root then root:Destroy() end
        root = make("Frame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1 }, layer)
        step = effects[name](root)
    end

    local backgroundCard = card(themesRight, "Background", "❄")
    local backgroundMenu = dropdown(backgroundCard, "Background effect",
        { "Droplets", "Sparkle stars", "Constellation", "Snowflakes", "Fireworks" },
        function(name)
            setBackground(name)
            Saved.data.background = name
            Saved.save()
            Hub.notify("Background", name .. " applied")
        end, "Droplets")

    setBackground("Droplets")

    function Hub.restoreBackground(name) -- used when the hub loads
        if effects[name] then
            setBackground(name)
            backgroundMenu.Text = name .. "   v"
        end
    end

    connect(RunService.RenderStepped, function(dt)
        if window.Visible then step(dt, os.clock()) end
    end)
end

----------------------------------------------------------------
-- Background colour: black (the White theme still turns it light)
----------------------------------------------------------------
do
    local DEFAULT = { BG, SIDE, CARD, FIELD, BORDER, WHITE, GREY }
    local LIGHT = { -- same order: panels first, then main text and faded text
        Color3.fromRGB(235, 236, 242), Color3.fromRGB(220, 222, 231),
        Color3.fromRGB(250, 250, 253), Color3.fromRGB(226, 228, 236),
        Color3.fromRGB(190, 193, 208), Color3.fromRGB(32, 33, 42),
        Color3.fromRGB(100, 103, 120),
    }

    local function refresh()
        local new = theme.lightMode and LIGHT or DEFAULT
        local old = { BG, SIDE, CARD, FIELD, BORDER, WHITE, GREY }
        BG, SIDE, CARD, FIELD, BORDER, WHITE, GREY = table.unpack(new)

        local function swap(object, property)
            local index = table.find(old, object[property])
            if index then object[property] = new[index] end
        end
        for _, object in ipairs(gui:GetDescendants()) do
            if object:IsA("GuiObject") then
                swap(object, "BackgroundColor3")
                if object:IsA("TextLabel") or object:IsA("TextButton") or object:IsA("TextBox") then
                    swap(object, "TextColor3")
                end
                if object:IsA("TextBox") then
                    swap(object, "PlaceholderColor3")
                end
            elseif object:IsA("UIStroke") then
                swap(object, "Color")
            end
        end
    end

    local colourCard = card(themesRight, "Background colour", "◎")
    dropdown(colourCard, "Colour", { "Black" }, function(name)
        Hub.notify("Background colour", name .. " applied")
    end, "Black")

    onTheme(refresh) -- switches to light panels for the White theme
end

----------------------------------------------------------------
-- Fonts: choose one under Themes > Font
----------------------------------------------------------------
do
    local FONTS = { -- false keeps the original fonts
        ["Default"] = false,
        ["Pixel"] = Enum.Font.Arcade,
        ["Code"] = Enum.Font.Code,
        ["Sci-Fi"] = Enum.Font.SciFi,
        ["Fantasy"] = Enum.Font.Fantasy,
        ["Cartoon"] = Enum.Font.Cartoon,
    }
    local current = "Default"
    local originals = setmetatable({}, { __mode = "k" }) -- forgets removed text

    local function applyFont(object)
        if not (object:IsA("TextLabel") or object:IsA("TextButton") or object:IsA("TextBox")) then
            return
        end
        if object:FindFirstAncestor("Intro") then return end -- the loading screen keeps its own fonts
        local original = originals[object]
        if not original then
            original = { font = object.Font, size = object.TextSize }
            originals[object] = original
        end
        object.Font = FONTS[current] or original.font
        -- pixel letters are wide, so make them a little smaller
        object.TextSize = current == "Pixel" and math.floor(original.size * 0.85) or original.size
    end

    local function setFont(name, silent)
        current = name
        for _, object in ipairs(gui:GetDescendants()) do
            applyFont(object)
        end
        Saved.data.font = name
        Saved.save()
        if not silent then Hub.notify("Font", name .. " applied") end
    end

    local fontCard = card(themesLeft, "Font", "A")
    local fontMenu = dropdown(fontCard, "Text font",
        { "Default", "Pixel", "Code", "Sci-Fi", "Fantasy", "Cartoon" },
        function(name) setFont(name) end, "Default")

    function Hub.restoreFont(name) -- used when the hub loads
        if FONTS[name] ~= nil then
            setFont(name, true)
            fontMenu.Text = name .. "   v"
        end
    end

    connect(gui.DescendantAdded, applyFont) -- new notifications use it too
end

gui.Destroying:Connect(function()
    for _, connection in ipairs(connections) do
        connection:Disconnect()
    end
end)

----------------------------------------------------------------
-- Loading intro (v5)
----------------------------------------------------------------
local INTRO = {
    name = "ANCIENT",                          -- big title (first letter is used as the emblem)
    tagline = "PREMIUM SCRIPT HUB",
    edition = "ANCIENT HUB   •   v8.0",
    version = "v8.0",
    channel = "STABLE",                        -- small tag under the emblem
    speed = 1,                                 -- 1 = normal, 2 = twice as fast, 0.5 = slower
    tips = true,                               -- rotating tips under the progress bar
    stats = true,                              -- live FPS / ping / time in the corner of the card
    console = true,                            -- live log feed under the emblem
    scanlines = true,                          -- faint monitor lines over the card
    cinematic = true,                          -- letterbox bars + slow camera push-in (false if your game uses its own camera)
    parallax = true,                           -- card and background follow the mouse a little
    lowQuality = false,                        -- fewer particles for weak devices
    -- optional: put a Roblox sound id (numbers) in a string. "chime" plays when the A lands in the centre
    sounds = { stage = "", done = "", chime = "" },
    -- Put your OWN loading code here. Stage 1-5 each run while that stage plays,
    -- and the bar waits for it to finish (up to 15 seconds). Errors show as FAILED.
    -- Example:  stageTasks = { [3] = function() loadstring(game:HttpGet("...") )() end }
    stageTasks = {},
    palette = "Auto",                          -- loading screen colours: "Auto" (hub theme) or any theme name (set under Themes > Loading Screen)
    running = false,
}

-- The chosen loading colours are remembered between runs when your executor supports files
local SAVE_FILE = "AncientHub_loading.txt"
local function canSave()
    return type(writefile) == "function" and type(readfile) == "function" and type(isfile) == "function"
end
local function savePalette()
    if canSave() then pcall(writefile, SAVE_FILE, INTRO.palette) end
end
if canSave() then
    pcall(function()
        if isfile(SAVE_FILE) then
            local saved = readfile(SAVE_FILE)
            if saved == "Auto" or THEMES[saved] then INTRO.palette = saved end
        end
    end)
end

window.Visible = false
selectPage("Home")

-- Bring back the theme, background effect and font from last time
do
    local saved = Saved.data
    pcall(function()
        if saved.theme == "Custom" and type(saved.custom) == "string" then
            applyCode("#" .. saved.custom, true)
        elseif type(saved.theme) == "string" and saved.theme ~= "Custom" and THEMES[saved.theme] then
            applyTheme(saved.theme, true)
            themeButton.Text = saved.theme .. "   v"
        end
    end)
    pcall(function() if saved.background then Hub.restoreBackground(saved.background) end end)
    pcall(function() if saved.font then Hub.restoreFont(saved.font) end end)
end

-- Everything lives inside one function so the script's main chunk
-- does not run out of local variable slots (Roblox allows 200).
local function playIntro(isReplay)
    if INTRO.running then return end
    INTRO.running = true
    if isReplay then
        logo.Visible = false
        if isOpen then setOpen(false) end
        task.wait(0.3)
    end

    -- The loading screen has its own colours, picked under Themes > Loading Screen.
    -- The White theme has a dark "light" shade, so the loading screen swaps in a bright one.
    local picked = (INTRO.palette ~= "Auto" and THEMES[INTRO.palette]) or theme
    local theme = {
        accent = picked.accent,
        accent2 = picked.accent2,
        light = picked.lightMode and Color3.fromRGB(232, 234, 246) or picked.light,
    }

    -- The loading screen is always dark, even when the hub is on the White theme
    local K = {
        bg = Color3.fromRGB(12, 12, 15), side = Color3.fromRGB(17, 17, 21),
        card = Color3.fromRGB(23, 23, 28), field = Color3.fromRGB(33, 33, 40),
        border = Color3.fromRGB(50, 50, 60), white = Color3.fromRGB(240, 240, 245),
        grey = Color3.fromRGB(145, 145, 158), dim = Color3.fromRGB(60, 60, 72),
        ok = Color3.fromRGB(80, 220, 130), bad = Color3.fromRGB(235, 80, 80),
    }

    local viewport = workspace.CurrentCamera.ViewportSize

    local Lighting = game:GetService("Lighting")
    local GuiService = game:GetService("GuiService")
    local Stats = game:GetService("Stats")
    local MarketplaceService = game:GetService("MarketplaceService")
    local ContentProvider = game:GetService("ContentProvider")
    local SoundService = game:GetService("SoundService")
    local Debris = game:GetService("Debris")
    local camera = workspace.CurrentCamera
    local baseFOV = camera.FieldOfView

    local Quad, Quint, Back, Sine, Expo =
        Enum.EasingStyle.Quad, Enum.EasingStyle.Quint, Enum.EasingStyle.Back,
        Enum.EasingStyle.Sine, Enum.EasingStyle.Exponential
    local Out, In, InOut = Enum.EasingDirection.Out, Enum.EasingDirection.In, Enum.EasingDirection.InOut

    local random = Random.new()
    local skip, alive = false, true
    local lite = INTRO.lowQuality
    local introStart = os.clock()

    local executorName = "UNKNOWN"
    pcall(function()
        if type(identifyexecutor) == "function" then
            executorName = tostring((identifyexecutor())):upper()
        end
    end)

    -- Values that change while the intro runs
    local S = {
        progress = 0, titleReady = false, emblemReady = false,
        nextGlitch = 4, glitchUntil = 0, tipIndex = 0, tipClock = -99,
        scanY = -70, fps = 60, statClock = 0, tipsOn = INTRO.tips,
        px = 0, py = 0, sparkClock = 0, sparkIndex = 0, logToken = 0, opened = false,
    }

    local function tweenWith(object, time, style, direction, props)
        local t = TweenService:Create(object, TweenInfo.new(time, style, direction), props)
        t:Play()
        return t
    end

    local function pause(seconds)
        task.wait(skip and 0.03 or seconds / INTRO.speed)
    end

    local function playSound(id)
        if type(id) ~= "string" or id == "" then return end
        local sound = Instance.new("Sound")
        sound.SoundId = "rbxassetid://" .. id
        sound.Volume = 0.5
        sound.Parent = SoundService
        sound:Play()
        Debris:AddItem(sound, 6)
    end

    local function waitFor(condition, timeout)
        local began = os.clock()
        while alive and not condition() and os.clock() - began < timeout do
            task.wait(0.05)
        end
    end

    -- Numbers we can tween to fade whole groups of animated pieces
    local faders = {}
    local function fader(start)
        local value = make("NumberValue", { Value = start or 0 }, gui)
        table.insert(faders, value)
        return value
    end

    -- Moving colour gradients for the intro, driven by the loading palette
    local gradients = {}
    local function introBlend(object)
        local gradient = make("UIGradient", {}, object)
        table.insert(gradients, gradient)
        return gradient
    end

    local function introEdge(object, thickness)
        local edge = stroke(object, Color3.new(1, 1, 1), thickness or 1.5)
        local gradient = make("UIGradient", { Rotation = 20 }, edge)
        table.insert(gradients, gradient)
        return edge
    end

    -- Colours wrap around, so the movement never jumps back to the start
    local function flowColors(phase)
        local palette = { theme.accent, theme.light, theme.accent2 }
        local keys = {}
        for i = 0, 10 do
            local x = ((i / 10 - phase) % 1) * 3
            local n = math.floor(x)
            keys[i + 1] = ColorSequenceKeypoint.new(i / 10,
                palette[n % 3 + 1]:Lerp(palette[(n + 1) % 3 + 1], x - n))
        end
        return ColorSequence.new(keys)
    end

    -- Text that scrambles and then settles, one letter at a time
    local GLYPHS = "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789#$%&@"
    local function decode(target, lbl, duration)
        local began = os.clock()
        duration = duration / INTRO.speed
        while alive and not skip do
            local t = (os.clock() - began) / duration
            local solved = math.floor(t * #target)
            local out = {}
            for i = 1, #target do
                local ch = target:sub(i, i)
                if i <= solved or ch == " " then
                    out[i] = ch
                else
                    local r = random:NextInteger(1, #GLYPHS)
                    out[i] = GLYPHS:sub(r, r)
                end
            end
            lbl.Text = table.concat(out)
            if t >= 1 then break end
            RunService.Heartbeat:Wait()
        end
        lbl.Text = target
    end

    ----------------------------------------------------------------
    -- Screen: blur, grade, backdrop, aurora, vignette, grid, embers
    ----------------------------------------------------------------
    local blur = make("BlurEffect", { Size = 0 }, Lighting)
    local tint = make("ColorCorrectionEffect", {}, Lighting)
    tweenWith(blur, 0.9, Quad, Out, { Size = 22 })
    tweenWith(tint, 0.9, Quad, Out, { Brightness = -0.04, Saturation = -0.3, Contrast = 0.06 })
    if INTRO.cinematic then
        tweenWith(camera, 8, Sine, Out, { FieldOfView = baseFOV - 7 })
    end

    local inset = GuiService:GetGuiInset().Y
    local SCREEN_W, SCREEN_H = viewport.X, viewport.Y + inset

    local backdrop = make("Frame", {
        Name = "Intro",
        Position = UDim2.fromOffset(0, -inset),
        Size = UDim2.new(1, 0, 1, inset),
        BackgroundColor3 = Color3.new(0, 0, 0),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 50,
        Active = true, -- clicks do not reach the game behind it
    }, gui)
    tweenWith(backdrop, 0.7, Quad, Out, { BackgroundTransparency = 0.25 })

    local ambient = fader(0)
    local boost = fader(0) -- speeds the rings up when loading finishes

    -- Soft colour clouds drifting behind the card
    local blobs = {}
    do
        local blobSize = math.max(SCREEN_W, SCREEN_H) * 0.55
        for i = 1, 3 do
            local holder = make("Frame", {
                AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(0, 0),
                BackgroundTransparency = 1, ZIndex = 0,
            }, backdrop)
            local layers = {}
            for k = 1, lite and 2 or 4 do
                local size = blobSize * (1 - (k - 1) * (lite and 0.4 or 0.22))
                local circle = make("Frame", {
                    AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(size, size),
                    BackgroundTransparency = 1, BorderSizePixel = 0,
                }, holder)
                corner(circle, size)
                layers[k] = circle
            end
            blobs[i] = {
                holder = holder, layers = layers, phase = i * 2.1,
                sx = 0.7 + i * 0.25, sy = 0.9 + i * 0.2, pick = i,
            }
        end
    end

    -- Dark edges
    local function vignette(anchor, position, size, rotation)
        local frame = make("Frame", {
            AnchorPoint = anchor, Position = position, Size = size,
            BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0, ZIndex = 1,
        }, backdrop)
        make("UIGradient", { Rotation = rotation, Transparency = NumberSequence.new(0.35, 1) }, frame)
    end
    vignette(Vector2.new(0, 0), UDim2.fromScale(0, 0), UDim2.fromScale(1, 0.35), 90)
    vignette(Vector2.new(0, 1), UDim2.fromScale(0, 1), UDim2.fromScale(1, 0.35), 270)
    vignette(Vector2.new(0, 0), UDim2.fromScale(0, 0), UDim2.fromScale(0.3, 1), 0)
    vignette(Vector2.new(1, 0), UDim2.fromScale(1, 0), UDim2.fromScale(0.3, 1), 180)

    -- Faint drifting grid, brightest in the middle
    local gridLines = {}
    local GRID_V, GRID_H = lite and 10 or 20, lite and 6 or 11
    for i = 1, GRID_V do
        table.insert(gridLines, {
            vertical = true, base = (i - 1) / GRID_V * SCREEN_W,
            frame = make("Frame", {
                Size = UDim2.new(0, 1, 1, 0), BackgroundColor3 = theme.accent,
                BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 0,
            }, backdrop),
        })
    end
    for i = 1, GRID_H do
        table.insert(gridLines, {
            vertical = false, base = (i - 1) / GRID_H * SCREEN_H,
            frame = make("Frame", {
                Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = theme.accent,
                BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 0,
            }, backdrop),
        })
    end

    -- Embers drifting up across the screen
    local embers = {}
    for i = 1, lite and 16 or 44 do
        local size = random:NextInteger(2, 5)
        local frame = make("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromOffset(size, size),
            BackgroundColor3 = theme.light,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 1,
        }, backdrop)
        corner(frame, size)
        embers[i] = {
            frame = frame,
            x = random:NextNumber(0, SCREEN_W), y = random:NextNumber(0, SCREEN_H),
            speed = random:NextNumber(14, 46), sway = random:NextNumber(6, 22),
            phase = random:NextNumber(0, 6), alpha = random:NextNumber(0.3, 0.8),
            depth = random:NextNumber(0.4, 1),
            useAccent = random:NextNumber() < 0.4,
        }
    end

    -- Letterbox bars, with a little live information inside
    local BAR_H = math.floor(SCREEN_H * 0.085)
    local function makeBar(top)
        local bar = make("Frame", {
            AnchorPoint = Vector2.new(0, top and 0 or 1),
            Position = UDim2.fromScale(0, top and 0 or 1),
            Size = UDim2.new(1, 0, 0, 0),
            BackgroundColor3 = Color3.new(0, 0, 0),
            BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 7,
        }, backdrop)
        local edge = make("Frame", {
            AnchorPoint = Vector2.new(0, top and 1 or 0),
            Position = UDim2.fromScale(0, top and 1 or 0),
            Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = Color3.new(1, 1, 1),
            BorderSizePixel = 0,
        }, bar)
        introBlend(edge)
        edge.BackgroundTransparency = 0.55
        return bar
    end
    local barTop, barBottom = makeBar(true), makeBar(false)

    local function barText(bar, text, right)
        return make("TextLabel", {
            AnchorPoint = Vector2.new(right and 1 or 0, 0.5),
            Position = UDim2.new(right and 1 or 0, right and -30 or 30, 0.5, 0),
            Size = UDim2.fromOffset(280, 14), BackgroundTransparency = 1, Text = text,
            TextSize = 10, Font = Enum.Font.GothamBold, TextColor3 = K.grey, TextTransparency = 1,
            TextXAlignment = right and Enum.TextXAlignment.Right or Enum.TextXAlignment.Left,
        }, bar)
    end
    local barLabels = {
        barText(barTop, INTRO.name .. "  HUB", false),
        barText(barTop, "@" .. player.Name, true),
        barText(barBottom, "LOADING GAME", false),
        barText(barBottom, "", true),
    }

    ----------------------------------------------------------------
    -- Card
    ----------------------------------------------------------------
    local CW, CH = 640, 360
    local LEFT_W = 220
    local EX, EY = LEFT_W / 2, 108 -- emblem centre
    local RX = LEFT_W + 24 -- left edge of the right-hand content
    local RW = CW - RX - 28
    local introFit = math.min(1, (viewport.X - 40) / (CW + 60), (viewport.Y - 40) / (CH + 60))

    local pack = make("CanvasGroup", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(CW + 60, CH + 60),
        BackgroundTransparency = 1,
        GroupTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 3,
    }, backdrop)
    local packScale = make("UIScale", { Scale = introFit * 0.8 }, pack)

    local box = make("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(CW, CH),
        BackgroundColor3 = K.bg,
        BorderSizePixel = 0,
    }, pack)
    corner(box, 18)
    introEdge(box, 1.5)

    for i = 1, 3 do -- soft glow, same as the main window
        local halo = make("Frame", {
            Position = UDim2.fromOffset(-i * 3, -i * 3),
            Size = UDim2.new(1, i * 6, 1, i * 6),
            BackgroundTransparency = 1,
        }, box)
        corner(halo, 18 + i * 3)
        local edge = stroke(halo, theme.accent, 3)
        edge.Transparency = 0.72 + i * 0.07
    end

    -- Corner brackets that draw themselves in
    local brackets = {}
    do
        local function bracket(cx, cy, sx, sy)
            local anchor = Vector2.new(sx > 0 and 0 or 1, sy > 0 and 0 or 1)
            local across = make("Frame", {
                AnchorPoint = anchor, Position = UDim2.fromOffset(cx, cy), Size = UDim2.fromOffset(0, 2),
                BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0,
            }, box)
            local down = make("Frame", {
                AnchorPoint = anchor, Position = UDim2.fromOffset(cx, cy), Size = UDim2.fromOffset(2, 0),
                BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0,
            }, box)
            introBlend(across)
            introBlend(down)
            table.insert(brackets, { across = across, down = down })
        end
        bracket(-8, -8, 1, 1)
        bracket(CW + 8, -8, -1, 1)
        bracket(-8, CH + 8, 1, -1)
        bracket(CW + 8, CH + 8, -1, -1)
    end

    -- Dust and a scanning band behind everything
    local dust = make("Frame", {
        Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1,
        ClipsDescendants = true, ZIndex = 0,
    }, box)
    local specks = {}
    for i = 1, lite and 12 or 30 do
        local size = random:NextInteger(2, 4)
        local speck = make("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(size, size),
            BackgroundColor3 = theme.light, BackgroundTransparency = 1, BorderSizePixel = 0,
        }, dust)
        corner(speck, size)
        specks[i] = {
            frame = speck,
            x = random:NextNumber(LEFT_W, CW), y = random:NextNumber(0, CH),
            speed = random:NextNumber(10, 34), sway = random:NextNumber(4, 12),
            phase = random:NextNumber(0, 6), alpha = random:NextNumber(0.35, 0.8),
        }
    end
    local scan = make("Frame", {
        Size = UDim2.new(1, 0, 0, 70), BackgroundColor3 = theme.accent, BorderSizePixel = 0,
    }, dust)
    make("UIGradient", {
        Rotation = 90,
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.5, 0.92),
            NumberSequenceKeypoint.new(1, 1),
        }),
    }, scan)

    -- Left panel (soft top-to-bottom shade)
    local leftPanel = make("Frame", {
        Size = UDim2.fromOffset(LEFT_W, CH), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0,
    }, box)
    corner(leftPanel, 18)
    make("UIGradient", { Rotation = 90, Color = ColorSequence.new(K.side, K.bg) }, leftPanel)
    local panelCover = make("Frame", {
        Position = UDim2.fromOffset(LEFT_W - 20, 0), Size = UDim2.fromOffset(20, CH),
        BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0,
    }, leftPanel)
    make("UIGradient", { Rotation = 90, Color = ColorSequence.new(K.side, K.bg) }, panelCover)

    local divider = make("Frame", {
        Position = UDim2.fromOffset(LEFT_W, 24), Size = UDim2.fromOffset(1, CH - 48),
        BackgroundColor3 = K.border, BorderSizePixel = 0,
    }, box)
    make("UIGradient", {
        Rotation = 90,
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.5, 0),
            NumberSequenceKeypoint.new(1, 1),
        }),
    }, divider)

    ----------------------------------------------------------------
    -- Emblem: glow, ripples, tick ring, rings, diamonds, orbits
    ----------------------------------------------------------------
    local E = { glows = {}, ripples = {}, ticks = {}, diamonds = {}, orbits = {} }
    local TICKS, TICK_R, ORBIT_TRAIL = 40, 78, 6
    local glowFade, rippleFade, tickFade, orbitFade = fader(0), fader(0), fader(0), fader(0)

    do
        for i = 1, 5 do
            local size = 60 + i * 24
            local frame = make("Frame", {
                AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(EX, EY),
                Size = UDim2.fromOffset(size, size), BackgroundColor3 = theme.accent,
                BackgroundTransparency = 1, BorderSizePixel = 0,
            }, box)
            corner(frame, size)
            E.glows[i] = frame
        end

        -- Ripples that keep leaving the emblem
        for k = 1, 2 do
            local frame = make("Frame", {
                AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(EX, EY),
                Size = UDim2.fromOffset(100, 100), BackgroundTransparency = 1,
            }, box)
            make("UICorner", { CornerRadius = UDim.new(0.5, 0) }, frame)
            E.ripples[k] = { frame = frame, edge = stroke(frame, theme.accent, 1.5) }
        end

        for i = 1, TICKS do
            local angle = (i - 1) / TICKS * math.pi * 2 - math.pi / 2
            local frame = make("Frame", {
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromOffset(EX + math.cos(angle) * TICK_R, EY + math.sin(angle) * TICK_R),
                Size = UDim2.fromOffset(2, 7),
                Rotation = math.deg(angle) + 90,
                BackgroundColor3 = K.dim,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
            }, box)
            corner(frame, 1)
            E.ticks[i] = { frame = frame, lit = 0 }
        end

        local function spinningRing(size, thickness)
            local frame = make("Frame", {
                AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(EX, EY),
                Size = UDim2.fromOffset(size, size), BackgroundTransparency = 1,
            }, box)
            corner(frame, size)
            local edge = stroke(frame, Color3.new(1, 1, 1), thickness)
            edge.Transparency = 1
            local gradient = make("UIGradient", {
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0),
                    NumberSequenceKeypoint.new(0.5, 1),
                    NumberSequenceKeypoint.new(1, 1),
                }),
            }, edge)
            table.insert(gradients, gradient)
            return gradient, edge
        end

        E.faintRing = make("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(EX, EY),
            Size = UDim2.fromOffset(176, 176), BackgroundTransparency = 1,
        }, box)
        corner(E.faintRing, 176)
        E.faintStroke = stroke(E.faintRing, theme.accent, 1)
        E.faintStroke.Transparency = 1

        E.ringOuter, E.ringOuterEdge = spinningRing(116, 3)
        E.ringInner, E.ringInnerEdge = spinningRing(92, 2)
        E.ringCore, E.ringCoreEdge = spinningRing(68, 1.5)

        for i, size in ipairs({ 62, 48 }) do
            local frame = make("Frame", {
                AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(EX, EY),
                Size = UDim2.fromOffset(size, size), Rotation = 45, BackgroundTransparency = 1,
            }, box)
            corner(frame, 6)
            local edge = stroke(frame, theme.light, 1)
            edge.Transparency = 1
            E.diamonds[i] = { frame = frame, edge = edge }
        end

        for index, tilt in ipairs({ 0, math.rad(60), math.rad(120) }) do
            local pieces = {}
            for k = 1, ORBIT_TRAIL do
                local frame = make("Frame", {
                    AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = theme.light,
                    BackgroundTransparency = 1, BorderSizePixel = 0,
                }, box)
                corner(frame, 8)
                pieces[k] = frame
            end
            E.orbits[index] = {
                pieces = pieces, tilt = tilt,
                speed = 1.6 + index * 0.45, angle = index * 2.1,
                rx = 54 + index * 5, ry = 17 + index * 2,
            }
        end

        E.emblem = make("TextLabel", {
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(EX, EY),
            Size = UDim2.fromOffset(60, 60), BackgroundTransparency = 1,
            Text = INTRO.name:sub(1, 1), TextSize = 42, Font = Enum.Font.Antique,
            TextColor3 = Color3.new(1, 1, 1), TextTransparency = 1,
        }, box)
        introBlend(E.emblem)
        E.emblemScale = make("UIScale", { Scale = 0.4 }, E.emblem)
    end

    ----------------------------------------------------------------
    -- Left panel text: version tag and live console
    ----------------------------------------------------------------
    local versionTag = make("TextLabel", {
        AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromOffset(EX, 202),
        Size = UDim2.fromOffset(LEFT_W - 30, 14), BackgroundTransparency = 1,
        Text = INTRO.version .. "   •   " .. INTRO.channel, TextSize = 10,
        Font = Enum.Font.GothamBold, TextColor3 = theme.light, TextTransparency = 1,
    }, box)
    local tagRule = make("Frame", {
        AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromOffset(EX, 222),
        Size = UDim2.fromOffset(0, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0,
    }, box)
    introBlend(tagRule)

    local consoleSlots, consoleData = {}, {}
    for i = 1, 4 do
        consoleSlots[i] = make("TextLabel", {
            Position = UDim2.fromOffset(16, 232 + (i - 1) * 13),
            Size = UDim2.fromOffset(LEFT_W - 32, 12), BackgroundTransparency = 1, Text = "",
            TextSize = 9, Font = Enum.Font.Code, TextColor3 = theme.light, TextTransparency = 1,
            TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
        }, box)
    end

    -- Adds a line to the console; the newest line types itself out
    local function log(message)
        if not INTRO.console then return end
        table.insert(consoleData, string.format("%5.2f  %s", os.clock() - introStart, message))
        if #consoleData > 4 then table.remove(consoleData, 1) end
        S.logToken += 1
        local token = S.logToken
        local count = #consoleData
        for i = 1, 4 do
            local entry = consoleData[count - (4 - i)]
            local slot = consoleSlots[i]
            slot.Text = entry or ""
            slot.TextColor3 = theme.light
            slot.TextTransparency = 0.1 + (4 - i) * 0.2
        end
        local newest, full = consoleSlots[4], consoleData[count]
        newest.Text = ""
        task.spawn(function()
            for n = 2, #full, 3 do
                if token ~= S.logToken or not alive then return end
                newest.Text = full:sub(1, n)
                task.wait(0.01)
            end
            if token == S.logToken then newest.Text = full end
        end)
    end

    ----------------------------------------------------------------
    -- Player card (bottom of the left panel)
    ----------------------------------------------------------------
    local chip = make("CanvasGroup", {
        Position = UDim2.fromOffset(16, CH - 66), Size = UDim2.fromOffset(LEFT_W - 32, 44),
        BackgroundColor3 = K.card, BorderSizePixel = 0, GroupTransparency = 1,
    }, box)
    corner(chip, 10)
    stroke(chip, K.border)
    local chipAvatar = make("ImageLabel", {
        Position = UDim2.fromOffset(6, 6), Size = UDim2.fromOffset(32, 32),
        BackgroundColor3 = K.field, BorderSizePixel = 0,
    }, chip)
    corner(chipAvatar, 16)
    task.spawn(function()
        local ok, image = pcall(function()
            return Players:GetUserThumbnailAsync(player.UserId,
                Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
        end)
        if ok and chipAvatar.Parent then chipAvatar.Image = image end
    end)
    make("TextLabel", {
        Position = UDim2.fromOffset(46, 7), Size = UDim2.fromOffset(LEFT_W - 90, 16),
        BackgroundTransparency = 1, Text = player.DisplayName, TextSize = 12,
        Font = Enum.Font.GothamBold, TextColor3 = K.white,
        TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
    }, chip)
    make("TextLabel", {
        Position = UDim2.fromOffset(46, 24), Size = UDim2.fromOffset(LEFT_W - 90, 12),
        BackgroundTransparency = 1, Text = "ANCIENT MEMBER", TextSize = 9,
        Font = Enum.Font.GothamBold, TextColor3 = theme.accent,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, chip)
    local chipDot = make("Frame", {
        AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0),
        Size = UDim2.fromOffset(7, 7), BackgroundColor3 = K.ok, BorderSizePixel = 0,
    }, chip)
    corner(chipDot, 4)

    ----------------------------------------------------------------
    -- Right side: kicker, stats, title, subtitle, game line
    ----------------------------------------------------------------
    local function newText(props)
        props.BackgroundTransparency = 1
        props.TextTransparency = props.TextTransparency or 1
        props.TextXAlignment = props.TextXAlignment or Enum.TextXAlignment.Left
        return make("TextLabel", props, box)
    end

    local kicker = newText({
        Position = UDim2.fromOffset(RX, 18), Size = UDim2.fromOffset(170, 14),
        Text = INTRO.edition, TextSize = 10, Font = Enum.Font.GothamBold,
        TextColor3 = theme.accent,
    })

    local statsLabel = newText({
        AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromOffset(CW - 24, 18),
        Size = UDim2.fromOffset(190, 14), Text = "", TextSize = 10, Font = Enum.Font.Code,
        TextColor3 = K.grey, TextXAlignment = Enum.TextXAlignment.Right,
        Visible = INTRO.stats,
    })

    local TITLE_Y = 38
    local function titleLabel(color, zindex)
        return newText({
            Position = UDim2.fromOffset(RX, TITLE_Y), Size = UDim2.fromOffset(RW, 46),
            Text = "", TextSize = 40, Font = Enum.Font.Antique, TextColor3 = color, ZIndex = zindex,
        })
    end
    local titleCyan = titleLabel(Color3.fromRGB(60, 220, 255), 2)
    local titleRed = titleLabel(Color3.fromRGB(255, 60, 90), 2)
    local title = titleLabel(Color3.new(1, 1, 1), 3)
    introBlend(title)

    local subtitle = newText({
        Position = UDim2.fromOffset(RX, 88), Size = UDim2.fromOffset(RW, 14),
        Text = "", TextSize = 11, Font = Enum.Font.GothamMedium, TextColor3 = K.grey,
    })
    local gameLine = newText({
        Position = UDim2.fromOffset(RX, 104), Size = UDim2.fromOffset(RW, 14),
        Text = "", TextSize = 11, Font = Enum.Font.GothamMedium, TextColor3 = theme.light,
        TextTruncate = Enum.TextTruncate.AtEnd,
    })

    local underline = make("Frame", {
        Position = UDim2.fromOffset(RX, 126), Size = UDim2.fromOffset(0, 1),
        BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0,
    }, box)
    introBlend(underline)

    ----------------------------------------------------------------
    -- Stages (each one can really do work, see INTRO.stageTasks)
    ----------------------------------------------------------------
    local stages = {
        {
            to = 0.14, time = 0.6, text = "Initializing core",
            detail = function() return game:IsLoaded() and "game ready" or "waiting for game" end,
            note = function() return "core: game loaded" end,
            run = function() waitFor(function() return game:IsLoaded() end, 4) end,
        },
        {
            to = 0.34, time = 0.7, text = "Checking environment",
            detail = function() return executorName end,
            note = function() return "env: " .. executorName:lower() end,
        },
        {
            to = 0.60, time = 0.9, text = "Building interface",
            detail = function() return tabCount .. " pages  •  " .. #rows .. " controls" end,
            note = function() return "ui: " .. #THEME_NAMES .. " themes ready" end,
        },
        {
            to = 0.85, time = 0.8, text = "Syncing server data",
            detail = function() return #Players:GetPlayers() .. " players online" end,
            note = function()
                local ok, ping = pcall(function()
                    return Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
                end)
                return ok and ("net: " .. math.floor(ping + 0.5) .. " ms ping") or "net: connected"
            end,
        },
        {
            to = 1.00, time = 0.6, text = "Finishing touches",
            detail = function() return "preloading assets" end,
            note = function() return "assets: preloaded" end,
            run = function()
                local loaded = false
                task.spawn(function()
                    pcall(function() ContentProvider:PreloadAsync({ gui }) end)
                    loaded = true
                end)
                waitFor(function() return loaded end, 3)
            end,
        },
    }

    local LIST_Y = 138
    local items = {}
    for index, stage in ipairs(stages) do
        local holder = make("Frame", {
            Position = UDim2.fromOffset(RX - 14, LIST_Y + (index - 1) * 22),
            Size = UDim2.fromOffset(RW, 20), BackgroundTransparency = 1,
        }, box)
        local icon = make("Frame", {
            Position = UDim2.fromOffset(0, 3), Size = UDim2.fromOffset(14, 14), BackgroundTransparency = 1,
        }, holder)
        local dot = make("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(4, 4), BackgroundColor3 = K.grey,
            BackgroundTransparency = 1, BorderSizePixel = 0,
        }, icon)
        corner(dot, 3)

        local spin = make("Frame", {
            Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Visible = false,
        }, icon)
        corner(spin, 7)
        local spinStroke = stroke(spin, theme.light, 2)
        local spinGradient = make("UIGradient", {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(0.55, 1),
                NumberSequenceKeypoint.new(1, 1),
            }),
        }, spinStroke)

        local check = make("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Visible = false,
        }, icon)
        local checkScale = make("UIScale", { Scale = 0 }, check)
        for _, a in ipairs({ { 4.5, 8.5, 2, 5, -45 }, { 8.5, 7, 2, 9, 45 } }) do
            local piece = make("Frame", {
                AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(a[1], a[2]),
                Size = UDim2.fromOffset(a[3], a[4]), Rotation = a[5],
                BackgroundColor3 = theme.light, BorderSizePixel = 0,
            }, check)
            corner(piece, 1)
        end

        local name = make("TextLabel", {
            Position = UDim2.fromOffset(24, 0), Size = UDim2.fromOffset(136, 20),
            BackgroundTransparency = 1, Text = stage.text, TextSize = 12,
            Font = Enum.Font.GothamMedium, TextColor3 = K.grey, TextTransparency = 1,
            TextXAlignment = Enum.TextXAlignment.Left,
        }, holder)
        local detail = make("TextLabel", {
            Position = UDim2.fromOffset(164, 0), Size = UDim2.fromOffset(RW - 164 - 56, 20),
            BackgroundTransparency = 1, Text = "", TextSize = 10, Font = Enum.Font.Gotham,
            TextColor3 = theme.light, TextTransparency = 1, TextTruncate = Enum.TextTruncate.AtEnd,
            TextXAlignment = Enum.TextXAlignment.Left,
        }, holder)
        local took = make("TextLabel", {
            AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromScale(1, 0),
            Size = UDim2.fromOffset(56, 20), BackgroundTransparency = 1, Text = "",
            TextSize = 10, Font = Enum.Font.Code, TextColor3 = K.grey, TextTransparency = 1,
            TextXAlignment = Enum.TextXAlignment.Right,
        }, holder)

        items[index] = {
            holder = holder, dot = dot, spin = spin, spinStroke = spinStroke,
            spinGradient = spinGradient, check = check, checkScale = checkScale,
            name = name, detail = detail, took = took, state = "pending",
        }
    end

    local function setItem(index, state, seconds)
        local item = items[index]
        item.state = state
        if state == "active" then
            item.dot.Visible = false
            item.spin.Visible = true
            local ok, text = pcall(stages[index].detail)
            item.detail.Text = ok and tostring(text) or ""
            tween(item.name, 0.25, { TextColor3 = K.white, TextTransparency = 0 })
            tween(item.detail, 0.3, { TextTransparency = 0.15 })
        elseif state == "done" then
            item.spin.Visible = false
            item.dot.Visible = false
            item.check.Visible = true
            item.checkScale.Scale = 0
            tweenWith(item.checkScale, 0.4, Back, Out, { Scale = 1 })
            tween(item.name, 0.3, { TextColor3 = K.grey, TextTransparency = 0.25 })
            tween(item.detail, 0.3, { TextTransparency = 0.55 })
            item.took.Text = string.format("%.1fs", seconds or 0)
            tween(item.took, 0.3, { TextTransparency = 0.2 })
        else -- failed
            item.spin.Visible = false
            item.dot.Visible = true
            item.dot.BackgroundColor3 = K.bad
            item.dot.Size = UDim2.fromOffset(8, 8)
            item.name.TextColor3 = Color3.fromRGB(235, 120, 120)
            tween(item.name, 0.3, { TextTransparency = 0 })
            item.took.Text = "FAILED"
            item.took.TextColor3 = K.bad
            tween(item.took, 0.3, { TextTransparency = 0 })
        end
    end

    -- Runs the real work for a stage and hands back a way to ask "finished yet?"
    local function startStage(index)
        local stage = stages[index]
        local finished, failed = false, false
        task.spawn(function()
            local ok, err = pcall(function()
                if stage.run then stage.run() end
                local custom = INTRO.stageTasks[index]
                if custom then custom() end
            end)
            if not ok then
                failed = true
                warn("[Ancient Hub] loading stage " .. index .. " failed: " .. tostring(err))
            end
            finished = true
        end)
        return function() return finished, failed end
    end

    ----------------------------------------------------------------
    -- Progress readout, bar, spark trail, tips, footer
    ----------------------------------------------------------------
    local percent = newText({
        Position = UDim2.fromOffset(RX, 256), Size = UDim2.fromOffset(110, 28),
        Text = "0%", TextSize = 26, Font = Enum.Font.GothamBold, TextColor3 = Color3.new(1, 1, 1),
    })
    introBlend(percent)
    local stageLabel = newText({
        AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromOffset(RX + RW, 266),
        Size = UDim2.fromOffset(RW - 110, 14), Text = "STAGE 0 / " .. #stages, TextSize = 10,
        Font = Enum.Font.GothamBold, TextColor3 = K.grey, TextXAlignment = Enum.TextXAlignment.Right,
    })

    local BAR_Y = 294
    local B = {}
    B.back = make("Frame", {
        Position = UDim2.fromOffset(RX, BAR_Y), Size = UDim2.fromOffset(RW, 8),
        BackgroundColor3 = K.field, BackgroundTransparency = 1, BorderSizePixel = 0,
    }, box)
    corner(B.back, 4)

    B.fill = make("Frame", {
        Size = UDim2.fromScale(0, 1), BackgroundColor3 = Color3.new(1, 1, 1),
        BorderSizePixel = 0, ClipsDescendants = true,
    }, B.back)
    corner(B.fill, 4)
    introBlend(B.fill)

    -- A glossy highlight along the top half of the fill
    local gloss = make("Frame", {
        Size = UDim2.fromScale(1, 0.5), BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.78, BorderSizePixel = 0,
    }, B.fill)
    make("UIGradient", { Rotation = 90, Transparency = NumberSequence.new(0.2, 1) }, gloss)

    B.shimmer = make("Frame", {
        Size = UDim2.new(0, 50, 1, 0), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0,
    }, B.fill)
    make("UIGradient", {
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.5, 0.4),
            NumberSequenceKeypoint.new(1, 1),
        }),
    }, B.shimmer)

    B.markers = {}
    for i = 1, #stages - 1 do
        local marker = make("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(stages[i].to, 0, 0.5, 0),
            Size = UDim2.fromOffset(2, 14), BackgroundColor3 = K.dim,
            BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 3,
        }, B.back)
        corner(marker, 1)
        B.markers[i] = marker
    end

    B.knob = make("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0, 0.5),
        Size = UDim2.fromOffset(13, 13), BackgroundColor3 = theme.light,
        BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 4,
    }, B.back)
    corner(B.knob, 7)
    B.knobGlow = stroke(B.knob, theme.accent, 3)
    B.knobGlow.Transparency = 1

    -- Little sparks that fall off the front of the bar
    local trail = {}
    for i = 1, lite and 8 or 18 do
        local frame = make("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(3, 3),
            BackgroundColor3 = theme.light, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 5,
        }, box)
        corner(frame, 3)
        trail[i] = { frame = frame, age = 1, life = 0.6, x = 0, y = 0, vx = 0, vy = 0 }
    end

    local TIPS = {
        "Tip: press " .. MENU_KEY.Name .. " to hide or show the hub",
        "Tip: drag the header to move the window",
        "Tip: minimise the hub into a floating A you can drag anywhere",
        "Tip: the White theme turns the whole hub light",
        "Tip: type a hex code under Themes to make your own colour",
        "Tip: pick a background effect under Themes",
        "Tip: change this loading screen's colours under Themes",
    }
    local tip = newText({
        Position = UDim2.fromOffset(RX, 314), Size = UDim2.fromOffset(RW, 14),
        Text = "", TextSize = 10, Font = Enum.Font.Gotham, TextColor3 = K.grey,
        Visible = INTRO.tips,
    })
    local footerRule = make("Frame", {
        Position = UDim2.fromOffset(RX, 334), Size = UDim2.fromOffset(RW, 1),
        BackgroundColor3 = K.border, BackgroundTransparency = 1, BorderSizePixel = 0,
    }, box)
    local footer = newText({
        Position = UDim2.fromOffset(RX, 338), Size = UDim2.fromOffset(RW, 12),
        Text = INTRO.name .. "  " .. INTRO.version .. "   •   " .. executorName,
        TextSize = 9, Font = Enum.Font.Code, TextColor3 = K.grey,
    })

    -- Monitor lines and a light sweep over the whole card
    if INTRO.scanlines and not lite then
        local lines = make("Frame", {
            Position = UDim2.fromOffset(8, 8), Size = UDim2.fromOffset(CW - 16, CH - 16),
            BackgroundTransparency = 1, ClipsDescendants = true, ZIndex = 9,
        }, box)
        for y = 0, CH - 16, 5 do
            make("Frame", {
                Position = UDim2.fromOffset(0, y), Size = UDim2.new(1, 0, 0, 1),
                BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.93, BorderSizePixel = 0,
            }, lines)
        end
    end
    local sweep = make("Frame", {
        Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1),
        BorderSizePixel = 0, ZIndex = 8,
    }, box)
    corner(sweep, 18)
    local sweepGradient = make("UIGradient", {
        Rotation = 20,
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.4, 1),
            NumberSequenceKeypoint.new(0.5, 0.87),
            NumberSequenceKeypoint.new(0.6, 1),
            NumberSequenceKeypoint.new(1, 1),
        }),
    }, sweep)

    ----------------------------------------------------------------
    -- Game name (real lookup, falls back to the place name)
    ----------------------------------------------------------------
    local gameName = nil
    task.spawn(function()
        local ok, info = pcall(function() return MarketplaceService:GetProductInfo(game.PlaceId) end)
        if ok and type(info) == "table" and info.Name then gameName = info.Name end
    end)

    ----------------------------------------------------------------
    -- Animation loop
    ----------------------------------------------------------------
    local function nextTip()
        S.tipIndex = S.tipIndex % #TIPS + 1
        tip.Text = TIPS[S.tipIndex]
        tip.TextTransparency = 1
        tween(tip, 0.4, { TextTransparency = 0.1 })
    end

    local blobColors = { theme.accent, theme.accent2, theme.light }

    local loop = RunService.RenderStepped:Connect(function(dt)
        local now = os.clock() - introStart
        local ambientValue = ambient.Value
        local progress = S.progress

        -- moving palette colours
        local colors = flowColors((now * 0.35) % 1)
        for _, gradient in ipairs(gradients) do
            gradient.Color = colors
        end

        -- mouse parallax and a gentle float
        local targetX, targetY = 0, 0
        if INTRO.parallax then
            local mouse = UserInputService:GetMouseLocation()
            targetX = math.clamp(mouse.X / SCREEN_W - 0.5, -0.5, 0.5) * 2
            targetY = math.clamp(mouse.Y / SCREEN_H - 0.5, -0.5, 0.5) * 2
        end
        local follow = math.min(1, dt * 5)
        S.px += (targetX - S.px) * follow
        S.py += (targetY - S.py) * follow
        local px, py = S.px, S.py
        pack.Position = UDim2.new(0.5, px * 12, 0.5, py * 8 + math.sin(now * 1.1) * 3)

        -- aurora clouds
        for _, blob in ipairs(blobs) do
            blob.holder.Position = UDim2.fromOffset(
                SCREEN_W * (0.5 + 0.36 * math.sin(now * 0.11 * blob.sx + blob.phase)) - px * 30,
                SCREEN_H * (0.5 + 0.34 * math.cos(now * 0.09 * blob.sy + blob.phase)) - py * 20)
            for _, circle in ipairs(blob.layers) do
                circle.BackgroundColor3 = blobColors[blob.pick]
                circle.BackgroundTransparency = 1 - 0.05 * ambientValue
            end
        end

        -- grid
        for _, line in ipairs(gridLines) do
            if line.vertical then
                local x = (line.base + now * 9) % SCREEN_W
                local d = 1 - math.abs(x - SCREEN_W / 2) / (SCREEN_W / 2)
                line.frame.Position = UDim2.fromOffset(x - px * 22, 0)
                line.frame.BackgroundColor3 = theme.accent
                line.frame.BackgroundTransparency = 1 - 0.1 * d * d * ambientValue
            else
                local y = (line.base + now * 6) % SCREEN_H
                local d = 1 - math.abs(y - SCREEN_H / 2) / (SCREEN_H / 2)
                line.frame.Position = UDim2.fromOffset(0, y - py * 14)
                line.frame.BackgroundColor3 = theme.accent
                line.frame.BackgroundTransparency = 1 - 0.1 * d * d * ambientValue
            end
        end

        -- embers (nearer ones shift more with the mouse)
        for _, e in ipairs(embers) do
            e.y -= e.speed * dt
            if e.y < -6 then
                e.y, e.x = SCREEN_H + 6, random:NextNumber(0, SCREEN_W)
            end
            e.frame.Position = UDim2.fromOffset(
                e.x + math.sin(now * 0.8 + e.phase) * e.sway - px * 36 * e.depth, e.y)
            e.frame.BackgroundColor3 = e.useAccent and theme.accent or theme.light
            local edgeFade = math.clamp(math.min(e.y, SCREEN_H - e.y) / 120, 0, 1)
            e.frame.BackgroundTransparency = 1 - e.alpha * edgeFade * ambientValue
        end

        -- rings and diamonds (they spin faster when loading finishes)
        local spinSpeed = 1 + boost.Value * 4
        E.ringOuter.Rotation = (E.ringOuter.Rotation + dt * 150 * spinSpeed) % 360
        E.ringInner.Rotation = (E.ringInner.Rotation - dt * 230 * spinSpeed) % 360
        E.ringCore.Rotation = (E.ringCore.Rotation + dt * 320 * spinSpeed) % 360
        for i, d in ipairs(E.diamonds) do
            d.frame.Rotation = 45 + math.sin(now * 0.9 + i * 1.7) * 14
            d.edge.Color = theme.light
        end
        if S.emblemReady then
            E.emblemScale.Scale = 1 + 0.05 * math.sin(now * 3)
        end

        -- glow pulse
        for i, glow in ipairs(E.glows) do
            local wave = 0.5 + 0.5 * math.sin(now * 2.2 - i * 0.55)
            local alpha = (0.03 + 0.035 * wave) * glowFade.Value / (1 + (i - 1) * 0.35)
            glow.BackgroundColor3 = theme.accent
            glow.BackgroundTransparency = 1 - alpha
        end

        -- ripples
        for k, r in ipairs(E.ripples) do
            local phase = (now * 0.42 + (k - 1) * 0.5) % 1
            local size = 90 + phase * 110
            r.frame.Size = UDim2.fromOffset(size, size)
            r.edge.Color = theme.accent
            r.edge.Transparency = 1 - (1 - phase) * (1 - phase) * 0.45 * rippleFade.Value
        end

        -- progress ticks
        local reach = progress * TICKS
        for i, t in ipairs(E.ticks) do
            local target = (i <= reach + 0.001) and 1 or 0
            t.lit += (target - t.lit) * math.min(1, dt * 14)
            t.frame.BackgroundColor3 = K.dim:Lerp(theme.light, t.lit)
            t.frame.BackgroundTransparency = 1 - tickFade.Value * (0.35 + 0.65 * t.lit)
            local head = (i == math.ceil(reach)) and progress < 1
            t.frame.Size = UDim2.fromOffset(2, head and 11 or 7)
        end

        -- orbits with trails
        for _, orbit in ipairs(E.orbits) do
            local cosT, sinT = math.cos(orbit.tilt), math.sin(orbit.tilt)
            orbit.angle += dt * orbit.speed * spinSpeed
            local angle = orbit.angle
            for k, piece in ipairs(orbit.pieces) do
                local a = angle - (k - 1) * 0.16
                local x, y = math.cos(a) * orbit.rx, math.sin(a) * orbit.ry
                local depth = 0.5 + 0.5 * math.sin(a)
                local size = (2 + 3 * depth) * (1 - (k - 1) * 0.12)
                piece.Position = UDim2.fromOffset(EX + x * cosT - y * sinT, EY + x * sinT + y * cosT)
                piece.Size = UDim2.fromOffset(size, size)
                piece.BackgroundColor3 = theme.light
                local fade = (k - 1) / ORBIT_TRAIL
                piece.BackgroundTransparency = 1 - orbitFade.Value * (1 - fade) * (0.45 + 0.55 * depth)
            end
        end

        -- title glitch
        titleCyan.Text = title.Text
        titleRed.Text = title.Text
        if S.titleReady then
            if now >= S.nextGlitch and now > S.glitchUntil then
                S.glitchUntil = now + 0.14
                S.nextGlitch = now + random:NextNumber(2.2, 4.2)
            end
            if now < S.glitchUntil then
                local jx, jy = random:NextInteger(-3, 3), random:NextInteger(-1, 1)
                titleCyan.Position = UDim2.fromOffset(RX + jx + 2, TITLE_Y + jy)
                titleRed.Position = UDim2.fromOffset(RX - jx - 2, TITLE_Y - jy)
                titleCyan.TextTransparency = 0.45
                titleRed.TextTransparency = 0.45
                title.Position = UDim2.fromOffset(RX + random:NextInteger(-1, 1), TITLE_Y)
            else
                titleCyan.TextTransparency = 1
                titleRed.TextTransparency = 1
                title.Position = UDim2.fromOffset(RX, TITLE_Y)
            end
        end

        -- checklist spinners
        for _, item in ipairs(items) do
            if item.state == "active" then
                item.spinGradient.Rotation = (now * 420) % 360
                item.spinStroke.Color = theme.light
            end
        end

        -- bar and text
        B.fill.Size = UDim2.fromScale(progress, 1)
        B.knob.Position = UDim2.fromScale(progress, 0.5)
        B.knobGlow.Transparency = 1 - (0.55 + 0.25 * math.sin(now * 5)) * (1 - B.knob.BackgroundTransparency)
        percent.Text = math.floor(progress * 100 + 0.5) .. "%"
        B.shimmer.Position = UDim2.fromOffset((now * 190) % (progress * RW + 100) - 50, 0)
        for i, marker in ipairs(B.markers) do
            marker.BackgroundColor3 = (progress >= stages[i].to) and theme.light or K.dim
        end

        -- sparks falling off the front of the bar
        S.sparkClock += dt
        if S.sparkClock > 0.035 and progress > 0.005 and progress < 0.999 then
            S.sparkClock = 0
            S.sparkIndex = S.sparkIndex % #trail + 1
            local s = trail[S.sparkIndex]
            s.age, s.life = 0, random:NextNumber(0.4, 0.8)
            s.x, s.y = RX + progress * RW, BAR_Y + 4
            s.vx, s.vy = random:NextNumber(-16, 6), random:NextNumber(-38, -8)
        end
        for _, s in ipairs(trail) do
            if s.age < s.life then
                s.age += dt
                s.x += s.vx * dt
                s.y += s.vy * dt
                s.frame.Position = UDim2.fromOffset(s.x, s.y)
                s.frame.BackgroundColor3 = theme.light
                s.frame.BackgroundTransparency = math.clamp(s.age / s.life, 0, 1)
            else
                s.frame.BackgroundTransparency = 1
            end
        end

        -- live stats, the clock in the bottom bar, and the "online" dot
        S.fps += ((1 / math.max(dt, 0.001)) - S.fps) * 0.08
        S.statClock += dt
        chipDot.BackgroundTransparency = 0.25 + 0.4 * (0.5 + 0.5 * math.sin(now * 4))
        if S.statClock >= 0.4 then
            S.statClock = 0
            if INTRO.stats then
                local ok, ping = pcall(function()
                    return Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
                end)
                statsLabel.Text = string.format("%d FPS   %s   %.1fs", math.floor(S.fps + 0.5),
                    ok and (math.floor(ping + 0.5) .. " ms") or "-- ms", now)
            end
            barLabels[4].Text = "SERVER  " .. os.date("!%H:%M:%S", math.floor(workspace:GetServerTimeNow())) .. "  UTC"
            if gameName then barLabels[3].Text = gameName:upper() end
        end

        -- tips
        if S.tipsOn and S.titleReady and now - S.tipClock > 2.4 then
            S.tipClock = now
            nextTip()
        end

        -- scanner band and dust inside the card
        S.scanY += dt * (CH + 140) / 2.8
        if S.scanY > CH + 70 then S.scanY = -70 end
        scan.Position = UDim2.fromOffset(0, S.scanY)
        scan.BackgroundColor3 = theme.accent
        for _, s in ipairs(specks) do
            s.y -= s.speed * dt
            if s.y < -4 then
                s.y, s.x = CH + 4, random:NextNumber(LEFT_W, CW)
            end
            s.frame.Position = UDim2.fromOffset(s.x + math.sin(now + s.phase) * s.sway, s.y)
            local edgeFade = math.clamp(math.min(s.y, CH - s.y) / 40, 0, 1)
            s.frame.BackgroundTransparency = 1 - s.alpha * edgeFade
        end

        -- a band of light sweeps across the card every few seconds
        sweepGradient.Offset = Vector2.new(-1 + 2 * (((now - 2.5) % 5) / 5), 0)
    end)

    local destroyConn
    destroyConn = gui.Destroying:Connect(function() -- hub closed early: tidy up
        alive = false
        INTRO.running = false
        loop:Disconnect()
        if blur.Parent then blur:Destroy() end
        if tint.Parent then tint:Destroy() end
        pcall(function() camera.FieldOfView = baseFOV end)
    end)

    -- Always runs at the end (also if something above failed), so the screen never gets stuck
    local function finish()
        alive = false
        loop:Disconnect()
        destroyConn:Disconnect()
        INTRO.running = false
        pcall(function() camera.FieldOfView = baseFOV end)
        for _, value in ipairs(faders) do
            if value.Parent then value:Destroy() end
        end
        if backdrop.Parent then backdrop:Destroy() end
        if blur.Parent then blur:Destroy() end
        if tint.Parent then tint:Destroy() end
        if gui.Parent then
            logo.Visible = true
            if not S.opened then -- the normal ending already opened the hub
                setOpen(true)
                Hub.notify("Ancient Hub", "Welcome, " .. player.DisplayName)
                Hub.playLogs()
            end
        end
    end

    ----------------------------------------------------------------
    -- Particle burst, used when loading finishes
    ----------------------------------------------------------------
    local function sparkBurst(count, atX, atY) -- atX / atY: offsets from the screen centre (default: the emblem)
        local ox = atX or ((EX - CW / 2) * introFit + S.px * 12)
        local oy = atY or ((EY - CH / 2) * introFit + S.py * 8)
        local burstColors = { theme.accent, theme.accent2, theme.light, Color3.new(1, 1, 1) }
        for _ = 1, count do
            local angle = random:NextNumber(0, math.pi * 2)
            local distance = random:NextNumber(90, 340)
            local size = random:NextInteger(3, 6)
            local time = random:NextNumber(0.7, 1.4)
            local piece = make("Frame", {
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, ox, 0.5, oy),
                Size = UDim2.fromOffset(size, size),
                BackgroundColor3 = burstColors[random:NextInteger(1, #burstColors)],
                BorderSizePixel = 0,
                ZIndex = 4,
            }, backdrop)
            corner(piece, size)
            tweenWith(piece, time, Expo, Out, { Position = UDim2.new(0.5,
                ox + math.cos(angle) * distance, 0.5, oy + math.sin(angle) * distance + 30) })
            tweenWith(piece, time, Quad, In, { BackgroundTransparency = 1, Size = UDim2.fromOffset(1, 1) })
            task.delay(time + 0.05, function() piece:Destroy() end)
        end
    end

    -- Rings that expand outward from a point (offsets from the screen centre)
    local function ringBurst(ox, oy, rings)
        for index = 1, rings do
            task.delay(skip and 0 or (index - 1) * 0.14, function()
                if not alive then return end
                local burst = make("Frame", {
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.new(0.5, ox, 0.5, oy),
                    Size = UDim2.fromOffset(90, 90), BackgroundTransparency = 1, ZIndex = 4,
                }, backdrop)
                make("UICorner", { CornerRadius = UDim.new(0.5, 0) }, burst)
                local edge = stroke(burst, index == 1 and theme.light or theme.accent, index == 1 and 3 or 2)
                tweenWith(burst, 1.0, Expo, Out, { Size = UDim2.fromOffset(760, 760) })
                tweenWith(edge, 1.0, Quad, Out, { Transparency = 1 })
                task.delay(1.05, function() burst:Destroy() end)
            end)
        end
    end

    -- Where the hub window sits, as offsets from the screen centre
    local function windowCentre()
        if window.AbsoluteSize.Magnitude == 0 then return 0, inset / 2 end -- not laid out yet: assume centred
        local w = window.AbsolutePosition + window.AbsoluteSize / 2
        local b = backdrop.AbsolutePosition + backdrop.AbsoluteSize / 2
        return w.X - b.X, w.Y - b.Y
    end

    ----------------------------------------------------------------
    -- Sequence
    ----------------------------------------------------------------
    local function sequence()
        -- 1. bars slide in, card pops, brackets draw, ambience fades up
        if INTRO.cinematic then
            tweenWith(barTop, 0.9, Quint, Out, { Size = UDim2.new(1, 0, 0, BAR_H) })
            tweenWith(barBottom, 0.9, Quint, Out, { Size = UDim2.new(1, 0, 0, BAR_H) })
        end
        tweenWith(ambient, 1.6, Quad, Out, { Value = 1 })
        tweenWith(packScale, 0.85, Back, Out, { Scale = introFit })
        tweenWith(pack, 0.5, Quad, Out, { GroupTransparency = 0 })
        for _, b in ipairs(brackets) do
            tweenWith(b.across, 0.7, Quint, Out, { Size = UDim2.fromOffset(24, 2) })
            tweenWith(b.down, 0.7, Quint, Out, { Size = UDim2.fromOffset(2, 24) })
        end
        for _, lbl in ipairs(barLabels) do
            tweenWith(lbl, 0.8, Quad, Out, { TextTransparency = 0.25 })
        end
        pause(0.55)
        if not alive then return end

        -- 2. emblem comes alive
        tweenWith(glowFade, 1.0, Quad, Out, { Value = 1 })
        tweenWith(rippleFade, 1.2, Quad, Out, { Value = 1 })
        tweenWith(tickFade, 0.9, Quad, Out, { Value = 1 })
        tweenWith(orbitFade, 1.0, Quad, Out, { Value = 1 })
        tweenWith(E.emblem, 0.5, Quad, Out, { TextTransparency = 0 })
        tweenWith(E.emblemScale, 0.7, Back, Out, { Scale = 1 })
        tweenWith(E.faintStroke, 0.8, Quad, Out, { Transparency = 0.78 })
        tweenWith(E.ringOuterEdge, 0.6, Quad, Out, { Transparency = 0 })
        tweenWith(E.ringInnerEdge, 0.6, Quad, Out, { Transparency = 0 })
        tweenWith(E.ringCoreEdge, 0.6, Quad, Out, { Transparency = 0 })
        for _, d in ipairs(E.diamonds) do
            tweenWith(d.edge, 0.8, Quad, Out, { Transparency = 0.55 })
        end
        tweenWith(chip, 0.6, Quad, Out, { GroupTransparency = 0 })
        tweenWith(chip, 0.6, Quint, Out, { Position = UDim2.fromOffset(16, CH - 62) })
        tweenWith(versionTag, 0.6, Quad, Out, { TextTransparency = 0.1 })
        tweenWith(tagRule, 0.9, Quint, Out, { Size = UDim2.fromOffset(LEFT_W - 70, 1) })
        pause(0.6)
        S.emblemReady = true
        log("boot: " .. INTRO.name:lower() .. " " .. INTRO.version)

        -- 3. title decodes, kicker and underline appear
        tweenWith(kicker, 0.5, Quad, Out, { TextTransparency = 0 })
        tweenWith(statsLabel, 0.5, Quad, Out, { TextTransparency = 0.2 })
        tweenWith(title, 0.2, Quad, Out, { TextTransparency = 0 })
        tweenWith(underline, 0.8, Quint, Out, { Size = UDim2.fromOffset(RW, 1) })
        tweenWith(footer, 0.6, Quad, Out, { TextTransparency = 0.45 })
        tweenWith(footerRule, 0.6, Quad, Out, { BackgroundTransparency = 0.4 })
        task.spawn(function()
            subtitle.TextTransparency = 0
            decode(INTRO.tagline, subtitle, 0.8)
        end)
        decode(INTRO.name, title, 0.9)
        S.titleReady = true
        if not alive then return end

        task.spawn(function()
            pause(0.1)
            gameLine.TextTransparency = 0.1
            decode("DETECTED   •   " .. (gameName or game.Name):upper(), gameLine, 0.9)
        end)

        -- 4. checklist, bar and tips fade in
        for index, item in ipairs(items) do
            task.delay(skip and 0 or (index - 1) * 0.08 / INTRO.speed, function()
                tweenWith(item.holder, 0.45, Quint, Out, { Position = UDim2.fromOffset(RX, LIST_Y + (index - 1) * 22) })
                tweenWith(item.name, 0.4, Quad, Out, { TextTransparency = 0.35 })
                tweenWith(item.dot, 0.4, Quad, Out, { BackgroundTransparency = 0 })
            end)
        end
        tweenWith(percent, 0.4, Quad, Out, { TextTransparency = 0 })
        tweenWith(stageLabel, 0.4, Quad, Out, { TextTransparency = 0 })
        tweenWith(B.back, 0.4, Quad, Out, { BackgroundTransparency = 0 })
        tweenWith(B.knob, 0.4, Quad, Out, { BackgroundTransparency = 0 })
        for _, marker in ipairs(B.markers) do
            tweenWith(marker, 0.4, Quad, Out, { BackgroundTransparency = 0.2 })
        end
        pause(0.7)

        -- 5. run the stages (the bar waits for each stage's real work)
        for index, stage in ipairs(stages) do
            if not alive then return end
            setItem(index, "active")
            playSound(INTRO.sounds.stage)
            stageLabel.Text = "STAGE " .. index .. " / " .. #stages
            local check = startStage(index)

            local from, began = S.progress, os.clock()
            local length = skip and 0.08 or stage.time / INTRO.speed
            while alive do
                local t = math.clamp((os.clock() - began) / length, 0, 1)
                S.progress = from + (stage.to - from) * TweenService:GetValue(t, Sine, InOut)
                if t >= 1 then break end
                RunService.RenderStepped:Wait()
            end

            local finished, failed = check()
            local deadline = began + 15
            while alive and not finished and os.clock() < deadline do
                if skip and os.clock() > began + 2 then break end
                RunService.RenderStepped:Wait()
                finished, failed = check()
            end
            setItem(index, failed and "failed" or "done", os.clock() - began)
            local okNote, noteText = pcall(stage.note)
            log(failed and ("FAILED: " .. stage.text:lower()) or (okNote and noteText or stage.text:lower()))
            pause(0.12)
        end
        if not alive then return end

        -- 6. finished: flash, burst, welcome
        S.progress = 1
        S.emblemReady = false -- stop the idle pulse so the pop below is not overridden
        S.tipsOn = false
        playSound(INTRO.sounds.done)
        stageLabel.Text = string.format("READY  •  %.1fs", os.clock() - introStart)
        stageLabel.TextColor3 = theme.light
        log("ready: welcome " .. player.Name:lower())
        tweenWith(boost, 0.5, Quad, Out, { Value = 1 })
        tweenWith(tip, 0.25, Quad, Out, { TextTransparency = 1 })
        tweenWith(E.emblemScale, 0.25, Quad, Out, { Scale = 1.3 })
        pause(0.25)

        local flash = make("Frame", {
            Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1),
            BackgroundTransparency = 0.8, BorderSizePixel = 0, ZIndex = 5,
        }, backdrop)
        tweenWith(flash, 0.7, Quad, Out, { BackgroundTransparency = 1 })
        task.delay(0.75, function() flash:Destroy() end)

        tweenWith(E.emblemScale, 0.5, Back, Out, { Scale = 1 })
        tweenWith(E.faintRing, 0.9, Expo, Out, { Size = UDim2.fromOffset(300, 300) })
        tweenWith(E.faintStroke, 0.9, Quad, Out, { Transparency = 1 })
        sparkBurst(lite and 20 or 46)

        ringBurst((EX - CW / 2) * introFit + S.px * 12, (EY - CH / 2) * introFit + S.py * 8, 2)

        subtitle.TextColor3 = theme.light
        decode("WELCOME,   " .. player.DisplayName:upper(), subtitle, 0.7)
        pause(0.8)
        if not alive then return end

        -- 7. the A leaves the card, flies to the centre, lands, then blooms into the hub
        local k = (skip and 0.2 or 1) / INTRO.speed -- shortens every wait below if skipped / sped up
        local clock = os.clock() - introStart
        local startX = (EX - CW / 2) * introFit + S.px * 12
        local startY = (EY - CH / 2) * introFit + S.py * 8 + math.sin(clock * 1.1) * 3

        -- a copy of the emblem that is free to travel on its own (the card keeps fading behind it)
        local flyA = make("TextLabel", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, startX, 0.5, startY),
            Size = UDim2.fromOffset(420, 60), BackgroundTransparency = 1, -- wide enough for the whole name
            Text = INTRO.name:sub(1, 1), TextSize = 42, Font = Enum.Font.Antique,
            TextColor3 = Color3.new(1, 1, 1), ZIndex = 9,
        }, backdrop)
        introBlend(flyA)
        local flyScale = make("UIScale", { Scale = introFit * E.emblemScale.Scale }, flyA)
        E.emblem.TextTransparency = 1 -- the real emblem hands over to the copy

        local landX, landY = windowCentre()

        if INTRO.cinematic then
            tweenWith(barTop, 0.7 * k, Quint, In, { Size = UDim2.new(1, 0, 0, 0) })
            tweenWith(barBottom, 0.7 * k, Quint, In, { Size = UDim2.new(1, 0, 0, 0) })
            tweenWith(camera, 0.9 * k, Quad, Out, { FieldOfView = baseFOV })
        end
        tweenWith(packScale, 0.55 * k, Quad, In, { Scale = introFit * 1.08 })
        tweenWith(pack, 0.5 * k, Quad, In, { GroupTransparency = 1 })
        tweenWith(ambient, 0.8 * k, Quad, Out, { Value = 0.45 })
        tweenWith(flyA, 0.85 * k, Quint, InOut, { Position = UDim2.new(0.5, landX, 0.5, landY) })
        tweenWith(flyScale, 0.85 * k, Quint, InOut, { Scale = introFit * 1.7 })
        task.wait(0.9 * k)
        if not alive then return end

        -- landing: chime, rings, sparks and a little pulse
        playSound(INTRO.sounds.chime)
        ringBurst(landX, landY, 2)
        sparkBurst(lite and 14 or 30, landX, landY)
        tweenWith(flyScale, 0.16 * k, Quad, Out, { Scale = introFit * 2.1 })
        task.wait(0.18 * k)
        tweenWith(flyScale, 0.3 * k, Back, Out, { Scale = introFit * 1.5 })
        task.wait(0.3 * k)
        if not alive then return end

        -- the A types itself out into the full name, one letter at a time
        local word = INTRO.name
        for n = 2, #word do
            if not alive then return end
            flyA.Text = word:sub(1, n)
            task.wait(0.09 * k)
        end
        -- a little pop on the last letter, then a short hold so the name can be read
        tweenWith(flyScale, 0.14 * k, Quad, Out, { Scale = introFit * 1.65 })
        task.wait(0.16 * k)
        tweenWith(flyScale, 0.25 * k, Back, Out, { Scale = introFit * 1.5 })
        task.wait(0.45 * k)
        if not alive then return end

        -- bloom: the name grows and fades while the hub opens from the same spot
        tweenWith(flyScale, 0.6 * k, Quad, Out, { Scale = introFit * 4.5 })
        tweenWith(flyA, 0.5 * k, Quad, Out, { TextTransparency = 1 })
        tweenWith(backdrop, 0.7 * k, Quad, Out, { BackgroundTransparency = 1 })
        tweenWith(blur, 0.7 * k, Quad, Out, { Size = 0 })
        tweenWith(tint, 0.7 * k, Quad, Out, { Brightness = 0, Saturation = 0, Contrast = 0 })
        tweenWith(ambient, 0.5 * k, Quad, Out, { Value = 0 })
        logo.Visible = true
        setOpen(true)
        S.opened = true
        Hub.notify("Ancient Hub", "Welcome, " .. player.DisplayName)
        Hub.playLogs()
        task.wait(0.75 * k)
    end

    task.spawn(function()
        local ok, err = pcall(sequence)
        if not ok then warn("[Ancient Hub] loading screen error: " .. tostring(err)) end
        finish()
    end)
end

-- Themes > Loading Screen: pick the loading colours and preview them
do
    local loadingCard = card(themesRight, "Loading Screen", "▶")
    dropdown(loadingCard, "Loading colour", { "Auto", table.unpack(THEME_NAMES) }, function(name)
        INTRO.palette = name
        savePalette()
        Hub.notify("Loading Screen", name == "Auto" and "Follows the hub theme" or (name .. " selected"))
    end, INTRO.palette)
    text(loadingCard, "Auto follows the hub theme. Press preview to see the colours.", 28)
    button(loadingCard, "Preview loading screen", function() playIntro(true) end)
end

playIntro()
