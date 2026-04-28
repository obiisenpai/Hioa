--[[
    ╔══════════════════════════════════════════════════════════════════╗
    ║   FluentMorph (Mutation Edition) v1.3 — ALL-IN-ONE               ║
    ║                                                                  ║
    ║   Cập nhật v1.3:                                                 ║
    ║     • Padding 5px giữa các phần tử (Weapon / Item / Tab list)    ║
    ║     • UICorner chuẩn hóa về 4–6px (sắc nét, hiện đại)            ║
    ║     • Thu gọn toàn diện: ẩn TOÀN BỘ Tab Container                ║
    ║     • Tween Size về (0,0) TRƯỚC khi ẩn Tab (EaseInOutQuad)       ║
    ║     • Smart Toggle Button: hình tròn, avatar 99153110613948      ║
    ║     • Toast "Thành công": góc dưới phải, sắc cạnh, slide-out 3s  ║
    ╚══════════════════════════════════════════════════════════════════╝
]]

local FluentMorph do

local CoreGui            = game:GetService("CoreGui")
local TweenService       = game:GetService("TweenService")
local UserInputService   = game:GetService("UserInputService")
local RunService         = game:GetService("RunService")
local Lighting           = game:GetService("Lighting")
local HttpService        = game:GetService("HttpService")
local Players            = game:GetService("Players")
local TextService        = game:GetService("TextService")

local LocalPlayer = Players.LocalPlayer

FluentMorph = {
    Version       = "1.2.0-mutation",
    Windows       = {},
    Connections   = {},
    Notifications = {},
    Unloaded      = false,
    Theme         = nil,
    Options       = {},
    SaveManager   = {},
}

----------------------------------------------------------------------
-- THEMES
----------------------------------------------------------------------
local Themes = {
    DeepDark = {
        Accent          = Color3.fromRGB(96, 165, 250),
        ElectricBlue    = Color3.fromRGB(0, 170, 255),
        AcrylicMain     = Color3.fromRGB(10, 10, 14),
        AcrylicBorder   = Color3.fromRGB(70, 70, 90),
        AcrylicGradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(20, 20, 28)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(8,  8,  14)),
        }),
        Dialog          = Color3.fromRGB(18, 18, 24),
        Text            = Color3.fromRGB(235, 235, 240),
        SubText         = Color3.fromRGB(165, 165, 175),
        Hover           = Color3.fromRGB(255, 255, 255),
        Element         = Color3.fromRGB(28, 28, 36),
        ElementBorder   = Color3.fromRGB(60, 60, 75),
        ElementTrans    = 0.30,
        ToggleSlider    = Color3.fromRGB(60, 60, 75),
        ToggleToggled   = Color3.fromRGB(255, 255, 255),
        SliderRail      = Color3.fromRGB(45, 45, 60),
        DropdownFrame   = Color3.fromRGB(22, 22, 30),
        DropdownHolder  = Color3.fromRGB(18, 18, 26),
        DropdownOption  = Color3.fromRGB(36, 36, 48),
        Input           = Color3.fromRGB(22, 22, 30),
        InputFocused    = Color3.fromRGB(34, 34, 44),
        Tab             = Color3.fromRGB(50, 50, 70),
        SelectedTab     = Color3.fromRGB(96, 165, 250),
        TabRail         = Color3.fromRGB(15, 15, 22),
        TitleLine       = Color3.fromRGB(45, 45, 60),
    },
    Dark = {
        Accent          = Color3.fromRGB(0, 120, 215),
        ElectricBlue    = Color3.fromRGB(0, 170, 255),
        AcrylicMain     = Color3.fromRGB(28, 28, 32),
        AcrylicBorder   = Color3.fromRGB(80, 80, 90),
        AcrylicGradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(40, 40, 48)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(28, 28, 36)),
        }),
        Dialog          = Color3.fromRGB(45, 45, 55),
        Text            = Color3.fromRGB(240, 240, 240),
        SubText         = Color3.fromRGB(170, 170, 175),
        Hover           = Color3.fromRGB(255, 255, 255),
        Element         = Color3.fromRGB(50, 50, 58),
        ElementBorder   = Color3.fromRGB(80, 80, 90),
        ElementTrans    = 0.10,
        ToggleSlider    = Color3.fromRGB(80, 80, 95),
        ToggleToggled   = Color3.fromRGB(255, 255, 255),
        SliderRail      = Color3.fromRGB(70, 70, 85),
        DropdownFrame   = Color3.fromRGB(40, 40, 50),
        DropdownHolder  = Color3.fromRGB(35, 35, 45),
        DropdownOption  = Color3.fromRGB(60, 60, 75),
        Input           = Color3.fromRGB(50, 50, 60),
        InputFocused    = Color3.fromRGB(60, 60, 75),
        Tab             = Color3.fromRGB(80, 80, 95),
        SelectedTab     = Color3.fromRGB(0, 120, 215),
        TabRail         = Color3.fromRGB(40, 40, 50),
        TitleLine       = Color3.fromRGB(70, 70, 85),
    },
    Light = {
        Accent          = Color3.fromRGB(0, 100, 200),
        ElectricBlue    = Color3.fromRGB(0, 130, 220),
        AcrylicMain     = Color3.fromRGB(245, 245, 250),
        AcrylicBorder   = Color3.fromRGB(190, 190, 200),
        AcrylicGradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(235, 235, 240)),
        }),
        Dialog          = Color3.fromRGB(255, 255, 255),
        Text            = Color3.fromRGB(20, 20, 25),
        SubText         = Color3.fromRGB(85, 85, 95),
        Hover           = Color3.fromRGB(0, 0, 0),
        Element         = Color3.fromRGB(255, 255, 255),
        ElementBorder   = Color3.fromRGB(200, 200, 210),
        ElementTrans    = 0.05,
        ToggleSlider    = Color3.fromRGB(180, 180, 195),
        ToggleToggled   = Color3.fromRGB(0, 100, 200),
        SliderRail      = Color3.fromRGB(190, 190, 200),
        DropdownFrame   = Color3.fromRGB(250, 250, 252),
        DropdownHolder  = Color3.fromRGB(245, 245, 250),
        DropdownOption  = Color3.fromRGB(235, 235, 240),
        Input           = Color3.fromRGB(255, 255, 255),
        InputFocused    = Color3.fromRGB(245, 245, 250),
        Tab             = Color3.fromRGB(190, 190, 200),
        SelectedTab     = Color3.fromRGB(0, 100, 200),
        TabRail         = Color3.fromRGB(245, 245, 250),
        TitleLine       = Color3.fromRGB(200, 200, 210),
    },
}

FluentMorph.Themes = {}
for k in pairs(Themes) do table.insert(FluentMorph.Themes, k) end

----------------------------------------------------------------------
-- FONTS
----------------------------------------------------------------------
local FontPresets = {
    Sans  = Enum.Font.GothamMedium,
    Serif = Enum.Font.Merriweather,
    Mono  = Enum.Font.Code,
    Bold  = Enum.Font.GothamBold,
    Light = Enum.Font.Gotham,
}
local function ResolveFont(input)
    if not input then return Enum.Font.GothamMedium end
    if typeof(input) == "EnumItem" then return input end
    if type(input) == "string" then
        if FontPresets[input] then return FontPresets[input] end
        if Enum.Font[input] then return Enum.Font[input] end
        return Enum.Font.GothamMedium
    end
    return Enum.Font.GothamMedium
end

----------------------------------------------------------------------
-- HELPERS
----------------------------------------------------------------------
local function New(class, props, children)
    local obj = Instance.new(class)
    if props then
        for k, v in pairs(props) do
            if k ~= "Parent" then obj[k] = v end
        end
        if props.Parent then obj.Parent = props.Parent end
    end
    if children then for _, c in ipairs(children) do c.Parent = obj end end
    return obj
end
local function Tween(obj, t, props, style, dir)
    local info = TweenInfo.new(t or 0.2, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out)
    local tw = TweenService:Create(obj, info, props)
    tw:Play()
    return tw
