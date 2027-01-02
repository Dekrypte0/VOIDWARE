--[[
    VOIDWARE UI shim (Vanta UI API -> old VoidWind front end)

    vanta_wiring.lua was written against Vanta's Moondiety UI library
    (MakeWindow / MakeTab / AddSection / AddParagraph / AddToggle / AddButton /
    AddDropdown / AddSlider / AddTextBox / NewMinimizer / SetUIScale / Notify).
    This file exposes that exact surface on top of VoidWind, the old Voidware /
    WindUI "instrument panel behind glass" library
    (Library:CreateWindow -> Window:AddTab -> Tab:AddLeftGroupbox/AddRightGroupbox
     -> Groupbox:AddToggle/AddButton/AddDropdown/AddSlider/AddInput/AddStat).

    Behavioural notes:
      * Vanta's library fires every control's callback once at creation time
        (toggles, sliders and dropdowns; not textboxes/buttons/paragraphs).
        VoidWind only fires a toggle at creation when its Default is true and
        never fires sliders/dropdowns at creation, so this shim creates every
        control with a neutral default, syncs the real default silently and
        dispatches the single creation callback itself.
      * Vanta sections become VoidWind groupboxes, alternating between the left
        and right columns of the tab so the old two-column panel fills evenly.
      * VoidWind has no description line on rows; control Description is passed
        through as the row Tooltip. Paragraphs become stat rows (label on the
        left, live value on the right).
      * Vanta handle API implemented here: toggle Set/SetValue/Get/Toggle/
        SetDesc/Value/Destroy; dropdown Set/Get/SetOptions/SetValues/Pick/
        Refresh/Toggle/SetDesc/Multi/Values/Default/Options/Destroy; slider
        Set/Get/SetDesc/Value/Destroy; textbox Set/Get/SetPlaceholder/
        SetDesc/Value/Destroy; paragraph SetDesc/SetTitle/Destroy.
]]

local Host = (getgenv and getgenv().__VOIDWARE) or {}
local VoidWind = Host.VoidWind or (getgenv and getgenv().VoidWindLib)

if not VoidWind or type(VoidWind.CreateWindow) ~= "function" then
    error("VOIDWARE: VoidWind front end is not loaded (missing getgenv().__VOIDWARE.VoidWind)")
end

local function safeCall(fn, ...)
    if type(fn) ~= "function" then
        return
    end
    local ok, err = pcall(fn, ...)
    if not ok then
        warn("[VOIDWARE UI] callback error: " .. tostring(err))
    end
end

local function cleanDesc(desc)
    if desc == nil then
        return nil
    end
    local text = tostring(desc)
    if text == "" then
        return nil
    end
    return text
end

