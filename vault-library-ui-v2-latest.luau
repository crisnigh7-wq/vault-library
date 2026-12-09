-- Vault Drawing UI. Loading this file returns a builder and creates no drawings.
local Vault = {}

function Vault.CreateWindow(options)
    options = options or {}
    local Input = game:GetService("UserInputService")
    local RunService = game:GetService("RunService")
    local ContextActionService = game:GetService("ContextActionService")
    local V, RGB = Vector2.new, Color3.fromRGB
    local DEFAULT_PALETTE = {
        background = RGB(20, 22, 25),
        sidebar = RGB(16, 18, 21),
        footer = RGB(17, 19, 23),
        card = RGB(24, 26, 31),
        border = RGB(36, 39, 47),
        seam = RGB(31, 34, 41),
        control = RGB(19, 21, 25),
        button = RGB(34, 37, 44),
        hover = RGB(41, 45, 53),
        controlBorder = RGB(45, 49, 58),
        gold = RGB(235, 182, 42),
        bright = RGB(255, 212, 74),
        selection = RGB(45, 39, 22),
        white = RGB(240, 242, 246),
        label = RGB(192, 197, 206),
        muted = RGB(108, 114, 126),
        off = RGB(75, 82, 94),
        track = RGB(42, 46, 54),
        popup = RGB(21, 23, 28),
        badge = RGB(28, 31, 37),
    }
    local C = DEFAULT_PALETTE

    -- Preset order is stable because saved configs store the dropdown index.
    local firstImportedPreset = 37
    local presets = {
        {"Vault Gold", 0xEBB62A},
        {"Amber", 0xFF9F2D},
        {"Copper", 0xDB885C},
        {"Ember", 0xFF7045},
        {"Coral", 0xFF8079},
        {"Crimson", 0xEF535F},
        {"Ruby", 0xDC4C7A},
        {"Rose", 0xF779A7},
        {"Peony", 0xED91D3},
        {"Fuchsia", 0xEE6BE2},
        {"Orchid", 0xCF82F6},
        {"Amethyst", 0xAB82F9},
        {"Lavender", 0xB9A5FF},
        {"Indigo", 0x8289FF},
        {"Cobalt", 0x6489FF},
        {"Sapphire", 0x53A1FF},
        {"Arctic", 0x89C6FF},
        {"Glacier", 0x70D8FB},
        {"Cyan", 0x42D9EF},
        {"Turquoise", 0x3FE5D3},
        {"Lagoon", 0x42C2B9},
        {"Jade", 0x4BD5A7},
        {"Emerald", 0x51D789},
        {"Mint", 0x8CE9B8},
        {"Fern", 0x8DCC79},
        {"Lime", 0xAEDF54},
        {"Chartreuse", 0xC8DE5F},
        {"Citrine", 0xE9D550},
        {"Sandstone", 0xD9B985},
        {"Mocha", 0xBC9A83},
        {"Slate", 0x91A6BD},
        {"Silver", 0xBBC4CF},
        {"Porcelain", 0x326EA8, true},
        {"Paper Rose", 0xA33761, true},
        {"Morning Moss", 0x3C754A, true},
        {"Warm Linen", 0x8A561F, true},
        -- Presets imported from the supplied Vault library.
        {"Purple (default)", 0xEB9DFF, false, 0x0F0F14},
        {"Amethyst (Library)", 0xAA5AFF, false, 0x100C16},
        {"Lavender (Library)", 0xB9A0FF, false, 0x121018},
        {"Vaporwave", 0xFF6EDC, false, 0x140C1A},
        {"Synthwave", 0xFF3C78, false, 0x120A1C},
        {"Midnight", 0x5AA0FF, false, 0x0C0E16},
        {"Deep Sea", 0x3C78FF, false, 0x080C18},
        {"Ocean", 0x28C8DC, false, 0x0A1216},
        {"Arctic (Library)", 0x96DCFF, false, 0x101418},
        {"Nord", 0x88C0D0, false, 0x12161E},
        {"Crimson (Library)", 0xDC2846, false, 0x140C0E},
        {"Blood Moon", 0xC81E1E, false, 0x120A0A},
        {"Ember (Library)", 0xFF5A28, false, 0x120A08},
        {"Sunset", 0xFF8C32, false, 0x16100C},
        {"Rose Gold", 0xFFA096, false, 0x161010},
        {"Emerald (Library)", 0x3CDC82, false, 0x0C1410},
        {"Forest", 0x6EC85A, false, 0x0C120C},
        {"Matrix", 0x28FF5A, false, 0x080E08},
        {"Toxic", 0xAAFF28, false, 0x0E120A},
        {"Mint (Library)", 0x78FFC8, false, 0x0C1412},
        {"Cyberpunk", 0xFF3CC8, false, 0x120A16},
        {"Hot Pink", 0xFF46A0, false, 0x160A12},
        {"Bubblegum", 0xFF82C8, false, 0x181016},
        {"Gold", 0xFFD250, false, 0x14120A},
        {"Honey", 0xFFBE5A, false, 0x16120C},
        {"Aqua", 0x46E6F0, false, 0x0A1214},
        {"Cyan Glow", 0x5AE6E6, false, 0x0A1014},
        {"Steel", 0x8CA0BE, false, 0x101216},
        {"Monochrome", 0xE6E6E6, false, 0x101012},
        {"Dracula", 0xBD93F9, false, 0x16141E},
    }

    local surfaceShades = {
        background = 20, sidebar = 14, footer = 16, card = 28,
        border = 52, seam = 43, control = 18, button = 38, hover = 51,
        controlBorder = 60, track = 54, popup = 23, badge = 32,
    }

    local function unpackColor(hex)
        return RGB(bit32.rshift(hex, 16), bit32.band(bit32.rshift(hex, 8), 255), bit32.band(hex, 255))
    end

    local function createPalette(preset)
        local accent = unpackColor(preset[2])
        local light = preset[3]
        local palette = {}
        for key, shade in pairs(surfaceShades) do
            if light then shade = 255 - math.floor(shade / 2) end
            palette[key] = RGB(shade, shade, shade):Lerp(accent, light and 0.11 or 0.16)
        end
        palette.gold = accent
        palette.bright = accent:Lerp(light and RGB(0, 0, 0) or RGB(255, 255, 255), light and 0.18 or 0.22)
        palette.white = RGB(light and 23 or 246, light and 23 or 246, light and 23 or 246):Lerp(accent, 0.08)
        palette.label = palette.white:Lerp(palette.background, 0.19)
        palette.muted = palette.white:Lerp(palette.background, 0.40)
        palette.off = palette.track:Lerp(palette.white, 0.28)
        palette.selection = palette.popup:Lerp(accent, 0.24)
        if preset[4] then
            local rgb = preset[4]
            local r, g, b = bit32.rshift(rgb, 16), bit32.band(bit32.rshift(rgb, 8), 255), bit32.band(rgb, 255)
            local function shade(m)
                return RGB(r * m, g * m, b * m)
            end
            palette.background = RGB(r, g, b)
            palette.sidebar, palette.footer = palette.background, palette.background
            palette.control, palette.popup, palette.badge = shade(1.35), shade(1.35), shade(1.35)
            palette.card = shade(1.95)
            palette.border = RGB(math.max(r - 6, 0), math.max(g - 6, 0), math.max(b - 6, 0))
            palette.seam, palette.controlBorder = shade(1.75), shade(1.75)
            palette.button, palette.track = shade(2.15), shade(2.15)
            palette.hover = shade(2.7)
            palette.white = RGB(220, 220, 225)
            palette.label = palette.white
            palette.outline = RGB(0, 0, 0)
            palette.selection = palette.popup:Lerp(accent, 0.24)
        end
        return palette
    end

    local themeNames, palettes = {}, {}
    for index, preset in ipairs(presets) do
        themeNames[index] = preset[1]
        palettes[index] = index == 1 and DEFAULT_PALETTE or createPalette(preset)
    end

    -- Keep config IDs stable while showing the imported presets first.
    local themeOrder, themePositions = {}, {}
    for displayIndex = 1, #presets do
        local presetIndex = (displayIndex + firstImportedPreset - 2) % #presets + 1
        themeOrder[displayIndex] = presetIndex
        themePositions[presetIndex] = displayIndex
    end


    local WIDTH, HEIGHT = 940, 670
    local origin, offset, mouse = V(0, 0), V(0, 0), V(0, 0)
    local scale = 1
    local pools, used, hitRegions, connections = {}, {}, {}, {}
    local rowOpacity = 1
    local windowScope = {}
    local drawingScope = windowScope
    local scopedPools = {}
    local order, logoPng = 0, options.LogoPng
    local tabs, controls, callbacks = {}, {}, {}
    local selectedTab = 1
    local mounted, destroyed, visible = false, false, true
    local popup, picker, capture, listening, typing
    local menuKey = "Insert"
    local pressedMenuKey
    -- FreeMouse: while the menu is visible, unlock + show the cursor so you can click the panel
    -- in FPS / mouse-locked games WITHOUT pressing Esc or Tab. Restored when the menu hides or
    -- the window is destroyed. Disable per-window with CreateWindow{ FreeMouse = false }.
    local freeMouse = options.FreeMouse ~= false
    local savedMouseBehavior, savedMouseIcon, mouseFreed
    local themeIndex = table.find(themeNames, "Crimson") or 1
    local window = {}
    local function draw(kind, color, opacity)
        local byType = scopedPools[drawingScope]
        if not byType then
            byType = {}
            scopedPools[drawingScope] = byType
        end
        local pool = byType[kind]
        if not pool then
            pool = {}
            byType[kind] = pool
            table.insert(pools, pool)
        end
        local index = (used[pool] or 0) + 1
        used[pool] = index
        local object = pool[index]
        if not object then
            object = Drawing.new(kind)
            if kind == "Image" then object.Data = logoPng end
            pool[index] = object
        end
        order += 1
        object.ZIndex = order
        object.Color = color
        object.Transparency = (opacity or 1) * rowOpacity
        return object
    end

    local function screen(x, y)
        return origin + V(x, y) * scale
    end

    local function square(x, y, w, h, color, alpha)
        if w <= 0 or h <= 0 then return end
        local object = draw("Square", color, alpha)
        object.Filled = true
        object.Position = screen(x, y)
        object.Size = V(w, h) * scale
    end

    local function circle(x, y, radius, color, alpha, stroke)
        local object = draw("Circle", color, alpha)
        object.Position = screen(x, y)
        object.Radius = radius * scale
        object.Filled = stroke == nil
        object.Thickness = (stroke or 1) * scale
    end

    local function line(x1, y1, x2, y2, color, width, alpha)
        local object = draw("Line", color, alpha)
        object.From = screen(x1, y1)
        object.To = screen(x2, y2)
        object.Thickness = (width or 1) * scale
    end

    local function triangle(a, b, c, color, alpha)
        local object = draw("Triangle", color, alpha)
        object.PointA = screen(a.X, a.Y)
        object.PointB = screen(b.X, b.Y)
        object.PointC = screen(c.X, c.Y)
        object.Filled = true
    end

    local function rounded(x, y, w, h, r, color)
        square(x + r, y, w - 2 * r, h, color)
        square(x, y + r, r, h - 2 * r, color)
        square(x + w - r, y + r, r, h - 2 * r, color)
        circle(x + r, y + r, r, color)
        circle(x + w - r, y + r, r, color)
        circle(x + r, y + h - r, r, color)
        circle(x + w - r, y + h - r, r, color)
    end

    local function panel(x, y, w, h, radius, fill, border)
        rounded(x, y, w, h, radius, border)
        rounded(x + 1, y + 1, w - 2, h - 2, radius - 1, fill)
    end

    local function label(value, x, y, size, color, align)
        local object = draw("Text", color)
        object.Text = value
        object.Size = size * scale
        object.Font = Drawing.Fonts and Drawing.Fonts.UI or 0
        object.Center = false
        object.Outline = C.outline ~= nil
        if C.outline then object.OutlineColor = C.outline end
        local width = object.TextBounds.X / scale
        local adjustment = align == "right" and width or align == "center" and width / 2 or 0
        local textPosition = screen(x - adjustment, y)
        object.Position = V(math.round(textPosition.X), math.round(textPosition.Y))
        return width
    end

    local function path(points, color, width, alpha, closed)
        for index = 2, #points do
            local a, b = points[index - 1], points[index]
            line(a.X, a.Y, b.X, b.Y, color, width, alpha)
        end
        if closed then
            local a, b = points[#points], points[1]
            line(a.X, a.Y, b.X, b.Y, color, width, alpha)
        end
    end

    local function curve(a, b, c, color, width, alpha)
        local points = {}
        for index = 0, 8 do
            local t = index / 8
            table.insert(points, a:Lerp(b, t):Lerp(b:Lerp(c, t), t))
        end
        path(points, color, width, alpha)
    end

    local function icon(kind, x, y, color, size, alpha)
        local function point(dx, dy)
            return V(x + dx * size, y + dy * size)
        end
        local width = 1.6 * math.min(size, 1.3)
        if kind == 1 then
            circle(x, y, 8.5 * size, color, alpha, width)
            circle(x, y, 2 * size, color, alpha)
            for _, direction in ipairs({V(1, 0), V(-1, 0), V(0, 1), V(0, -1)}) do
                path({point(direction.X * 4, direction.Y * 4), point(direction.X * 11, direction.Y * 11)}, color, width, alpha)
            end
        elseif kind == 2 then
            curve(point(-10.5, 0), point(0, -9), point(10.5, 0), color, width, alpha)
            curve(point(-10.5, 0), point(0, 9), point(10.5, 0), color, width, alpha)
            circle(x, y, 3.6 * size, color, alpha, width)
            circle(x, y, 1.3 * size, color, alpha)
        elseif kind == 3 then
            path({point(-7.5, -7.5), point(7.5, -7.5), point(7.5, 0.5), point(0, 9.5), point(-7.5, 0.5)}, color, width, alpha, true)
        elseif kind == 4 then
            local top, right, left = point(0, -8.5), point(8, -4.5), point(-8, -4.5)
            local bottom, center = point(0, 8.5), point(0, 0)
            path({top, right, point(8, 4.5), bottom, point(-8, 4.5), left}, color, width, alpha, true)
            path({left, center, right}, color, width, alpha)
            path({center, bottom}, color, width, alpha)
        elseif kind == "toolbox" then
            path({point(-9, -3), point(9, -3), point(9, 7), point(-9, 7)}, color, width, alpha, true)
            path({point(-4, -3), point(-4, -7), point(4, -7), point(4, -3)}, color, width, alpha)
            path({point(-9, 1), point(9, 1)}, color, width, alpha)
            path({point(-2, 1), point(-2, 3), point(2, 3), point(2, 1)}, color, width, alpha)
        elseif kind == "sprout" then
            path({point(0, 8), point(0, -1)}, color, width, alpha)
            curve(point(0, 0), point(-9, 0), point(-9, -7), color, width, alpha)
            curve(point(-9, -7), point(0, -7), point(0, 0), color, width, alpha)
            curve(point(0, 0), point(9, 0), point(9, -8), color, width, alpha)
            curve(point(9, -8), point(0, -8), point(0, 0), color, width, alpha)
            path({point(-6, 8), point(6, 8)}, color, width, alpha)
        elseif kind == "keyboard" then
            path({point(-11, -6), point(11, -6), point(11, 6), point(-11, 6)}, color, width, alpha, true)
            for column = 0, 3 do
                local key = point(-7 + column * 4.5, -2)
                circle(key.X, key.Y, 0.8 * size, color, alpha)
            end
            path({point(-6, 2), point(6, 2)}, color, width, alpha)
        else
            for _, control in ipairs({{-4, -3}, {4, 3.5}}) do
                local dy, dx = control[1], control[2]
                path({point(-8.5, dy), point(8.5, dy)}, color, width, alpha)
                local knob = point(dx, dy)
                circle(knob.X, knob.Y, 2.5 * size, C.sidebar)
                circle(knob.X, knob.Y, 2.5 * size, color, alpha, width)
            end
        end
    end

    local function drawCardIcon(kind, x, y)
        if kind == "aim" or kind == "eye" then
            icon(kind == "aim" and 1 or 2, x, y, C.gold, 2.1, 30 / 255)
        elseif kind == "bolt" then
            local a, b, c = V(x + 3, y - 20), V(x - 13, y + 2), V(x - 2, y + 2)
            local d, e, f = V(x - 5, y + 21), V(x + 14, y - 3), V(x + 2, y - 3)
            triangle(a, b, f, C.gold, 22 / 255)
            triangle(b, c, f, C.gold, 22 / 255)
            triangle(c, e, f, C.gold, 22 / 255)
            triangle(c, d, e, C.gold, 22 / 255)
        else
            for row = -1, 1 do
                local cy = y + row * 9
                path({V(x, cy - 9), V(x + 18, cy), V(x, cy + 9), V(x - 18, cy)}, C.gold, 2.2, 30 / 255, true)
            end
        end
    end

    local function hit(x, y, w, h)
        return mouse.X >= x and mouse.X < x + w and mouse.Y >= y and mouse.Y < y + h
    end

    local function region(x, y, w, h, action, inPopup)
        table.insert(hitRegions, {x = x, y = y, w = w, h = h, action = action, inPopup = inPopup})
    end


    local function copy(value)
        return type(value) == "table" and table.clone(value) or value
    end

    local function validKey(value)
        if type(value) ~= "string" or value == "" or value == "Escape" or value == "Unknown" then
            return false
        end
        local ok, item = pcall(function() return Enum.KeyCode[value] end)
        return ok and item ~= nil
    end

    local function normalize(control, value)
        local kind = control.Kind
        if kind == "toggle" then
            if type(value) == "boolean" then return value end
        elseif kind == "slider" then
            if type(value) == "number" and value == value and math.abs(value) < math.huge then
                local stepped = control.Min + math.round((value - control.Min) / control.Step) * control.Step
                if value >= control.Max then return control.Max end
                return math.clamp(stepped, control.Min, control.Max)
            end
        elseif kind == "dropdown" or kind == "theme" then
            if table.find(control.Choices, value) then return value end
        elseif kind == "input" then
            if type(value) == "string" then return (value:gsub("[%c]", ""):sub(1, 32)) end
        elseif kind == "color" then
            if type(value) == "string" then
                local hex = value:gsub("^#", "")
                if #hex == 6 and hex:match("^%x+$") then return hex:upper() end
            end
        elseif kind == "keybind" and type(value) == "table" then
            if (value.Mode == "Toggle" or value.Mode == "Hold" or value.Mode == "Always")
                and (value.Key == "" or validKey(value.Key)) then
                return {Key = value.Key, Mode = value.Mode, Toggled = value.Toggled == true}
            end
        end
    end

    local function active(control)
        local value = control.Value
        return value.Mode == "Always" or (value.Mode == "Hold" and control.Held == true)
            or (value.Mode == "Toggle" and value.Toggled)
    end

    local pendingChanges = {}
    local function invoke(callback, ...)
        if not callback then return end
        local ok, message = pcall(callback, ...)
        if not ok then warn("Vault callback: " .. tostring(message)) end
    end

    local function emit(control)
        if control.Kind == "keybind" then
            invoke(control.Callback, active(control), copy(control.Value))
        else
            invoke(control.Callback, copy(control.Value))
        end
    end

    local function set(control, value, silent)
        local normalized = normalize(control, value)
        if normalized == nil then return false end
        local old = control.Value
        if type(normalized) == "table" and old then
            if normalized.Key == old.Key and normalized.Mode == old.Mode and normalized.Toggled == old.Toggled then
                return true
            end
            if normalized.Key ~= old.Key or normalized.Mode ~= old.Mode then control.Held = false end
        elseif normalized == old then
            return true
        end
        control.Value = normalized
        if control.Kind == "theme" then themeIndex = table.find(themeNames, normalized) or 1 end
        if not silent then pendingChanges[control] = true end
        return true
    end

    local function addControl(card, kind, settings)
        settings = settings or {}
        local control = {Kind = kind, Name = settings.Name or settings.Id or kind, Id = settings.Id,
            Callback = settings.Callback, Persist = settings.Persist ~= false, EmptyText = settings.EmptyText}
        if kind ~= "button" and kind ~= "menukey" then
            assert(type(control.Id) == "string" and control.Id ~= "", "Vault controls require an Id")
            assert(not controls[control.Id], "Duplicate Vault control Id: " .. control.Id)
        end
        local default = settings.Default
        if kind == "toggle" and default == nil then default = false end
        if kind == "slider" then
            control.Min, control.Max = settings.Min or 0, settings.Max or 100
            control.Step, control.Format = settings.Step or 1, settings.Format
            assert(control.Max > control.Min and control.Step > 0, "Invalid slider range or step")
            if default == nil then default = control.Min end
        elseif kind == "dropdown" then
            control.Choices = table.clone(settings.Items or {})
            if default == nil then default = control.Choices[1] or "" end
        elseif kind == "theme" then
            control.Choices = {}
            for _, index in ipairs(themeOrder) do table.insert(control.Choices, themeNames[index]) end
            default = default or themeNames[themeIndex]
        elseif kind == "keybind" then
            default = default or {Key = "", Mode = "Toggle"}
        elseif kind == "color" then
            default = default or "FFFFFF"
        elseif kind == "input" then
            default = default or ""
        end
        if kind ~= "button" and kind ~= "menukey" then
            if kind == "dropdown" and #control.Choices == 0 then
                control.Value = ""
            else
                assert(set(control, default, true), "Invalid default for " .. control.Id)
            end
            controls[control.Id] = control
        end
        function control:Get()
            return copy(self.Value)
        end
        function control:Set(value)
            return set(self, value)
        end
        function control:IsActive()
            return self.Kind == "keybind" and active(self) or false
        end
        function control:SetItems(items)
            assert(self.Kind == "dropdown", "SetItems is for dropdowns")
            self.Choices = table.clone(items)
            if not table.find(self.Choices, self.Value) then
                if #self.Choices == 0 then
                    self.Value = ""
                else
                    set(self, self.Choices[1])
                end
            end
        end
        table.insert(card.Controls, control)
        return control
    end

    function window:AddTab(name, configuration)
        configuration = configuration or {}
        local tab = {Name = name, Icon = configuration.Icon or 4, Cards = {}, Scroll = 0, ScrollTarget = 0}
        function tab:AddCard(title, layout)
            layout = layout or {}
            local card = {Title = title, Controls = {}, Icon = layout.Icon, X = layout.X, Y = layout.Y,
                Width = layout.Width, Height = layout.Height}
            local builders = {
                AddToggle = "toggle", AddSlider = "slider", AddDropdown = "dropdown",
                AddKeybind = "keybind", AddColorPicker = "color", AddThemePreset = "theme",
                AddInput = "input", AddButton = "button", AddMenuKey = "menukey",
            }
            for method, kind in pairs(builders) do
                card[method] = function(self, settings) return addControl(self, kind, settings) end
            end
            table.insert(self.Cards, card)
            return card
        end
        table.insert(tabs, tab)
        return tab
    end

    function window:Get(id)
        local control = controls[id]
        if control then return control:Get() end
    end
    function window:Set(id, value)
        return controls[id] and controls[id]:Set(value) or false
    end
    function window:OnFrame(callback)
        table.insert(callbacks, callback)
        return function()
            local index = table.find(callbacks, callback)
            if index then table.remove(callbacks, index) end
        end
    end
    function window:SetMenuKey(key)
        if not validKey(key) then return false end
        menuKey = key
        return true
    end
    function window:GetMenuKey()
        return menuKey
    end

    if options.MenuKey then assert(window:SetMenuKey(options.MenuKey), "Invalid menu key") end

    local folder = options.ConfigFolder or "vault-modern-ui-configs"
    assert(folder:match("^[%w_%-]+$"), "ConfigFolder must be a workspace folder name")
    local configPath = folder .. "/library-profiles.json"
    local canPersist = type(isfile) == "function" and type(readfile) == "function" and type(writefile) == "function"
    local profiles = {}
    local storageError
    local function readProfiles()
        if not canPersist then return profiles end
        local ok, value = pcall(function()
            if not isfile(configPath) then return {} end
            return game:GetService("HttpService"):JSONDecode(readfile(configPath))
        end)
        if not ok or type(value) ~= "table" then return nil, "Could not read saved configs." end
        return value
    end
    local function writeProfiles(updated)
        if canPersist then
            local ok = pcall(function()
                writefile(configPath, game:GetService("HttpService"):JSONEncode(updated))
            end)
            if not ok then return false, "Could not write saved configs." end
        end
        profiles = updated
        return true
    end
    -- Read old Vault files only until the new profile store exists.
    function window:ImportLegacyProfiles(paths, convert)
        if not canPersist then return true end
        local ok, result = pcall(function()
            if isfile(configPath) then return {} end
            local http = game:GetService("HttpService")
            for _, path in ipairs(paths) do
                if isfile(path) then
                    local entries = http:JSONDecode(readfile(path))
                    assert(type(entries) == "table", "Invalid legacy configs")
                    local imported = {}
                    for index, entry in ipairs(entries) do
                        if type(entry) == "table" then
                            local name = entry.name
                            if type(name) ~= "string" or #name > 32 or not name:match("^[%w _%-]*%w[%w _%-]*$") then
                                name = "Config " .. index
                            end
                            local base, suffix = name, 2
                            while imported[name] do
                                local postfix = "-" .. suffix
                                name = base:sub(1, 32 - #postfix) .. postfix
                                suffix += 1
                            end
                            local snapshot = convert(type(entry.settings) == "table" and entry.settings or entry)
                            if snapshot then imported[name] = snapshot end
                        end
                    end
                    return imported
                end
            end
            return {}
        end)
        if not ok then return false, "Could not import older Vault configs." end
        if next(result) then return writeProfiles(result) end
        return true
    end

    function window:ConvertLegacyValues(settings)
        local snapshot = {MenuKey = settings.menu_key, Controls = {}}
        for id, control in pairs(controls) do
            local value = settings[id]
            if type(value) == "number" and control.Kind == "theme" then
                value = themeNames[value]
            elseif type(value) == "number" and control.Kind == "dropdown" then
                value = control.Choices[value]
            end
            if control.Persist and value ~= nil then
                snapshot.Controls[id] = normalize(control, value)
            end
        end
        return snapshot
    end

    function window:ListConfigs()
        local data, message = readProfiles()
        local list = {}
        if data then
            for name, item in pairs(data) do
                if type(name) == "string" and type(item) == "table" then table.insert(list, name) end
            end
            table.sort(list)
        end
        return list, message
    end
    function window:Snapshot()
        local result = {MenuKey = menuKey, Controls = {}}
        for id, control in pairs(controls) do
            if control.Persist then result.Controls[id] = control:Get() end
        end
        return result
    end
    function window:Apply(snapshot)
        if type(snapshot) ~= "table" or type(snapshot.Controls) ~= "table" then return false end
        if snapshot.MenuKey then self:SetMenuKey(snapshot.MenuKey) end
        for id, value in pairs(snapshot.Controls) do
            local control = controls[id]
            if control and control.Persist then
                if control.Held then
                    control.Held = false
                    pendingChanges[control] = true
                end
                set(control, value)
            end
        end
        return true
    end
    function window:SaveConfig(name)
        if type(name) ~= "string" or #name > 32 or not name:match("^[%w _%-]*%w[%w _%-]*$") then
            return false, "Enter a valid config name."
        end
        local data, message = readProfiles()
        if not data then return false, message end
        data = table.clone(data)
        data[name] = self:Snapshot()
        return writeProfiles(data)
    end
    function window:LoadConfig(name)
        local data, message = readProfiles()
        if not data then return false, message end
        if type(name) ~= "string" or not self:Apply(data[name]) then return false, "Config not found or invalid." end
        return true
    end
    function window:DeleteConfig(name)
        local data, message = readProfiles()
        if not data then return false, message end
        if type(name) ~= "string" or not data[name] then return false, "Select a saved config." end
        data = table.clone(data)
        data[name] = nil
        return writeProfiles(data)
    end
    function window:SetStatus(message)
        storageError = message
    end

    local function button(title, x, y, w, h, action, modal)
        panel(x, y, w, h, 5, hit(x, y, w, h) and C.hover or C.button, C.controlBorder)
        label(title, x + w / 2, y + (h - 16) / 2, 15, C.label, "center")
        region(x, y, w, h, action, modal)
    end

    local function chooser(control, items, value, x, y, w, update)
        panel(x, y, w, 32, 5, C.control, C.controlBorder)
        label(value == "" and (control.EmptyText or "Select...") or value, x + 10, y + 7, 15, C.white)
        label("v", x + w - 12, y + 7, 14, C.muted, "right")
        region(x, y, w, 32, function()
            if #items == 0 then return end
            popup = {Items = items, Item = value, X = x, Y = y, W = w, Update = update,
                Page = math.ceil((table.find(items, value) or 1) / 8), Theme = control.Kind == "theme"}
        end)
    end

    local function renderMenu()
        local menu = popup
        local count, size = #menu.Items, 8
        local pageCount = math.ceil(count / size)
        local height = math.min(count, size) * 26 + 8 + (pageCount > 1 and 34 or 0)
        local x, y, w = menu.X, menu.Y + 34, menu.W
        if y + height > HEIGHT - 38 then y = menu.Y - height - 3 end
        y = math.max(4, y)
        panel(x, y, w, height, 6, C.popup, C.controlBorder)
        local first = (menu.Page - 1) * size + 1
        for index = first, math.min(first + size - 1, count) do
            local item, row = menu.Items[index], y + 4 + (index - first) * 26
            if item == menu.Item or hit(x + 4, row, w - 8, 26) then
                rounded(x + 4, row, w - 8, 26, 4, C.selection)
            end
            if menu.Theme then circle(x + 14, row + 13, 4, palettes[table.find(themeNames, item)].gold) end
            label(item, x + (menu.Theme and 24 or 10), row + 5, 14, C.label)
            region(x + 4, row, w - 8, 26, function()
                popup = nil
                menu.Update(item)
            end, true)
        end
        if pageCount > 1 then
            local row = y + height - 31
            if menu.Page > 1 then
                button("Previous", x + 4, row, 65, 26, function() menu.Page -= 1 end, true)
            end
            label(string.format("%d / %d", menu.Page, pageCount), x + w / 2, row + 6, 12, C.label, "center")
            if menu.Page < pageCount then
                button("Next", x + w - 69, row, 65, 26, function() menu.Page += 1 end, true)
            end
        end
    end

    local function formatHex(color)
        return string.format("%02X%02X%02X",
            math.round(color.R * 255), math.round(color.G * 255), math.round(color.B * 255))
    end
    local function discardPicker() picker = nil end
    local function applyColor(control, _, hex) set(control, hex) end
    local pickerArea = {x = 204, y = 175, w = 282, h = 239}
    local hueX, hueW = 500, 20
    local channelX, channelWidth = 558, 170
    local gradientColumns, gradientRows = 28, 24
    local hueColors = {}
    for row = 0, gradientRows - 1 do
        hueColors[row + 1] = Color3.fromHSV(row / gradientRows, 1, 1)
    end

    local function adjustPicker()
        if not picker.drag then return end
        local area = pickerArea
        if picker.drag == "gradient" then
            picker.s = math.clamp((mouse.X - area.x) / area.w, 0, 1)
            picker.v = 1 - math.clamp((mouse.Y - area.y) / area.h, 0, 1)
        elseif picker.drag == "hue" then
            picker.h = math.clamp((mouse.Y - area.y) / area.h, 0, 0.999999)
        else
            local color = Color3.fromHSV(picker.h, picker.s, picker.v)
            local channels = {color.R, color.G, color.B}
            channels[picker.drag] = math.round(math.clamp((mouse.X - channelX) / channelWidth, 0, 1) * 255) / 255
            local h, saturation, value = Color3.new(channels[1], channels[2], channels[3]):ToHSV()
            if saturation > 0 then picker.h = h end
            picker.s, picker.v = saturation, value
        end
    end

    local function pickerRegion(x, y, w, h, control)
        region(x, y, w, h, function()
            picker.drag = control
            adjustPicker()
        end, true)
    end

    local function renderPicker(group)
        local area = pickerArea
        adjustPicker()
        local current = Color3.fromHSV(picker.h, picker.s, picker.v)
        panel(184, 116, 572, 391, 10, C.popup, C.controlBorder)
        label(picker.title, 204, 133, 17, C.white)

        -- Drawing squares approximate the HSV gradient in the popup.
        local cellW, cellH = area.w / gradientColumns, area.h / gradientRows
        if picker.gradientHue ~= picker.h then
            picker.gradientHue = picker.h
            picker.gradient = {}
            for row = 0, gradientRows - 1 do
                for col = 0, gradientColumns - 1 do
                    table.insert(picker.gradient, Color3.fromHSV(picker.h,
                        col / (gradientColumns - 1), 1 - row / (gradientRows - 1)))
                end
            end
        end
        for row = 0, gradientRows - 1 do
            for col = 0, gradientColumns - 1 do
                square(area.x + col * cellW, area.y + row * cellH, cellW, cellH,
                    picker.gradient[row * gradientColumns + col + 1])
            end
            square(hueX, area.y + row * cellH, hueW, cellH, hueColors[row + 1])
        end
        local cursorX, cursorY = area.x + area.w * picker.s, area.y + area.h * (1 - picker.v)
        circle(cursorX, cursorY, 6, RGB(0, 0, 0), 1, 3)
        circle(cursorX, cursorY, 6, RGB(255, 255, 255), 1, 1)
        local hueY = area.y + area.h * picker.h
        line(hueX - 3, hueY, hueX + hueW + 3, hueY, RGB(0, 0, 0), 4)
        line(hueX - 3, hueY, hueX + hueW + 3, hueY, RGB(255, 255, 255), 2)
        pickerRegion(area.x, area.y, area.w, area.h, "gradient")
        pickerRegion(hueX - 3, area.y, hueW + 6, area.h, "hue")

        label("Current", 544, 174, 13, C.label)
        label("Previous", 649, 174, 13, C.label)
        rounded(544, 194, 81, 36, 5, current)
        rounded(649, 194, 81, 36, 5, picker.previous)
        label("#" .. formatHex(current), 544, 237, 14, C.white)

        local channels = {current.R, current.G, current.B}
        local captions = {"R", "G", "B"}
        for index, value in ipairs(channels) do
            local y = 282 + (index - 1) * 44
            label(captions[index], 544, y - 8, 14, C.label)
            label(tostring(math.round(value * 255)), 728, y - 18, 12.5, C.label, "right")
            for segment = 0, 23 do
                local rgb = table.clone(channels)
                rgb[index] = segment / 23
                square(channelX + segment * channelWidth / 24, y, channelWidth / 24, 8,
                    Color3.new(rgb[1], rgb[2], rgb[3]))
            end
            circle(channelX + value * channelWidth, y + 4, 5, RGB(255, 255, 255))
            pickerRegion(channelX - 5, y - 6, channelWidth + 10, 20, index)
        end

        local function action(title, x, callback, primary)
            panel(x, 449, 120, 34, 5, primary and C.selection or C.button,
                primary and C.gold or C.controlBorder)
            label(title, x + 60, 458, 15.5, primary and C.bright or C.label, "center")
            region(x, 449, 120, 34, callback, true)
        end
        action("Cancel", 480, discardPicker)
        action("Apply", 610, function()
            applyColor(group, nil, formatHex(current))
            discardPicker()
        end, true)
    end


    local function drawControl(control, x, y, w, dt)
        local kind, value = control.Kind, control.Value
        if kind == "button" then
            button(control.Name, x, y, w, 32, function() invoke(control.Callback) end)
        elseif kind == "toggle" then
            label(control.Name, x, y + 6, 15.5, C.label)
            local target = value and 1 or 0
            control.Animation = (control.Animation or target)
            control.Animation += (target - control.Animation) * math.min(1, dt * 14)
            local sx = x + w - 40
            rounded(sx, y + 4, 40, 20, 10, C.off:Lerp(C.gold, control.Animation))
            circle(sx + 10 + 20 * control.Animation, y + 14, 7.8, DEFAULT_PALETTE.white)
            region(x, y, w, 28, function() set(control, not control.Value) end)
        elseif kind == "slider" then
            label(control.Name, x, y, 15.5, C.label)
            local readout = control.Format and control.Format(value) or tostring(value)
            label(readout, x + w, y + 2, 13, C.bright, "right")
            square(x, y + 28, w, 2, C.track)
            local knobX = x + (value - control.Min) / (control.Max - control.Min) * w
            circle(knobX, y + 29, 9, C.bright, 55 / 255)
            circle(knobX, y + 29, 5.2, C.bright)
            region(x - 5, y + 20, w + 10, 18, function()
                capture = function()
                    local ratio = math.clamp((mouse.X - x) / w, 0, 1)
                    set(control, control.Min + (control.Max - control.Min) * ratio)
                end
                capture()
            end)
        elseif kind == "dropdown" or kind == "theme" then
            label(control.Name, x, y, 15.5, C.label)
            chooser(control, control.Choices, value, x, y + 21, w, function(item) set(control, item) end)
        elseif kind == "menukey" then
            local title = listening == control and "Press key (Esc cancels)" or (control.Name .. ": " .. menuKey)
            button(title, x, y, w, 32, function() listening = control end)
        elseif kind == "keybind" then
            label(control.Name .. (active(control) and " | Active" or ""), x, y, 15.5, C.label)
            local left = math.floor(w * 0.52)
            local title = listening == control and "Press key (Esc cancels)" or (value.Key == "" and "Unbound" or value.Key)
            button(title, x, y + 21, left - 6, 32, function() listening = control end)
            chooser(control, {"Toggle", "Hold", "Always"}, value.Mode, x + left, y + 21, w - left, function(mode)
                local state = control:Get()
                state.Mode = mode
                set(control, state)
            end)
        elseif kind == "input" then
            label(control.Name, x, y, 15.5, C.label)
            panel(x, y + 21, w, 32, 5, C.control, typing == control and C.gold or C.controlBorder)
            label(value .. (typing == control and "|" or ""), x + 10, y + 28, 15, C.white)
            region(x, y + 21, w, 32, function() typing = control end)
        elseif kind == "color" then
            label(control.Name, x, y + 7, 15.5, C.label)
            button("#" .. value, x + w - 103, y, 78, 32, function()
                typing = control
                control.Draft = ""
            end)
            if typing == control then label(control.Draft .. "|", x + w - 186, y + 7, 14, C.bright) end
            local color = unpackColor(tonumber(value, 16))
            rounded(x + w - 21, y + 5, 21, 22, 4, color)
            region(x + w - 23, y, 26, 32, function()
                local h, saturation, brightness = color:ToHSV()
                picker = {Control = control, title = control.Name, previous = color,
                    h = h, s = saturation, v = brightness}
            end)
        end
    end

    local function controlHeight(control)
        if control.Kind == "dropdown" or control.Kind == "theme" or
            control.Kind == "keybind" or control.Kind == "input" then return 63 end
        if control.Kind == "slider" then return 48 end
        return 39
    end

    local function cardHeight(card)
        local height = 55
        for _, control in ipairs(card.Controls) do height += controlHeight(control) end
        return math.max(card.Height or 264, height)
    end

    local function layoutCards(tab)
        local layout, bottom, rowY = {}, 629, 74
        for index = 1, #tab.Cards, 2 do
            local rowHeight = 0
            for column = 0, 1 do
                local card = tab.Cards[index + column]
                if card then
                    local height = cardHeight(card)
                    local y = card.Y or rowY
                    layout[index + column] = {X = card.X or (92 + column * 422), Y = y, Height = height}
                    rowHeight = math.max(rowHeight, y + height - rowY)
                    bottom = math.max(bottom, y + height)
                end
            end
            rowY += rowHeight + 16
        end
        return layout, bottom
    end

    local function drawCard(card, layout, scroll, dt)
        local x, y, w, h = layout.X, layout.Y - scroll, card.Width or 406, layout.Height
        if y >= 629 or y + h <= 69 then return end
        local top, bottom = math.max(69, y), math.min(629, y + h)
        if bottom - top < 4 then return end
        drawingScope = card
        panel(x, top, w, bottom - top, math.min(10, (bottom - top) / 2), C.card, C.border)
        if y >= 69 then
            rounded(x + 20, y + 18, 3, 15, 1.5, C.gold)
            label(card.Title, x + 30, y + 17, 15, C.white)
            if card.Icon then drawCardIcon(card.Icon, x + w - 24, y + 24) end
        end
        local row = y + 46
        for _, control in ipairs(card.Controls) do
            local height = controlHeight(control)
            if row >= 69 and row + height <= 629 then
                local clearance = math.min(row - 69, 629 - row - height)
                rowOpacity = math.clamp(clearance / 16, 0, 1)
                if rowOpacity > 0 then
                    drawingScope = control
                    drawControl(control, x + 20, row, w - 40, dt)
                end
                rowOpacity = 1
            end
            row += height
        end
        drawingScope = windowScope
    end

    local function drawScrollbar(tab, bottom)
        local limit = bottom - 629
        if limit <= 0 then return end
        local x, y, height = 928, 76, 546
        local thumbHeight = math.max(34, height * 560 / (limit + 560))
        local travel = height - thumbHeight
        rounded(x, y, 5, height, 2.5, C.track)
        rounded(x, y + travel * tab.Scroll / limit, 5, thumbHeight, 2.5, C.bright)
        region(x - 4, y, 13, height, function()
            capture = function()
                local ratio = math.clamp((mouse.Y - y - thumbHeight / 2) / travel, 0, 1)
                tab.Scroll = ratio * limit
                tab.ScrollTarget = tab.Scroll
            end
            capture()
        end)
    end

    local fps = 60
    local function render(dt)
        if destroyed then return end
        table.clear(used)
        table.clear(hitRegions)
        order = 0
        local camera = workspace.CurrentCamera
        if visible and camera then
            if freeMouse then
                -- this runs inside RenderStepped (after the camera's lock), so it wins each frame
                if not mouseFreed then
                    savedMouseBehavior = Input.MouseBehavior
                    savedMouseIcon = Input.MouseIconEnabled
                    mouseFreed = true
                end
                if Input.MouseBehavior ~= Enum.MouseBehavior.Default then
                    pcall(function() Input.MouseBehavior = Enum.MouseBehavior.Default end)
                end
                if not Input.MouseIconEnabled then
                    pcall(function() Input.MouseIconEnabled = true end)
                end
            end
            local viewport = camera.ViewportSize
            scale = math.max(0.01, math.min(1, viewport.X / (WIDTH + 16), viewport.Y / (HEIGHT + 16)))
            local cursor = Input:GetMouseLocation()
            local spare = (viewport - V(WIDTH, HEIGHT) * scale) / 2
            local function updateOrigin()
                origin = spare + offset
                mouse = (cursor - origin) / scale
            end
            updateOrigin()
            if dt > 0 and (capture or (picker and picker.drag))
                and not Input:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
                capture = nil
                if picker then picker.drag = nil end
            end
            if capture then capture() updateOrigin() end
            C = palettes[themeIndex]
            if dt > 0 then fps += (1 / dt - fps) * math.min(1, dt * 5) end
            panel(0, 0, WIDTH, HEIGHT, 10, C.background, C.seam)
            rounded(1, 1, 71, 668, 8, C.sidebar)
            line(72, 1, 72, 669, C.seam)
            if logoPng then
                local image = draw("Image", C == DEFAULT_PALETTE and RGB(255, 255, 255) or C.bright)
                image.Size = V(48, 48) * scale
                image.Position = screen(36, 38) - image.Size / 2
            end
            if not logoPng then
                circle(36, 38, 22, C.gold, 38 / 255)
                path({V(24, 28), V(36, 49), V(48, 28)}, C.bright, 3)
            end
            local spacing = math.min(52, 510 / math.max(1, #tabs))
            local hoveredTab
            for index, tab in ipairs(tabs) do
                local y = 108 + (index - 1) * spacing
                local selected = index == selectedTab
                if selected then
                    square(1, y - 13, 3, 26, C.bright)
                    circle(36, y, 16, C.gold, 24 / 255)
                end
                icon(tab.Icon, 36, y, selected and C.bright or C.muted, 1)
                region(0, y - spacing / 2, 72, spacing, function() selectedTab = index end)
                if hit(0, y - spacing / 2, 72, spacing) then
                    hoveredTab = tab.Name
                end
            end
            local titleWidth = label(options.Title or "VAULT", 94, 16, 22, C.white)
            if options.Subtitle then label(options.Subtitle, 104 + titleWidth, 24, 12.5, C.muted) end
            region(72, 0, 868, 66, function()
                local start = Input:GetMouseLocation() - offset
                capture = function()
                    local delta = Input:GetMouseLocation() - start
                    offset = V(math.clamp(delta.X, -math.abs(spare.X), math.abs(spare.X)),
                        math.clamp(delta.Y, -math.abs(spare.Y), math.abs(spare.Y)))
                end
            end)
            local tab = tabs[selectedTab]
            if tab then
                local layout, bottom = layoutCards(tab)
                local limit = bottom - 629
                tab.ScrollTarget = math.clamp(tab.ScrollTarget, 0, limit)
                tab.Scroll = math.clamp(tab.Scroll, 0, limit)
                local remaining = tab.ScrollTarget - tab.Scroll
                if math.abs(remaining) < 0.5 then
                    tab.Scroll = tab.ScrollTarget
                elseif dt > 0 then
                    tab.Scroll += remaining * (1 - math.exp(-dt * 20))
                end
                for index, card in ipairs(tab.Cards) do drawCard(card, layout[index], tab.Scroll, dt) end
                drawScrollbar(tab, bottom)
            end
            square(73, 634, 866, 35, C.footer)
            label(storageError or (canPersist and "Local configs" or "Session configs"), 94, 645, 13, C.label)
            label(string.format("%.0f FPS     %s to hide", fps, menuKey), 920, 645, 13, C.muted, "right")
            if picker then
                renderPicker(picker.Control)
            elseif popup then
                renderMenu()
            elseif hoveredTab then
                label(hoveredTab, 82, 40, 12, C.muted)
            end
        end
        for _, pool in ipairs(pools) do
            local count = used[pool] or 0
            for index, object in ipairs(pool) do
                local shouldShow = index <= count
                if object.Visible ~= shouldShow then object.Visible = shouldShow end
            end
        end
    end

    local digits = {Zero = "0", One = "1", Two = "2", Three = "3", Four = "4",
        Five = "5", Six = "6", Seven = "7", Eight = "8", Nine = "9"}
    local function textKey(key)
        if key == "Space" then return " " end
        if key == "Minus" then return Input:IsKeyDown(Enum.KeyCode.LeftShift) and "_" or "-" end
        if key:match("^[A-Z]$") then
            local shift = Input:IsKeyDown(Enum.KeyCode.LeftShift) or Input:IsKeyDown(Enum.KeyCode.RightShift)
            return shift and key or key:lower()
        end
        return digits[key]
    end
    local function releaseKeys()
        for _, control in pairs(controls) do
            if control.Kind == "keybind" and control.Held then
                control.Held = false
                pendingChanges[control] = true
            end
        end
    end
    function window:SetVisible(state)
        visible = state == true
        popup, picker, capture, listening, typing = nil, nil, nil, nil, nil
        if not visible and mouseFreed then
            pcall(function()
                if savedMouseBehavior then Input.MouseBehavior = savedMouseBehavior end
                if savedMouseIcon ~= nil then Input.MouseIconEnabled = savedMouseIcon end
            end)
            mouseFreed = false
        end
        -- Let the next render step publish the complete visibility change.
    end

    local function inputBegan(input, processed)
        if destroyed then return end
        if input.UserInputType == Enum.UserInputType.Keyboard then
            local key = input.KeyCode.Name
            if listening then
                if key == "Escape" then
                    listening = nil
                elseif validKey(key) and listening.Kind == "menukey" then
                    window:SetMenuKey(key)
                    listening = nil
                elseif validKey(key) and key ~= menuKey then
                    local value = listening:Get()
                    value.Key = key
                    set(listening, value)
                    listening = nil
                end
            elseif picker or popup then
                if key == "Escape" then picker, popup = nil, nil end
            elseif typing then
                if key == "Escape" then
                    typing = nil
                elseif key == "Return" or key == "KeypadEnter" then
                    if typing.Kind == "color" then set(typing, typing.Draft) end
                    typing = nil
                elseif typing.Kind == "color" then
                    if key == "Backspace" then
                        typing.Draft = typing.Draft:sub(1, -2)
                    elseif #typing.Draft < 6 then
                        local char = digits[key] or key:match("^[A-F]$")
                        if char then typing.Draft ..= char end
                    end
                elseif key == "Backspace" then
                    set(typing, typing.Value:sub(1, -2))
                else
                    local char = textKey(key)
                    if char then set(typing, typing.Value .. char) end
                end
            elseif not Input:GetFocusedTextBox() then
                if key == menuKey then
                    if not pressedMenuKey then
                        pressedMenuKey = key
                        window:SetVisible(not visible)
                    end
                    return
                elseif not processed then
                    for _, control in pairs(controls) do
                        if control.Kind == "keybind" and control.Value.Key == key then
                            if control.Value.Mode == "Hold" then
                                if not control.Held then
                                    control.Held = true
                                    pendingChanges[control] = true
                                end
                            elseif control.Value.Mode == "Toggle" then
                                local state = control:Get()
                                state.Toggled = not state.Toggled
                                set(control, state)
                            end
                        end
                    end
                end
            end
            render(0)
        elseif visible and input.UserInputType == Enum.UserInputType.MouseButton1 then
            mouse = (Input:GetMouseLocation() - origin) / scale
            typing, listening = nil, nil
            for index = #hitRegions, 1, -1 do
                local area = hitRegions[index]
                if (not popup and not picker or area.inPopup) and hit(area.x, area.y, area.w, area.h) then
                    area.action()
                    render(0)
                    return
                end
            end
            popup, picker = nil, nil
            render(0)
        end
    end
    local function inputEnded(input)
        if destroyed then return end
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            if capture or (picker and picker.drag) then render(0) end
            capture = nil
            if picker then picker.drag = nil end
        elseif input.UserInputType == Enum.UserInputType.Keyboard then
            if input.KeyCode.Name == pressedMenuKey then pressedMenuKey = nil end
            for _, control in pairs(controls) do
                if control.Kind == "keybind" and control.Held and control.Value.Key == input.KeyCode.Name then
                    control.Held = false
                    pendingChanges[control] = true
                end
            end
        end
    end
    -- Mouse wheel via ContextActionService so we can SINK it over the panel
    -- (stops the Roblox camera from zooming while scrolling the menu). Pass elsewhere.
    local function wheelAction(_, state, input)
        local pass, sink = Enum.ContextActionResult.Pass, Enum.ContextActionResult.Sink
        if destroyed or not visible or popup or picker then return pass end
        local pos = (Input:GetMouseLocation() - origin) / scale
        if pos.X < 72 or pos.X > WIDTH or pos.Y < 69 or pos.Y > 629 then return pass end
        if options.WheelScroll == false or capture then return sink end
        if state == Enum.UserInputState.End or state == Enum.UserInputState.Cancel then return sink end
        local delta = input.Position.Z
        if delta == 0 or delta ~= delta then return sink end
        local tab = tabs[selectedTab]
        if tab then
            local _, bottom = layoutCards(tab)
            tab.ScrollTarget = math.clamp(tab.ScrollTarget - math.clamp(delta, -1, 1) * 56, 0, bottom - 629)
        end
        return sink
    end
    function window:Mount()
        assert(not destroyed, "This Vault window was destroyed")
        if mounted then return self end
        mounted = true
        table.insert(connections, Input.InputBegan:Connect(inputBegan))
        table.insert(connections, Input.InputEnded:Connect(inputEnded))
        ContextActionService:BindActionAtPriority("VaultWheel", wheelAction, false, 3000, Enum.UserInputType.MouseWheel)
        table.insert(connections, Input.WindowFocusReleased:Connect(function()
            releaseKeys()
            pressedMenuKey = nil
            capture, listening = nil, nil
            if picker then picker.drag = nil end
        end))
        table.insert(connections, RunService.RenderStepped:Connect(function(dt)
            if destroyed then return end
            render(dt)
            local changes = pendingChanges
            pendingChanges = {}
            for control in pairs(changes) do
                if destroyed then return end
                emit(control)
            end
            for _, callback in ipairs(table.clone(callbacks)) do
                if destroyed then return end
                invoke(callback, dt, self)
            end
        end))
        render(0)
        return self
    end
    function window:Destroy()
        if destroyed then return end
        destroyed = true
        if mouseFreed then
            pcall(function()
                if savedMouseBehavior then Input.MouseBehavior = savedMouseBehavior end
                if savedMouseIcon ~= nil then Input.MouseIconEnabled = savedMouseIcon end
            end)
            mouseFreed = false
        end
        pcall(function() ContextActionService:UnbindAction("VaultWheel") end)
        for _, connection in ipairs(connections) do connection:Disconnect() end
        for _, pool in pairs(pools) do
            for _, object in ipairs(pool) do object:Remove() end
        end
        table.clear(pools)
        table.clear(scopedPools)
        table.clear(used)
        table.clear(connections)
        table.clear(callbacks)
        table.clear(hitRegions)
        table.clear(pendingChanges)
        popup, picker, capture, listening, typing = nil, nil, nil, nil, nil
    end
    return window
end

return Vault