end
local function Connect(signal, fn)
    local c = signal:Connect(fn)
    table.insert(FluentMorph.Connections, c)
    return c
end
local function Round(parent, r)
    return New("UICorner", { CornerRadius = UDim.new(0, r or 5), Parent = parent })
end
local function Stroke(parent, theme, thick)
    local s = New("UIStroke", {
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Thickness       = thick or 1,
        Color           = theme.AcrylicBorder,
        Transparency    = 0.35,
        Parent          = parent,
    })
    New("UIGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0,   theme.ElementBorder),
            ColorSequenceKeypoint.new(0.5, theme.AcrylicBorder),
            ColorSequenceKeypoint.new(1,   theme.ElementBorder),
        }),
        Rotation = 45,
        Parent = s,
    })
    return s
end

----------------------------------------------------------------------
-- HOST GUI
----------------------------------------------------------------------
local function GetHost()
    local ok, hui = pcall(function() return gethui and gethui() end)
    if ok and hui then return hui end
    if syn and syn.protect_gui then
        local g = Instance.new("ScreenGui")
        pcall(syn.protect_gui, g)
        g.Parent = CoreGui
        return g.Parent
    end
    local s = pcall(function() return CoreGui:GetChildren() end)
    if s then return CoreGui end
    return LocalPlayer:WaitForChild("PlayerGui")
end
local Host = GetHost()

local ScreenGui = New("ScreenGui", {
    Name             = "FluentMorph_" .. HttpService:GenerateGUID(false):sub(1, 8),
    ResetOnSpawn     = false,
    ZIndexBehavior   = Enum.ZIndexBehavior.Sibling,
    DisplayOrder     = 9999,
    IgnoreGuiInset   = true,
    Parent           = Host,
})

----------------------------------------------------------------------
-- BLUR (safe)
----------------------------------------------------------------------
local BlurEffect
pcall(function()
    BlurEffect = New("BlurEffect", { Name = "FluentMorph_Blur", Size = 0, Parent = Lighting })
end)

----------------------------------------------------------------------
-- ACRYLIC
----------------------------------------------------------------------
local function MakeAcrylic(parent, theme, intensity)
    intensity = intensity or 0.55
    local Frame = New("Frame", {
        Name                   = "Acrylic",
        BackgroundColor3       = theme.AcrylicMain,
        BackgroundTransparency = math.clamp(1 - intensity, 0.05, 0.95),
        BorderSizePixel        = 0,
        Size                   = UDim2.fromScale(1, 1),
        ZIndex                 = 0,
        Parent                 = parent,
    })
    Round(Frame, 6)
    New("UIGradient", { Color = theme.AcrylicGradient, Rotation = 90, Parent = Frame })
    local Glow = New("Frame", {
        BackgroundColor3       = Color3.new(0, 0, 0),
        BackgroundTransparency = 0.7,
        BorderSizePixel        = 0,
        AnchorPoint            = Vector2.new(0.5, 0.5),
        Position               = UDim2.fromScale(0.5, 0.5),
        Size                   = UDim2.new(1, 24, 1, 24),
        ZIndex                 = -1,
        Parent                 = Frame,
    })
    Round(Glow, 10)
    return Frame
end

----------------------------------------------------------------------
-- REVEAL HIGHLIGHT
----------------------------------------------------------------------
local function ApplyReveal(button, theme)
    local hovering = false
    local Glow = New("Frame", {
        Name                   = "Reveal",
        BackgroundColor3       = theme.Hover,
        BackgroundTransparency = 1,
        BorderSizePixel        = 0,
        Size                   = UDim2.fromScale(1, 1),
        ZIndex                 = button.ZIndex + 5,
        Parent                 = button,
    })
    Round(Glow, 5)
    local Grad = New("UIGradient", {
        Color = ColorSequence.new(theme.Hover),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0,    0.5),
            NumberSequenceKeypoint.new(0.5,  0.85),
            NumberSequenceKeypoint.new(1,    1),
        }),
        Parent = Glow,
    })
    Connect(button.MouseEnter, function()
        hovering = true
        Tween(Glow, 0.2, { BackgroundTransparency = 0.9 })
    end)
    Connect(button.MouseLeave, function()
        hovering = false
        Tween(Glow, 0.3, { BackgroundTransparency = 1 })
    end)
    Connect(RunService.RenderStepped, function()
        if hovering and button.Parent then
            local mPos = UserInputService:GetMouseLocation()
            local abs  = button.AbsolutePosition
            local size = button.AbsoluteSize
            local relX = (mPos.X - abs.X) / size.X
            Grad.Offset = Vector2.new(math.clamp(relX - 0.5, -0.5, 0.5), 0)
        end
    end)
end

