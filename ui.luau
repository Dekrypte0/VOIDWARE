--[[
    VOIDWARE UI shim (Vanta UI API -> NightZ front end)

    vanta_wiring.lua was written against Vanta's Moondiety UI library
    (MakeWindow / MakeTab / AddSection / AddParagraph / AddToggle / AddButton /
    AddDropdown / AddSlider / AddTextBox / NewMinimizer / SetUIScale / Notify).
    This file exposes that exact surface on top of the NightZ library that the
    VOIDWARE boot script loads first.

    Behavioural notes:
      * Vanta's library fires every control's callback once at creation time
        (toggles, sliders and dropdowns; not textboxes/buttons/paragraphs).
        NightZ only auto-fires toggles whose Default is true and never fires
        sliders/dropdowns at creation, so this shim suppresses NightZ's own
        callbacks (it never hands NightZ a Callback) and dispatches the single
        creation callback itself.
      * NightZ window-level methods (Notify, SetOpen, Destroy) are closures over
        the window table, not colon methods, so they are invoked with a dot.
        Tab/control methods are colon methods on the NightZ tab/section tables.
      * Vanta handle API implemented here: toggle Set/SetValue/Get/Toggle/
        SetDesc/Value/Destroy; dropdown Set/Get/SetOptions/SetValues/Pick/
        Refresh/Toggle/SetDesc/Multi/Values/Default/Options/Destroy; slider
        Set/Get/SetDesc/Value/Destroy; textbox Set/Get/SetPlaceholder/
        SetDesc/Value/Destroy; paragraph SetDesc/SetTitle/Destroy.
]]

local Host = (getgenv and getgenv().__VOIDWARE) or {}
local NightZ = Host.NightZ or Host.nightz or (getgenv and getgenv().NightZ)

if not NightZ or type(NightZ.CreateWindow) ~= "function" then
    error("VOIDWARE: NightZ front end is not loaded (missing getgenv().__VOIDWARE.NightZ)")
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

local function escapeRich(text)
    local out = tostring(text or "")
    out = string.gsub(out, "&", "&amp;")
    out = string.gsub(out, "<", "&lt;")
    out = string.gsub(out, ">", "&gt;")
    return out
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

local function findDescLabel(row)
    for _, child in ipairs(row:GetChildren()) do
        if child:IsA("TextLabel") and child.Name ~= "Title" then
            return child
        end
    end
    return nil
end

local function updateRowDesc(row, text)
    local label = findDescLabel(row)
    if label then
        label.Text = tostring(text or "")
    end
end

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
}

local TAB_ICONS = {
    ["Info And Status"] = "eye",
    ["Farming"] = "swords",
    ["Setting"] = "settings",
    ["Fishing"] = "globe",
    ["Quest And Item"] = "tag",
    ["Sea Event"] = "globe",
    ["Volcano Event"] = "zap",
    ["Mirage And Race"] = "crosshair",
    ["Stats And Esp"] = "eye",
    ["Fruit And Raid"] = "crown",
    ["Local Player"] = "user",
    ["Teleport"] = "crosshair",
    ["Shopping"] = "tag",
    ["Miscellaneous"] = "sliders-horizontal",
}

local function resolveIcon(icon, title)
    if type(icon) == "string" and KNOWN_ICONS[icon] then
        return icon
    end
    return TAB_ICONS[title] or "settings"
end