local function normaliseOptions(options)
    local out = {}
    if type(options) ~= "table" then
        return out
    end
    local n = #options
    for i = 1, n do
        local value = options[i]
        if value ~= nil then
            out[#out + 1] = value
        end
    end
    local keys = {}
    for key in pairs(options) do
        local isArrayKey = type(key) == "number" and key >= 1 and key <= n and key == math.floor(key)
        if not isArrayKey then
            keys[#keys + 1] = key
        end
    end
    table.sort(keys, function(a, b)
        return tostring(a) < tostring(b)
    end)
    for i = 1, #keys do
        out[#out + 1] = keys[i]
    end
    return out
end

local function copyList(list)
    local out = {}
    if type(list) == "table" then
        for i = 1, #list do
            out[i] = list[i]
        end
    end
    return out
end

local function normaliseMultiValue(value)
    local out = {}
    if type(value) == "table" then
        for _, item in ipairs(value) do
            out[#out + 1] = item
        end
        if #out == 0 then
            local keys = {}
            for key, on in pairs(value) do
                if on then
                    keys[#keys + 1] = key
                end
            end
            table.sort(keys, function(a, b)
                return tostring(a) < tostring(b)
            end)
            for i = 1, #keys do
                out[#out + 1] = keys[i]
            end
        end
    elseif value ~= nil then
        out[1] = value
    end
    return out
end

local function findFirstOfClass(root, className)
    for _, child in ipairs(root:GetChildren()) do
        if child:IsA(className) then
            return child
        end
    end
    for _, child in ipairs(root:GetDescendants()) do
        if child:IsA(className) then
            return child
        end
    end
    return nil
end

local IconMap = Host.Icons or (getgenv and getgenv().__VW_ICONS)

local KNOWN_ICONS = {
    swords = true,
    zap = true,
    eye = true,
    server = true,
    save = true,
    settings = true,
    ["message-circle"] = true,
    ["sliders-horizontal"] = true,
    crosshair = true,
    crown = true,
    globe = true,
    tag = true,
    ["arrow-left"] = true,
    ["chevron-right"] = true,
    user = true,
    waves = true,
    tent = true,
    locate = true,
}

local TAB_ICONS = {
    ["Info And Status"] = "activity",
    ["Farming"] = "swords",
    ["Setting"] = "settings",
    ["Fishing"] = "fish",
    ["Quest And Item"] = "scroll",
    ["Sea Event"] = "waves",
    ["Volcano Event"] = "flame",
    ["Mirage And Race"] = "crosshair",
    ["Stats And Esp"] = "eye",
    ["Fruit And Raid"] = "apple",
    ["Local Player"] = "user",
    ["Teleport"] = "map-pin",
    ["Shopping"] = "shopping-cart",
    ["Miscellaneous"] = "sliders-horizontal",
}

local SECTION_ICONS = {
    { "status", "activity" },
    { "info", "info" },
    { "farm", "swords" },
    { "chest", "box" },
    { "berry", "cherry" },
    { "combat", "zap" },
    { "attack", "zap" },
    { "fishing", "fish" },
    { "teleport", "map-pin" },
    { "travel", "map-pin" },
    { "esp", "eye" },
    { "visual", "eye" },
    { "shop", "shopping-cart" },
    { "quest", "scroll" },
    { "raid", "shield" },
    { "fruit", "apple" },
    { "race", "flag" },
    { "mirage", "flag" },
    { "sea", "waves" },
    { "volcano", "flame" },
    { "prehistoric", "skull" },
    { "setting", "settings" },
    { "misc", "settings" },
    { "event", "sparkles" },
    { "weapon", "sword" },
    { "mastery", "medal" },
    { "auto", "zap" },
}

local function resolveIcon(icon, title)
    if type(icon) == "string" then
        if type(IconMap) == "table" and IconMap[icon] then
            return icon
        end
        if KNOWN_ICONS[icon] then
            return icon
        end
    end
    local mapped = TAB_ICONS[title]
    if mapped and (type(IconMap) ~= "table" or IconMap[mapped]) then
        return mapped
    end
    return "layers"
end

local function resolveSectionIcon(title)
    local lower = string.lower(tostring(title or ""))
    for _, entry in ipairs(SECTION_ICONS) do
        if string.find(lower, entry[1], 1, true) then
            local name = entry[2]
            if type(IconMap) ~= "table" or IconMap[name] then
                return name
            end
        end
    end
    return "layers"
end

local function __buildUi()
    local VERSION = (type(Host.Version) == "string" and Host.Version) or "v2.0.0"

    local window = {}
    local tabs = {}
    local controls = {}
    local controlSeq = 0
    local stats = {
        tabs = 0,
        sections = 0,
        toggles = 0,
        buttons = 0,
        dropdowns = 0,
        sliders = 0,
        textboxes = 0,
        paragraphs = 0,
    }

    local function nextId(kind, name)
        controlSeq = controlSeq + 1
        return "vw_" .. tostring(controlSeq) .. "_" .. tostring(kind) .. "_" .. tostring(name)
    end

    local STAT_KEYS = {
        toggle = "toggles",
        button = "buttons",
        dropdown = "dropdowns",
        slider = "sliders",
        textbox = "textboxes",
        paragraph = "paragraphs",
    }

    local function register(kind, handle)
        controls[#controls + 1] = { Kind = kind, Handle = handle }
        local key = STAT_KEYS[kind] or (kind .. "s")
        stats[key] = (stats[key] or 0) + 1
    end

    function window:MakeWindow(config)
        config = type(config) == "table" and config or {}

        -- The old Voidware window: brand on the left, game name beside it.
        -- Wiring passes Title = "VOIDWARE"; VoidWind strips the "Voidware | "
        -- prefix for the game label, so the header reads "Voidware | Blox Fruits".
        local vwWindow = VoidWind:CreateWindow({
            Brand = "Voidware",
            Title = "Voidware | Blox Fruits",
            AutoShow = true,
            Center = true,
            Resizable = true,
        })

        local function ensureSection(state)
            if not state.currentSection then
                state.sectionCount = state.sectionCount + 1
                local side = (state.sectionCount % 2 == 1) and "left" or "right"
                local gb
                if side == "left" then
                    gb = state.vw:AddLeftGroupbox("General", "layers")
                else
                    gb = state.vw:AddRightGroupbox("General", "layers")
                end
                state.currentSection = gb
            end
            return state.currentSection
        end

        local function buildToggle(target, config)
            local name = tostring(config.Name or config.Title or "Toggle")
            local desc = cleanDesc(config.Description)
            local state = config.Default == true
            local handle
            local raw

            local function dispatch(value)
                value = value and true or false
                state = value
                handle.Value = value
                safeCall(config.Callback, value)
            end

            raw = target:AddToggle(nextId("toggle", name), {
                Text = name,
                Tooltip = desc,
                Default = false,
                Callback = function(value)
                    dispatch(value)
                end,
            })

            handle = {
                _raw = raw,
                Row = raw.Row,
                _frame = raw.Row,
                Name = name,
                Title = name,
                Value = state,
            }
            if raw.Row then
                raw.Row.Name = "Toggle"
            end

            local function setValue(value, silent)
                value = value and true or false
                if silent then
                    state = value
                    handle.Value = value
                    raw:SetValue(value, true)
                    return
                end
                if raw.Value ~= value then
                    state = value
                    handle.Value = value
                    raw:SetValue(value)
                else
                    dispatch(value)
                end
            end

            function handle:Set(value, silent)
                setValue(value, silent)
            end

            function handle:SetValue(value, silent)
                setValue(value, silent)
            end

            function handle:Get()
                return state
            end

            function handle:Toggle()
                setValue(not state)
            end

            function handle:SetDesc(text)
                local tooltip = cleanDesc(text)
                raw.Tooltip = tooltip
            end

            function handle:Destroy()
                handle.Row:Destroy()
            end

            raw:SetValue(state, true)
            register("toggle", handle)
            safeCall(config.Callback, state)
            return handle
        end

        local function buildButton(target, config)
            local name = tostring(config.Name or config.Title or "Button")
            local desc = cleanDesc(config.Description)
            local handle
            local function run()
                safeCall(config.Callback)
            end

            local raw = target:AddButton({
                Text = name,
                Tooltip = desc,
                Func = run,
            })

            handle = {
                _raw = raw,
                Row = raw.Row,
                _frame = raw.Row,
                Button = findFirstOfClass(raw.Row, "TextButton"),
                Name = name,
                Title = name,
            }
            if raw.Row then
                raw.Row.Name = "Button"
                -- The real click target is the TextButton inside the row (a Frame
                -- has no MouseButton1Click); handle.Button exposes it for callers.
            end

            function handle:SetText(text)
                if raw.SetText then
                    raw:SetText(tostring(text or ""))
                end
            end

            function handle:SetDesc(text)
                raw.Tooltip = cleanDesc(text)
            end

            function handle:Destroy()
                handle.Row:Destroy()
            end

            register("button", handle)
            return handle
        end

        local function buildDropdown(target, config)
            local name = tostring(config.Name or config.Title or "Dropdown")
            local desc = cleanDesc(config.Description)
            local values = normaliseOptions(config.Options)
            local multi = config.MultiSelect == true

            local default
            if multi then
                default = normaliseMultiValue(config.Default)
            elseif config.Default ~= nil then
                default = config.Default
            elseif #values > 0 then
                default = values[1]
            end

            if multi then
                local handle = {
                    Name = name,
                    Title = name,
                    Multi = true,
                    Values = values,
                    Options = values,
                    Default = default,
                }
                local selectedList = copyList(default)
                local raw

                local function syncFromSet(setMap)
                    local out = {}
                    local seen = {}
                    for _, option in ipairs(values) do
                        local key = tostring(option)
                        if setMap[key] or setMap[option] then
                            out[#out + 1] = option
                            seen[tostring(option)] = true
                        end
                    end
                    for k, on in pairs(setMap or {}) do
                        if on and not seen[tostring(k)] then
                            out[#out + 1] = k
                            seen[tostring(k)] = true
                        end
                    end
                    return out
                end

                local function dispatch(setMap)
                    selectedList = syncFromSet(setMap)
                    handle.Value = copyList(selectedList)
                    safeCall(config.Callback, copyList(selectedList))
                end

                raw = target:AddMultiDropdown(nextId("multidropdown", name), {
                    Text = name,
                    Tooltip = desc,
                    Values = values,
                    Default = default,
                    Callback = function(setMap)
                        dispatch(setMap)
                    end,
                })

                handle._raw = raw
                handle.Row = raw.Row
                handle._frame = raw.Row
                if raw.Row then
                    raw.Row.Name = "Dropdown"
                end
                selectedList = syncFromSet(raw.Value or {})
                handle.Value = copyList(selectedList)

                function handle:Get()
                    return copyList(selectedList)
                end

                function handle:SetValue(value, silent)
                    local nextList = normaliseMultiValue(value)
                    if silent then
                        raw:SetValue(nextList, true)
                        selectedList = syncFromSet(raw.Value or {})
                        handle.Value = copyList(selectedList)
                    else
                        raw:SetValue(nextList)
                    end
                end

                function handle:Set(value, silent)
                    handle:SetValue(value, silent)
                end

                function handle:Pick(item)
                    raw:Toggle(tostring(item))
                end

                function handle:SetOptions(options)
                    local nextValues = normaliseOptions(options)
                    values = nextValues
                    handle.Values = nextValues
                    handle.Options = nextValues
                    raw:SetValues(nextValues)
                    selectedList = syncFromSet(raw.Value or {})
                    handle.Value = copyList(selectedList)
                end

                function handle:SetValues(options)
                    handle:SetOptions(options)
                end

                function handle:Refresh() end

                function handle:Toggle() end

                function handle:SetDesc(text)
                    raw.Tooltip = cleanDesc(text)
                end

                function handle:Destroy()
                    handle.Row:Destroy()
                end

                register("dropdown", handle)
                safeCall(config.Callback, copyList(default))
                return handle
            end

            local handle
            local raw
            local state = default

            local function dispatch(value)
                state = value
                handle.Value = value
                safeCall(config.Callback, value)
            end

            raw = target:AddDropdown(nextId("dropdown", name), {
                Text = name,
                Tooltip = desc,
                Values = values,
                Default = default,
                Callback = function(value)
                    dispatch(value)
                end,
            })

            handle = {
                _raw = raw,
                Row = raw.Row,
                _frame = raw.Row,
                Name = name,
                Title = name,
                Multi = false,
                Values = values,
                Options = values,
                Default = default,
                Value = state,
            }
            if raw.Row then
                raw.Row.Name = "Dropdown"
            end

            local function setSingle(value, silent)
                if silent then
                    state = value
                    handle.Value = value
                    raw:SetValue(value, true)
                    return
                end
                if raw.Value ~= value then
                    state = value
                    handle.Value = value
                    raw:SetValue(value)
                else
                    dispatch(value)
                end
            end

            function handle:Get()
                return state
            end

            function handle:Set(value, silent)
                setSingle(value, silent)
            end

            function handle:SetValue(value, silent)
                setSingle(value, silent)
            end

            function handle:Pick(item)
                setSingle(item)
            end

            function handle:SetOptions(options)
                local nextValues = normaliseOptions(options)
                values = nextValues
                handle.Values = nextValues
                handle.Options = nextValues
                raw:SetValues(nextValues)
                state = raw.Value
                handle.Value = state
            end

            function handle:SetValues(options)
                handle:SetOptions(options)
            end

            function handle:Refresh() end

            function handle:Toggle() end

            function handle:SetDesc(text)
                raw.Tooltip = cleanDesc(text)
            end

            function handle:Destroy()
                handle.Row:Destroy()
            end

            register("dropdown", handle)
            safeCall(config.Callback, default)
            return handle
        end

        local function buildSlider(target, config)
            local name = tostring(config.Name or config.Title or "Slider")
            local desc = cleanDesc(config.Description)
            local minV = tonumber(config.Min) or 0
            local maxV = tonumber(config.Max) or 100
            if maxV < minV then
                minV, maxV = maxV, minV
            end
            local step = tonumber(config.Increment) or tonumber(config.Rounding) or 1
            if step <= 0 then
                step = 1
            end

            local function snap(value)
                local v = tonumber(value) or minV
                return math.clamp(minV + math.floor((v - minV) / step + 0.5) * step, minV, maxV)
            end

            local decimals = 0
            do
                local probe = step
                while math.abs(probe - math.floor(probe + 0.5)) > 1e-6 and decimals < 4 do
                    probe = probe * 10
                    decimals = decimals + 1
                end
            end

            local state = snap(config.Default ~= nil and config.Default or minV)
            local handle
            local raw

            local function dispatch(value)
                local snapped = snap(value)
                state = snapped
                handle.Value = snapped
                if raw.Value ~= snapped then
                    raw:SetValue(snapped, true)
                end
                safeCall(config.Callback, snapped)
            end

            raw = target:AddSlider(nextId("slider", name), {
                Text = name,
                Tooltip = desc,
                Min = minV,
                Max = maxV,
                Rounding = decimals,
                Default = state,
                Callback = function(value)
                    dispatch(value)
                end,
            })

            handle = {
                _raw = raw,
                Row = raw.Row,
                _frame = raw.Row,
                Name = name,
                Title = name,
                Min = minV,
                Max = maxV,
                Step = step,
                Value = state,
            }
            if raw.Row then
                raw.Row.Name = "Slider"
            end

            local function setValue(value, silent)
                local snapped = snap(value)
                if silent then
                    state = snapped
                    handle.Value = snapped
                    raw:SetValue(snapped, true)
                    return
                end
                if raw.Value ~= snapped then
                    state = snapped
                    handle.Value = snapped
                    raw:SetValue(snapped)
                else
                    dispatch(snapped)
                end
            end

            function handle:Set(value, silent)
                setValue(value, silent)
            end

            function handle:SetValue(value, silent)
                setValue(value, silent)
            end

            function handle:Get()
                return state
            end

            function handle:SetDesc(text)
                raw.Tooltip = cleanDesc(text)
            end

            function handle:Destroy()
                handle.Row:Destroy()
            end

            register("slider", handle)
            safeCall(config.Callback, state)
            return handle
        end

        local function buildTextBox(target, config)
            local name = tostring(config.Name or config.Title or "TextBox")
            local desc = cleanDesc(config.Description)
            local placeholder = tostring(config.Placeholder or "")
            local handle
            local raw
            local state = ""

            local function dispatch(value)
                state = tostring(value or "")
                handle.Value = state
                safeCall(config.Callback, state)
            end

            raw = target:AddInput(nextId("input", name), {
                Text = name,
                Tooltip = desc,
                Placeholder = placeholder,
                Default = "",
                Callback = function(value)
                    dispatch(value)
                end,
            })

            local box = findFirstOfClass(raw.Row, "TextBox")
            if box then
                box.ClearTextOnFocus = config.ClearOnFocus == true
            end

            handle = {
                _raw = raw,
                Row = raw.Row,
                _frame = raw.Row,
                Box = box,
                Name = name,
                Title = name,
                Value = state,
            }
            if raw.Row then
                raw.Row.Name = "TextBox"
            end

            function handle:Set(text, silent)
                local value = tostring(text or "")
                if silent then
                    state = value
                    handle.Value = value
                    raw:SetValue(value, true)
                else
                    raw:SetValue(value)
                end
            end

            function handle:SetValue(text, silent)
                handle:Set(text, silent)
            end

            function handle:Get()
                return state
            end

            function handle:SetPlaceholder(text)
                local value = tostring(text or "")
                if box then
                    box.PlaceholderText = value
                end
            end

            function handle:SetDesc(text)
                raw.Tooltip = cleanDesc(text)
            end

            function handle:Destroy()
                handle.Row:Destroy()
            end

            register("textbox", handle)
            return handle
        end

        local function buildParagraph(target, name, desc)
            local title = tostring(name or "Paragraph")
            local body = tostring(desc or "")
            local raw = target:AddStat(nextId("stat", title), title, body)
            local titleLabel, valueLabel, monBtn
            for _, child in ipairs(raw.Row:GetChildren()) do
                if child:IsA("TextLabel") then
                    if not titleLabel then
                        titleLabel = child
                    elseif not valueLabel then
                        valueLabel = child
                    end
                elseif child:IsA("ImageButton") then
                    monBtn = child
                end
            end

            -- VoidWind stat rows are a 50/50 label/value line, which is right
            -- for short status values. Long paragraph text (Game Time, FPS,
            -- macro status) would spill left over the title, so those switch
            -- to a two-line layout inside the same row.
            local stacked = false
            local function applyLayout(wantStacked)
                if stacked == wantStacked or not (titleLabel and valueLabel) then
                    return
                end
                stacked = wantStacked
                if stacked then
                    titleLabel.Position = UDim2.fromOffset(12, 1)
                    titleLabel.Size = UDim2.new(1, -56, 0, 14)
                    titleLabel.TextSize = 12
                    titleLabel.TextXAlignment = Enum.TextXAlignment.Left
                    valueLabel.AnchorPoint = Vector2.new(0, 0)
                    valueLabel.Position = UDim2.fromOffset(12, 16)
                    valueLabel.Size = UDim2.new(1, -56, 0, 17)
                    valueLabel.TextSize = 13
                    valueLabel.TextXAlignment = Enum.TextXAlignment.Left
                    if monBtn then
                        monBtn.AnchorPoint = Vector2.new(1, 0.5)
                        monBtn.Position = UDim2.new(1, -12, 0.5, 0)
                    end
                else
                    titleLabel.Position = UDim2.fromOffset(12, 0)
                    titleLabel.Size = UDim2.new(0.5, -40, 1, 0)
                    titleLabel.TextSize = 13
                    titleLabel.TextXAlignment = Enum.TextXAlignment.Left
                    valueLabel.AnchorPoint = Vector2.new(1, 0)
                    valueLabel.Position = UDim2.new(1, -12, 0, 0)
                    valueLabel.Size = UDim2.new(0.5, -12, 1, 0)
                    valueLabel.TextSize = 14
                    valueLabel.TextXAlignment = Enum.TextXAlignment.Right
                    if monBtn then
                        monBtn.AnchorPoint = Vector2.new(1, 0.5)
                        monBtn.Position = UDim2.new(0.5, -4, 0.5, 0)
                    end
                end
            end

            local handle = {
                _raw = raw,
                Row = raw.Row,
                _frame = raw.Row,
                Label = valueLabel,
                ValueLabel = valueLabel,
                TitleLabel = titleLabel,
                Name = title,
                Title = title,
                Desc = body,
            }
            if raw.Row then
                raw.Row.Name = "Paragraph"
            end

            function handle:SetDesc(text)
                self.Desc = tostring(text or "")
                applyLayout(#self.Desc > 22)
                raw:SetValue(self.Desc)
            end

            function handle:Set(text)
                self:SetDesc(text)
            end

            function handle:SetTitle(text)
                self.Title = tostring(text or "")
                if titleLabel then
                    titleLabel.Text = self.Title
                end
            end

            function handle:Destroy()
                handle.Row:Destroy()
            end

            applyLayout(#body > 22)
            raw:SetValue(body)
            register("paragraph", handle)
            return handle
        end

        function window:MakeTab(tabConfig)
            tabConfig = type(tabConfig) == "table" and tabConfig or {}
            local tabTitle = tostring(tabConfig.Title or tabConfig.Name or "Tab")
            local icon = resolveIcon(tabConfig.Icon, tabTitle)
            local vwTab = vwWindow:AddTab(tabTitle, icon)
            stats.tabs = stats.tabs + 1

            local state = {
                vw = vwTab,
                currentSection = nil,
                sectionCount = 0,
            }
            local tab = {
                _raw = vwTab,
                Name = tabTitle,
                State = state,
            }

            function tab:AddSection(title)
                if type(title) == "table" then
                    title = title.Title or title.Name or "Section"
                end
                local sectionTitle = tostring(title or "Section")
                state.sectionCount = state.sectionCount + 1
                local side = (state.sectionCount % 2 == 1) and "left" or "right"
                local iconName = resolveSectionIcon(sectionTitle)
                if side == "left" then
                    state.currentSection = vwTab:AddLeftGroupbox(sectionTitle, iconName)
                else
                    state.currentSection = vwTab:AddRightGroupbox(sectionTitle, iconName)
                end
                stats.sections = stats.sections + 1
                return state.currentSection
            end

            function tab:AddParagraph(name, desc)
                return buildParagraph(ensureSection(state), name, desc)
            end

            function tab:AddToggle(controlConfig)
                return buildToggle(ensureSection(state), type(controlConfig) == "table" and controlConfig or {})
            end

            function tab:AddButton(controlConfig)
                return buildButton(ensureSection(state), type(controlConfig) == "table" and controlConfig or {})
            end

            function tab:AddDropdown(controlConfig)
                return buildDropdown(ensureSection(state), type(controlConfig) == "table" and controlConfig or {})
            end

            function tab:AddSlider(controlConfig)
                return buildSlider(ensureSection(state), type(controlConfig) == "table" and controlConfig or {})
            end

            function tab:AddTextBox(controlConfig)
                return buildTextBox(ensureSection(state), type(controlConfig) == "table" and controlConfig or {})
            end

            tabs[#tabs + 1] = tab
            return tab
        end

        function window:NewMinimizer(minConfig)
            local minimizer = {
                KeyCode = type(minConfig) == "table" and minConfig.KeyCode or nil,
            }
            function minimizer:CreateMobileMinimizer()
                return self
            end
            function minimizer:SetVisible() end
            function minimizer:Destroy() end
            return minimizer
        end

        function window:SetUIScale(scale)
            local s = tonumber(scale) or 1
            if s < 0.5 then
                s = 0.5
            elseif s > 1.6 then
                s = 1.6
            end
            if vwWindow and vwWindow.Scale then
                vwWindow.Scale.Scale = s
            end
        end

        function window:Notify(notifyConfig)
            notifyConfig = type(notifyConfig) == "table" and notifyConfig or {}
            VoidWind:Notify({
                Title = notifyConfig.Title or "Voidware",
                Description = notifyConfig.Content or notifyConfig.Desc or notifyConfig.Text or "",
                Time = notifyConfig.Duration or notifyConfig.Time or 4,
                Type = notifyConfig.Type,
            })
        end

        function window:Show()
            vwWindow:SetVisible(true)
        end

        function window:Hide()
            vwWindow:SetVisible(false)
        end

        function window:Toggle()
            vwWindow:Toggle()
        end

        function window:Destroy()
            pcall(function()
                VoidWind:Unload()
            end)
        end

        window._vw = vwWindow
        window.Window = vwWindow
        window.Tabs = tabs
        window.Controls = controls
        window.Stats = stats

        if getgenv then
            getgenv().__VOIDWARE_UI = {
                Window = vwWindow,
                Facade = window,
                Tabs = tabs,
                Controls = controls,
                Stats = stats,
            }
        end

        return window
    end

    return window
end

-- Vanta's wiring does loadstring(...)().MakeWindow{...}, so the chunk returns
-- the library table whose MakeWindow builds the single VoidWind window.
return __buildUi()