----------------------------------------------------------------------
-- STARTUP BLUE GLOW (Neon Aura) — continuous border around full screen
----------------------------------------------------------------------
local function PlayStartupGlow(theme, duration, onComplete)
    duration = duration or 5
    local color = (theme and theme.ElectricBlue) or Color3.fromRGB(0, 170, 255)

    local GlowGui = New("ScreenGui", {
        Name             = "FluentMorph_StartupGlow",
        IgnoreGuiInset   = true,
        DisplayOrder     = 99999,
        ResetOnSpawn     = false,
        ZIndexBehavior   = Enum.ZIndexBehavior.Sibling,
        Parent           = Host,
    })

    -- Concentric border rings — each is a fullscreen frame inset further
    -- in, with a UIStroke around its border.  Stroke transparency increases
    -- with depth, creating a soft glow that COMPLETELY surrounds the screen.
    local rings = {}
    local layers = {
        { inset = 0,  thick = 4, alpha = 0.00 },  -- sharp outer line
        { inset = 6,  thick = 6, alpha = 0.20 },
        { inset = 14, thick = 8, alpha = 0.40 },
        { inset = 26, thick = 10, alpha = 0.55 },
        { inset = 42, thick = 12, alpha = 0.70 },
        { inset = 64, thick = 14, alpha = 0.82 },
        { inset = 92, thick = 16, alpha = 0.90 },
    }

    for _, L in ipairs(layers) do
        local Ring = New("Frame", {
            BackgroundTransparency = 1,
            BorderSizePixel        = 0,
            AnchorPoint            = Vector2.new(0.5, 0.5),
            Position               = UDim2.fromScale(0.5, 0.5),
            Size                   = UDim2.new(1, -L.inset * 2, 1, -L.inset * 2),
            Parent                 = GlowGui,
        })
        local S = New("UIStroke", {
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            Thickness       = L.thick,
            Color           = color,
            Transparency    = 1,  -- start invisible, fade in
            Parent          = Ring,
        })
        rings[#rings + 1] = { stroke = S, target = L.alpha, frame = Ring }
    end

    -- Fade in all rings together
    local fadeIn = TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    for _, R in ipairs(rings) do
        TweenService:Create(R.stroke, fadeIn, { Transparency = R.target }):Play()
    end

    -- Subtle pulsing on the outer sharp line
    local pulseRunning = true
    task.spawn(function()
        local t0 = tick()
        while pulseRunning and GlowGui.Parent do
            local pulse = 0.05 * math.sin((tick() - t0) * 3)
            for i, R in ipairs(rings) do
                if R.stroke and R.stroke.Parent then
                    R.stroke.Transparency = math.clamp(R.target + pulse, 0, 1)
                end
            end
            RunService.RenderStepped:Wait()
        end
    end)

    -- Fade out + cleanup + invoke callback
    task.delay(duration - 0.6, function()
        pulseRunning = false
        local fadeOut = TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        for _, R in ipairs(rings) do
            TweenService:Create(R.stroke, fadeOut, { Transparency = 1 }):Play()
        end
        task.wait(0.7)
        if GlowGui then GlowGui:Destroy() end
        if onComplete then pcall(onComplete) end
    end)
end

----------------------------------------------------------------------
-- TOAST NOTIFICATION (sharp corner, dark, slide out)
----------------------------------------------------------------------
local function ShowSuccessToast(text, duration)
    duration = duration or 3
    local Toast = New("Frame", {
        Name                   = "SuccessToast",
        BackgroundColor3       = Color3.fromRGB(15, 15, 18),
        BackgroundTransparency = 0.15,
        BorderSizePixel        = 0,
        AnchorPoint            = Vector2.new(1, 1),
        Position               = UDim2.new(1, 20, 1, -20),
        Size                   = UDim2.fromOffset(180, 44),
        Parent                 = ScreenGui,
    })
    -- Sharp corners (no UICorner)
    New("UIStroke", {
        Thickness    = 1,
        Color        = Color3.fromRGB(0, 170, 255),
        Transparency = 0.3,
        Parent       = Toast,
    })

    local Bar = New("Frame", {
        BackgroundColor3 = Color3.fromRGB(0, 200, 120),
        BorderSizePixel  = 0,
        Size             = UDim2.new(0, 3, 1, 0),
        Parent           = Toast,
    })

    New("TextLabel", {
        BackgroundTransparency = 1,
        Position               = UDim2.fromOffset(14, 0),
        Size                   = UDim2.new(1, -18, 1, 0),
        Font                   = Enum.Font.GothamBold,
        TextSize               = 14,
        TextColor3             = Color3.fromRGB(235, 235, 240),
        Text                   = text or "Thành công",
        TextXAlignment         = Enum.TextXAlignment.Left,
        TextYAlignment         = Enum.TextYAlignment.Center,
        Parent                 = Toast,
    })

    -- Slide in from right
    Tween(Toast, 0.4, { Position = UDim2.new(1, -20, 1, -20) }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

    task.delay(duration, function()
        local out = TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        TweenService:Create(Toast, out, {
            Position = UDim2.new(1, 220, 1, -20),
            BackgroundTransparency = 1,
        }):Play()
        task.wait(0.45)
        Toast:Destroy()
    end)
end

----------------------------------------------------------------------
-- NOTIFICATIONS (rounded — separate from sharp toast)
----------------------------------------------------------------------
local NotifHolder = New("Frame", {
    Name                   = "NotifHolder",
    BackgroundTransparency = 1,
    AnchorPoint            = Vector2.new(1, 1),
    Position               = UDim2.new(1, -20, 1, -80),
    Size                   = UDim2.new(0, 320, 1, -100),
    Parent                 = ScreenGui,
})
New("UIListLayout", {
    Padding             = UDim.new(0, 8),
    HorizontalAlignment = Enum.HorizontalAlignment.Right,
    VerticalAlignment   = Enum.VerticalAlignment.Bottom,
    SortOrder           = Enum.SortOrder.LayoutOrder,
    Parent              = NotifHolder,
})

function FluentMorph:Notify(opts)
    opts = opts or {}
    local theme = self.Theme or Themes.DeepDark
    local NotifFrame = New("Frame", {
        BackgroundTransparency = 1,
        Size                   = UDim2.new(1, 0, 0, 0),
        AutomaticSize          = Enum.AutomaticSize.Y,
        Parent                 = NotifHolder,
    })
    local Body = New("Frame", {
        BackgroundColor3       = theme.AcrylicMain,
        BackgroundTransparency = 0.05,
        BorderSizePixel        = 0,
        Size                   = UDim2.new(1, 0, 0, 0),
        AutomaticSize          = Enum.AutomaticSize.Y,
        Position               = UDim2.fromScale(1, 0),
        Parent                 = NotifFrame,
    })
    Round(Body, 5); Stroke(Body, theme)
    New("UIPadding", {
        PaddingTop = UDim.new(0, 12), PaddingBottom = UDim.new(0, 12),
        PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14),
        Parent = Body,
    })
    local Bar = New("Frame", {
        BackgroundColor3 = theme.Accent,
        BorderSizePixel  = 0,
        Size             = UDim2.new(0, 3, 1, 0),
        Parent           = Body,
    })
    Round(Bar, 2)
    local List = New("Frame", {
        BackgroundTransparency = 1,
        Position               = UDim2.fromOffset(8, 0),
        Size                   = UDim2.new(1, -8, 0, 0),
        AutomaticSize          = Enum.AutomaticSize.Y,
        Parent                 = Body,
    })
    New("UIListLayout", { Padding = UDim.new(0, 4), Parent = List })
    if opts.Title then
        New("TextLabel", {
            BackgroundTransparency = 1,
            Size                   = UDim2.new(1, 0, 0, 18),
            Font                   = ResolveFont(opts.TitleFont or "Bold"),
            TextSize               = opts.TitleSize or 14,
            TextColor3             = theme.Text,
            Text                   = tostring(opts.Title),
            TextXAlignment         = Enum.TextXAlignment.Left,
            RichText               = true,
            Parent                 = List,
        })
    end
    if opts.Content then
        New("TextLabel", {
            BackgroundTransparency = 1,
            Size                   = UDim2.new(1, 0, 0, 0),
            AutomaticSize          = Enum.AutomaticSize.Y,
            Font                   = ResolveFont(opts.Font or "Sans"),
            TextSize               = 13,
            TextColor3             = theme.SubText,
            TextWrapped            = true,
            Text                   = tostring(opts.Content),
            TextXAlignment         = Enum.TextXAlignment.Left,
            RichText               = true,
            Parent                 = List,
        })
    end
    Body.Position = UDim2.fromScale(1.2, 0)
    Tween(Body, 0.35, { Position = UDim2.fromScale(0, 0) })
    task.delay(opts.Duration or 4, function()
        Tween(Body, 0.3, { Position = UDim2.fromScale(1.2, 0) })
        task.wait(0.3); NotifFrame:Destroy()
    end)
end

FluentMorph.SuccessToast  = ShowSuccessToast
FluentMorph.StartupGlow   = PlayStartupGlow

----------------------------------------------------------------------
-- CREATE WINDOW
----------------------------------------------------------------------
function FluentMorph:CreateWindow(config)
    config = config or {}
    local theme = Themes[config.Theme or "DeepDark"] or Themes.DeepDark
    self.Theme = theme

    local TitleFont        = ResolveFont(config.TitleFont or "Bold")
    local TitleSize        = config.TitleSize or 16
    local BodyFont         = ResolveFont(config.Font or "Sans")
    local AcrylicIntensity = config.AcrylicIntensity or 0.55
    local BlurIntensity    = config.BlurIntensity or 18
    local NeonBorder       = config.NeonBorder or false
    local AutoScale        = (config.AutoScale ~= false)
    local SubTitle         = config.SubTitle or "FluentMorph Mutation"
    local ToggleAvatarId   = config.ToggleAvatarId or "rbxassetid://99153110613948"

    if BlurEffect then Tween(BlurEffect, 0.5, { Size = BlurIntensity }) end

    local screenSize = workspace.CurrentCamera.ViewportSize
    local windowSize = config.Size or UDim2.fromOffset(580, 470)
    if AutoScale and screenSize.X < 700 then
        windowSize = UDim2.fromOffset(math.min(540, screenSize.X - 20), math.min(420, screenSize.Y - 60))
    end

    local Window = New("Frame", {
        Name                   = "Window",
        BackgroundTransparency = 1,
        AnchorPoint            = Vector2.new(0.5, 0.5),
        Position               = UDim2.fromScale(0.5, 0.5),
        Size                   = windowSize,
        Visible                = true,
        Parent                 = ScreenGui,
    })
    Round(Window, 6)

    MakeAcrylic(Window, theme, AcrylicIntensity)
    local borderStroke = Stroke(Window, theme, NeonBorder and 1.5 or 1)
    if NeonBorder then
        borderStroke.Color = theme.Accent
        borderStroke.Transparency = 0
    end

    -- TITLE BAR
    local TitleBar = New("Frame", {
        BackgroundTransparency = 1,
        Size                   = UDim2.new(1, 0, 0, 36),
        ZIndex                 = 5,
        Parent                 = Window,
    })
    New("UIPadding", { PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 10), Parent = TitleBar })

    local TitleLabel = New("TextLabel", {
        BackgroundTransparency = 1,
        Size                   = UDim2.new(0.6, 0, 1, 0),
        Font                   = TitleFont,
        TextSize               = TitleSize,
        TextColor3             = theme.Text,
        Text                   = config.Title or "FluentMorph",
        TextXAlignment         = Enum.TextXAlignment.Left,
        TextYAlignment         = Enum.TextYAlignment.Center,
        RichText               = true,
        ZIndex                 = 6,
        Parent                 = TitleBar,
    })
    local titleW = TextService:GetTextSize(TitleLabel.Text, TitleSize, TitleFont, Vector2.new(2000, 36)).X
    New("TextLabel", {
        BackgroundTransparency = 1,
        Position               = UDim2.new(0, titleW + 12, 0, 0),
        Size                   = UDim2.new(0.4, 0, 1, 0),
        Font                   = BodyFont,
        TextSize               = 12,
        TextColor3             = theme.SubText,
        Text                   = SubTitle,
        TextXAlignment         = Enum.TextXAlignment.Left,
        TextYAlignment         = Enum.TextYAlignment.Center,
        ZIndex                 = 6,
        Parent                 = TitleBar,
    })

    local TitleLine = New("Frame", {
        BackgroundColor3 = theme.TitleLine,
        BorderSizePixel  = 0,
        Position         = UDim2.new(0, 0, 1, 0),
        Size             = UDim2.new(1, 0, 0, 1),
        ZIndex           = 5,
        Parent           = TitleBar,
    })
    New("UIGradient", {
        Color = ColorSequence.new(Color3.new(1, 1, 1)),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0,   1),
            NumberSequenceKeypoint.new(0.5, 0),
            NumberSequenceKeypoint.new(1,   1),
        }),
        Parent = TitleLine,
    })

    local CloseBtn = New("TextButton", {
        BackgroundColor3       = Color3.fromRGB(220, 80, 80),
        BackgroundTransparency = 1,
        AnchorPoint            = Vector2.new(1, 0.5),
        Position               = UDim2.new(1, 0, 0.5, 0),
        Size                   = UDim2.fromOffset(28, 22),
        Font                   = Enum.Font.GothamBold,
        TextSize               = 14,
        TextColor3             = theme.Text,
        Text                   = "X",
        AutoButtonColor        = false,
        ZIndex                 = 7,
        Parent                 = TitleBar,
    })
    Round(CloseBtn, 4)
    Connect(CloseBtn.MouseEnter, function() Tween(CloseBtn, 0.15, { BackgroundTransparency = 0 }) end)
    Connect(CloseBtn.MouseLeave, function() Tween(CloseBtn, 0.15, { BackgroundTransparency = 1 }) end)

    local MinBtn = New("TextButton", {
        BackgroundColor3       = theme.Hover,
        BackgroundTransparency = 1,
        AnchorPoint            = Vector2.new(1, 0.5),
        Position               = UDim2.new(1, -32, 0.5, 0),
        Size                   = UDim2.fromOffset(28, 22),
        Font                   = Enum.Font.GothamBold,
        TextSize               = 14,
        TextColor3             = theme.Text,
        Text                   = "_",
        AutoButtonColor        = false,
        ZIndex                 = 7,
        Parent                 = TitleBar,
    })
    Round(MinBtn, 4)
    Connect(MinBtn.MouseEnter, function() Tween(MinBtn, 0.15, { BackgroundTransparency = 0.85 }) end)
    Connect(MinBtn.MouseLeave, function() Tween(MinBtn, 0.15, { BackgroundTransparency = 1 }) end)

    -- BODY
    local Body = New("Frame", {
        BackgroundTransparency = 1,
        Position               = UDim2.new(0, 0, 0, 36),
        Size                   = UDim2.new(1, 0, 1, -36),
        ZIndex                 = 3,
        Parent                 = Window,
    })

    local TabRail = New("Frame", {
        BackgroundColor3       = theme.TabRail,
        BackgroundTransparency = 0.4,
        BorderSizePixel        = 0,
        Position               = UDim2.fromOffset(8, 8),
        Size                   = UDim2.new(0, 150, 1, -16),
        ZIndex                 = 4,
        Parent                 = Body,
    })
    Round(TabRail, 5); Stroke(TabRail, theme)
    New("UIPadding", {
        PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8),
        PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8),
        Parent = TabRail,
    })
    New("UIListLayout", {
        Padding   = UDim.new(0, 5),
        SortOrder = Enum.SortOrder.LayoutOrder,
        Parent    = TabRail,
    })

    local ContentArea = New("Frame", {
        BackgroundTransparency = 1,
        Position               = UDim2.new(0, 166, 0, 8),
        Size                   = UDim2.new(1, -174, 1, -16),
        ClipsDescendants       = true,
        ZIndex                 = 4,
        Parent                 = Body,
    })

    -- DRAG
    do
        local dragging, dragStart, startPos
        Connect(TitleBar.InputBegan, function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
                dragging = true; dragStart = input.Position; startPos = Window.Position
            end
        end)
        Connect(TitleBar.InputEnded, function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then dragging = false end
        end)
        Connect(UserInputService.InputChanged, function(input)
            if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
                          or input.UserInputType == Enum.UserInputType.Touch) then
                local delta = input.Position - dragStart
                Window.Position = UDim2.new(
                    startPos.X.Scale, startPos.X.Offset + delta.X,
                    startPos.Y.Scale, startPos.Y.Offset + delta.Y
                )
            end
        end)
    end

    ----------------------------------------------------------------
    -- SMART TOGGLE BUTTON (circle, bottom-left, avatar)
    ----------------------------------------------------------------
    local ToggleBtn = New("ImageButton", {
        Name             = "SmartToggle",
        BackgroundColor3 = theme.AcrylicMain,
        AnchorPoint      = Vector2.new(0, 1),
        Position         = UDim2.new(0, 16, 1, -16),
        Size             = UDim2.fromOffset(48, 48),
        Image            = ToggleAvatarId,
        ScaleType        = Enum.ScaleType.Crop,
        AutoButtonColor  = false,
        ZIndex           = 100,
        Visible          = false,
        Parent           = ScreenGui,
    })
    New("UICorner", { CornerRadius = UDim.new(1, 0), Parent = ToggleBtn })  -- perfect circle
    New("UIStroke", {
        Thickness    = 2,
        Color        = theme.ElectricBlue or Color3.fromRGB(0, 170, 255),
        Transparency = 0.2,
        Parent       = ToggleBtn,
    })

    -- COLLAPSE / EXPAND with EaseInOutQuad
    -- Sequence yêu cầu: TWEEN Size về (0,0) TRƯỚC, sau đó mới ẩn các Tab Container
    local WindowObj  -- forward declaration để hai hàm bên dưới truy cập được
    local collapsed = false
    local function HideAllTabContainers()
        -- Ẩn từng Container của mọi Tab để chắc chắn không tab nào còn hiển thị
        if WindowObj and WindowObj.Tabs then
            for _, t in ipairs(WindowObj.Tabs) do
                if t.Container then t.Container.Visible = false end
            end
        end
        TabRail.Visible     = false
        ContentArea.Visible = false
        Body.Visible        = false
    end
    local function ShowActiveTabContainer()
        Body.Visible        = true
        TabRail.Visible     = true
        ContentArea.Visible = true
        if WindowObj and WindowObj.Tabs and WindowObj.ActiveTab then
            for i, t in ipairs(WindowObj.Tabs) do
                if t.Container then t.Container.Visible = (i == WindowObj.ActiveTab) end
            end
        end
    end

    local function SetCollapsed(state)
        collapsed = state
        local tInfo = TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)
        if state then
            -- 1) Tween Main Frame về (0,0) trước
            TweenService:Create(Window, tInfo, { Size = UDim2.fromOffset(0, 0) }):Play()
            if BlurEffect then TweenService:Create(BlurEffect, tInfo, { Size = 0 }):Play() end
            -- 2) Sau khi tween xong: ẩn TOÀN BỘ Tab Container + Window
            task.delay(0.45, function()
                if collapsed then
                    HideAllTabContainers()
                    Window.Visible = false
                end
            end)
            -- 3) Hiện nút toggle hình tròn (bottom-left) với hiệu ứng nhẹ
            ToggleBtn.Visible = true
            ToggleBtn.Size = UDim2.fromOffset(0, 0)
            TweenService:Create(ToggleBtn, tInfo, { Size = UDim2.fromOffset(48, 48) }):Play()
        else
            -- Khi mở lại: bật Window + Tab Container trước rồi mới tween size
            Window.Visible = true
            ShowActiveTabContainer()
            TweenService:Create(Window, tInfo, { Size = windowSize }):Play()
            if BlurEffect then TweenService:Create(BlurEffect, tInfo, { Size = BlurIntensity }):Play() end
            TweenService:Create(ToggleBtn, tInfo, { Size = UDim2.fromOffset(0, 0) }):Play()
            task.delay(0.45, function() if not collapsed then ToggleBtn.Visible = false end end)
        end
    end

    Connect(MinBtn.MouseButton1Click, function() SetCollapsed(true) end)
    Connect(ToggleBtn.MouseButton1Click, function() SetCollapsed(false) end)

    local toggleKey = config.MinimizeKey or Enum.KeyCode.LeftControl
    Connect(UserInputService.InputBegan, function(i, gpe)
        if not gpe and i.KeyCode == toggleKey then SetCollapsed(not collapsed) end
    end)

    Connect(CloseBtn.MouseButton1Click, function() FluentMorph:Destroy() end)

    -- Animation in
    Window.Size = UDim2.fromOffset(0, 0)
    Tween(Window, 0.45, { Size = windowSize }, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)

    ----------------------------------------------------------------
    WindowObj = {
        Tabs = {}, ActiveTab = nil, Theme = theme,
        Frame = Window, TitleLabel = TitleLabel,
        SetCollapsed = function(_, s) SetCollapsed(s) end,
    }

    function WindowObj:SelectTab(tabIndex)
        for i, t in ipairs(self.Tabs) do
            if i == tabIndex then
                t.Container.Visible = true
                Tween(t.Button, 0.2, { BackgroundTransparency = 0.85 })
                t.Indicator.Visible = true
                Tween(t.Indicator, 0.2, { BackgroundColor3 = theme.SelectedTab })
                t.Label.TextColor3 = theme.Text
            else
                t.Container.Visible = false
                Tween(t.Button, 0.2, { BackgroundTransparency = 1 })
                t.Indicator.Visible = false
                t.Label.TextColor3 = theme.SubText
            end
        end
        self.ActiveTab = tabIndex
    end

    function WindowObj:Dialog(opts)
        opts = opts or {}
        local Shade = New("Frame", {
            BackgroundColor3       = Color3.new(0, 0, 0),
            BackgroundTransparency = 0.45,
            Size                   = UDim2.fromScale(1, 1),
            ZIndex                 = 50,
            Parent                 = Window,
        })
        Round(Shade, 6)
        local Box = New("Frame", {
            BackgroundColor3 = theme.Dialog,
            AnchorPoint      = Vector2.new(0.5, 0.5),
            Position         = UDim2.fromScale(0.5, 0.5),
            Size             = UDim2.fromOffset(360, 0),
            AutomaticSize    = Enum.AutomaticSize.Y,
            ZIndex           = 51,
            Parent           = Shade,
        })
        Round(Box, 5); Stroke(Box, theme)
        New("UIPadding", {
            PaddingTop = UDim.new(0, 16), PaddingBottom = UDim.new(0, 14),
            PaddingLeft = UDim.new(0, 16), PaddingRight = UDim.new(0, 16),
            Parent = Box,
        })
        New("UIListLayout", { Padding = UDim.new(0, 10), Parent = Box })
        New("TextLabel", {
            BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 22),
            Font = ResolveFont("Bold"), TextSize = 16, TextColor3 = theme.Text,
            Text = opts.Title or "Dialog",
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 52, Parent = Box,
        })
        New("TextLabel", {
            BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Font = BodyFont, TextSize = 13, TextColor3 = theme.SubText,
            Text = opts.Content or "",
            TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left,
            RichText = true, ZIndex = 52, Parent = Box,
        })
        local BtnRow = New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 32), ZIndex = 52, Parent = Box })
        New("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Right,
            Padding = UDim.new(0, 8), Parent = BtnRow,
        })
        for _, b in ipairs(opts.Buttons or { { Title = "OK" } }) do
            local btn = New("TextButton", {
                BackgroundColor3 = theme.Element, Size = UDim2.fromOffset(96, 32),
                Font = ResolveFont("Sans"), TextSize = 13, TextColor3 = theme.Text,
                Text = b.Title or "OK", AutoButtonColor = false, ZIndex = 53, Parent = BtnRow,
            })
            Round(btn, 5); Stroke(btn, theme); ApplyReveal(btn, theme)
            Connect(btn.MouseButton1Click, function()
                if b.Callback then pcall(b.Callback) end
                Shade:Destroy()
            end)
        end
    end

    ----------------------------------------------------------------
    -- ADD TAB
    ----------------------------------------------------------------
    function WindowObj:AddTab(tabConfig)
        tabConfig = tabConfig or {}
        local title = type(tabConfig) == "string" and tabConfig or (tabConfig.Title or "Tab")

        local TabBtn = New("TextButton", {
            BackgroundColor3       = theme.Hover,
            BackgroundTransparency = 1,
            BorderSizePixel        = 0,
            Size                   = UDim2.new(1, 0, 0, 30),
            Text                   = "",
            AutoButtonColor        = false,
            Parent                 = TabRail,
        })
        Round(TabBtn, 5); ApplyReveal(TabBtn, theme)
        local Indicator = New("Frame", {
            BackgroundColor3 = theme.Tab,
            BorderSizePixel  = 0,
            AnchorPoint      = Vector2.new(0, 0.5),
            Position         = UDim2.new(0, 4, 0.5, 0),
            Size             = UDim2.fromOffset(2, 14),
            Visible          = false,
            Parent           = TabBtn,
        })
        Round(Indicator, 1)
        local TabLabel = New("TextLabel", {
            BackgroundTransparency = 1,
            Position               = UDim2.fromOffset(14, 0),
            Size                   = UDim2.new(1, -16, 1, 0),
            Font                   = BodyFont,
            TextSize               = 13,
            TextColor3             = theme.SubText,
            Text                   = title,
            TextXAlignment         = Enum.TextXAlignment.Left,
            Parent                 = TabBtn,
        })

        local Container = New("ScrollingFrame", {
            BackgroundTransparency      = 1,
            BorderSizePixel             = 0,
            Size                        = UDim2.fromScale(1, 1),
            CanvasSize                  = UDim2.new(),
            AutomaticCanvasSize         = Enum.AutomaticSize.Y,
            ScrollBarThickness          = 3,
            ScrollBarImageColor3        = theme.SubText,
            ScrollBarImageTransparency  = 0.5,
            Visible                     = false,
            Parent                      = ContentArea,
        })
        New("UIListLayout", {
            Padding   = UDim.new(0, 5),
            SortOrder = Enum.SortOrder.LayoutOrder,
            Parent    = Container,
        })
        New("UIPadding", {
            PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 8),
            PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 8),
            Parent = Container,
        })

        local TabObj = {
            Button = TabBtn, Label = TabLabel, Indicator = Indicator,
            Container = Container, Theme = theme, Window = WindowObj,
        }
        local idx = #self.Tabs + 1
        table.insert(self.Tabs, TabObj)
        Connect(TabBtn.MouseButton1Click, function() WindowObj:SelectTab(idx) end)
        if idx == 1 then WindowObj:SelectTab(1) end

        local function BaseElement(height)
            local Frame = New("Frame", {
                BackgroundColor3       = theme.Element,
                BackgroundTransparency = theme.ElementTrans,
                BorderSizePixel        = 0,
                Size                   = UDim2.new(1, -4, 0, height or 36),
                Parent                 = Container,
            })
            Round(Frame, 5); Stroke(Frame, theme)
            New("UIPadding", { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12), Parent = Frame })
            return Frame
        end

        function TabObj:AddParagraph(opts)
            opts = opts or {}
            local Frame = New("Frame", {
                BackgroundTransparency = 1,
                Size                   = UDim2.new(1, -4, 0, 0),
                AutomaticSize          = Enum.AutomaticSize.Y,
                Parent                 = Container,
            })
            New("UIListLayout", { Padding = UDim.new(0, 4), Parent = Frame })
            New("TextLabel", {
                BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 18),
                Font = ResolveFont(opts.TitleFont or "Bold"), TextSize = opts.TitleSize or 14,
                TextColor3 = theme.Text, Text = opts.Title or "Section",
                TextXAlignment = Enum.TextXAlignment.Left, RichText = true, Parent = Frame,
            })
            if opts.Content then
                New("TextLabel", {
                    BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Font = ResolveFont(opts.Font or "Sans"), TextSize = 12,
                    TextColor3 = theme.SubText, TextWrapped = true, Text = opts.Content,
                    TextXAlignment = Enum.TextXAlignment.Left, RichText = true, Parent = Frame,
                })
            end
            return Frame
        end
        TabObj.AddSection = function(self, title) return self:AddParagraph({ Title = title }) end

        function TabObj:AddButton(opts)
            opts = opts or {}
            local Frame = BaseElement(36)
            local Btn = New("TextButton", {
                BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1),
                Font = ResolveFont(opts.Font or "Sans"), TextSize = 13,
                TextColor3 = theme.Text, Text = opts.Title or "Button",
                TextXAlignment = Enum.TextXAlignment.Left, AutoButtonColor = false, Parent = Frame,
            })
            ApplyReveal(Btn, theme)
            New("TextLabel", {
                BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(20, 20),
                Font = Enum.Font.GothamBold, TextSize = 14, TextColor3 = theme.SubText,
                Text = ">", Parent = Btn,
            })
            Connect(Btn.MouseButton1Click, function()
                if opts.Callback then pcall(opts.Callback) end
                Tween(Frame, 0.1, { BackgroundTransparency = math.max(0, theme.ElementTrans - 0.2) })
                task.delay(0.12, function() Tween(Frame, 0.2, { BackgroundTransparency = theme.ElementTrans }) end)
            end)
            return { Instance = Frame, Set = function(_, t) Btn.Text = t end }
        end

        function TabObj:AddToggle(flag, opts)
            opts = opts or {}
            local Frame = BaseElement(36)
            New("TextLabel", {
                BackgroundTransparency = 1, Size = UDim2.new(1, -56, 1, 0),
                Font = ResolveFont(opts.Font or "Sans"), TextSize = 13,
                TextColor3 = theme.Text, Text = opts.Title or "Toggle",
                TextXAlignment = Enum.TextXAlignment.Left, Parent = Frame,
            })
            local Switch = New("TextButton", {
                BackgroundColor3 = theme.ToggleSlider, AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(38, 20),
                Text = "", AutoButtonColor = false, Parent = Frame,
            })
            New("UICorner", { CornerRadius = UDim.new(1, 0), Parent = Switch })
            Stroke(Switch, theme)
            local Knob = New("Frame", {
                BackgroundColor3 = theme.ToggleToggled, AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.new(0, 3, 0.5, 0), Size = UDim2.fromOffset(14, 14),
                BorderSizePixel = 0, Parent = Switch,
            })
            New("UICorner", { CornerRadius = UDim.new(1, 0), Parent = Knob })
            local state = opts.Default or false
            local function refresh()
                if state then
                    Tween(Switch, 0.15, { BackgroundColor3 = theme.Accent })
                    Tween(Knob,   0.15, { Position = UDim2.new(1, -17, 0.5, 0) })
                else
                    Tween(Switch, 0.15, { BackgroundColor3 = theme.ToggleSlider })
                    Tween(Knob,   0.15, { Position = UDim2.new(0, 3, 0.5, 0) })
                end
            end
            local Obj = {
                Value = state, Frame = Frame,
                SetValue = function(self, v)
                    state = v and true or false; self.Value = state; refresh()
                    if opts.Callback then pcall(opts.Callback, state) end
                end,
            }
            refresh()
            Connect(Switch.MouseButton1Click, function() Obj:SetValue(not state) end)
            if flag then FluentMorph.Options[flag] = Obj end
            return Obj
        end

        function TabObj:AddSlider(flag, opts)
            opts = opts or {}
            local Frame = BaseElement(54)
            New("TextLabel", {
                BackgroundTransparency = 1, Position = UDim2.fromOffset(0, 4),
                Size = UDim2.new(1, 0, 0, 18),
                Font = ResolveFont(opts.Font or "Sans"), TextSize = 13,
                TextColor3 = theme.Text, Text = opts.Title or "Slider",
                TextXAlignment = Enum.TextXAlignment.Left, Parent = Frame,
            })
            local ValLbl = New("TextLabel", {
                BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.new(1, 0, 0, 4), Size = UDim2.new(0.4, 0, 0, 18),
                Font = ResolveFont("Mono"), TextSize = 12, TextColor3 = theme.SubText,
                Text = "0", TextXAlignment = Enum.TextXAlignment.Right, Parent = Frame,
            })
            local Rail = New("Frame", {
                BackgroundColor3 = theme.SliderRail, BorderSizePixel = 0,
                AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 0, 1, -10),
                Size = UDim2.new(1, 0, 0, 4), Parent = Frame,
            })
            New("UICorner", { CornerRadius = UDim.new(1, 0), Parent = Rail })
            local Fill = New("Frame", {
                BackgroundColor3 = theme.Accent, BorderSizePixel = 0,
                Size = UDim2.fromScale(0, 1), Parent = Rail,
            })
            New("UICorner", { CornerRadius = UDim.new(1, 0), Parent = Fill })
            local Knob = New("Frame", {
                BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0,
                AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0, 0.5),
                Size = UDim2.fromOffset(12, 12), Parent = Rail,
            })
            New("UICorner", { CornerRadius = UDim.new(1, 0), Parent = Knob })
            local minV   = opts.Min or 0
            local maxV   = opts.Max or 100
            local step   = opts.Step or 1
            local value  = math.clamp(opts.Default or minV, minV, maxV)
            local function setValue(v)
                v = math.clamp(v, minV, maxV)
                v = math.floor(v / step + 0.5) * step
                value = v
                local pct = (v - minV) / (maxV - minV)
                Fill.Size  = UDim2.fromScale(pct, 1)
                Knob.Position = UDim2.fromScale(pct, 0.5)
                ValLbl.Text = string.format("%s%s", tostring(v), opts.Suffix or "")
                if opts.Callback then pcall(opts.Callback, v) end
            end
            setValue(value)
            local dragging
            Connect(Rail.InputBegan, function(i)
                if i.UserInputType == Enum.UserInputType.MouseButton1
                or i.UserInputType == Enum.UserInputType.Touch then dragging = true end
            end)
            Connect(UserInputService.InputEnded, function(i)
                if i.UserInputType == Enum.UserInputType.MouseButton1
                or i.UserInputType == Enum.UserInputType.Touch then dragging = false end
            end)
            Connect(UserInputService.InputChanged, function(i)
                if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement
                              or i.UserInputType == Enum.UserInputType.Touch) then
                    local rel = (i.Position.X - Rail.AbsolutePosition.X) / Rail.AbsoluteSize.X
                    setValue(minV + (maxV - minV) * math.clamp(rel, 0, 1))
                end
            end)
            local Obj = { Value = value, Frame = Frame, SetValue = function(_, v) setValue(v) end }
            if flag then FluentMorph.Options[flag] = Obj end
            return Obj
        end

        function TabObj:AddDropdown(flag, opts)
            opts = opts or {}
            local Frame = BaseElement(36)
            New("TextLabel", {
                BackgroundTransparency = 1, Size = UDim2.new(0.5, 0, 1, 0),
                Font = ResolveFont(opts.Font or "Sans"), TextSize = 13,
                TextColor3 = theme.Text, Text = opts.Title or "Dropdown",
                TextXAlignment = Enum.TextXAlignment.Left, Parent = Frame,
            })
            local DDBtn = New("TextButton", {
                BackgroundColor3 = theme.DropdownFrame, AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.new(0.45, 0, 0, 24),
                Font = ResolveFont(opts.Font or "Sans"), TextSize = 12,
                TextColor3 = theme.Text, Text = (opts.Default or "Select"),
                TextXAlignment = Enum.TextXAlignment.Left, AutoButtonColor = false, Parent = Frame,
            })
            Round(DDBtn, 4); Stroke(DDBtn, theme)
            New("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8), Parent = DDBtn })
            local Holder = New("Frame", {
                BackgroundColor3 = theme.DropdownHolder, BorderSizePixel = 0,
                Position = UDim2.new(0, 0, 1, 4), Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y, Visible = false, ZIndex = 30, Parent = DDBtn,
            })
            Round(Holder, 4); Stroke(Holder, theme)
            New("UIListLayout", { Padding = UDim.new(0, 5), Parent = Holder })
            New("UIPadding", {
                PaddingTop = UDim.new(0, 5), PaddingBottom = UDim.new(0, 5),
                PaddingLeft = UDim.new(0, 5), PaddingRight = UDim.new(0, 5),
                Parent = Holder,
            })
            local Obj = { Value = opts.Default, Frame = Frame }
            local function build(values)
                for _, c in ipairs(Holder:GetChildren()) do
                    if c:IsA("TextButton") then c:Destroy() end
                end
                for _, v in ipairs(values or {}) do
                    local Opt = New("TextButton", {
                        BackgroundColor3 = theme.DropdownOption, BackgroundTransparency = 0.4,
                        Size = UDim2.new(1, 0, 0, 24),
                        Font = ResolveFont("Sans"), TextSize = 12, TextColor3 = theme.Text,
                        Text = tostring(v), AutoButtonColor = false, ZIndex = 31, Parent = Holder,
                    })
                    Round(Opt, 4); ApplyReveal(Opt, theme)
                    Connect(Opt.MouseButton1Click, function()
                        DDBtn.Text = tostring(v); Obj.Value = v
                        Holder.Visible = false
                        if opts.Callback then pcall(opts.Callback, v) end
                    end)
                end
            end
            build(opts.Values or {})
            Obj.SetValues = function(_, vs) build(vs) end
            Obj.SetValue  = function(_, v)
                DDBtn.Text = tostring(v); Obj.Value = v
                if opts.Callback then pcall(opts.Callback, v) end
            end
            Connect(DDBtn.MouseButton1Click, function() Holder.Visible = not Holder.Visible end)
            if flag then FluentMorph.Options[flag] = Obj end
            return Obj
        end

        function TabObj:AddInput(flag, opts)
            opts = opts or {}
            local Frame = BaseElement(36)
            New("TextLabel", {
                BackgroundTransparency = 1, Size = UDim2.new(0.45, 0, 1, 0),
                Font = ResolveFont(opts.Font or "Sans"), TextSize = 13,
                TextColor3 = theme.Text, Text = opts.Title or "Input",
                TextXAlignment = Enum.TextXAlignment.Left, Parent = Frame,
            })
            local Box = New("Frame", {
                BackgroundColor3 = theme.Input, AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.new(0.5, 0, 0, 24), Parent = Frame,
            })
            Round(Box, 4); Stroke(Box, theme)
            local TB = New("TextBox", {
                BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1),
                Font = ResolveFont(opts.Font or "Sans"), TextSize = 12,
                TextColor3 = theme.Text, PlaceholderColor3 = theme.SubText,
                PlaceholderText = opts.Placeholder or "Type here...", Text = opts.Default or "",
                ClearTextOnFocus = false, Parent = Box,
            })
            New("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8), Parent = TB })
            Connect(TB.Focused,   function() Tween(Box, 0.15, { BackgroundColor3 = theme.InputFocused }) end)
            Connect(TB.FocusLost, function(enter)
                Tween(Box, 0.15, { BackgroundColor3 = theme.Input })
                if opts.Callback then pcall(opts.Callback, TB.Text, enter) end
            end)
            local Obj = { Value = TB.Text, Frame = Frame, SetValue = function(_, v) TB.Text = tostring(v) end }
            Connect(TB:GetPropertyChangedSignal("Text"), function() Obj.Value = TB.Text end)
            if flag then FluentMorph.Options[flag] = Obj end
            return Obj
        end

        function TabObj:AddKeybind(flag, opts)
            opts = opts or {}
            local Frame = BaseElement(36)
            New("TextLabel", {
                BackgroundTransparency = 1, Size = UDim2.new(0.6, 0, 1, 0),
                Font = ResolveFont(opts.Font or "Sans"), TextSize = 13,
                TextColor3 = theme.Text, Text = opts.Title or "Keybind",
                TextXAlignment = Enum.TextXAlignment.Left, Parent = Frame,
            })
            local Btn = New("TextButton", {
                BackgroundColor3 = theme.Input, AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.new(0, 80, 0, 24),
                Font = ResolveFont("Mono"), TextSize = 12, TextColor3 = theme.Text,
                AutoButtonColor = false, Parent = Frame,
            })
            Round(Btn, 4); Stroke(Btn, theme)
            local current = opts.Default or Enum.KeyCode.E
            Btn.Text = current.Name
            local listening = false
            Connect(Btn.MouseButton1Click, function() listening = true; Btn.Text = "..." end)
            Connect(UserInputService.InputBegan, function(i, gpe)
                if listening and i.UserInputType == Enum.UserInputType.Keyboard then
                    current = i.KeyCode; Btn.Text = current.Name; listening = false; return
                end
                if not gpe and i.KeyCode == current and opts.Callback then pcall(opts.Callback, current) end
            end)
            local Obj = { Value = current, Frame = Frame, SetValue = function(_, k) current = k; Btn.Text = k.Name end }
            if flag then FluentMorph.Options[flag] = Obj end
            return Obj
        end

        function TabObj:AddColorpicker(flag, opts)
            opts = opts or {}
            local Frame = BaseElement(36)
            New("TextLabel", {
                BackgroundTransparency = 1, Size = UDim2.new(0.7, 0, 1, 0),
                Font = ResolveFont(opts.Font or "Sans"), TextSize = 13,
                TextColor3 = theme.Text, Text = opts.Title or "Color",
                TextXAlignment = Enum.TextXAlignment.Left, Parent = Frame,
            })
            local current = opts.Default or theme.Accent
            local Swatch = New("TextButton", {
                BackgroundColor3 = current, AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(40, 22),
                Text = "", AutoButtonColor = false, Parent = Frame,
            })
            Round(Swatch, 4); Stroke(Swatch, theme)
            local Picker = New("Frame", {
                BackgroundColor3 = theme.DropdownHolder,
                Position = UDim2.new(1, -180, 1, 4), Size = UDim2.fromOffset(180, 60),
                Visible = false, ZIndex = 40, Parent = Swatch,
            })
            Round(Picker, 5); Stroke(Picker, theme)
            New("UIPadding", {
                PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8),
                PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8),
                Parent = Picker,
            })
            local HueBar = New("Frame", {
                BackgroundColor3 = Color3.new(1, 1, 1), Size = UDim2.new(1, 0, 0, 14),
                ZIndex = 41, Parent = Picker,
            })
            Round(HueBar, 4)
            New("UIGradient", {
                Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0,    Color3.fromHSV(0,    1, 1)),
                    ColorSequenceKeypoint.new(0.16, Color3.fromHSV(0.16, 1, 1)),
                    ColorSequenceKeypoint.new(0.33, Color3.fromHSV(0.33, 1, 1)),
                    ColorSequenceKeypoint.new(0.5,  Color3.fromHSV(0.5,  1, 1)),
                    ColorSequenceKeypoint.new(0.66, Color3.fromHSV(0.66, 1, 1)),
                    ColorSequenceKeypoint.new(0.83, Color3.fromHSV(0.83, 1, 1)),
                    ColorSequenceKeypoint.new(1,    Color3.fromHSV(1,    1, 1)),
                }),
                Parent = HueBar,
            })
            local SatBar = New("Frame", {
                BackgroundColor3 = Color3.new(1, 1, 1),
                Position = UDim2.new(0, 0, 0, 22), Size = UDim2.new(1, 0, 0, 14),
                ZIndex = 41, Parent = Picker,
            })
            Round(SatBar, 4)
            local SatGrad = New("UIGradient", {
                Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)),
                    ColorSequenceKeypoint.new(1, Color3.fromHSV(0, 1, 1)),
                }),
                Parent = SatBar,
            })
            local h, s, v = current:ToHSV()
            local function update()
                local col = Color3.fromHSV(h, s, v)
                Swatch.BackgroundColor3 = col
                SatGrad.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)),
                    ColorSequenceKeypoint.new(1, Color3.fromHSV(h, 1, 1)),
                })
                if opts.Callback then pcall(opts.Callback, col) end
            end
            update()
            local dragH, dragS = false, false
            Connect(HueBar.InputBegan, function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 then dragH = true end end)
            Connect(SatBar.InputBegan, function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 then dragS = true end end)
            Connect(UserInputService.InputEnded, function(i)
                if i.UserInputType == Enum.UserInputType.MouseButton1 then dragH, dragS = false, false end
            end)
            Connect(UserInputService.InputChanged, function(i)
                if i.UserInputType ~= Enum.UserInputType.MouseMovement then return end
                if dragH then
                    h = math.clamp((i.Position.X - HueBar.AbsolutePosition.X) / HueBar.AbsoluteSize.X, 0, 1); update()
                elseif dragS then
                    s = math.clamp((i.Position.X - SatBar.AbsolutePosition.X) / SatBar.AbsoluteSize.X, 0, 1); v = 1; update()
                end
            end)
            Connect(Swatch.MouseButton1Click, function() Picker.Visible = not Picker.Visible end)
            local Obj = { Value = current, Frame = Frame, SetValue = function(_, c) h, s, v = c:ToHSV(); update() end }
            if flag then FluentMorph.Options[flag] = Obj end
            return Obj
        end

        TabObj.addButton, TabObj.addToggle, TabObj.addSlider, TabObj.addDropdown,
        TabObj.addInput, TabObj.addKeybind, TabObj.addColorpicker, TabObj.addParagraph =
            TabObj.AddButton, TabObj.AddToggle, TabObj.AddSlider, TabObj.AddDropdown,
            TabObj.AddInput, TabObj.AddKeybind, TabObj.AddColorpicker, TabObj.AddParagraph
        return TabObj
    end

    table.insert(self.Windows, WindowObj)
    return WindowObj
