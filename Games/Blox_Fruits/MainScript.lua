-- ANCIENT HUB | Royal Gold v8.0

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Stats = game:GetService("Stats")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("AncientHub")
if old then old:Destroy() end

----------------------------------------------------------------
-- YOUR FUNCTIONS: put your own code inside these
----------------------------------------------------------------
local Hub = {} -- use Hub.notify("Title", "Message") inside your functions

local Functions = {
    Button1 = function(on) print("Button 1:", on) end,
    Button2 = function(on) print("Button 2:", on) end,
    Button3 = function(on) print("Button 3:", on) end,
    Button4 = function(on) print("Button 4:", on) end,
    SliderA = function(value) print("Slider A:", value) end,
    SliderB = function(value) print("Slider B:", value) end,
    Dropdown = function(choice) print("Dropdown:", choice) end,
    Action = function() print("Action button clicked") end,
}

local ANNOUNCEMENTS = "v8.0\n+ Loading intro and notifications\n+ Sliding tab highlight\n+ Four colour themes"
local MENU_KEY = Enum.KeyCode.RightShift -- shows / hides the hub

----------------------------------------------------------------
-- Theme
----------------------------------------------------------------
local BG = Color3.fromRGB(13, 11, 8)
local SIDE = Color3.fromRGB(19, 16, 11)
local CARD = Color3.fromRGB(24, 20, 14)
local FIELD = Color3.fromRGB(34, 29, 19)
local BORDER = Color3.fromRGB(56, 46, 26)
local WHITE = Color3.fromRGB(245, 238, 220)
local GREY = Color3.fromRGB(160, 147, 118)

local THEMES = {
    Gold     = { accent = Color3.fromRGB(222, 180, 60),  light = Color3.fromRGB(255, 228, 140) },
    Rose     = { accent = Color3.fromRGB(230, 85, 130),  light = Color3.fromRGB(255, 165, 195) },
    Emerald  = { accent = Color3.fromRGB(50, 190, 130),  light = Color3.fromRGB(145, 240, 195) },
    Sapphire = { accent = Color3.fromRGB(75, 135, 250),  light = Color3.fromRGB(160, 200, 255) },
}
local theme = THEMES.Gold

local connections = {}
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
    BackgroundColor3 = BG,
    BorderSizePixel = 0,
    Active = true,
}, gui)
corner(window, 12)

-- Animated accent border
local border = make("UIGradient", { Rotation = 0 }, stroke(window, Color3.new(1, 1, 1), 1.5))
onTheme(function()
    border.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, theme.accent),
        ColorSequenceKeypoint.new(0.5, BORDER),
        ColorSequenceKeypoint.new(1, theme.light),
    })
end)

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
onTheme(function()
    titleShine.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, theme.accent),
        ColorSequenceKeypoint.new(0.38, theme.accent),
        ColorSequenceKeypoint.new(0.5, Color3.new(1, 1, 1)),
        ColorSequenceKeypoint.new(0.62, theme.accent),
        ColorSequenceKeypoint.new(1, theme.accent),
    })
end)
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

local activeToggles = 0

local function toggle(body, name, callback)
    local holder = row(body, 26, name)
    local hit = make("TextButton", {
        Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "",
    }, holder)
    label(hit, name, UDim2.new(1, -46, 1, 0), nil, 12, WHITE)

    local track = make("Frame", {
        Position = UDim2.new(1, -34, 0.5, -9),
        Size = UDim2.fromOffset(34, 18),
        BackgroundColor3 = FIELD,
        BorderSizePixel = 0,
    }, hit)
    corner(track, 9)
    local knob = make("Frame", {
        Position = UDim2.fromOffset(3, 3),
        Size = UDim2.fromOffset(12, 12),
        BackgroundColor3 = WHITE,
        BorderSizePixel = 0,
    }, track)
    corner(knob, 6)

    local on = false
    onTheme(function()
        if on then track.BackgroundColor3 = theme.accent end
    end)
    hit.Activated:Connect(function()
        on = not on
        activeToggles += on and 1 or -1
        tween(track, 0.2, { BackgroundColor3 = on and theme.accent or FIELD })
        tween(knob, 0.2, {
            Position = UDim2.fromOffset(on and 19 or 3, 3),
            BackgroundColor3 = on and BG or WHITE,
        })
        Hub.notify(name, on and "Turned on" or "Turned off")
        task.spawn(callback, on)
    end)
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
    paint(fill, "BackgroundColor3", "accent")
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