local function __buildUi()
    local VERSION = (type(Host.Version) == "string" and Host.Version) or "v2.0.0"

    local window = {}
    local tabs = {}
    local controls = {}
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

    function window:MakeWindow(config)
        config = type(config) == "table" and config or {}
        local now = os.time()
        local title = tostring(config.Title or "VOIDWARE")
        local subTitle = config.SubTitle
        if type(subTitle) ~= "string" or string.match(subTitle, "^%s*$") then
            subTitle = "B L O X   F R U I T S"
        end

        local nz = NightZ.CreateWindow({
            Title = title,
            SubTitle = subTitle,
            Owner = "VOIDWARE",
            Version = VERSION,
            About = "VOIDWARE Blox Fruits hub. NightZ front end, Vanta core.",
            Discord = "discord.gg/vez9CuaPGN",
            Website = "github.com/Dekrypte0/VOIDWARE",
            Subscription = {
                Plan = "Free",
                Status = "ONLINE",
                Started = now,
                Expires = now + 315360000,
            },
            Language = "English",
        })

        local function ensureSection(state)
            if not state.currentSection then
                state.currentSection = state.nz:AddSection({
                    Name = "General",
                    Desc = "",
                    Icon = "settings",
                })
                stats.sections = stats.sections + 1
            end
            return state.currentSection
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

        local function buildToggle(target, config)
            local name = tostring(config.Name or config.Title or "Toggle")
            local desc = cleanDesc(config.Description)
            local raw = target:AddToggle({
                Name = name,
                Desc = desc,
                Default = false,
            })

            local state = config.Default == true
            local handle = {
                _raw = raw,
                Row = raw.Row,
                _frame = raw.Row,
                Name = name,
                Value = state,
            }

            local function setValue(value, silent)
                value = value and true or false
                state = value
                handle.Value = value
                raw.Set(value)
                if not silent then
                    safeCall(config.Callback, value)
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
                updateRowDesc(handle.Row, text)
            end

            function handle:Destroy()
                handle.Row:Destroy()
            end

            raw.Set(state)
            register("toggle", handle)
            safeCall(config.Callback, state)
            return handle
        end

        local function buildButton(target, config)
            local name = tostring(config.Name or config.Title or "Button")
            local desc = cleanDesc(config.Description)
            local row = target:AddButton({
                Name = name,
                Desc = desc,
                Callback = function()
                    safeCall(config.Callback)
                end,
            })
            local handle = {
                _raw = row,
                Row = row,
                _frame = row,
                Name = name,
            }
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

            local raw = target:AddDropdown({
                Name = name,
                Desc = desc,
                Values = values,
                Default = default,
                Multi = multi,
            })

            local handle = {
                _raw = raw,
                Row = raw.Row,
                _frame = raw.Row,
                Name = name,
                Multi = multi,
                Values = values,
                Options = values,
                Default = default,
            }

            if multi then
                local selectedList = copyList(default)
                local selectedSet = {}
                for _, item in ipairs(selectedList) do
                    selectedSet[item] = true
                end

                handle.Value = copyList(selectedList)

                function handle:Get()
                    return copyList(selectedList)
                end

                local function setMulti(list, silent)
                    selectedList = normaliseMultiValue(list)
                    selectedSet = {}
                    for _, item in ipairs(selectedList) do
                        selectedSet[item] = true
                    end
                    handle.Value = copyList(selectedList)
                    raw.Set(copyList(selectedList))
                    if not silent then
                        safeCall(config.Callback, copyList(selectedList))
                    end
                end

                function handle:Set(value, silent)
                    setMulti(value, silent)
                end

                function handle:SetValue(value, silent)
                    setMulti(value, silent)
                end

                function handle:Pick(item)
                    if selectedSet[item] then
                        selectedSet[item] = nil
                    else
                        selectedSet[item] = true
                    end
                    local nextList = {}
                    for _, option in ipairs(values) do
                        if selectedSet[option] then
                            nextList[#nextList + 1] = option
                        end
                    end
                    setMulti(nextList)
                end
            else
                local selected = default
                handle.Value = selected

                function handle:Get()
                    return selected
                end

                local function setSingle(value, silent)
                    selected = value
                    handle.Value = value
                    raw.Set(value)
                    if not silent then
                        safeCall(config.Callback, value)
                    end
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
            end

            function handle:SetOptions(options)
                local nextValues = normaliseOptions(options)
                values = nextValues
                handle.Values = nextValues
                handle.Options = nextValues
                raw.SetValues(nextValues)
            end

            function handle:SetValues(options)
                handle:SetOptions(options)
            end

            function handle:Refresh()
                raw.Refresh()
            end

            function handle:Toggle(open)
                if open == nil then
                    open = not raw.Open
                end
                raw.Toggle(open)
            end

            function handle:SetDesc(text)
                updateRowDesc(handle.Row, text)
            end

            function handle:Destroy()
                handle.Row:Destroy()
            end

            register("dropdown", handle)
            if multi then
                safeCall(config.Callback, copyList(default))
            else
                safeCall(config.Callback, default)
            end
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

            local raw = target:AddSlider({
                Name = name,
                Desc = desc,
                Min = minV,
                Max = maxV,
                Step = step,
                Default = minV,
            })

            local state = snap(config.Default ~= nil and config.Default or minV)
            local handle = {
                _raw = raw,
                Row = raw.Row,
                _frame = raw.Row,
                Name = name,
                Min = minV,
                Max = maxV,
                Step = step,
                Value = state,
            }

            local function setValue(value, silent)
                local snapped = snap(value)
                state = snapped
                handle.Value = snapped
                raw.Set(snapped)
                if not silent then
                    safeCall(config.Callback, snapped)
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
                updateRowDesc(handle.Row, text)
            end

            function handle:Destroy()
                handle.Row:Destroy()
            end

            raw.Set(state)
            register("slider", handle)
            safeCall(config.Callback, state)
            return handle
        end

        local function buildTextBox(target, config)
            local name = tostring(config.Name or config.Title or "TextBox")
            local desc = cleanDesc(config.Description)
            local raw = target:AddInput({
                Name = name,
                Desc = desc,
                Placeholder = tostring(config.Placeholder or ""),
                Default = "",
                ClearOnFocus = config.ClearOnFocus == true,
            })

            local box = raw.Row:FindFirstChildOfClass("TextBox")
            if not box then
                for _, child in ipairs(raw.Row:GetDescendants()) do
                    if child:IsA("TextBox") then
                        box = child
                        break
                    end
                end
            end
            if box then
                box.ClearTextOnFocus = config.ClearOnFocus == true
            end

            local state = ""
            local handle = {
                _raw = raw,
                Row = raw.Row,
                _frame = raw.Row,
                Name = name,
                Value = state,
            }

            if box then
                box.FocusLost:Connect(function()
                    local text = box.Text
                    state = text
                    handle.Value = text
                    safeCall(config.Callback, text)
                end)
            end

            function handle:Set(text, silent)
                local value = tostring(text or "")
                state = value
                handle.Value = value
                raw.Set(value)
                if not silent then
                    safeCall(config.Callback, value)
                end
            end

            function handle:SetValue(text, silent)
                handle:Set(text, silent)
            end

            function handle:Get()
                return state
            end

            function handle:SetPlaceholder(text)
                raw.SetPlaceholder(tostring(text or ""))
            end

            function handle:SetDesc(text)
                updateRowDesc(handle.Row, text)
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
            local label = target:AddLabel("")
            local handle = {
                _raw = label,
                Label = label,
                Name = title,
                Title = title,
                Desc = body,
            }

            handle.SetDesc = function(self, text)
                self.Desc = tostring(text or "")
                local safeBody = escapeRich(self.Desc)
                self.Label.Text = "<b>" .. escapeRich(self.Title) .. "</b>" .. (safeBody ~= "" and ("\n" .. safeBody) or "")
            end

            handle.SetTitle = function(self, text)
                self.Title = tostring(text or "")
                self.SetDesc(self, self.Desc)
            end

            handle.Destroy = function(self)
                if self.Label then
                    self.Label:Destroy()
                end
            end

            handle.SetDesc(handle, body)
            register("paragraph", handle)
            return handle
        end

        function window:MakeTab(tabConfig)
            tabConfig = type(tabConfig) == "table" and tabConfig or {}
            local tabTitle = tostring(tabConfig.Title or tabConfig.Name or "Tab")
            local icon = resolveIcon(tabConfig.Icon, tabTitle)
            local nzTab = nz:AddTab({
                Name = tabTitle,
                Desc = tostring(tabConfig.Desc or ""),
                Icon = icon,
            })
            stats.tabs = stats.tabs + 1

            local state = {
                nz = nzTab,
                currentSection = nil,
            }
            local tab = {
                _raw = nzTab,
                Name = tabTitle,
                State = state,
            }

            function tab:AddSection(title)
                if type(title) == "table" then
                    title = title.Title or title.Name or "Section"
                end
                state.currentSection = state.nz:AddSection({
                    Name = tostring(title or "Section"),
                    Desc = "",
                    Icon = "settings",
                })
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
            nz.Scale.Scale = s
        end

        function window:Notify(notifyConfig)
            notifyConfig = type(notifyConfig) == "table" and notifyConfig or {}
            nz.Notify({
                Title = notifyConfig.Title or "VOIDWARE",
                Content = notifyConfig.Content or notifyConfig.Desc or "",
                Time = notifyConfig.Duration or notifyConfig.Time or 4,
            })
        end

        function window:Show()
            nz.SetOpen(true)
        end

        function window:Hide()
            nz.SetOpen(false)
        end

        function window:Toggle()
            nz.SetOpen(not nz.Open)
        end

        function window:Destroy()
            nz.Destroy()
        end

        window._nz = nz
        window.Window = nz
        window.Tabs = tabs
        window.Controls = controls
        window.Stats = stats

        if getgenv then
            getgenv().__VOIDWARE_UI = {
                Window = nz,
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
-- the library table whose MakeWindow builds the single NightZ window.
return __buildUi()