end

----------------------------------------------------------------------
-- DESTROY
----------------------------------------------------------------------
function FluentMorph:Destroy()
    if self.Unloaded then return end
    self.Unloaded = true
    for _, c in ipairs(self.Connections) do pcall(function() c:Disconnect() end) end
    self.Connections = {}
    if BlurEffect then Tween(BlurEffect, 0.3, { Size = 0 }) end
    task.delay(0.35, function()
        if BlurEffect then pcall(function() BlurEffect:Destroy() end) end
        if ScreenGui then ScreenGui:Destroy() end
    end)
end
FluentMorph.Unload = FluentMorph.Destroy

end -- /library

----------------------------------------------------------------------
--                             DEMO                                  --
----------------------------------------------------------------------

-- Build the UI immediately (startup glow disabled)
do
    local Window = FluentMorph:CreateWindow({
        Title             = "Royx Hub | Premium",
        SubTitle          = "FluentMorph Mutation",
        TitleFont         = "Bold",
        TitleSize         = 18,
        Theme             = "DeepDark",
        AcrylicIntensity  = 0.55,
        BlurIntensity     = 18,
        NeonBorder        = true,
        AutoScale         = true,
        Size              = UDim2.fromOffset(580, 470),
        MinimizeKey       = Enum.KeyCode.LeftControl,
        ToggleAvatarId    = "rbxassetid://99153110613948",
    })

    local Main     = Window:AddTab({ Title = "Main"     })
    local Player   = Window:AddTab({ Title = "Player"   })
    local Visuals  = Window:AddTab({ Title = "Visuals"  })
    local Settings = Window:AddTab({ Title = "Settings" })

    Main:AddParagraph({
        Title   = "<font color='#60a5fa'>Welcome</font> to Royx Hub",
        Content = "Premium Fluent UI với <b>Dynamic Font</b>, Acrylic 2.0 và Reveal Highlight.",
    })
    Main:AddButton({
        Title    = "Auto Farm",
        Callback = function() FluentMorph:Notify({ Title = "Auto Farm", Content = "Đã bật chế độ tự động." }) end,
    })
    Main:AddToggle("AutoFarm", { Title = "Enable Auto Farm", Default = false })
    Main:AddSlider("FarmSpeed", { Title = "Farm Speed", Min = 1, Max = 100, Default = 25, Suffix = "%" })
    Main:AddDropdown("FarmMode", {
        Title = "Mode", Values = { "Safe", "Balanced", "Aggressive" }, Default = "Balanced",
    })

    Player:AddSection("Movement")
    Player:AddSlider("WalkSpeed", {
        Title = "WalkSpeed", Min = 16, Max = 200, Default = 16,
        Callback = function(v)
            local char = game.Players.LocalPlayer.Character
            if char and char:FindFirstChildOfClass("Humanoid") then
                char:FindFirstChildOfClass("Humanoid").WalkSpeed = v
            end
        end,
    })
    Player:AddSlider("JumpPower", {
        Title = "JumpPower", Min = 50, Max = 500, Default = 50,
        Callback = function(v)
            local char = game.Players.LocalPlayer.Character
            if char and char:FindFirstChildOfClass("Humanoid") then
                char:FindFirstChildOfClass("Humanoid").JumpPower = v
            end
        end,
    })
    Player:AddKeybind("ResetKey", {
        Title = "Reset Character", Default = Enum.KeyCode.R,
        Callback = function()
            local char = game.Players.LocalPlayer.Character
            if char then char:BreakJoints() end
        end,
    })

    Visuals:AddSection("Theme")
    Visuals:AddColorpicker("AccentColor", {
        Title = "Accent", Default = Color3.fromRGB(96, 165, 250),
        Callback = function(c)
            Window.Theme.Accent = c
            FluentMorph:Notify({ Title = "Theme", Content = "Accent updated." })
        end,
    })
    Visuals:AddDropdown("ThemeSwap", {
        Title = "Theme", Values = FluentMorph.Themes, Default = "DeepDark",
        Callback = function(v) FluentMorph:Notify({ Title = "Theme", Content = "Đã chọn: " .. v }) end,
    })
    Visuals:AddInput("Nickname", {
        Title = "Nickname", Placeholder = "Nhập tên hiển thị...",
        Callback = function(text, enter)
            if enter then FluentMorph:Notify({ Title = "Nickname", Content = "Đã lưu: " .. text }) end
        end,
    })

    Settings:AddSection("Configuration")
    Settings:AddButton({
        Title = "Show Dialog",
        Callback = function()
            Window:Dialog({
                Title = "Xác nhận", Content = "Bạn có chắc muốn đóng UI?",
                Buttons = {
                    { Title = "Hủy" },
                    { Title = "Đóng", Callback = function() FluentMorph:Destroy() end },
                },
            })
        end,
    })
    Settings:AddButton({ Title = "Unload UI", Callback = function() FluentMorph:Destroy() end })

    -- Sharp success toast (bottom-right, 3s)
    FluentMorph.SuccessToast("Thành công", 3)
end