local function dropdown(body, name, options, callback)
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

    local menu = make("Frame", {
        Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = SIDE, BorderSizePixel = 0, Visible = false, LayoutOrder = 3,
    }, holder)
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
end

local function text(body, value, height, color)
    local l = label(row(body, height), value, UDim2.fromScale(1, 1), nil, 12, color or GREY)
    l.TextYAlignment = Enum.TextYAlignment.Top
    l.TextWrapped = true
    return l
end

----------------------------------------------------------------
-- Home
----------------------------------------------------------------
local homeLeft, homeRight = createPage("Home", "home")

text(card(homeLeft, "Announcements", "!"), ANNOUNCEMENTS, 62, WHITE)

local quick = card(homeLeft, "Quick actions", "✦")
button(quick, "Action button", Functions.Action)
button(quick, "Center window", function()
    tween(window, 0.3, { Position = UDim2.fromScale(0.5, 0.5) })
end)
button(quick, "Hide hub", function() setOpen(false) end)

local status = card(homeRight, "Status", "◎")
local grid = row(status, 106)
make("UIGridLayout", {
    CellSize = UDim2.new(0.333, -5, 0, 50),
    CellPadding = UDim2.fromOffset(6, 6),
    SortOrder = Enum.SortOrder.LayoutOrder,
}, grid)

local function stat(name, position)
    local cell = make("Frame", {
        BackgroundColor3 = FIELD, BorderSizePixel = 0, LayoutOrder = position,
    }, grid)
    corner(cell, 6)
    local value = label(cell, "...", UDim2.new(1, -12, 0, 18), UDim2.fromOffset(8, 8),
        13, WHITE, Enum.Font.GothamBold)
    label(cell, name, UDim2.new(1, -12, 0, 14), UDim2.fromOffset(8, 28), 10, GREY)
    return value
end

local sessionValue = stat("session", 1)
local featureValue = stat("features on", 2)
local fpsValue = stat("fps", 3)
local pingValue = stat("ping", 4)
local playersValue = stat("players", 5)
local memoryValue = stat("memory", 6)

local account = card(homeRight, "Account", "☺")
text(account, "Name: " .. player.Name, 16, WHITE)
text(account, "User ID: " .. player.UserId, 16)

----------------------------------------------------------------
-- Features
----------------------------------------------------------------
local left, right = createPage("Features", "grid")

local toggles = card(left, "Toggles", "◎")
toggle(toggles, "Button 1", Functions.Button1)
toggle(toggles, "Button 2", Functions.Button2)
toggle(toggles, "Button 3", Functions.Button3)
toggle(toggles, "Button 4", Functions.Button4)

local sliders = card(right, "Sliders", "≡")
slider(sliders, "Slider A", 0, 100, 50, "%", Functions.SliderA)
slider(sliders, "Slider B", 1, 50, 10, "", Functions.SliderB)

local choices = card(right, "Options", "☰")
dropdown(choices, "Dropdown", { "Option 1", "Option 2", "Option 3" }, Functions.Dropdown)

----------------------------------------------------------------
-- Settings
----------------------------------------------------------------
local settingsLeft, settingsRight = createPage("Settings", "gear")

local menuCard = card(settingsLeft, "Menu", "⚙")
slider(menuCard, "UI scale", 60, 150, 100, "%", function(value)
    userScale = value / 100
    tween(scale, 0.2, { Scale = fit * userScale })
end)
text(menuCard, "Show / hide key: " .. MENU_KEY.Name, 16)
button(menuCard, "Unload hub", function() gui:Destroy() end)

local themeCard = card(settingsRight, "Theme", "✦")
for _, name in ipairs({ "Gold", "Rose", "Emerald", "Sapphire" }) do
    button(themeCard, name, function()
        setTheme(name)
        selectPage(currentPage)
        Hub.notify("Theme", name .. " applied")
    end)
end

----------------------------------------------------------------
-- Search, logo, keys and live stats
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
paint(stroke(logo, nil, 2), "Color", "accent")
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
        BackgroundColor3 = theme.accent,
        BorderSizePixel = 0,
    }, note)

    tween(note, 0.35, { Position = UDim2.new() })
    TweenService:Create(timer, TweenInfo.new(2.5, Enum.EasingStyle.Linear),
        { Size = UDim2.fromOffset(0, 2) }):Play()

    task.delay(2.5, function()
        tween(note, 0.3, { Position = UDim2.fromScale(1.2, 0) })
        task.delay(0.3, function() slot:Destroy() end)
    end)
end

local startTime = os.clock()
local frames, elapsed = 0, 0

connect(RunService.RenderStepped, function(dt)
    border.Rotation = (border.Rotation + dt * 40) % 360
    titleShine.Offset = Vector2.new((os.clock() % 1.8) / 1.8 * 2 - 1, 0)

    frames += 1
    elapsed += dt
    if elapsed < 1 then return end

    local seconds = math.floor(os.clock() - startTime)
    sessionValue.Text = string.format("%dm %02ds", seconds // 60, seconds % 60)
    featureValue.Text = tostring(activeToggles)
    fpsValue.Text = tostring(math.floor(frames / elapsed + 0.5))
    pingValue.Text = math.floor(player:GetNetworkPing() * 1000) .. " ms"
    playersValue.Text = #Players:GetPlayers() .. " / " .. Players.MaxPlayers
    memoryValue.Text = math.floor(Stats:GetTotalMemoryUsageMb()) .. " MB"
    frames, elapsed = 0, 0
end)

gui.Destroying:Connect(function()
    for _, connection in ipairs(connections) do
        connection:Disconnect()
    end
end)

----------------------------------------------------------------
-- Loading intro
----------------------------------------------------------------
window.Visible = false
selectPage("Home")

local intro = make("Frame", {
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(240, 150),
    BackgroundColor3 = BG,
    BorderSizePixel = 0,
}, gui)
corner(intro, 14)
stroke(intro, theme.accent, 1.5)

local emblem = label(intro, "A", UDim2.new(1, 0, 0, 60), UDim2.fromOffset(0, 14),
    54, theme.light, Enum.Font.Antique)
emblem.TextXAlignment = Enum.TextXAlignment.Center
local loading = label(intro, "ANCIENT", UDim2.new(1, 0, 0, 24), UDim2.fromOffset(0, 80),
    20, WHITE, Enum.Font.Antique)
loading.TextXAlignment = Enum.TextXAlignment.Center

local loadBar = make("Frame", {
    Position = UDim2.fromOffset(30, 122),
    Size = UDim2.new(1, -60, 0, 4),
    BackgroundColor3 = FIELD,
    BorderSizePixel = 0,
}, intro)
corner(loadBar, 2)
local loadFill = make("Frame", {
    Size = UDim2.fromScale(0, 1),
    BackgroundColor3 = theme.accent,
    BorderSizePixel = 0,
}, loadBar)
corner(loadFill, 2)
TweenService:Create(loadFill, TweenInfo.new(1.6, Enum.EasingStyle.Sine),
    { Size = UDim2.fromScale(1, 1) }):Play()

task.delay(1.8, function()
    if not gui.Parent then return end
    intro:Destroy()
    logo.Visible = true
    setOpen(true)
    Hub.notify("Ancient Hub", "Welcome, " .. player.DisplayName)
end)
