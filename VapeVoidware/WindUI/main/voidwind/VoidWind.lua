--[[
	VoidWind: Voidware's UI library.
	Direction: an instrument panel behind glass. Graphite surfaces, hairline edges, one accent used for state only,
	Product Sans, real depth (soft shadow, rim light, blur of the game behind the window).
	API follows the Obsidian/Linoria shape the Voidware scripts already use:
	Library:CreateWindow -> Window:AddTab -> Tab:AddLeftGroupbox -> Groupbox:AddToggle...
]]

if getgenv().VoidWindLib then pcall(function() getgenv().VoidWindLib:Unload() end) end
local cloneref = cloneref or function(x) return x end
local function svc(name) return cloneref(game:GetService(name)) end
local TweenService, UIS, RunService, HttpService, CoreGui, Lighting =
	svc("TweenService"), svc("UserInputService"), svc("RunService"), svc("HttpService"), svc("CoreGui"), svc("Lighting")

local Library = {
	Version = "1.1.0",
	Options = {},
	Toggles = {},
	Controls = {},
	Pins = {},
	History = {},
	Folder = "voidwind",
	MenuKey = Enum.KeyCode.RightShift,
	_conns = {},
	_binds = {},
	_paints = {},
	_fx = {},
	_cards = {},
	_corners = {},
	_layoutHooks = {},
	_unload = {},
	Unloaded = false,
}

-- ===== helpers =====
local function connect(signal, fn)
	local c = signal:Connect(fn)
	table.insert(Library._conns, c)
	return c
end

local FONT_REG, FONT, FONT_BOLD = Enum.Font.Gotham, Enum.Font.GothamMedium, Enum.Font.GothamBold
local FACES = {} -- filled by the font loader: [Enum.Font] -> FontFace

local function new(class, props, kids)
	local inst = Instance.new(class)
	local parent
	for k, v in props or {} do
		if k == "Parent" then parent = v else inst[k] = v end
	end
	for _, c in kids or {} do c.Parent = inst end
	if FACES[FONT] and (class == "TextLabel" or class == "TextButton" or class == "TextBox") then
		inst.FontFace = FACES[inst.Font] or FACES[FONT]
		-- remember the designed size so the text size slider can scale it
		inst:SetAttribute("BaseTextSize", inst.TextSize)
		local fs = Library.FontScale
		if fs and fs ~= 1 then inst.TextSize = math.clamp(math.floor(inst.TextSize * fs + 0.5), 8, 40) end
	end
	if parent then inst.Parent = parent end
	return inst
end

local EASE, DIR = Enum.EasingStyle, Enum.EasingDirection
local function tw(inst, t, props, style, dir)
	local tween = TweenService:Create(inst, TweenInfo.new(t, style or EASE.Quint, dir or DIR.Out), props)
	tween:Play()
	return tween
end

local function corner(parent, r)
	-- round things (radius 20 and up) stay round; everything else follows the corner style
	if r > 18 or not Library.Curve then return new("UICorner", { CornerRadius = UDim.new(0, r), Parent = parent }) end
	local c = new("UICorner", { CornerRadius = UDim.new(0, math.floor(r * Library.Curve + 0.5)), Parent = parent })
	table.insert(Library._corners, { c, r })
	return c
end
local function pad(parent, l, t, r, b)
	return new("UIPadding", { PaddingLeft = UDim.new(0, l), PaddingTop = UDim.new(0, t), PaddingRight = UDim.new(0, r or l), PaddingBottom = UDim.new(0, b or t), Parent = parent })
end
local function list(parent, gap, dir, ha, va)
	return new("UIListLayout", {
		Padding = UDim.new(0, gap or 0),
		FillDirection = dir or Enum.FillDirection.Vertical,
		HorizontalAlignment = ha or Enum.HorizontalAlignment.Left,
		VerticalAlignment = va or Enum.VerticalAlignment.Top,
		SortOrder = Enum.SortOrder.LayoutOrder,
		Parent = parent,
	})
end
local function safeCall(fn, ...)
	if type(fn) ~= "function" then return end
	local ok, err = pcall(fn, ...)
	if not ok then warn("[VoidWind] callback error: " .. tostring(err)) end
end

-- ===== theme: one tinted neutral ramp + one accent =====
local C3 = Color3.fromRGB
local WHITE = Color3.new(1, 1, 1)
local function makeTheme(bg, accent, onAccent)
	local tint = accent:Lerp(WHITE, 0.4)
	return {
		Window = bg,
		Grad = bg:Lerp(accent, 0.2),
		Panel = bg:Lerp(tint, 0.04),
		Card = bg:Lerp(tint, 0.075),
		Field = bg:Lerp(tint, 0.13),
		Hover = bg:Lerp(tint, 0.22),
		Stroke = bg:Lerp(tint, 0.32),
		Text = C3(238, 240, 246):Lerp(accent, 0.05),
		Sub = C3(158, 164, 178):Lerp(accent, 0.2),
		Faint = C3(104, 110, 124):Lerp(accent, 0.2),
		Accent = accent,
		Accent2 = accent,
		OnAccent = onAccent or bg:Lerp(C3(0, 0, 0), 0.3),
		Good = C3(94, 205, 150),
		Warn = C3(232, 176, 80),
		Bad = C3(236, 100, 108),
	}
end
-- hex colours and base64 (look codes, config codes)
local function toHex(c) return string.format("%02x%02x%02x", math.round(c.R * 255), math.round(c.G * 255), math.round(c.B * 255)) end
local function fromHex(str)
	str = tostring(str or ""):gsub("#", ""):gsub("%s", "")
	if #str ~= 6 or str:find("%X") then return nil end
	return C3(tonumber(str:sub(1, 2), 16), tonumber(str:sub(3, 4), 16), tonumber(str:sub(5, 6), 16))
end
local B64 = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
function Library.B64Encode(data)
	local out = {}
	for i = 1, #data, 3 do
		local a, b, c = data:byte(i, i + 2)
		local n = a * 65536 + (b or 0) * 256 + (c or 0)
		local c1, c2, c3, c4 = n // 262144 % 64, n // 4096 % 64, n // 64 % 64, n % 64
		out[#out + 1] = B64:sub(c1 + 1, c1 + 1) .. B64:sub(c2 + 1, c2 + 1) .. (if b then B64:sub(c3 + 1, c3 + 1) else "=") .. (if c then B64:sub(c4 + 1, c4 + 1) else "=")
	end
	return table.concat(out)
end
function Library.B64Decode(str)
	str = str:gsub("[^%w%+/=]", "")
	local out = {}
	for i = 1, #str, 4 do
		local v = {}
		for j = 0, 3 do
			local ch = str:sub(i + j, i + j)
			v[j + 1] = if ch == "=" or ch == "" then 0 else (B64:find(ch, 1, true) or 1) - 1
		end
		local n = v[1] * 262144 + v[2] * 4096 + v[3] * 64 + v[4]
		local cut = if str:sub(i + 2, i + 2) == "=" then 2 elseif str:sub(i + 3, i + 3) == "=" then 1 else 0
		out[#out + 1] = string.char(n // 65536 % 256, n // 256 % 256, n % 256):sub(1, 3 - cut)
	end
	return table.concat(out)
end
Library.ToHex, Library.FromHex = toHex, fromHex

Library.Themes = {
	Signal = makeTheme(C3(10, 25, 26), C3(88, 224, 196)),
	Frost = makeTheme(C3(12, 21, 38), C3(112, 176, 255)),
	Ocean = makeTheme(C3(8, 27, 40), C3(64, 200, 232)),
	Midnight = makeTheme(C3(12, 13, 36), C3(120, 140, 255)),
	Void = makeTheme(C3(23, 14, 42), C3(160, 132, 255)),
	Sakura = makeTheme(C3(38, 21, 32), C3(246, 170, 196)),
	Rose = makeTheme(C3(40, 16, 29), C3(244, 128, 176)),
	Sunset = makeTheme(C3(42, 18, 27), C3(255, 120, 130)),
	Crimson = makeTheme(C3(40, 12, 17), C3(240, 92, 100)),
	Ember = makeTheme(C3(40, 23, 12), C3(255, 150, 84)),
	Gold = makeTheme(C3(36, 29, 12), C3(238, 196, 92)),
	Forest = makeTheme(C3(12, 31, 19), C3(124, 214, 110)),
	Mono = makeTheme(C3(21, 21, 23), C3(226, 228, 234)),
}
Library.ThemeOrder = { "Signal", "Frost", "Ocean", "Midnight", "Void", "Sakura", "Rose", "Sunset", "Crimson", "Ember", "Gold", "Forest", "Mono" }
Library.Brand = "Voidware"
Library.ThemeName = "Signal"
Library.Theme = Library.Themes.Signal

local function bind(inst, prop, key)
	table.insert(Library._binds, { inst, prop, key })
	inst[prop] = Library.Theme[key]
end

-- ===== saved preferences =====
local prefs = {}
local saving = false
local function prefsPath() return Library.Folder .. "/prefs.json" end
pcall(function()
	if isfile and isfile(prefsPath()) then
		local d = HttpService:JSONDecode(readfile(prefsPath()))
		if type(d) == "table" then prefs = d end
	end
end)
local function savePref(key, value)
	prefs[key] = value
	if saving then return end
	saving = true
	task.delay(0.6, function()
		saving = false
		pcall(function()
			if makefolder and not isfolder(Library.Folder) then makefolder(Library.Folder) end
			writefile(prefsPath(), HttpService:JSONEncode(prefs))
		end)
	end)
end
function Library:GetPref(key, default)
	local v = prefs[key]
	if v == nil then return default end
	return v
end
function Library:SetPref(key, value) savePref(key, value) end
if prefs.customBg and prefs.customAccent and fromHex(prefs.customBg) and fromHex(prefs.customAccent) then
	Library.Themes.Custom = makeTheme(fromHex(prefs.customBg), fromHex(prefs.customAccent))
end
if prefs.theme and Library.Themes[prefs.theme] then
	Library.ThemeName, Library.Theme = prefs.theme, Library.Themes[prefs.theme]
end

-- ===== assets: Product Sans + the soft shadow image (same files Rise uses), with built-in fallbacks =====
local SOFT = { Image = "", Slice = Rect.new(80, 80, 112, 112), Spread = 48 }
do
	local DIRS = Library.Folder .. "/assets"
	local URL = getgenv().VW_ASSET_URL or "https://files.vapevoidware.xyz/VapeVoidware/VoidWind/main/assets/"
	local function ensureDirs()
		pcall(function()
			if not isfolder(Library.Folder) then makefolder(Library.Folder) end
			if not isfolder(DIRS) then makefolder(DIRS) end
		end)
	end
	local function asset(name, minSize)
		local path = DIRS .. "/" .. name
		local ok, data = pcall(readfile, path)
		if not (ok and type(data) == "string" and #data >= minSize) then
			data = game:HttpGet(URL .. name, true)
			assert(#data >= minSize, "bad asset " .. name)
			ensureDirs()
			writefile(path, data)
		end
		return getcustomasset(path)
	end
	local ok = pcall(function() SOFT.Image = asset("glow.png", 1000) end)
	if not ok then SOFT.Image, SOFT.Slice, SOFT.Spread = "rbxassetid://1316045217", Rect.new(14, 14, 114, 114), 10 end

	local family
	pcall(function()
		local faces = {}
		for _, f in { { "light", 300 }, { "regular", 400 }, { "medium", 500 }, { "bold", 700 } } do
			table.insert(faces, { name = f[1], weight = f[2], style = "normal", assetId = asset("product_sans_" .. f[1] .. ".ttf", 20000) })
		end
		ensureDirs()
		writefile(Library.Folder .. "/font.json", HttpService:JSONEncode({ name = "Product Sans", faces = faces }))
		family = getcustomasset(Library.Folder .. "/font.json")
		-- some executors give an asset id the text engine can't use: measure a word first
		local params = Instance.new("GetTextBoundsParams")
		params.Text, params.Size, params.Font = "VoidWind", 16, Font.new(family)
		assert(svc("TextService"):GetTextBoundsAsync(params).X > 0)
	end)
	local function face(weight)
		if family then
			local ok2, f = pcall(Font.new, family, weight)
			if ok2 then return f end
		end
		return Font.new("rbxasset://fonts/families/BuilderSans.json", weight)
	end
	FACES[FONT_REG] = face(Enum.FontWeight.Regular)
	FACES[FONT] = face(Enum.FontWeight.Medium)
	FACES[FONT_BOLD] = face(Enum.FontWeight.Bold)
	Library.FontIsProductSans = family ~= nil
end

-- ===== depth helpers (the Rise recipe: soft 9-slice shadow, rim light, sheen) =====
local function halo(parent, spread, color, transparency, props)
	local img = new("ImageLabel", {
		Name = "Halo", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.new(1, spread * 2, 1, spread * 2), Image = SOFT.Image, ImageColor3 = color or Color3.new(0, 0, 0),
		ImageTransparency = transparency or 0.5, ScaleType = Enum.ScaleType.Slice, SliceCenter = SOFT.Slice,
		SliceScale = spread / SOFT.Spread, ZIndex = 0,
	})
	for k, v in props or {} do img[k] = v end
	img.Parent = parent
	return img
end

-- a 1px edge that catches light on two corners and nearly vanishes in between
local function rim(parent, strength)
	local line = new("UIStroke", { Thickness = 1, Color = WHITE, Transparency = 0, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = parent })
	new("UIGradient", { Rotation = 62, Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1 - strength), NumberSequenceKeypoint.new(0.32, 0.93),
		NumberSequenceKeypoint.new(0.7, 0.95), NumberSequenceKeypoint.new(1, 1 - strength * 0.55),
	}), Parent = line })
	return line
end

-- plain hairline: white at low opacity, so it works on every theme
local function hairline(parent, transparency)
	return new("UIStroke", { Thickness = 1, Color = WHITE, Transparency = transparency or 0.93, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = parent })
end

local function sheen(parent, radius, transparency)
	local light = new("Frame", { Name = "Sheen", Size = UDim2.fromScale(1, 1), BackgroundColor3 = WHITE, BorderSizePixel = 0, ZIndex = 0, Parent = parent })
	corner(light, radius)
	new("UIGradient", { Rotation = 78, Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, transparency or 0.95), NumberSequenceKeypoint.new(0.4, 0.99), NumberSequenceKeypoint.new(1, 1),
	}), Parent = light })
	return light
end

-- ===== icons (Lucide, one image per icon) =====
local IconIds
pcall(function()
	IconIds = loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/Icons/refs/heads/main/lucide/dist/Icons.lua"))()
end)
local function setIcon(img, name)
	local ALIAS = { ["bar-chart-3"] = "chart-bar", ["bar-chart"] = "chart-bar", ["home"] = "house", ["shopping-cart"] = "shopping-cart" }
	local id = IconIds and name and (IconIds[name] or IconIds[ALIAS[name] or ""] or IconIds["layers"])
	if type(id) == "string" then img.Image = id return true end
	img.Image = ""
	return false
end
local function iconLabel(parent, name, size, colorKey)
	local img = new("ImageLabel", { BackgroundTransparency = 1, Size = UDim2.fromOffset(size, size), Parent = parent })
	bind(img, "ImageColor3", colorKey or "Sub")
	setIcon(img, name)
	return img
end

-- download an image once, keep it in the assets folder, return a rbxasset url (nil if anything fails)
function Library:FetchImage(url, file)
	local path = Library.Folder .. "/assets/" .. file
	local ok, res = pcall(function()
		if not (isfile and isfile(path)) then
			local data = game:HttpGet(url, true)
			if #data < 500 then error("empty") end
			writefile(path, data)
		end
		return getcustomasset(path)
	end)
	return ok and res or nil
end

-- ===== gui root =====
local Gui
local function guiParent() return (gethui and gethui()) or CoreGui end
local function ensureGui()
	if Gui then return Gui end
	pcall(function()
		local old = guiParent():FindFirstChild("VoidWind")
		if old then old:Destroy() end
	end)
	Gui = new("ScreenGui", { Name = "VoidWind", ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 999999, IgnoreGuiInset = true })
	pcall(function() if syn and syn.protect_gui then syn.protect_gui(Gui) end end)
	Gui.Parent = guiParent()
	return Gui
end
local function isTouch() return getgenv().VW_FAKE_VIEWPORT ~= nil or (UIS.TouchEnabled and not UIS.MouseEnabled) end

-- ===== notifications =====
local ToastHolder
Library.NoticeSpots = { "Top", "Top right", "Bottom", "Bottom right" }
local SPOTS = {
	Top = { Vector2.new(0.5, 0), UDim2.new(0.5, 0, 0, 64), Enum.HorizontalAlignment.Center },
	["Top right"] = { Vector2.new(1, 0), UDim2.new(1, -16, 0, 64), Enum.HorizontalAlignment.Right },
	Bottom = { Vector2.new(0.5, 1), UDim2.new(0.5, 0, 1, -96), Enum.HorizontalAlignment.Center },
	["Bottom right"] = { Vector2.new(1, 1), UDim2.new(1, -16, 1, -96), Enum.HorizontalAlignment.Right },
}
local ToastList
local function noticeSpot() return SPOTS[Library:GetPref("noticeSpot", "Top")] or SPOTS.Top end
local function ensureToasts()
	if ToastHolder then return ToastHolder end
	local sp = noticeSpot()
	ToastHolder = new("Frame", {
		Name = "Toasts", BackgroundTransparency = 1, AnchorPoint = sp[1], Position = sp[2],
		Size = UDim2.fromOffset(0, 0), AutomaticSize = Enum.AutomaticSize.XY, ZIndex = 200, Parent = ensureGui(),
	})
	ToastList = list(ToastHolder, 8, nil, sp[3])
	new("UIScale", { Scale = isTouch() and 0.88 or 1, Parent = ToastHolder })
	return ToastHolder
end

local TYPE_COLOR = { info = "Sub", success = "Good", warn = "Warn", error = "Bad" }
local TYPE_ICON = { info = "info", success = "check", warn = "triangle-alert", error = "circle-x" }

function Library:SetNoticeSpot(name)
	if not SPOTS[name] then return end
	savePref("noticeSpot", name)
	if ToastHolder then
		local sp = SPOTS[name]
		ToastHolder.AnchorPoint, ToastHolder.Position, ToastList.HorizontalAlignment = sp[1], sp[2], sp[3]
	end
end
local ActiveToasts = {}
function Library:Notify(a, b)
	if Library.Unloaded then return end
	local d = if type(a) == "table" then a else { Description = tostring(a), Time = tonumber(b) or 4 }
	local kind = d.Type or "info"
	local text, title, dur = tostring(d.Description or d.Text or ""), d.Title, (d.Time or 4) * Library:GetPref("noticeTime", 1)
	local slide = if (Library:GetPref("noticeSpot", "Top")):find("Bottom") then 44 else -44
	local buttons = if type(d.Buttons) == "table" then d.Buttons else {}
	local key = tostring(title) .. "\n" .. text .. "\n" .. kind
	local last = Library.History[1]
	if last and last.key == key then
		last.count += 1
		last.at = os.time()
	else
		table.insert(Library.History, 1, { title = title, text = text, kind = kind, at = os.time(), key = key, count = 1 })
		if #Library.History > 40 then table.remove(Library.History) end
	end
	if Library._onHistory then Library._onHistory() end

	-- the same message again: count it and restart its timer instead of stacking a copy
	local same = ActiveToasts[key]
	if same and #buttons == 0 and same.alive() then
		same.again()
		return same.handle
	end

	local holder = new("Frame", { BackgroundTransparency = 1, Size = UDim2.fromOffset(0, 0), AutomaticSize = Enum.AutomaticSize.XY, Parent = ensureToasts() })
	local card = new("Frame", { Position = UDim2.fromOffset(0, slide), Size = UDim2.fromOffset(0, 0), AutomaticSize = Enum.AutomaticSize.XY, BackgroundTransparency = 0.04, BorderSizePixel = 0, Parent = holder })
	bind(card, "BackgroundColor3", "Card")
	corner(card, 12)
	halo(card, 20, nil, 0.62, { ZIndex = 0 })
	hairline(card, 0.88)
	new("UISizeConstraint", { MinSize = Vector2.new(210, 48), MaxSize = Vector2.new(340, 400), Parent = card })
	local row = new("Frame", { BackgroundTransparency = 1, Size = UDim2.fromOffset(0, 0), AutomaticSize = Enum.AutomaticSize.XY, Parent = card })
	pad(row, 10, 10, 34, 12)
	list(row, 10, Enum.FillDirection.Horizontal, nil, Enum.VerticalAlignment.Center)
	local well = new("Frame", { Size = UDim2.fromOffset(28, 28), BackgroundTransparency = 0.82, BorderSizePixel = 0, LayoutOrder = 1, Parent = row })
	bind(well, "BackgroundColor3", if TYPE_COLOR[kind] == "Sub" then "Accent" else TYPE_COLOR[kind])
	corner(well, 14)
	local ic = iconLabel(well, TYPE_ICON[kind], 14, if TYPE_COLOR[kind] == "Sub" then "Accent" else TYPE_COLOR[kind])
	ic.AnchorPoint = Vector2.new(0.5, 0.5)
	ic.Position = UDim2.fromScale(0.5, 0.5)
	local body = new("Frame", { BackgroundTransparency = 1, Size = UDim2.fromOffset(0, 0), AutomaticSize = Enum.AutomaticSize.XY, LayoutOrder = 2, Parent = row })
	new("UISizeConstraint", { MaxSize = Vector2.new(270, 400), Parent = body })
	list(body, 1)
	if title then
		local t = new("TextLabel", { BackgroundTransparency = 1, Size = UDim2.fromOffset(0, 18), AutomaticSize = Enum.AutomaticSize.X, Font = FONT, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left, Text = tostring(title), LayoutOrder = 1, Parent = body })
		bind(t, "TextColor3", "Text")
	end
	local msg = new("TextLabel", { BackgroundTransparency = 1, Size = UDim2.fromOffset(0, 0), AutomaticSize = Enum.AutomaticSize.XY, Font = if title then FONT_REG else FONT, TextSize = 13, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, Text = text, LayoutOrder = 2, Parent = body })
	bind(msg, "TextColor3", if title then "Sub" else "Text")
	if #buttons > 0 then
		local bar = new("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 34), LayoutOrder = 3, Parent = body })
		list(bar, 6, Enum.FillDirection.Horizontal, nil, Enum.VerticalAlignment.Bottom)
		pad(bar, 0, 6, 0, 0)
		for i, bt in buttons do
			local btn = new("TextButton", { Size = UDim2.fromOffset(0, 26), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = if i == 1 then 0 else 0.4, Text = "", AutoButtonColor = false, BorderSizePixel = 0, LayoutOrder = i, Parent = bar })
			bind(btn, "BackgroundColor3", if i == 1 then "Accent" else "Field")
			corner(btn, 8)
			pad(btn, 12, 0, 12, 0)
			local l = new("TextLabel", { BackgroundTransparency = 1, Size = UDim2.fromOffset(0, 26), AutomaticSize = Enum.AutomaticSize.X, Font = FONT, TextSize = 12, Text = tostring(bt.Text or bt[1] or "OK"), Parent = btn })
			bind(l, "TextColor3", if i == 1 then "OnAccent" else "Text")
			connect(btn.MouseButton1Click, function()
				safeCall(bt.Callback or bt[2])
				if bt.Keep ~= true then Library._dismissToast(holder) end
			end)
		end
	end
	local prog = new("Frame", { AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 12, 1, -4), Size = UDim2.new(1, -24, 0, 2), BorderSizePixel = 0, BackgroundTransparency = 0.7, ZIndex = 3, Parent = card })
	prog.Name = "Progress"
	bind(prog, "BackgroundColor3", if TYPE_COLOR[kind] == "Sub" then "Accent" else TYPE_COLOR[kind])
	corner(prog, 1)
	-- a small x, always there on touch, on hover otherwise
	local x = new("TextButton", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, 8), Size = UDim2.fromOffset(22, 22), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 4, Parent = card })
	local xi = iconLabel(x, "x", 12, "Faint")
	xi.AnchorPoint, xi.Position, xi.ZIndex = Vector2.new(0.5, 0.5), UDim2.fromScale(0.5, 0.5), 5
	xi.ImageTransparency = if isTouch() then 0.3 else 1
	connect(card.MouseEnter, function() tw(xi, 0.15, { ImageTransparency = 0.2 }) end)
	connect(card.MouseLeave, function() if not isTouch() then tw(xi, 0.2, { ImageTransparency = 1 }) end end)
	local count = 1
	local badge = new("TextLabel", { AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -10, 1, -10), Size = UDim2.fromOffset(0, 16), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 0.8, BorderSizePixel = 0, Font = FONT, TextSize = 11, Text = "", Visible = false, ZIndex = 4, Parent = card })
	bind(badge, "BackgroundColor3", "Accent")
	bind(badge, "TextColor3", "Text")
	corner(badge, 8)
	pad(badge, 6, 0, 6, 0)

	local token, gone = 0, false
	local item = { handle = {} }
	local function run()
		token += 1
		local mine = token
		prog.Size = UDim2.new(1, -24, 0, 2)
		tw(prog, dur, { Size = UDim2.new(0, 0, 0, 2) }, EASE.Linear)
		task.delay(dur, function() if token == mine and not gone then Library._dismissToast(holder) end end)
	end
	function item.alive() return not gone and holder.Parent ~= nil end
	function item.again()
		count += 1
		badge.Text = "x" .. count
		badge.Visible = true
		run()
	end
	item.handle.Dismiss = function() Library._dismissToast(holder) end
	holder:SetAttribute("Toast", true)
	ActiveToasts[key] = item
	Library._toastInfo = Library._toastInfo or {}
	Library._toastInfo[holder] = { card = card, slide = slide, key = key, mark = function() gone = true end }
	connect(x.MouseButton1Click, function() Library._dismissToast(holder) end)

	tw(card, 0.4, { Position = UDim2.fromOffset(0, 0) }, EASE.Quint)
	run()
	local shown = {}
	for _, c in ToastHolder:GetChildren() do if c:IsA("Frame") then table.insert(shown, c) end end
	if #shown > 5 then Library._dismissToast(shown[1]) end
	return item.handle
end
function Library._dismissToast(holder)
	local info = Library._toastInfo and Library._toastInfo[holder]
	if not info or not holder.Parent then return end
	Library._toastInfo[holder] = nil
	info.mark()
	if ActiveToasts[info.key] and not ActiveToasts[info.key].alive() then ActiveToasts[info.key] = nil end
	tw(info.card, 0.28, { Position = UDim2.fromOffset(0, info.slide) }, EASE.Quint, DIR.In)
	task.delay(0.3, function() holder:Destroy() end)
end

function Library:SetTheme(name)
	local th = Library.Themes[name]
	if not th then return end
	local from = Library.Theme
	Library.ThemeName, Library.Theme = name, th
	for i = #Library._binds, 1, -1 do
		local b = Library._binds[i]
		if b[1].Parent == nil then table.remove(Library._binds, i) else tw(b[1], 0.6, { [b[2]] = th[b[3]] }, EASE.Quint) end
	end
	for _, f in Library._paints do pcall(f) end
	-- things a tween cannot do (gradients) are blended by hand
	local token = {}
	Library._fxToken = token
	task.spawn(function()
		local t0 = os.clock()
		repeat
			local x = math.min((os.clock() - t0) / 0.6, 1)
			local a = 1 - (1 - x) ^ 4
			for _, f in Library._fx do pcall(f, a, from, th) end
			task.wait()
		until x >= 1 or Library._fxToken ~= token
	end)
	savePref("theme", name)
end

-- your own theme: any background and accent colour, kept as "Custom"
function Library:SetCustomTheme(bg, accent)
	Library.Themes.Custom = makeTheme(bg, accent)
	savePref("customBg", toHex(bg))
	savePref("customAccent", toHex(accent))
	Library:SetTheme("Custom")
end

function Library:OnUnload(fn) table.insert(Library._unload, fn) end
function Library:Unload()
	if Library.Unloaded then return end
	Library.Unloaded = true
	for _, fn in Library._unload do safeCall(fn) end
	for _, c in Library._conns do pcall(function() c:Disconnect() end) end
	if Gui then Gui:Destroy() end
	getgenv().VoidWindLoaded = nil
end

-- ===== tabs, groupboxes, controls =====
-- Rows are flat: no box inside a box. A row is a 40px strip with a hairline under it; hover is one surface step.
local Groupbox = {}
Groupbox.__index = Groupbox
local Tab = {}
Tab.__index = Tab
local WindowObj = {}
WindowObj.__index = WindowObj

local Options, Toggles = Library.Options, Library.Toggles
getgenv().Options, getgenv().Toggles = Options, Toggles

local function textLabel(parent, text, size, colorKey, font, props)
	local l = new("TextLabel", {
		BackgroundTransparency = 1, Text = text, TextSize = size, Font = font or FONT,
		TextXAlignment = Enum.TextXAlignment.Left, Parent = parent,
	})
	for k, v in props or {} do l[k] = v end
	bind(l, "TextColor3", colorKey or "Text")
	return l
end

local function rowHeight() return isTouch() and 44 or 40 end

-- ===== pins (Quick Bar) =====
local pinKey = function() return "pins_" .. tostring(game.GameId) end
local pinned = {}
for _, id in prefs[pinKey()] or {} do pinned[id] = true end
local QuickBar
local function refreshQuickBar() if QuickBar then QuickBar.refresh() end end
local function savePins()
	local out = {}
	for id in pinned do table.insert(out, id) end
	table.sort(out)
	savePref(pinKey(), out)
	refreshQuickBar()
end

local function paintPin(ctl, hovered)
	local btn = ctl._pinBtn
	if not btn then return end
	local on = pinned[ctl.Id]
	tw(btn, 0.18, {
		ImageColor3 = if on then Library.Theme.Accent else Library.Theme.Sub,
		ImageTransparency = if on then 0 elseif hovered or isTouch() then 0.35 else 1,
	})
end

function Library:SetPinned(id, on)
	pinned[id] = on and true or nil
	savePins()
	local c = Library.Controls[id]
	if c then paintPin(c) end
end

local function addPin(row, ctl, rightOffset)
	if not ctl.Id then return end
	local btn = new("ImageButton", {
		BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -rightOffset, 0.5, 0),
		Size = UDim2.fromOffset(16, 16), Parent = row, AutoButtonColor = false, ImageTransparency = 1,
	})
	setIcon(btn, "pin")
	ctl._pinBtn = btn
	paintPin(ctl)
	table.insert(Library._paints, function() paintPin(ctl) end)
	connect(row.MouseEnter, function() paintPin(ctl, true) end)
	connect(row.MouseLeave, function() paintPin(ctl, false) end)
	connect(btn.MouseButton1Click, function()
		Library:SetPinned(ctl.Id, not pinned[ctl.Id])
		Library:Notify({ Description = if pinned[ctl.Id] then "Pinned to Quick Bar: " .. ctl.Text else "Unpinned: " .. ctl.Text, Time = 2 })
	end)
end

local function register(group, ctl)
	ctl.Tab = group.Tab
	if ctl.Id then Library.Controls[ctl.Id] = ctl end
	if ctl.Tooltip and ctl.Row then Library:Tooltip(ctl.Row, ctl.Tooltip) end
end

-- ===== groupbox =====
function Tab:_group(side, title, icon)
	local g = setmetatable({ Tab = self, Title = title }, Groupbox)
	local card = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = Library:GetPref("look_cards", 35) / 100, BorderSizePixel = 0, Parent = self[side] })
	table.insert(Library._cards, card)
	bind(card, "BackgroundColor3", "Card")
	corner(card, 12)
	hairline(card, 0.93)
	list(card, 0)

	local head = new("TextButton", { Size = UDim2.new(1, 0, 0, 40), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, LayoutOrder = 1, Parent = card })
	local ic = iconLabel(head, icon or "layers", 16, "Sub")
	ic.AnchorPoint = Vector2.new(0, 0.5)
	ic.Position = UDim2.new(0, 16, 0.5, 0)
	textLabel(head, title, 14, "Text", FONT, { Position = UDim2.fromOffset(40, 0), Size = UDim2.new(1, -80, 1, 0), TextTruncate = Enum.TextTruncate.AtEnd })
	local chev = iconLabel(head, "chevron-down", 16, "Faint")
	chev.AnchorPoint = Vector2.new(1, 0.5)
	chev.Position = UDim2.new(1, -14, 0.5, 0)

	local body = new("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = 2, Parent = card })
	pad(body, 4, 0, 4, 8)
	list(body, 0, nil, Enum.HorizontalAlignment.Center)
	g.Body, g.Card = body, card
	local open = true
	connect(head.MouseButton1Click, function()
		open = not open
		body.Visible = open
		tw(chev, 0.25, { Rotation = if open then 0 else -90 })
	end)
	return g
end

function Tab:AddLeftGroupbox(title, icon) return self:_group("Left", title, icon) end
function Tab:AddRightGroupbox(title, icon) return self:_group("Right", title, icon) end

-- a flat row: transparent, hover = one surface step, hairline under it (hidden on the last row by the list end padding)
function Groupbox:_row(h)
	local r = new("Frame", { Size = UDim2.new(1, 0, 0, h or rowHeight()), BackgroundColor3 = WHITE, BackgroundTransparency = 1, BorderSizePixel = 0, Parent = self.Body })
	corner(r, 8)
	r.ClipsDescendants = true
	-- a soft dot grows from the press point
	connect(r.InputBegan, function(i)
		if (i.UserInputType ~= Enum.UserInputType.MouseButton1 and i.UserInputType ~= Enum.UserInputType.Touch) or Library:GetPref("look_lowlag", false) then return end
		local sc = Library.Window and Library.Window.Scale and Library.Window.Scale.Scale or 1
		local at = (Vector2.new(i.Position.X, i.Position.Y) - r.AbsolutePosition) / math.max(sc, 0.01)
		local dot = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(at.X, at.Y), Size = UDim2.fromOffset(8, 8), BackgroundTransparency = 0.82, BorderSizePixel = 0, ZIndex = 0, Parent = r })
		bind(dot, "BackgroundColor3", "Accent")
		corner(dot, 100)
		local big = r.AbsoluteSize.X / math.max(sc, 0.01) * 1.6
		tw(dot, 0.55, { Size = UDim2.fromOffset(big, big), BackgroundTransparency = 1 }, EASE.Quad)
		task.delay(0.6, function() dot:Destroy() end)
	end)
	connect(r.MouseEnter, function() tw(r, 0.15, { BackgroundTransparency = 0.95 }) end)
	connect(r.MouseLeave, function() tw(r, 0.2, { BackgroundTransparency = 1 }) end)
	return r
end

local function fire(ctl, value)
	safeCall(ctl.Callback, value)
	if ctl.Kind == "toggle" and Library._onToggle then Library._onToggle() end
	if Library._onAny then Library._onAny() end
	for _, f in ctl._changed do safeCall(f, value) end
end

local function newCtl(id, cfg)
	return { Id = id, Text = cfg.Text or id, Tooltip = cfg.Tooltip, Callback = cfg.Callback, NoSave = cfg.NoSave, SaveInput = cfg.Save, _changed = {}, Value = cfg.Default,
		OnChanged = function(self, f) table.insert(self._changed, f) end }
end

-- a label on the left of a row
local function rowLabel(row, text, rightGap)
	return textLabel(row, text, if #text > 36 then 13 else 14, "Text", FONT, { Position = UDim2.fromOffset(12, 0), Size = UDim2.new(1, -(rightGap or 100), 1, 0), TextWrapped = true })
end


-- a row with a label and a field: side by side when there is room, stacked (label above, full-width field) when the column is narrow
local function fieldRow(row, label, field)
	local lbl = rowLabel(row, label, 100)
	local mode
	local function apply()
		local sc = Library.Window and Library.Window.Scale and Library.Window.Scale.Scale or 1
		local w = row.AbsoluteSize.X / math.max(sc, 0.01)
		if w <= 0 then return end
		local stacked = w < 320
		local fw = math.clamp(w * 0.5, 120, 176)
		if stacked then
			row.Size = UDim2.new(1, 0, 0, 68)
			lbl.Position, lbl.Size = UDim2.fromOffset(12, 4), UDim2.new(1, -24, 0, 26)
			field.AnchorPoint, field.Position, field.Size = Vector2.new(0, 0), UDim2.fromOffset(12, 32), UDim2.new(1, -24, 0, 30)
		else
			row.Size = UDim2.new(1, 0, 0, rowHeight())
			lbl.Position, lbl.Size = UDim2.fromOffset(12, 0), UDim2.new(1, -(fw + 28), 1, 0)
			field.AnchorPoint, field.Position, field.Size = Vector2.new(1, 0.5), UDim2.new(1, -12, 0.5, 0), UDim2.fromOffset(fw, 28)
		end
		mode = stacked
	end
	connect(row:GetPropertyChangedSignal("AbsoluteSize"), function()
		local sc = Library.Window and Library.Window.Scale and Library.Window.Scale.Scale or 1
		local w = row.AbsoluteSize.X / math.max(sc, 0.01)
		if w > 0 and (mode == nil or (w < 320) ~= mode or not mode) then apply() end
	end)
	task.defer(apply)
	return lbl
end

-- ===== label / divider =====
function Groupbox:AddLabel(text, wrap)
	local lbl = new("TextLabel", {
		BackgroundTransparency = 1, Text = text, TextSize = 13, Font = FONT_REG, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top,
		TextWrapped = true, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Parent = self.Body,
	})
	bind(lbl, "TextColor3", if wrap then "Sub" else "Text")
	pad(lbl, 12, 8, 12, 8)
	local o = { Instance = lbl }
	function o:SetText(t) lbl.Text = tostring(t) end
	function o:SetVisible(v) lbl.Visible = v end
	return o
end

function Groupbox:AddDivider()
	local d = new("Frame", { Size = UDim2.new(1, -24, 0, 1), BackgroundColor3 = WHITE, BackgroundTransparency = 0.92, BorderSizePixel = 0, Parent = self.Body })
	return d
end

-- ===== button (secondary by default, Variant = "primary" for the one main action of a group) =====
function Groupbox:AddButton(a, b)
	local cfg = if type(a) == "table" then a else { Text = a, Func = b }
	local text = cfg.Text
	local ctl = newCtl("btn:" .. self.Title .. ":" .. text, { Text = text, Tooltip = cfg.Tooltip })
	ctl.Kind = "button"
	local primary = cfg.Variant == "primary"
	local row = self:_row()
	ctl.Row = row
	local btn = new("TextButton", { Size = UDim2.new(1, -64, 1, 0), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, Parent = row })
	local lx = 12
	if cfg.Icon then
		local bi = iconLabel(row, cfg.Icon, 16, if primary then "Accent" else "Sub")
		bi.AnchorPoint = Vector2.new(0, 0.5)
		bi.Position = UDim2.new(0, 14, 0.5, 0)
		lx = 40
	end
	local lbl = textLabel(btn, text, 14, if primary then "Accent" else "Text", FONT, { Position = UDim2.fromOffset(lx, 0), Size = UDim2.new(1, -lx, 1, 0), TextTruncate = Enum.TextTruncate.AtEnd })
	connect(btn.MouseButton1Down, function() tw(row, 0.08, { BackgroundTransparency = 0.9 }) end)
	connect(btn.MouseButton1Click, function()
		tw(row, 0.25, { BackgroundTransparency = 0.96 })
		safeCall(cfg.Func or cfg.Callback)
	end)
	ctl.Run = function() safeCall(cfg.Func or cfg.Callback) end
	local go = iconLabel(row, "chevron-right", 14, "Faint")
	go.AnchorPoint = Vector2.new(1, 0.5)
	go.Position = UDim2.new(1, -14, 0.5, 0)
	addPin(row, ctl, 36)
	register(self, ctl)
	function ctl:SetText(t) lbl.Text = t end
	return ctl
end

-- ===== toggle =====
function Groupbox:AddToggle(id, cfg)
	local ctl = newCtl(id, cfg)
	ctl.Value = cfg.Default and true or false
	ctl.Kind = "toggle"
	local row = self:_row()
	ctl.Row = row
	rowLabel(row, cfg.Text or id, 100)
	local track = new("TextButton", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0), Size = UDim2.fromOffset(36, 20), Text = "", AutoButtonColor = false, BorderSizePixel = 0, Parent = row })
	corner(track, 10)
	local knob = new("Frame", { AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 3, 0.5, 0), Size = UDim2.fromOffset(14, 14), BackgroundColor3 = WHITE, BorderSizePixel = 0, Parent = track })
	corner(knob, 7)
	halo(knob, 6, nil, 0.7)
	local function paint(instant)
		local on = ctl.Value
		local t = instant and 0 or 0.2
		tw(track, t, { BackgroundColor3 = if on then Library.Theme.Accent else Library.Theme.Hover })
		tw(knob, t, { Size = UDim2.fromOffset(14, 14), Position = if on then UDim2.new(0, 19, 0.5, 0) else UDim2.new(0, 3, 0.5, 0), BackgroundColor3 = if on then Color3.fromRGB(250, 252, 255) else Color3.fromRGB(190, 195, 206) })
	end
	paint(true)
	table.insert(Library._paints, function() paint() end)
	function ctl:SetValue(v, silent)
		v = v and true or false
		if v == self.Value then return end
		self.Value = v
		paint()
		if not silent then fire(self, v) end
	end
	ctl.Set = ctl.SetValue
	connect(track.MouseButton1Down, function()
		tw(knob, 0.12, { Size = UDim2.fromOffset(19, 14), Position = if ctl.Value then UDim2.new(0, 14, 0.5, 0) else UDim2.new(0, 3, 0.5, 0) })
	end)
	connect(track.MouseLeave, function() paint() end)
	connect(track.MouseButton1Click, function() ctl:SetValue(not ctl.Value) paint() end)
	addPin(row, ctl, 56)
	register(self, ctl)
	Toggles[id] = ctl
	Options[id] = ctl
	if cfg.Default then task.defer(fire, ctl, true) end
	return ctl
end

-- ===== slider =====
function Groupbox:AddSlider(id, cfg)
	local ctl = newCtl(id, cfg)
	local min, max, rounding = cfg.Min or 0, cfg.Max or 100, cfg.Rounding or 0
	local suffix = cfg.Suffix or ""
	ctl.Value = math.clamp(cfg.Default or min, min, max)
	ctl.Min, ctl.Max, ctl.Kind = min, max, "slider"
	local row = self:_row(rowHeight() + 16)
	ctl.Row = row
	textLabel(row, cfg.Text or id, 14, "Text", FONT, { Position = UDim2.fromOffset(12, 6), Size = UDim2.new(1, -112, 0, 20) })
	-- the number is a box: click it and type an exact value
	local val = new("TextBox", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 0, 6), Size = UDim2.fromOffset(72, 20), BackgroundTransparency = 1, Font = FONT, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Right, ClearTextOnFocus = false, Text = "", BorderSizePixel = 0, Parent = row })
	bind(val, "TextColor3", "Sub")
	-- a taller invisible strip so a thumb can hit the thin track
	local hit = new("TextButton", { Position = UDim2.new(0, 0, 1, -30), Size = UDim2.new(1, 0, 0, 28), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, Parent = row })
	local track = new("TextButton", { Position = UDim2.new(0, 12, 1, -20), Size = UDim2.new(1, -24, 0, 4), Text = "", AutoButtonColor = false, BorderSizePixel = 0, Parent = row })
	bind(track, "BackgroundColor3", "Hover")
	corner(track, 2)
	local fill = new("Frame", { Size = UDim2.fromScale(0, 1), BorderSizePixel = 0, Parent = track })
	bind(fill, "BackgroundColor3", "Accent")
	corner(fill, 2)
	local knob = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0, 0.5), Size = UDim2.fromOffset(12, 12), BackgroundColor3 = WHITE, BorderSizePixel = 0, Parent = track })
	corner(knob, 6)
	halo(knob, 8, nil, 0.6)
	local function fmt(v)
		if rounding > 0 then return string.format("%." .. rounding .. "f", v) .. suffix end
		return tostring(math.floor(v + 0.5)) .. suffix
	end
	local function paint(instant)
		local rel = (ctl.Value - min) / math.max(max - min, 1e-9)
		val.Text = fmt(ctl.Value)
		local t = instant and 0 or 0.08
		tw(fill, t, { Size = UDim2.fromScale(rel, 1) }, EASE.Linear)
		tw(knob, t, { Position = UDim2.fromScale(rel, 0.5) }, EASE.Linear)
	end
	paint(true)
	function ctl:SetValue(v, silent)
		v = tonumber(v)
		if not v then return end
		local p = 10 ^ rounding
		v = math.clamp(math.floor(v * p + 0.5) / p, min, max)
		if v == self.Value then return end
		self.Value = v
		paint()
		if not silent then fire(self, v) end
	end
	ctl.Set = ctl.SetValue
	local dragging = false
	local function fromX(x)
		local rel = math.clamp((x - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
		ctl:SetValue(min + rel * (max - min))
	end
	connect(val.FocusLost, function()
		local n = tonumber((val.Text:gsub("[^%d%.%-]", "")))
		if n then ctl:SetValue(n) end
		paint(true)
	end)
	local function begin(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			if self.Tab.Page then self.Tab.Page.ScrollingEnabled = false end
			tw(knob, 0.12, { Size = UDim2.fromOffset(16, 16) })
			tw(val, 0.12, { TextColor3 = Library.Theme.Text })
			fromX(i.Position.X)
		end
	end
	connect(track.InputBegan, begin)
	connect(hit.InputBegan, begin)
	connect(UIS.InputChanged, function(i)
		if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then fromX(i.Position.X) end
	end)
	connect(UIS.InputEnded, function(i)
		if dragging and (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) then
			dragging = false
			if self.Tab.Page then self.Tab.Page.ScrollingEnabled = true end
			tw(knob, 0.15, { Size = UDim2.fromOffset(12, 12) })
			tw(val, 0.2, { TextColor3 = Library.Theme.Sub })
		end
	end)
	register(self, ctl)
	Options[id] = ctl
	return ctl
end

-- ===== dropdown (popup list with search) =====
local Popup
local function closePopup()
	if Popup then Popup:Destroy() Popup = nil end
end

local function openPopup(anchor, values, current, onPick, multi)
	closePopup()
	local shield = new("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", ZIndex = 120, Parent = ensureGui() })
	Popup = shield
	connect(shield.MouseButton1Click, closePopup)
	local width = math.max(anchor.AbsoluteSize.X, 200)
	local vp = workspace.CurrentCamera.ViewportSize
	local searchable = #values > 8
	local h = math.min(#values * 36 + 12 + (searchable and 44 or 0), 292)
	local ap = anchor.AbsolutePosition - ensureGui().AbsolutePosition
	local x = math.clamp(ap.X + anchor.AbsoluteSize.X - width, 8, vp.X - width - 8)
	local y = ap.Y + anchor.AbsoluteSize.Y + 6
	if y + h > vp.Y - 8 then y = math.max(8, ap.Y - h - 6) end
	local box = new("Frame", { Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(width, 0), BackgroundTransparency = 0.02, BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 121, Parent = shield })
	bind(box, "BackgroundColor3", "Card")
	corner(box, 12)
	hairline(box, 0.88)
	tw(box, 0.18, { Size = UDim2.fromOffset(width, h) })
	local query = ""
	local scroll = new("ScrollingFrame", { Position = UDim2.fromOffset(0, 0), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ZIndex = 122, Parent = box })
	pad(scroll, 6, 6, 6, 6)
	list(scroll, 0)
	local items = {}
	local function build()
		for _, it in items do it:Destroy() end
		items = {}
		for _, v in values do
			if query == "" or tostring(v):lower():find(query, 1, true) then
				local sel = if multi then current[tostring(v)] == true else v == current
				local b = new("TextButton", { Size = UDim2.new(1, 0, 0, 36), BackgroundColor3 = WHITE, BackgroundTransparency = if sel then 0.93 else 1, Text = "", AutoButtonColor = false, ZIndex = 123, Parent = scroll })
				corner(b, 8)
				textLabel(b, tostring(v), 13, if sel then "Text" else "Sub", FONT, { Position = UDim2.fromOffset(12, 0), Size = UDim2.new(1, -36, 1, 0), ZIndex = 124, TextTruncate = Enum.TextTruncate.AtEnd })
				if sel then
					local ck = iconLabel(b, "check", 14, "Accent")
					ck.AnchorPoint = Vector2.new(1, 0.5)
					ck.Position = UDim2.new(1, -10, 0.5, 0)
					ck.ZIndex = 124
				end
				connect(b.MouseEnter, function() if not sel then tw(b, 0.1, { BackgroundTransparency = 0.95 }) end end)
				connect(b.MouseLeave, function() if not sel then tw(b, 0.15, { BackgroundTransparency = 1 }) end end)
				connect(b.MouseButton1Click, function()
					if multi then onPick(v) build() else closePopup() onPick(v) end
				end)
				table.insert(items, b)
			end
		end
	end
	if searchable then
		local sb = new("TextBox", { Size = UDim2.new(1, -12, 0, 32), Position = UDim2.fromOffset(6, 6), PlaceholderText = "Search", Text = "", ClearTextOnFocus = false, Font = FONT_REG, TextSize = 13, ZIndex = 125, BorderSizePixel = 0, TextXAlignment = Enum.TextXAlignment.Left, Parent = box })
		bind(sb, "BackgroundColor3", "Field")
		bind(sb, "TextColor3", "Text")
		sb.PlaceholderColor3 = Library.Theme.Faint
		corner(sb, 8)
		pad(sb, 10, 0, 10, 0)
		scroll.Position = UDim2.fromOffset(0, 44)
		scroll.Size = UDim2.new(1, 0, 1, -44)
		connect(sb:GetPropertyChangedSignal("Text"), function() query = sb.Text:lower() build() end)
	end
	build()
end

function Groupbox:AddDropdown(id, cfg)
	local ctl = newCtl(id, cfg)
	ctl.Values = cfg.Values or {}
	ctl.Kind = "dropdown"
	if ctl.Value == nil then ctl.Value = ctl.Values[1] end
	local row = self:_row()
	ctl.Row = row
	local btn = new("TextButton", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0), Size = UDim2.new(0, 168, 0, 28), BackgroundTransparency = 0.5, Text = "", AutoButtonColor = false, BorderSizePixel = 0, Parent = row })
	bind(btn, "BackgroundColor3", "Field")
	corner(btn, 8)
	hairline(btn, 0.92)
	fieldRow(row, cfg.Text or id, btn)
	local val = textLabel(btn, "", 13, "Text", FONT_REG, { Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, -30, 1, 0), TextTruncate = Enum.TextTruncate.AtEnd })
	local chev = iconLabel(btn, "chevrons-up-down", 14, "Faint")
	chev.AnchorPoint = Vector2.new(1, 0.5)
	chev.Position = UDim2.new(1, -8, 0.5, 0)
	local function paint() val.Text = tostring(if ctl.Value == nil then "None" else ctl.Value) end
	paint()
	function ctl:SetValue(v, silent)
		if v == self.Value then return end
		self.Value = v
		paint()
		if not silent then fire(self, v) end
	end
	ctl.Set = ctl.SetValue
	function ctl:SetValues(vals)
		self.Values = vals
		if not table.find(vals, self.Value) then self.Value = vals[1] paint() end
	end
	connect(btn.MouseEnter, function() tw(btn, 0.12, { BackgroundTransparency = 0.2 }) end)
	connect(btn.MouseLeave, function() tw(btn, 0.18, { BackgroundTransparency = 0.5 }) end)
	connect(btn.MouseButton1Click, function() openPopup(btn, ctl.Values, ctl.Value, function(v) ctl:SetValue(v) end) end)
	register(self, ctl)
	Options[id] = ctl
	return ctl
end

-- ===== text input =====
function Groupbox:AddInput(id, cfg)
	local ctl = newCtl(id, cfg)
	ctl.Value = cfg.Default or ""
	ctl.Kind = "input"
	local row = self:_row()
	ctl.Row = row
	local box = new("TextBox", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0), Size = UDim2.new(0, 168, 0, 28), BackgroundTransparency = 0.5, Text = ctl.Value, PlaceholderText = cfg.Placeholder or "", ClearTextOnFocus = false, Font = FONT_REG, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, BorderSizePixel = 0, TextTruncate = Enum.TextTruncate.AtEnd, Parent = row })
	fieldRow(row, cfg.Text or id, box)
	bind(box, "BackgroundColor3", "Field")
	bind(box, "TextColor3", "Text")
	box.PlaceholderColor3 = Library.Theme.Faint
	corner(box, 8)
	pad(box, 10, 0, 10, 0)
	local stroke = hairline(box, 0.92)
	connect(box.Focused, function() tw(stroke, 0.15, { Transparency = 0.5 }) stroke.Color = Library.Theme.Accent end)
	connect(box.FocusLost, function()
		tw(stroke, 0.2, { Transparency = 0.92 })
		stroke.Color = WHITE
		ctl.Value = box.Text
		fire(ctl, box.Text)
	end)
	function ctl:SetValue(v, silent)
		v = tostring(v or "")
		self.Value = v
		box.Text = v
		if not silent then fire(self, v) end
	end
	ctl.Set = ctl.SetValue
	register(self, ctl)
	Options[id] = ctl
	return ctl
end

-- ===== stat row (label left, live figure right) =====
function Groupbox:AddStat(id, title, value)
	local ctl = newCtl(id, { Text = title })
	ctl.Kind = "stat"
	ctl.Text = title
	ctl.Current = tostring(value or "-")
	local row = self:_row(rowHeight() - 4)
	ctl.Row = row
	textLabel(row, title, 13, "Sub", FONT_REG, { Position = UDim2.fromOffset(12, 0), Size = UDim2.new(0.5, -40, 1, 0) })
	local v = textLabel(row, ctl.Current, 14, "Text", FONT, { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 0, 0), Size = UDim2.new(0.5, -12, 1, 0), TextXAlignment = Enum.TextXAlignment.Right })
	function ctl:SetValue(x)
		self.Current = tostring(x)
		v.Text = self.Current
		Library._statUpdate(id, self.Current)
	end
	ctl.SetText = ctl.SetValue
	-- the monitor icon puts this stat in the draggable box on the screen
	local mon = new("ImageButton", { BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(0.5, -4, 0.5, 0), Size = UDim2.fromOffset(16, 16), AutoButtonColor = false, ImageTransparency = 1, Parent = row })
	setIcon(mon, "monitor")
	local function paintMon(hover)
		local on = table.find(Library:GetPref("stats_on", {}), id) ~= nil
		tw(mon, 0.15, { ImageColor3 = if on then Library.Theme.Accent else Library.Theme.Sub, ImageTransparency = if on then 0 elseif hover or isTouch() then 0.35 else 1 })
	end
	paintMon(false)
	connect(row.MouseEnter, function() paintMon(true) end)
	connect(row.MouseLeave, function() paintMon(false) end)
	connect(mon.MouseButton1Click, function()
		local on = table.find(Library:GetPref("stats_on", {}), id) == nil
		Library._statShow(id, title, ctl.Current, on)
		paintMon(true)
	end)
	if table.find(Library:GetPref("stats_on", {}), id) then task.defer(Library._statShow, id, title, ctl.Current, true) end
	register(self, ctl)
	return ctl
end

-- a small keycap, for shortcut hints inside labels rows
function Groupbox:AddKeyHint(text, key)
	local row = self:_row(rowHeight() - 4)
	textLabel(row, text, 13, "Sub", FONT_REG, { Position = UDim2.fromOffset(12, 0), Size = UDim2.new(1, -110, 1, 0) })
	local cap = new("TextLabel", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0), Size = UDim2.fromOffset(0, 24), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 0.4, Text = key, Font = FONT, TextSize = 12, BorderSizePixel = 0, Parent = row })
	bind(cap, "BackgroundColor3", "Field")
	bind(cap, "TextColor3", "Text")
	corner(cap, 6)
	pad(cap, 8, 0, 8, 0)
	hairline(cap, 0.9)
	return cap
end

-- ===== hero card: the one rich thing on a tab (level, progress bar, live state, figures, activity chart) =====
-- cfg = { Title = "Level", Stats = { { "id", "Label", "icon" }, ... }, Chart = "Exp gained, last 5 minutes" }
-- hero:Set{ level=, delta=, exp=, max=, state=, running=, eta=, stats={ id = value } }   hero:SetSeries({ n, n, ... })
function Tab:AddHero(id, cfg)
	local ctl = { Id = id, Text = cfg.Title or "Overview", Kind = "hero", Tab = self }
	self.Top.Visible = true
	local card = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 0.25, BorderSizePixel = 0, LayoutOrder = 2, Parent = self.Top })
	bind(card, "BackgroundColor3", "Card")
	corner(card, 14)
	hairline(card, 0.92)
	ctl.Row = card
	local inner = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Parent = card })
	local innerPad = pad(inner, 20, 16, 20, 18)
	list(inner, 14)

	local top = new("Frame", { Size = UDim2.new(1, 0, 0, 82), BackgroundTransparency = 1, LayoutOrder = 1, Parent = inner })
	local lvlLabel = textLabel(top, cfg.Title or "Level", 13, "Faint", FONT_REG, { Size = UDim2.new(0, 128, 0, 16) })
	local num = textLabel(top, "-", 54, "Text", FONT_BOLD, { Position = UDim2.fromOffset(-2, 14), Size = UDim2.new(0, 128, 0, 58) })
	local delta = textLabel(top, "", 12, "Faint", FONT_REG, { Position = UDim2.fromOffset(0, 66), Size = UDim2.new(0, 128, 0, 16) })
	local right = new("Frame", { Position = UDim2.fromOffset(136, 0), Size = UDim2.new(1, -136, 1, 0), BackgroundTransparency = 1, Parent = top })
	local dot = new("Frame", { Position = UDim2.fromOffset(0, 19), Size = UDim2.fromOffset(6, 6), BorderSizePixel = 0, Parent = right })
	corner(dot, 3)
	bind(dot, "BackgroundColor3", "Faint")
	local state = textLabel(right, "Idle", 13, "Sub", FONT, { Position = UDim2.fromOffset(14, 10), Size = UDim2.new(0.5, -14, 0, 24) })
	local expText = textLabel(right, "", 13, "Text", FONT, { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 10), Size = UDim2.new(0.6, 0, 0, 24), TextXAlignment = Enum.TextXAlignment.Right })
	local track = new("Frame", { Position = UDim2.fromOffset(0, 42), Size = UDim2.new(1, 0, 0, 8), BorderSizePixel = 0, Parent = right })
	bind(track, "BackgroundColor3", "Hover")
	corner(track, 4)
	local fill = new("Frame", { Size = UDim2.fromScale(0, 1), BorderSizePixel = 0, Parent = track })
	bind(fill, "BackgroundColor3", "Accent")
	corner(fill, 4)
	local pct = textLabel(right, "", 12, "Faint", FONT_REG, { Position = UDim2.fromOffset(0, 58), Size = UDim2.new(0.5, 0, 0, 16) })
	local eta = textLabel(right, "", 12, "Faint", FONT_REG, { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 58), Size = UDim2.new(0.5, 0, 0, 16), TextXAlignment = Enum.TextXAlignment.Right })

	local line = new("Frame", { Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = WHITE, BackgroundTransparency = 0.94, BorderSizePixel = 0, LayoutOrder = 2, Parent = inner })
	local stats = cfg.Stats or {}
	local grid = new("Frame", { Size = UDim2.new(1, 0, 0, 44), BackgroundTransparency = 1, LayoutOrder = 3, Parent = inner })
	local gridLayout = new("UIGridLayout", { CellSize = UDim2.new(1 / math.max(#stats, 1), -1, 0, 44), CellPadding = UDim2.fromOffset(0, 4), SortOrder = Enum.SortOrder.LayoutOrder, Parent = grid })
	local vals = {}
	for i, st in stats do
		local cell = new("Frame", { BackgroundTransparency = 1, LayoutOrder = i, Parent = grid })
		vals[st[1]] = textLabel(cell, "-", 18, "Text", FONT, { Size = UDim2.new(1, -8, 0, 24), TextTruncate = Enum.TextTruncate.AtEnd })
		local sx = 0
		if st[3] then
			local si = iconLabel(cell, st[3], 12, "Faint")
			si.Position = UDim2.fromOffset(0, 26)
			sx = 18
		end
		textLabel(cell, st[2], 12, "Faint", FONT_REG, { Position = UDim2.fromOffset(sx, 24), Size = UDim2.new(1, -8 - sx, 0, 16), TextTruncate = Enum.TextTruncate.AtEnd })
	end

	-- activity chart: one bar per sample, newest on the right, the latest one in the accent
	local N = 30
	local chartBox = new("Frame", { Size = UDim2.new(1, 0, 0, 58), BackgroundTransparency = 1, LayoutOrder = 4, Parent = inner })
	textLabel(chartBox, cfg.Chart or "Activity", 12, "Faint", FONT_REG, { Size = UDim2.new(0.7, 0, 0, 16) })
	local chartTotal = textLabel(chartBox, "", 12, "Sub", FONT, { AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromScale(1, 0), Size = UDim2.new(0.3, 0, 0, 16), TextXAlignment = Enum.TextXAlignment.Right })
	local bars = new("Frame", { Position = UDim2.fromOffset(0, 24), Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1, Parent = chartBox })
	local barFrames = {}
	for k = 1, N do
		local b = new("Frame", { AnchorPoint = Vector2.new(0, 1), Position = UDim2.new((k - 1) / N, 1, 1, 0), Size = UDim2.new(1 / N, -2, 0, 3), BorderSizePixel = 0, Parent = bars })
		bind(b, "BackgroundColor3", "Hover")
		corner(b, 2)
		barFrames[k] = b
	end
	function ctl:SetSeries(series)
		local peak = 1
		for _, v in series do peak = math.max(peak, v) end
		local total = 0
		for k = 1, N do
			local v = series[#series - N + k] or 0
			total += v
			local on = v > 0
			tw(barFrames[k], 0.35, { Size = UDim2.new(1 / N, -2, 0, if on then math.max(4, math.floor(v / peak * 34)) else 3), BackgroundColor3 = if on then Library.Theme.Accent else Library.Theme.Hover, BackgroundTransparency = if on then (if k == N then 0 else 0.45) else 0 }, EASE.Quint)
		end
		chartTotal.Text = if total > 0 then ("+%s exp"):format(tostring(math.floor(total)):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")) else "No gain yet"
	end

	-- one layout for any window size
	local function layout(narrow, compact)
		local LW = if narrow then 92 else 128
		lvlLabel.Size = UDim2.new(0, LW, 0, 16)
		num.Size, num.TextSize = UDim2.new(0, LW, 0, if narrow then 48 else 58), if narrow then 44 else 54
		delta.Size = UDim2.new(0, LW, 0, 16)
		right.Position, right.Size = UDim2.fromOffset(LW + 8, 0), UDim2.new(1, -(LW + 8), 1, 0)
		local cols = if narrow then math.min(2, #stats) else #stats
		local rows = math.ceil(#stats / math.max(cols, 1))
		gridLayout.CellSize = UDim2.new(1 / math.max(cols, 1), -1, 0, 44)
		grid.Size = UDim2.new(1, 0, 0, rows * 48 - 4)
		chartBox.Visible = cfg.Chart ~= nil and not compact
		innerPad.PaddingLeft, innerPad.PaddingRight = UDim.new(0, if narrow then 16 else 20), UDim.new(0, if narrow then 16 else 20)
	end
	table.insert(Library._layoutHooks, layout)
	layout(Library.Narrow, Library.Compact)

	local lastLevel, pulse
	local function fmt(n) return (tostring(math.floor(n)):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")) end
	function ctl:Set(d)
		if d.level then
			if lastLevel and d.level > lastLevel then
				num.TextColor3 = Library.Theme.Accent
				tw(num, 1.1, { TextColor3 = Library.Theme.Text })
			end
			lastLevel = d.level
			num.Text = tostring(d.level)
		end
		if d.delta then delta.Text = if d.delta > 0 then ("+%d this session"):format(d.delta) else "No gain yet" end
		if d.exp and d.max and d.max > 0 then
			local p = math.clamp(d.exp / d.max, 0, 1)
			tw(fill, 0.6, { Size = UDim2.fromScale(p, 1) }, EASE.Quad)
			expText.Text = ("%s / %s exp"):format(fmt(d.exp), fmt(d.max))
			pct.Text = ("%d%% to level %d"):format(math.floor(p * 100), (d.level or lastLevel or 0) + 1)
		elseif d.exp then
			expText.Text = fmt(d.exp) .. " exp"
		end
		if d.eta ~= nil then eta.Text = d.eta end
		if d.state ~= nil or d.running ~= nil then
			local on = d.running ~= nil and d.running or d.state ~= nil
			state.Text = d.state or "Idle"
			tw(dot, 0.25, { BackgroundColor3 = if on then Library.Theme.Accent else Library.Theme.Faint })
			tw(state, 0.25, { TextColor3 = if on then Library.Theme.Text else Library.Theme.Sub })
			if pulse then pulse:Cancel() pulse = nil dot.BackgroundTransparency = 0 end
			if on then
				pulse = TweenService:Create(dot, TweenInfo.new(0.9, EASE.Sine, DIR.InOut, -1, true), { BackgroundTransparency = 0.65 })
				pulse:Play()
			end
		end
		for k, v in d.stats or {} do if vals[k] then vals[k].Text = tostring(v) end end
	end
	ctl:Set({ running = false, state = "Idle" })
	ctl:SetSeries({})
	if ctl.Id then Library.Controls[ctl.Id] = ctl end
	return ctl
end

-- ===== theme picker: a grid of small previews, each drawn in its own colours =====
function Groupbox:AddThemePicker()
	local narrow = Library.Narrow
	local cols = 2
	local names = Library.ThemeOrder
	local rows = math.ceil(#names / cols)
	local holder = self:_row(rows * 44 + 12)
	holder.Active = false
	local grid = new("Frame", { Position = UDim2.fromOffset(8, 6), Size = UDim2.new(1, -16, 1, -12), BackgroundTransparency = 1, Parent = holder })
	new("UIGridLayout", { CellSize = UDim2.new(1 / cols, -(8 * (cols - 1) + 2) / cols, 0, 36), CellPadding = UDim2.fromOffset(8, 8), SortOrder = Enum.SortOrder.LayoutOrder, Parent = grid })
	local swatches = {}
	for i, name in names do
		local th = Library.Themes[name]
		local b = new("TextButton", { BackgroundColor3 = th.Card, Text = "", AutoButtonColor = false, BorderSizePixel = 0, LayoutOrder = i, Parent = grid })
		corner(b, 10)
		local stroke = new("UIStroke", { Thickness = 1, Color = WHITE, Transparency = 0.9, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = b })
		local dotc = new("Frame", { AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 10, 0.5, 0), Size = UDim2.fromOffset(14, 14), BackgroundColor3 = th.Accent, BorderSizePixel = 0, Parent = b })
		corner(dotc, 7)
		local l = new("TextLabel", { BackgroundTransparency = 1, Position = UDim2.fromOffset(32, 0), Size = UDim2.new(1, -40, 1, 0), Text = name, Font = FONT, TextSize = 13, TextColor3 = th.Text, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = b })
		connect(b.MouseEnter, function() tw(stroke, 0.15, { Transparency = 0.7 }) end)
		connect(b.MouseLeave, function() tw(stroke, 0.2, { Transparency = if name == Library.ThemeName then 0 else 0.9 }) end)
		connect(b.MouseButton1Click, function() Library:SetTheme(name) end)
		swatches[name] = { stroke = stroke, dot = dotc }
	end
	local function paint()
		for name, sw in swatches do
			local on = name == Library.ThemeName
			tw(sw.stroke, 0.25, { Color = if on then Library.Theme.Accent else WHITE, Transparency = if on then 0 else 0.9, Thickness = if on then 1.5 else 1 })
		end
	end
	paint()
	table.insert(Library._paints, paint)
	return holder
end

-- ===== banner: the Discord server banner with live counts (public invite API, no account data) =====
-- cfg = { Invite = "voidware", Height = 150, Button = "Join Discord" }
function Tab:AddBanner(id, cfg)
	self.Top.Visible = true
	local narrow = Library.Narrow
	local H = cfg.Height or 140
	local card = new("CanvasGroup", { Size = UDim2.new(1, 0, 0, H), BackgroundTransparency = 0, BorderSizePixel = 0, LayoutOrder = 1, Parent = self.Top })
	bind(card, "BackgroundColor3", "Card")
	corner(card, 14)
	hairline(card, 0.9)
	local img = new("ImageLabel", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1.08, 1.08), BackgroundTransparency = 1, ScaleType = Enum.ScaleType.Crop, ImageTransparency = 1, Parent = card })
	local scrim = new("Frame", { Size = UDim2.fromScale(1, 1), BorderSizePixel = 0, ZIndex = 2, Parent = card })
	bind(scrim, "BackgroundColor3", "Window")
	new("UIGradient", { Rotation = 90, Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.45, 0.9), NumberSequenceKeypoint.new(1, 0.08) }), Parent = scrim })
	-- cursor parallax: the picture drifts a few pixels against the pointer
	connect(card.InputChanged, function(i)
		if i.UserInputType == Enum.UserInputType.MouseMovement then
			local rel = (Vector2.new(i.Position.X, i.Position.Y) - (card.AbsolutePosition + card.AbsoluteSize / 2)) / card.AbsoluteSize
			tw(img, 0.35, { Position = UDim2.new(0.5, -rel.X * 14, 0.5, -rel.Y * 8) })
		end
	end)
	connect(card.MouseLeave, function() tw(img, 0.5, { Position = UDim2.fromScale(0.5, 0.5) }) end)

	local bar = new("Frame", { AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 16, 1, -14), Size = UDim2.new(1, -32, 0, 32), BackgroundTransparency = 1, ZIndex = 3, Parent = card })

	local chips = new("Frame", { Size = UDim2.new(1, -150, 1, 0), BackgroundTransparency = 1, ZIndex = 3, Parent = bar })
	list(chips, 8, Enum.FillDirection.Horizontal, nil, Enum.VerticalAlignment.Center)
	local function chip(order, icon, dotColor)
		local c = new("Frame", { Size = UDim2.fromOffset(0, 28), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 0.25, BorderSizePixel = 0, LayoutOrder = order, ZIndex = 3, Parent = chips })
		bind(c, "BackgroundColor3", "Window")
		corner(c, 14)
		hairline(c, 0.88)
		pad(c, 10, 0, 12, 0)
		list(c, 6, Enum.FillDirection.Horizontal, nil, Enum.VerticalAlignment.Center)
		if dotColor then
			local d = new("Frame", { Size = UDim2.fromOffset(6, 6), BackgroundColor3 = dotColor, BorderSizePixel = 0, ZIndex = 4, LayoutOrder = 1, Parent = c })
			corner(d, 3)
		else
			local ic = iconLabel(c, icon, 14, "Sub")
			ic.ZIndex, ic.LayoutOrder = 4, 1
		end
		local t = textLabel(c, "-", 13, "Text", FONT, { Size = UDim2.fromOffset(0, 28), AutomaticSize = Enum.AutomaticSize.X, ZIndex = 4, LayoutOrder = 2 })
		return t
	end
	local online = chip(1, nil, Library.Theme.Good)
	local members = chip(2, "users")
	members.Parent.Visible = not narrow

	local join = new("TextButton", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.fromScale(1, 0.5), Size = UDim2.fromOffset(0, 32), AutomaticSize = Enum.AutomaticSize.X, BorderSizePixel = 0, Text = "", AutoButtonColor = false, ZIndex = 4, Parent = bar })
	bind(join, "BackgroundColor3", "Accent")
	corner(join, 10)
	pad(join, 14, 0, 14, 0)
	local jl = textLabel(join, cfg.Button or "Join Discord", 13, "OnAccent", FONT, { Size = UDim2.fromOffset(0, 32), AutomaticSize = Enum.AutomaticSize.X, ZIndex = 5 })
	connect(join.MouseEnter, function() tw(join, 0.15, { BackgroundTransparency = 0.12 }) end)
	connect(join.MouseLeave, function() tw(join, 0.2, { BackgroundTransparency = 0 }) end)
	connect(join.MouseButton1Click, function()
		local url = "https://discord.gg/" .. (cfg.Invite or "voidware")
		if setclipboard then setclipboard(url) Library:Notify({ Title = "Invite copied", Description = url, Type = "success", Time = 3 }) end
	end)

	local function countUp(label, to)
		local from = 0
		task.spawn(function()
			local t0 = os.clock()
			while os.clock() - t0 < 0.9 and label.Parent do
				local a = 1 - (1 - math.min((os.clock() - t0) / 0.9, 1)) ^ 3
				label.Text = (tostring(math.floor(from + (to - from) * a)):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""))
				task.wait()
			end
			label.Text = (tostring(to):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""))
		end)
	end
	task.spawn(function()
		local ok, info = pcall(function()
			return HttpService:JSONDecode(game:HttpGet("https://discord.com/api/v9/invites/" .. (cfg.Invite or "voidware") .. "?with_counts=true", true))
		end)
		if not ok or type(info) ~= "table" then online.Text, members.Text = "-", "-" return end
		if info.approximate_presence_count then countUp(online, info.approximate_presence_count) online.Text = online.Text .. "" end
		if info.approximate_member_count then countUp(members, info.approximate_member_count) end
		local g = info.guild
		if g and g.banner then
			local url = ("https://cdn.discordapp.com/banners/%s/%s.png?size=1024"):format(g.id, g.banner)
			local asset = Library:FetchImage(url, "banner_" .. g.banner .. ".png")
			if asset then
				img.Image = asset
				tw(img, 0.8, { ImageTransparency = 0 })
			end
		end
	end)
	table.insert(Library._layoutHooks, function(nar, compact)
		card.Size = UDim2.new(1, 0, 0, cfg.Height or (if compact then 96 elseif nar then 118 else 140))
		members.Parent.Visible = not nar
	end)
	card.Size = UDim2.new(1, 0, 0, cfg.Height or (if Library.Compact then 96 elseif narrow then 118 else 140))
	local ctl = { Id = id, Text = "Discord", Kind = "banner", Tab = self, Row = card }
	if id then Library.Controls[id] = ctl end
	return ctl
end

-- ===== tiles: big square shortcuts with an icon =====
-- list = { { Icon = "message-circle", Title = "Discord", Sub = "Copy the invite", Callback = fn }, ... }
function Tab:AddTiles(items)
	self.Top.Visible = true
	local grid = new("Frame", { Size = UDim2.new(1, 0, 0, 92), BackgroundTransparency = 1, LayoutOrder = 3, Parent = self.Top })
	local gl = new("UIGridLayout", { CellSize = UDim2.fromOffset(100, 92), CellPadding = UDim2.fromOffset(10, 10), SortOrder = Enum.SortOrder.LayoutOrder, Parent = grid })
	local function relayout(narrow, compact)
		local cols = if narrow then math.min(2, #items) else #items
		local rows = math.ceil(#items / cols)
		local TH = 92
		gl.CellSize = UDim2.new(1 / cols, -(10 * (cols - 1) + 2) / cols, 0, TH)
		grid.Size = UDim2.new(1, 0, 0, rows * TH + (rows - 1) * 10)
	end
	table.insert(Library._layoutHooks, relayout)
	relayout(Library.Narrow, Library.Compact)
	for i, it in items do
		local b = new("TextButton", { BackgroundTransparency = 0.35, Text = "", AutoButtonColor = false, BorderSizePixel = 0, LayoutOrder = i, Parent = grid })
		bind(b, "BackgroundColor3", "Card")
		corner(b, 12)
		local stroke = hairline(b, 0.93)
		local ic = iconLabel(b, it.Icon or "circle", 20, "Sub")
		ic.Position = UDim2.fromOffset(14, 14)
		textLabel(b, it.Title, 14, "Text", FONT, { Position = UDim2.fromOffset(14, 54), Size = UDim2.new(1, -20, 0, 18), TextTruncate = Enum.TextTruncate.AtEnd })
		if it.Sub then textLabel(b, it.Sub, 12, "Faint", FONT_REG, { Position = UDim2.fromOffset(14, 71), Size = UDim2.new(1, -20, 0, 16), TextTruncate = Enum.TextTruncate.AtEnd }) end
		connect(b.MouseEnter, function()
			tw(b, 0.15, { BackgroundTransparency = 0.15 })
			tw(stroke, 0.15, { Transparency = 0.8 })
			tw(ic, 0.15, { ImageColor3 = Library.Theme.Accent })
		end)
		connect(b.MouseLeave, function()
			tw(b, 0.2, { BackgroundTransparency = 0.35 })
			tw(stroke, 0.2, { Transparency = 0.93 })
			tw(ic, 0.2, { ImageColor3 = Library.Theme.Sub })
		end)
		connect(b.MouseButton1Click, function() safeCall(it.Callback) end)
	end
	return grid
end

-- ===== tooltips: hover a row for half a second and a small card explains it (cfg.Tooltip on any control) =====
local tipBox, tipLabel, tipToken = nil, nil, 0
local function hideTip()
	tipToken += 1
	if tipBox then tipBox.Visible = false end
end
function Library:Tooltip(obj, text)
	if type(text) ~= "string" or text == "" then return end
	connect(obj.MouseEnter, function()
		tipToken += 1
		local mine = tipToken
		task.delay(0.5, function()
			if mine ~= tipToken or not obj.Parent or Library.Unloaded then return end
			if not tipBox then
				tipBox = new("Frame", { Size = UDim2.fromOffset(0, 0), AutomaticSize = Enum.AutomaticSize.XY, BackgroundTransparency = 0.02, BorderSizePixel = 0, ZIndex = 300, Visible = false, Parent = ensureGui() })
				bind(tipBox, "BackgroundColor3", "Card")
				corner(tipBox, 8)
				hairline(tipBox, 0.85)
				pad(tipBox, 10, 7, 10, 7)
				tipLabel = textLabel(tipBox, "", 12, "Sub", FONT_REG, { Size = UDim2.fromOffset(0, 0), AutomaticSize = Enum.AutomaticSize.XY, TextWrapped = true, ZIndex = 301 })
				new("UISizeConstraint", { MaxSize = Vector2.new(240, 400), Parent = tipLabel })
			end
			tipLabel.Text = text
			tipBox.Position = UDim2.fromOffset(-1000, -1000)
			tipBox.Visible = true
			task.wait()
			if mine ~= tipToken then return end
			local vp = workspace.CurrentCamera.ViewportSize
			local sz = tipBox.AbsoluteSize
			local o = ensureGui().AbsolutePosition -- the gui's origin is not always the screen's top left (device safe insets)
			local ap = obj.AbsolutePosition - o
			local x = math.clamp(ap.X + 16, 8, math.max(8, vp.X - sz.X - 8))
			local y = ap.Y + obj.AbsoluteSize.Y + 4
			if y + sz.Y > vp.Y - 8 then y = math.max(8, ap.Y - sz.Y - 4) end
			tipBox.Position = UDim2.fromOffset(x, y)
		end)
	end)
	connect(obj.MouseLeave, hideTip)
	connect(obj.InputBegan, function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 then hideTip() end end)
end

-- ===== account profile card =====
-- prov = { status = fn -> { state, linked, blacklisted, account = { username, global_name, tier, level, discord_id, avatar_url, linked_at }, reason },
--          describe = fn -> string, check = fn, link = fn(cb(url, reason)), dashboard = url }
-- onState(status, avatarAsset) runs after every repaint (the header chip uses it).
local TIER_NAMES = { free = "Free", private = "Voidware Private", staff = "Staff", owner = "Owner" }
local LINK_STEPS = { "Press Link Discord. The link is copied.", "Open it in your browser.", "Sign in with Discord. This card updates by itself." }
function Tab:AddProfile(id, prov, onState)
	self.Top.Visible = true
	local card = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 0, BorderSizePixel = 0, LayoutOrder = 1, Parent = self.Top })
	bind(card, "BackgroundColor3", "Card")
	corner(card, 14)
	hairline(card, 0.92)
	pad(card, 18, 18, 18, 18)
	list(card, 14)

	local head = new("Frame", { Size = UDim2.new(1, 0, 0, 64), BackgroundTransparency = 1, LayoutOrder = 1, Parent = card })
	local av = new("Frame", { Size = UDim2.fromOffset(64, 64), BorderSizePixel = 0, ClipsDescendants = true, Parent = head })
	bind(av, "BackgroundColor3", "Field")
	corner(av, 32)
	hairline(av, 0.85)
	local ini = textLabel(av, "?", 24, "Sub", FONT, { Size = UDim2.fromScale(1, 1), TextXAlignment = Enum.TextXAlignment.Center })
	local pic = new("ImageLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ImageTransparency = 1, ScaleType = Enum.ScaleType.Crop, Parent = av })
	local dot = new("Frame", { AnchorPoint = Vector2.new(1, 1), Position = UDim2.fromOffset(66, 66), Size = UDim2.fromOffset(16, 16), BorderSizePixel = 0, ZIndex = 3, Parent = head })
	corner(dot, 8)
	local ring = new("UIStroke", { Thickness = 3, Parent = dot })
	bind(ring, "Color", "Card")
	local title = textLabel(head, "", 19, "Text", FONT, { Position = UDim2.fromOffset(80, 0), Size = UDim2.new(1, -80, 0, 26), TextTruncate = Enum.TextTruncate.AtEnd })
	local sub = textLabel(head, "", 13, "Sub", FONT_REG, { Position = UDim2.fromOffset(80, 26), Size = UDim2.new(1, -80, 0, 18), TextTruncate = Enum.TextTruncate.AtEnd })
	local chips = new("Frame", { Position = UDim2.fromOffset(80, 46), Size = UDim2.new(1, -80, 0, 18), BackgroundTransparency = 1, Parent = head })
	list(chips, 6, Enum.FillDirection.Horizontal, nil, Enum.VerticalAlignment.Center)

	local actions = new("Frame", { Size = UDim2.new(1, 0, 0, 36), BackgroundTransparency = 1, LayoutOrder = 2, Parent = card })
	list(actions, 8, Enum.FillDirection.Horizontal, nil, Enum.VerticalAlignment.Center)
	local function actionButton(order, primary)
		local b = new("TextButton", { Size = UDim2.fromOffset(0, 36), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = if primary then 0 else 0.3, Text = "", AutoButtonColor = false, BorderSizePixel = 0, LayoutOrder = order, Parent = actions })
		bind(b, "BackgroundColor3", if primary then "Accent" else "Field")
		corner(b, 10)
		if not primary then hairline(b, 0.9) end
		pad(b, 16, 0, 16, 0)
		local l = textLabel(b, "", 14, if primary then "OnAccent" else "Text", FONT, { Size = UDim2.fromOffset(0, 36), AutomaticSize = Enum.AutomaticSize.X })
		connect(b.MouseEnter, function() tw(b, 0.12, { BackgroundTransparency = if primary then 0.12 else 0.1 }) end)
		connect(b.MouseLeave, function() tw(b, 0.18, { BackgroundTransparency = if primary then 0 else 0.3 }) end)
		return b, l
	end
	local primary, primaryText = actionButton(1, true)
	local secondary, secondaryText = actionButton(2, false)

	local steps = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = 3, Parent = card })
	list(steps, 8)
	for n, line in LINK_STEPS do
		local r = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = n, Parent = steps })
		list(r, 10, Enum.FillDirection.Horizontal, nil, Enum.VerticalAlignment.Center)
		local num = new("TextLabel", { Size = UDim2.fromOffset(22, 22), BackgroundTransparency = 0, Text = tostring(n), Font = FONT, TextSize = 12, BorderSizePixel = 0, LayoutOrder = 1, Parent = r })
		bind(num, "BackgroundColor3", "Field")
		bind(num, "TextColor3", "Sub")
		corner(num, 11)
		textLabel(r, line, 13, "Sub", FONT_REG, { Size = UDim2.new(1, -34, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true, LayoutOrder = 2 })
	end
	local waiting = textLabel(steps, "", 13, "Accent", FONT, { Size = UDim2.new(1, 0, 0, 18), LayoutOrder = 4, Visible = false })

	local polling, mode, avatarKey, avatarAsset = nil, "check", nil, nil
	local function setChips(list_)
		for _, c in chips:GetChildren() do if c:IsA("Frame") then c:Destroy() end end
		for n, text in list_ do
			local c = new("Frame", { Size = UDim2.fromOffset(0, 18), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 0.4, BorderSizePixel = 0, LayoutOrder = n, Parent = chips })
			bind(c, "BackgroundColor3", "Field")
			corner(c, 9)
			pad(c, 8, 0, 8, 0)
			textLabel(c, text, 11, "Sub", FONT, { Size = UDim2.fromOffset(0, 18), AutomaticSize = Enum.AutomaticSize.X })
		end
	end
	local function render()
		local st = prov.status()
		local info = st.account
		local dotKey, name, line, chipList = "Faint", "", "", {}
		if st.blacklisted then
			dotKey, name, line, mode = "Bad", "Blacklisted", "This device or account is blocked", "check"
		elseif st.linked and info then
			dotKey, name, line, mode = "Good", info.global_name or info.username, "@" .. info.username, "dashboard"
			chipList = { TIER_NAMES[info.tier] or info.tier }
			if info.level and info.level > 0 then table.insert(chipList, "Level " .. info.level) end
			if info.linked_at then table.insert(chipList, "Linked " .. os.date("!%d %b %Y", info.linked_at)) end
		elseif st.state == "ready" then
			name, line, mode = "Not linked", "Link your Discord to use your Voidware account", if polling then "waiting" else "link"
		elseif st.state == "idle" or st.state == "checking" then
			name, line, mode = "Checking account", "One moment", "check"
		else
			name, line, mode = "Account unavailable", prov.describe(), "check"
		end
		if polling and (st.linked or st.blacklisted) then polling = nil end
		bind(dot, "BackgroundColor3", dotKey)
		title.Text, sub.Text = name, line
		setChips(chipList)
		ini.Text = (name:sub(1, 1)):upper()
		local url = info and info.avatar_url
		if st.linked and url and info.discord_id and avatarKey ~= url then
			avatarKey = url
			task.spawn(function()
				local asset = Library:FetchImage(url, "avatar_" .. info.discord_id .. ".png")
				if asset and avatarKey == url and pic.Parent then
					avatarAsset = asset
					pic.Image = asset
					tw(pic, 0.3, { ImageTransparency = 0 })
					if onState then safeCall(onState, prov.status(), asset) end
				end
			end)
		elseif not st.linked then
			avatarKey, avatarAsset = nil, nil
			pic.ImageTransparency = 1
		end
		steps.Visible = mode == "link" or mode == "waiting"
		if mode == "link" then
			primaryText.Text, secondaryText.Text = "Link Discord", "Check connection"
		elseif mode == "waiting" then
			local left = math.max(0, math.floor((polling or 0) - os.clock()))
			primaryText.Text, secondaryText.Text = string.format("Waiting %d:%02d", left // 60, left % 60), "Check connection"
			waiting.Visible = true
			waiting.Text = "Finish in your browser. This card updates by itself."
		elseif mode == "dashboard" then
			primaryText.Text, secondaryText.Text = "Copy dashboard link", "Refresh"
		else
			primaryText.Text, secondaryText.Text = "Check again", ""
		end
		if mode ~= "waiting" then waiting.Visible = false end
		secondary.Visible = secondaryText.Text ~= ""
		if onState then safeCall(onState, st, avatarAsset) end
	end
	local function copy(text, ok)
		if type(setclipboard) == "function" and pcall(setclipboard, text) then Library:Notify({ Title = "Voidware account", Description = ok, Type = "info" }) return true end
		Library:Notify({ Title = "Voidware account", Description = text, Time = 20 })
	end
	local function startPoll()
		local deadline = os.clock() + 280
		polling = deadline
		task.spawn(function()
			local last = os.clock()
			while polling == deadline and card.Parent and os.clock() < deadline do
				if os.clock() - last >= 15 then last = os.clock() prov.check() end
				task.wait(1)
			end
			if polling == deadline then polling = nil end
		end)
	end
	connect(primary.MouseButton1Click, function()
		if mode == "link" then
			prov.link(function(url, reason)
				if not url then Library:Notify({ Title = "Voidware account", Description = "Could not create a link: " .. tostring(reason), Type = "warn" }) return end
				copy(url, "Link copied. Open it in your browser to finish.")
				startPoll()
			end)
		elseif mode == "dashboard" then
			copy(prov.dashboard, "Dashboard link copied")
		elseif mode == "check" then
			prov.check()
		end
	end)
	connect(secondary.MouseButton1Click, function() prov.check() end)

	local sig
	task.spawn(function()
		while card.Parent and not Library.Unloaded do
			local st = prov.status()
			local key = table.concat({ tostring(st.state), tostring(st.linked), tostring(st.blacklisted), st.account and st.account.username or "", tostring(polling and math.floor(polling - os.clock()) or "") }, "|")
			if key ~= sig then sig = key render() end
			task.wait(1)
		end
	end)
	return { Refresh = render }
end
-- ===== more controls: keybind, colour picker, multi dropdown, news card, moving backgrounds, tour =====

-- ===== keybind: click, press a key; Escape clears =====
Library.Capturing = false
function Groupbox:AddKeybind(id, cfg)
	local ctl = newCtl(id, cfg)
	ctl.Kind = "keybind"
	ctl.Value = cfg.Default or "None"
	ctl._pressed = {}
	local row = self:_row()
	ctl.Row = row
	rowLabel(row, cfg.Text or id, 130)
	local btn = new("TextButton", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0), Size = UDim2.fromOffset(104, 28), BackgroundTransparency = 0.5, Text = "", AutoButtonColor = false, BorderSizePixel = 0, Parent = row })
	bind(btn, "BackgroundColor3", "Field")
	corner(btn, 8)
	local line = hairline(btn, 0.92)
	local lbl = textLabel(btn, "", 13, "Text", FONT, { Size = UDim2.fromScale(1, 1), TextXAlignment = Enum.TextXAlignment.Center })
	local capturing = false
	local function paint() lbl.Text = ctl.Value end
	function ctl:SetValue(v, silent)
		v = tostring(v or "None")
		if v == self.Value then return end
		self.Value = v
		paint()
		if not silent then fire(self, v) end
	end
	ctl.Set = ctl.SetValue
	function ctl:OnPressed(f) table.insert(self._pressed, f) end
	connect(btn.MouseEnter, function() tw(btn, 0.12, { BackgroundTransparency = 0.2 }) end)
	connect(btn.MouseLeave, function() tw(btn, 0.18, { BackgroundTransparency = 0.5 }) end)
	connect(btn.MouseButton1Click, function()
		if capturing then return end
		capturing, Library.Capturing = true, true
		lbl.Text = "Press a key"
		line.Color = Library.Theme.Accent
		tw(line, 0.15, { Transparency = 0.4 })
		local conn
		conn = UIS.InputBegan:Connect(function(i)
			if i.UserInputType ~= Enum.UserInputType.Keyboard then return end
			conn:Disconnect()
			capturing = false
			task.defer(function() Library.Capturing = false end)
			line.Color = WHITE
			tw(line, 0.2, { Transparency = 0.92 })
			if i.KeyCode == Enum.KeyCode.Escape then ctl:SetValue("None") else ctl:SetValue(i.KeyCode.Name) end
			paint()
		end)
	end)
	connect(UIS.InputBegan, function(i, gp)
		if gp or capturing or Library.Capturing or ctl.Value == "None" then return end
		if i.UserInputType == Enum.UserInputType.Keyboard and i.KeyCode.Name == ctl.Value then
			safeCall(cfg.OnPress)
			for _, f in ctl._pressed do safeCall(f) end
		end
	end)
	paint()
	register(self, ctl)
	Options[id] = ctl
	return ctl
end

-- ===== colour picker: a swatch that opens a square (saturation and brightness), a hue bar and a hex box =====
local HUES = {}
for n = 0, 6 do table.insert(HUES, ColorSequenceKeypoint.new(n / 6, Color3.fromHSV(n / 6 % 1, 1, 1))) end
-- a mouse or touch drag inside a frame: onMove(x, y) gets 0..1 positions, also on the first press
local function dragIn(frame, owner, onMove)
	local active = false
	local function at(pos)
		local rel = (Vector2.new(pos.X, pos.Y) - frame.AbsolutePosition) / frame.AbsoluteSize
		onMove(math.clamp(rel.X, 0, 1), math.clamp(rel.Y, 0, 1))
	end
	connect(frame.InputBegan, function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			active = true
			at(i.Position)
		end
	end)
	local move
	move = UIS.InputChanged:Connect(function(i)
		if not owner.Parent then move:Disconnect() return end
		if active and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then at(i.Position) end
	end)
	local up
	up = UIS.InputEnded:Connect(function(i)
		if not owner.Parent then up:Disconnect() return end
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then active = false end
	end)
end

local function openColorPopup(anchor, ctl)
	closePopup()
	local shield = new("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", ZIndex = 120, Parent = ensureGui() })
	Popup = shield
	connect(shield.MouseButton1Click, closePopup)
	local W, H = 236, 238
	local vp = workspace.CurrentCamera.ViewportSize
	local ap = anchor.AbsolutePosition - ensureGui().AbsolutePosition
	local x = math.clamp(ap.X + anchor.AbsoluteSize.X - W, 8, math.max(8, vp.X - W - 8))
	local y = ap.Y + anchor.AbsoluteSize.Y + 6
	if y + H > vp.Y - 8 then y = math.max(8, ap.Y - H - 6) end
	local box = new("Frame", { Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(W, H), BackgroundTransparency = 0.02, BorderSizePixel = 0, Active = true, ZIndex = 121, Parent = shield })
	bind(box, "BackgroundColor3", "Card")
	corner(box, 12)
	hairline(box, 0.88)
	local h, s, v = Color3.toHSV(ctl.Value)

	local sv = new("Frame", { Position = UDim2.fromOffset(12, 12), Size = UDim2.new(1, -24, 0, 140), BackgroundColor3 = Color3.fromHSV(h, 1, 1), BorderSizePixel = 0, ZIndex = 122, Parent = box })
	corner(sv, 8)
	local white = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = WHITE, BorderSizePixel = 0, ZIndex = 123, Parent = sv })
	corner(white, 8)
	new("UIGradient", { Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) }), Parent = white })
	local black = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0, ZIndex = 124, Parent = sv })
	corner(black, 8)
	new("UIGradient", { Rotation = 90, Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0) }), Parent = black })
	local knob = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(14, 14), BackgroundTransparency = 1, ZIndex = 126, Parent = sv })
	corner(knob, 7)
	new("UIStroke", { Thickness = 2, Color = WHITE, Parent = knob })

	local hueBar = new("Frame", { Position = UDim2.fromOffset(12, 162), Size = UDim2.new(1, -24, 0, 14), BackgroundColor3 = WHITE, BorderSizePixel = 0, ZIndex = 122, Parent = box })
	corner(hueBar, 7)
	new("UIGradient", { Color = ColorSequence.new(HUES), Parent = hueBar })
	local hueKnob = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(h, 0.5), Size = UDim2.fromOffset(8, 22), BackgroundColor3 = WHITE, BorderSizePixel = 0, ZIndex = 123, Parent = hueBar })
	corner(hueKnob, 4)
	new("UIStroke", { Thickness = 1, Color = Color3.new(0, 0, 0), Transparency = 0.5, Parent = hueKnob })

	local hex = new("TextBox", { Position = UDim2.fromOffset(12, 190), Size = UDim2.new(1, -24, 0, 34), Text = "", PlaceholderText = "#rrggbb", ClearTextOnFocus = false, Font = FONT, TextSize = 13, BorderSizePixel = 0, ZIndex = 125, Parent = box })
	bind(hex, "BackgroundColor3", "Field")
	bind(hex, "TextColor3", "Text")
	hex.PlaceholderColor3 = Library.Theme.Faint
	corner(hex, 8)

	local function show(skipHex)
		sv.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
		knob.Position = UDim2.fromScale(s, 1 - v)
		hueKnob.Position = UDim2.fromScale(h, 0.5)
		if not skipHex then hex.Text = "#" .. Library.ToHex(Color3.fromHSV(h, s, v)) end
	end
	local function commit() ctl:SetValue(Color3.fromHSV(h, s, v)) show() end
	show()
	dragIn(sv, box, function(px, py) s, v = px, 1 - py commit() end)
	dragIn(hueBar, box, function(px) h = math.min(px, 0.999) commit() end)
	connect(hex.FocusLost, function()
		local c = Library.FromHex(hex.Text)
		if c then h, s, v = Color3.toHSV(c) ctl:SetValue(c) end
		show()
	end)
end

function Groupbox:AddColorPicker(id, cfg)
	local ctl = newCtl(id, cfg)
	ctl.Kind = "colorpicker"
	ctl.Value = cfg.Default or Color3.fromRGB(255, 255, 255)
	local row = self:_row()
	ctl.Row = row
	rowLabel(row, cfg.Text or id, 90)
	local sw = new("TextButton", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0), Size = UDim2.fromOffset(48, 28), BackgroundColor3 = ctl.Value, Text = "", AutoButtonColor = false, BorderSizePixel = 0, Parent = row })
	corner(sw, 8)
	hairline(sw, 0.7)
	function ctl:SetValue(c, silent)
		if type(c) == "string" then c = Library.FromHex(c) end
		if typeof(c) ~= "Color3" then return end
		self.Value = c
		sw.BackgroundColor3 = c
		if not silent then fire(self, c) end
	end
	ctl.Set = ctl.SetValue
	connect(sw.MouseButton1Click, function() openColorPopup(sw, ctl) end)
	register(self, ctl)
	Options[id] = ctl
	return ctl
end

-- ===== multi dropdown: tick several values; Value is a set { name = true } =====
function Groupbox:AddMultiDropdown(id, cfg)
	local ctl = newCtl(id, cfg)
	ctl.Kind = "multidropdown"
	ctl.Values = cfg.Values or {}
	ctl.Value = {}
	local row = self:_row()
	ctl.Row = row
	local btn = new("TextButton", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0), Size = UDim2.fromOffset(168, 28), BackgroundTransparency = 0.5, Text = "", AutoButtonColor = false, BorderSizePixel = 0, Parent = row })
	bind(btn, "BackgroundColor3", "Field")
	corner(btn, 8)
	hairline(btn, 0.92)
	fieldRow(row, cfg.Text or id, btn)
	local val = textLabel(btn, "", 13, "Text", FONT_REG, { Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, -30, 1, 0), TextTruncate = Enum.TextTruncate.AtEnd })
	local chev = iconLabel(btn, "chevrons-up-down", 14, "Faint")
	chev.AnchorPoint = Vector2.new(1, 0.5)
	chev.Position = UDim2.new(1, -8, 0.5, 0)
	function ctl:GetList()
		local out = {}
		for _, name in self.Values do if self.Value[name] then table.insert(out, name) end end
		return out
	end
	local function paint()
		local picked = ctl:GetList()
		val.Text = if #picked == 0 then "None" elseif #picked <= 2 then table.concat(picked, ", ") else ("%s, %s +%d"):format(picked[1], picked[2], #picked - 2)
	end
	function ctl:SetValue(v, silent)
		local set = {}
		for k, x in v or {} do
			if type(k) == "number" then set[tostring(x)] = true elseif x then set[k] = true end
		end
		self.Value = set
		paint()
		if not silent then fire(self, set) end
	end
	ctl.Set = ctl.SetValue
	function ctl:Toggle(name)
		self.Value[name] = if self.Value[name] then nil else true
		paint()
		fire(self, self.Value)
	end
	function ctl:SetValues(vals) self.Values = vals paint() end
	ctl:SetValue(cfg.Default, true)
	connect(btn.MouseEnter, function() tw(btn, 0.12, { BackgroundTransparency = 0.2 }) end)
	connect(btn.MouseLeave, function() tw(btn, 0.18, { BackgroundTransparency = 0.5 }) end)
	connect(btn.MouseButton1Click, function() openPopup(btn, ctl.Values, ctl.Value, function(name) ctl:Toggle(name) end, true) end)
	register(self, ctl)
	Options[id] = ctl
	return ctl
end

-- ===== news card: dated entries, the newest open =====
-- items = { { Title = "1.4", Date = "30 Dec", Lines = { "...", "..." } }, ... }
function Tab:AddNews(id, items, title)
	self.Top.Visible = true
	local card = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 0, BorderSizePixel = 0, LayoutOrder = 5, Parent = self.Top })
	bind(card, "BackgroundColor3", "Card")
	corner(card, 14)
	hairline(card, 0.92)
	pad(card, 18, 16, 18, 14)
	list(card, 6)
	local head = new("Frame", { Size = UDim2.new(1, 0, 0, 28), BackgroundTransparency = 1, LayoutOrder = 0, Parent = card })
	local hi = iconLabel(head, "newspaper", 18, "Accent")
	hi.AnchorPoint = Vector2.new(0, 0.5)
	hi.Position = UDim2.fromScale(0, 0.5)
	textLabel(head, title or "What's new", 16, "Text", FONT_BOLD, { Position = UDim2.fromOffset(28, 0), Size = UDim2.new(1, -28, 1, 0) })
	for n, it in items do
		local entry = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = n, Parent = card })
		pad(entry, 20, 0, 0, 0)
		list(entry, 2)
		-- timeline: a dot per release and a thin rail down to the next one
		local dot = new("Frame", { Position = UDim2.fromOffset(-20, 11), Size = UDim2.fromOffset(9, 9), BackgroundTransparency = if n == 1 then 0 else 0.4, BorderSizePixel = 0, Parent = entry })
		bind(dot, "BackgroundColor3", if n == 1 then "Accent" else "Hover")
		corner(dot, 5)
		if n < #items then
			local rail = new("Frame", { Position = UDim2.fromOffset(-16, 24), Size = UDim2.new(0, 1, 1, -16), BackgroundTransparency = 0.85, BorderSizePixel = 0, Parent = entry })
			rail.BackgroundColor3 = WHITE
		end
		local top = new("TextButton", { Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, LayoutOrder = 1, Parent = entry })
		local ttl = textLabel(top, it.Title, 14, "Text", FONT, { Size = UDim2.fromOffset(0, 30), AutomaticSize = Enum.AutomaticSize.X })
		if n == 1 and it.New ~= false then
			local tag = new("Frame", { Position = UDim2.new(0, 0, 0.5, -8), Size = UDim2.fromOffset(0, 16), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 0.8, BorderSizePixel = 0, Parent = top })
			bind(tag, "BackgroundColor3", "Accent")
			corner(tag, 8)
			pad(tag, 7, 0, 7, 0)
			textLabel(tag, "NEW", 10, "Accent", FONT_BOLD, { Size = UDim2.fromOffset(0, 16), AutomaticSize = Enum.AutomaticSize.X })
			ttl:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() tag.Position = UDim2.new(0, ttl.AbsoluteSize.X / math.max(Library.Window and Library.Window.Scale.Scale or 1, 0.01) + 8, 0.5, -8) end)
		end
		textLabel(top, it.Date or "", 12, "Faint", FONT_REG, { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -24, 0, 0), Size = UDim2.fromOffset(70, 30), TextXAlignment = Enum.TextXAlignment.Right })
		local chev = iconLabel(top, "chevron-down", 14, "Faint")
		chev.AnchorPoint = Vector2.new(1, 0.5)
		chev.Position = UDim2.new(1, 0, 0.5, 0)
		local body = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Visible = n == 1, LayoutOrder = 2, Parent = entry })
		list(body, 5)
		pad(body, 0, 0, 0, 10)
		for k, line in it.Lines or {} do
			local l = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = k, Parent = body })
			local b = new("Frame", { Position = UDim2.fromOffset(0, 7), Size = UDim2.fromOffset(4, 4), BorderSizePixel = 0, Parent = l })
			bind(b, "BackgroundColor3", "Accent")
			corner(b, 2)
			textLabel(l, line, 13, "Sub", FONT_REG, { Position = UDim2.fromOffset(14, 0), Size = UDim2.new(1, -14, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true, TextYAlignment = Enum.TextYAlignment.Top })
		end
		chev.Rotation = if n == 1 then 180 else 0
		connect(top.MouseButton1Click, function()
			body.Visible = not body.Visible
			tw(chev, 0.2, { Rotation = if body.Visible then 180 else 0 })
		end)
	end
	return card
end

-- ===== moving backgrounds: a few soft dots behind the content (stars twinkle, snow falls, embers rise) =====
Library.AmbienceModes = { "Off", "Stars", "Snow", "Embers" }
function Library._makeAmbience(parent)
	local layer = new("Frame", { Name = "Ambience", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ClipsDescendants = true, ZIndex = 1, Parent = parent })
	local amb = { token = 0, mode = "Off" }
	local function run(p, mode, token)
		task.wait(math.random() * 4)
		while p.Parent and amb.token == token and not Library.Unloaded do
			if mode == "Stars" then
				p.Position = UDim2.fromScale(math.random(), math.random())
				local t = 1.2 + math.random() * 1.6
				tw(p, t, { BackgroundTransparency = 0.4 }, EASE.Linear)
				task.wait(t)
				tw(p, t, { BackgroundTransparency = 0.92 }, EASE.Linear)
				task.wait(t)
			elseif mode == "Snow" then
				local x = math.random()
				local t = 7 + math.random() * 6
				p.Position = UDim2.fromScale(x, -0.05)
				p.BackgroundTransparency = 0.72
				tw(p, t, { Position = UDim2.fromScale(x + (math.random() - 0.5) * 0.12, 1.05) }, EASE.Linear)
				task.wait(t)
			else
				local x = math.random()
				local t = 6 + math.random() * 5
				p.Position = UDim2.fromScale(x, 1.05)
				p.BackgroundTransparency = 0.55
				tw(p, t, { Position = UDim2.fromScale(x + (math.random() - 0.5) * 0.08, -0.05) }, EASE.Linear)
				tw(p, t, { BackgroundTransparency = 1 }, EASE.Linear)
				task.wait(t)
			end
		end
	end
	function amb:Set(mode)
		self.mode = mode
		self.token += 1
		local token = self.token
		layer:ClearAllChildren()
		if mode == "Off" or Library:GetPref("look_lowlag", false) then return end
		for _ = 1, if mode == "Stars" then 26 else 18 do
			local size = if mode == "Stars" then math.random(2, 3) else math.random(2, 4)
			local p = new("Frame", { Size = UDim2.fromOffset(size, size), BackgroundColor3 = if mode == "Embers" then Library.Theme.Accent else WHITE, BackgroundTransparency = if mode == "Stars" then 0.92 else 1, BorderSizePixel = 0, ZIndex = 1, Parent = layer })
			corner(p, 2)
			task.spawn(run, p, mode, token)
		end
	end
	return amb
end

-- ===== tour: a few cards that explain the menu =====
function WindowObj:StartTour()
	local root = self.Root
	local steps = {
		{ "Welcome to Voidware", "Your tabs are on the left. Press " .. Library.MenuKey.Name .. " to hide or show this menu. You can change the key in Appearance." },
		{ "Pin what you use", "Hover a toggle or a button and press its pin. Pinned items appear in the Quick Bar while the menu is closed." },
		{ "Search everything", "The magnifier at the top finds any option and jumps to it." },
		{ "Make it yours", "Appearance has themes, your own colours, blur, see-through, moving backgrounds and where notifications appear." },
		{ "Resize", "Drag the corner at the bottom right. On a phone the menu fits the screen by itself." },
	}
	if self.Tabs.Account then table.insert(steps, { "Your account", "Link Discord in the Account tab to see your tier and avatar. The same account works in every Voidware script." }) end
	local shield = new("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 90, Parent = root })
	tw(shield, 0.25, { BackgroundTransparency = 0.45 })
	local card = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(0, math.min(360, root.AbsoluteSize.X - 32), 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 0.02, BorderSizePixel = 0, ZIndex = 91, Parent = shield })
	bind(card, "BackgroundColor3", "Card")
	corner(card, 16)
	hairline(card, 0.85)
	pad(card, 22, 20, 22, 18)
	list(card, 10)
	local count = textLabel(card, "", 12, "Faint", FONT_REG, { Size = UDim2.new(1, 0, 0, 14), ZIndex = 92, LayoutOrder = 1 })
	local title = textLabel(card, "", 20, "Text", FONT_BOLD, { Size = UDim2.new(1, 0, 0, 26), ZIndex = 92, LayoutOrder = 2 })
	local body = textLabel(card, "", 14, "Sub", FONT_REG, { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true, TextYAlignment = Enum.TextYAlignment.Top, ZIndex = 92, LayoutOrder = 3 })
	local buttons = new("Frame", { Size = UDim2.new(1, 0, 0, 38), BackgroundTransparency = 1, ZIndex = 92, LayoutOrder = 4, Parent = card })
	list(buttons, 8, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center)
	local function button(order, text, primary)
		local b = new("TextButton", { Size = UDim2.fromOffset(0, 36), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = if primary then 0 else 0.3, Text = "", AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 93, LayoutOrder = order, Parent = buttons })
		bind(b, "BackgroundColor3", if primary then "Accent" else "Field")
		corner(b, 10)
		pad(b, 16, 0, 16, 0)
		local l = textLabel(b, text, 14, if primary then "OnAccent" else "Text", FONT, { Size = UDim2.fromOffset(0, 36), AutomaticSize = Enum.AutomaticSize.X, ZIndex = 94 })
		return b, l
	end
	local skip = button(1, "Skip", false)
	local back = button(2, "Back", false)
	local nextBtn, nextText = button(3, "Next", true)
	local at = 1
	local function close()
		tw(shield, 0.2, { BackgroundTransparency = 1 })
		task.delay(0.2, function() shield:Destroy() end)
		Library:SetPref("toured", true)
	end
	local function render()
		count.Text = ("%d of %d"):format(at, #steps)
		title.Text, body.Text = steps[at][1], steps[at][2]
		back.Visible = at > 1
		nextText.Text = if at == #steps then "Done" else "Next"
	end
	connect(skip.MouseButton1Click, close)
	connect(back.MouseButton1Click, function() at = math.max(1, at - 1) render() end)
	connect(nextBtn.MouseButton1Click, function()
		if at >= #steps then close() else at += 1 render() end
	end)
	render()
end

-- ===== toggles can carry a key and a colour: toggle:AddKeybind{Default="K"}, toggle:AddColorPicker(id, {Default=...}) =====
local baseAddToggle: any = Groupbox.AddToggle
function Groupbox:AddToggle(id, cfg)
	local ctl = baseAddToggle(self, id, cfg)
	local row = ctl.Row
	ctl._slot = 80 -- distance from the right edge already taken by the switch and the pin
	local function room(w)
		local at = ctl._slot
		ctl._slot += w + 6
		local label = row:FindFirstChildWhichIsA("TextLabel")
		if label then label.Size = UDim2.new(1, -(ctl._slot + 20), 1, 0) end
		return at
	end
	function ctl:AddKeybind(opts)
		opts = type(opts) == "table" and opts or { Default = opts }
		local at = room(48)
		local btn = new("TextButton", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -at, 0.5, 0), Size = UDim2.fromOffset(48, 22), BackgroundTransparency = 0.5, Text = "", AutoButtonColor = false, BorderSizePixel = 0, Parent = row })
		bind(btn, "BackgroundColor3", "Field")
		corner(btn, 6)
		local line = hairline(btn, 0.92)
		local lbl = textLabel(btn, "", 11, "Text", FONT, { Size = UDim2.fromScale(1, 1), TextXAlignment = Enum.TextXAlignment.Center })
		self.Key = opts.Default or Library:GetPref("key_" .. id, "None")
		if self.Key == "" then self.Key = "None" end
		lbl.Text = self.Key
		local capturing = false
		function self:SetKey(k)
			self.Key = k or "None"
			lbl.Text = self.Key
			Library:SetPref("key_" .. id, self.Key)
		end
		connect(btn.MouseButton1Click, function()
			if capturing then return end
			capturing, Library.Capturing = true, true
			lbl.Text = "..."
			line.Color = Library.Theme.Accent
			local conn
			conn = UIS.InputBegan:Connect(function(i)
				if i.UserInputType ~= Enum.UserInputType.Keyboard then return end
				conn:Disconnect()
				capturing = false
				task.defer(function() Library.Capturing = false end)
				line.Color = WHITE
				self:SetKey(if i.KeyCode == Enum.KeyCode.Escape then "None" else i.KeyCode.Name)
			end)
		end)
		connect(UIS.InputBegan, function(i, gp)
			if gp or capturing or Library.Capturing or self.Key == "None" then return end
			if i.UserInputType == Enum.UserInputType.Keyboard and i.KeyCode.Name == self.Key then self:SetValue(not self.Value) end
		end)
		return self
	end
	function ctl:AddColorPicker(cid, opts)
		opts = opts or {}
		local at = room(30)
		local sw = new("TextButton", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -at, 0.5, 0), Size = UDim2.fromOffset(30, 22), BackgroundColor3 = opts.Default or WHITE, Text = "", AutoButtonColor = false, BorderSizePixel = 0, Parent = row })
		corner(sw, 6)
		hairline(sw, 0.7)
		local pick = newCtl(cid, opts)
		pick.Kind, pick.Value = "colorpicker", opts.Default or WHITE
		function pick:SetValue(c, silent)
			if type(c) == "string" then c = Library.FromHex(c) end
			if typeof(c) ~= "Color3" then return end
			self.Value = c
			sw.BackgroundColor3 = c
			if not silent then fire(self, c) end
		end
		pick.Set = pick.SetValue
		connect(sw.MouseButton1Click, function() openColorPopup(sw, pick) end)
		Options[cid] = pick
		Library.Controls[cid] = pick
		return pick
	end
	if cfg.Keybind then ctl:AddKeybind(cfg.Keybind) end
	return ctl
end

-- ===== priority list: ranked rows with up and down buttons; Value is the ordered list =====
function Groupbox:AddPriority(id, cfg)
	local ctl = newCtl(id, cfg)
	ctl.Kind = "priority"
	local items = {}
	for _, v in cfg.Items or {} do if not table.find(items, tostring(v)) then table.insert(items, tostring(v)) end end
	ctl.Default = table.clone(items)
	local box = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Parent = self.Body })
	list(box, 4)
	pad(box, 0, 4, 0, 4)
	local head = new("Frame", { Size = UDim2.new(1, 0, 0, 28), BackgroundTransparency = 1, LayoutOrder = 0, Parent = box })
	textLabel(head, cfg.Text or id, 14, "Text", FONT, { Position = UDim2.fromOffset(12, 0), Size = UDim2.new(1, -90, 1, 0) })
	textLabel(head, "1 is first", 12, "Faint", FONT_REG, { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 0, 0), Size = UDim2.fromOffset(70, 28), TextXAlignment = Enum.TextXAlignment.Right })
	ctl.Row = head
	local function top() return items[1] end
	local rows = {}
	local render
	local function move(i, d)
		items[i], items[i + d] = items[i + d], items[i]
		render()
		fire(ctl, table.clone(items))
	end
	render = function()
		for _, r in rows do r:Destroy() end
		rows = {}
		for i, name in items do
			local r = new("Frame", { Size = UDim2.new(1, -16, 0, 32), BackgroundTransparency = 0.55, BorderSizePixel = 0, LayoutOrder = i, Parent = box })
			bind(r, "BackgroundColor3", "Field")
			corner(r, 8)
			hairline(r, 0.94)
			local badge = new("Frame", { AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 6, 0.5, 0), Size = UDim2.fromOffset(22, 22), BackgroundTransparency = if i == 1 then 0 else 0.7, BorderSizePixel = 0, Parent = r })
			bind(badge, "BackgroundColor3", if i == 1 then "Accent" else "Hover")
			corner(badge, 6)
			textLabel(badge, tostring(i), 12, if i == 1 then "OnAccent" else "Sub", FONT, { Size = UDim2.fromScale(1, 1), TextXAlignment = Enum.TextXAlignment.Center })
			textLabel(r, name, 13, "Text", FONT_REG, { Position = UDim2.fromOffset(36, 0), Size = UDim2.new(1, -90, 1, 0), TextTruncate = Enum.TextTruncate.AtEnd })
			for k, d in { -1, 1 } do
				local can = items[i + d] ~= nil
				local b = new("TextButton", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -6 - (2 - k) * 26, 0.5, 0), Size = UDim2.fromOffset(22, 22), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, Parent = r })
				local ic = iconLabel(b, if d < 0 then "chevron-up" else "chevron-down", 14, "Sub")
				ic.AnchorPoint, ic.Position = Vector2.new(0.5, 0.5), UDim2.fromScale(0.5, 0.5)
				ic.ImageTransparency = if can then 0 else 0.75
				if can then connect(b.MouseButton1Click, function() move(i, d) end) end
			end
			table.insert(rows, r)
		end
	end
	function ctl:GetTop() return top() end
	function ctl:GetValue() return table.clone(items) end
	function ctl:SetValue(order, silent)
		local out = {}
		for _, v in order or {} do if table.find(ctl.Default, tostring(v)) and not table.find(out, tostring(v)) then table.insert(out, tostring(v)) end end
		for _, v in ctl.Default do if not table.find(out, v) then table.insert(out, v) end end
		items = out
		render()
		if not silent then fire(self, table.clone(items)) end
	end
	ctl.Set = ctl.SetValue
	render()
	register(self, ctl)
	Options[id] = ctl
	return ctl
end

-- ===== confirm box: Library:Prompt{Title, Message, ConfirmText, CancelText, Danger, OnConfirm, OnCancel} =====
function Library:Prompt(o)
	o = o or {}
	local gui = ensureGui()
	local shield = new("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 150, Parent = gui })
	tw(shield, 0.2, { BackgroundTransparency = 0.5 })
	local card = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(340, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 0.02, BorderSizePixel = 0, ZIndex = 151, Parent = shield })
	bind(card, "BackgroundColor3", "Card")
	corner(card, 16)
	hairline(card, 0.85)
	halo(card, 26, nil, 0.6, { ZIndex = 150 })
	pad(card, 22, 20, 22, 18)
	list(card, 10)
	local tone = if o.Danger then "Bad" else "Accent"
	local bar = new("Frame", { Size = UDim2.fromOffset(32, 3), BorderSizePixel = 0, ZIndex = 152, LayoutOrder = 1, Parent = card })
	bind(bar, "BackgroundColor3", tone)
	corner(bar, 2)
	textLabel(card, o.Title or "Are you sure", 18, "Text", FONT_BOLD, { Size = UDim2.new(1, 0, 0, 24), ZIndex = 152, LayoutOrder = 2 })
	textLabel(card, o.Message or "", 14, "Sub", FONT_REG, { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true, TextYAlignment = Enum.TextYAlignment.Top, ZIndex = 152, LayoutOrder = 3 })
	local foot = new("Frame", { Size = UDim2.new(1, 0, 0, 38), BackgroundTransparency = 1, ZIndex = 152, LayoutOrder = 4, Parent = card })
	list(foot, 8, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center)
	local function close(fn)
		tw(shield, 0.15, { BackgroundTransparency = 1 })
		task.delay(0.15, function() shield:Destroy() end)
		safeCall(fn)
	end
	local function btn(order, text, primary, fn)
		local b = new("TextButton", { Size = UDim2.fromOffset(0, 36), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = if primary then 0 else 0.3, Text = "", AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 153, LayoutOrder = order, Parent = foot })
		bind(b, "BackgroundColor3", if primary then tone else "Field")
		corner(b, 10)
		pad(b, 16, 0, 16, 0)
		textLabel(b, text, 14, if primary then "OnAccent" else "Text", FONT, { Size = UDim2.fromOffset(0, 36), AutomaticSize = Enum.AutomaticSize.X, ZIndex = 154 })
		connect(b.MouseButton1Click, function() close(fn) end)
	end
	btn(1, o.CancelText or "Cancel", false, o.OnCancel)
	btn(2, o.ConfirmText or "Confirm", true, o.OnConfirm)
	connect(shield.MouseButton1Click, function() close(o.OnCancel) end)
end

-- ===== feedback box: Library:Feedback(send) where send(kind, text) returns true when it was delivered, or false and a reason =====
local lastFeedback = 0
function Library:Feedback(send)
	local gui = ensureGui()
	local shield = new("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 150, Parent = gui })
	tw(shield, 0.2, { BackgroundTransparency = 0.5 })
	local card = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(380, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 0.02, BorderSizePixel = 0, Active = true, ZIndex = 151, Parent = shield })
	bind(card, "BackgroundColor3", "Card")
	corner(card, 16)
	hairline(card, 0.85)
	halo(card, 26, nil, 0.6, { ZIndex = 150 })
	pad(card, 20, 18, 20, 18)
	list(card, 10)
	textLabel(card, "Tell us what is up", 18, "Text", FONT_BOLD, { Size = UDim2.new(1, 0, 0, 24), ZIndex = 152, LayoutOrder = 1 })
	local kind = "bug"
	local tabs = new("Frame", { Size = UDim2.new(1, 0, 0, 32), BackgroundTransparency = 1, ZIndex = 152, LayoutOrder = 2, Parent = card })
	list(tabs, 8, Enum.FillDirection.Horizontal)
	local btns = {}
	local function paint()
		for k, b in btns do
			tw(b[1], 0.15, { BackgroundTransparency = if k == kind then 0 else 0.4, BackgroundColor3 = if k == kind then Library.Theme.Accent else Library.Theme.Field })
			b[2].TextColor3 = if k == kind then Library.Theme.OnAccent else Library.Theme.Text
		end
	end
	for i, spec in { { "bug", "Something broke" }, { "idea", "I have an idea" } } do
		local b = new("TextButton", { Size = UDim2.new(0.5, -4, 1, 0), Text = "", AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 153, LayoutOrder = i, Parent = tabs })
		corner(b, 9)
		btns[spec[1]] = { b, textLabel(b, spec[2], 13, "Text", FONT, { Size = UDim2.fromScale(1, 1), TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 154 }) }
		connect(b.MouseButton1Click, function() kind = spec[1] paint() end)
	end
	paint()
	local box = new("TextBox", { Size = UDim2.new(1, 0, 0, 110), BackgroundTransparency = 0.4, ClearTextOnFocus = false, MultiLine = true, Text = "", PlaceholderText = "Write what happened and what you were doing", Font = FONT_REG, TextSize = 13, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, BorderSizePixel = 0, ZIndex = 152, LayoutOrder = 3, Parent = card })
	bind(box, "BackgroundColor3", "Field")
	bind(box, "TextColor3", "Text")
	box.PlaceholderColor3 = Library.Theme.Faint
	corner(box, 10)
	pad(box, 10, 8, 10, 8)
	connect(box:GetPropertyChangedSignal("Text"), function() if #box.Text > 600 then box.Text = box.Text:sub(1, 600) end end)
	textLabel(card, "This also sends the game and your executor name.", 12, "Faint", FONT_REG, { Size = UDim2.new(1, 0, 0, 16), ZIndex = 152, LayoutOrder = 4 })
	local foot = new("Frame", { Size = UDim2.new(1, 0, 0, 36), BackgroundTransparency = 1, ZIndex = 152, LayoutOrder = 5, Parent = card })
	list(foot, 8, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center)
	local function close() tw(shield, 0.15, { BackgroundTransparency = 1 }) task.delay(0.15, function() shield:Destroy() end) end
	local function btn(order, text, primary, fn)
		local b = new("TextButton", { Size = UDim2.fromOffset(0, 34), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = if primary then 0 else 0.3, Text = "", AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 153, LayoutOrder = order, Parent = foot })
		bind(b, "BackgroundColor3", if primary then "Accent" else "Field")
		corner(b, 10)
		pad(b, 16, 0, 16, 0)
		textLabel(b, text, 14, if primary then "OnAccent" else "Text", FONT, { Size = UDim2.fromOffset(0, 34), AutomaticSize = Enum.AutomaticSize.X, ZIndex = 154 })
		connect(b.MouseButton1Click, fn)
	end
	btn(1, "Never mind", false, close)
	btn(2, "Send", true, function()
		local text = box.Text:match("^%s*(.-)%s*$")
		if #text < 10 then Library:Notify({ Title = "Too short", Description = "Tell us a bit more so we can help", Type = "warn", Time = 3 }) return end
		if os.time() - lastFeedback < 60 then Library:Notify({ Title = "Slow down", Description = "You can send another one in a minute", Type = "warn", Time = 3 }) return end
		lastFeedback = os.time()
		task.spawn(function()
			local ok, why = false, nil
			if type(send) == "function" then local fine, res, reason = pcall(send, kind, text) ok = fine and res == true why = reason end
			Library:Notify({ Title = if ok then "Sent" else "Could not send", Description = if ok then "Thank you" else tostring(why or "Try again in a bit"), Type = if ok then "success" else "error", Time = 4 })
			if ok then close() end
		end)
	end)
	connect(shield.MouseButton1Click, close)
end

-- ===== server notice: Library:ShowNotice{ id, text, kind = "info"|"warn"|"success", Until = unix time }; a dismissed notice stays dismissed =====
function Library:ShowNotice(n)
	if type(n) ~= "table" or type(n.text) ~= "string" or n.text == "" then return end
	if (tonumber(n.Until) or math.huge) <= os.time() then return end
	local id = tostring(n.id or n.text)
	local seen = Library:GetPref("noticesSeen", {})
	if table.find(seen, id) then return end
	Library:Notify({ Title = "Notice", Description = n.text:sub(1, 160), Type = n.kind or "info", Time = 12, Buttons = { { Text = "Got it", Callback = function()
		table.insert(seen, id)
		while #seen > 20 do table.remove(seen, 1) end
		Library:SetPref("noticesSeen", seen)
	end } } })
end
-- ===== the look: backdrop (glows, grain, glass edge), corner curve, edge styles, look codes =====
-- the two images are generated, embedded and written to the assets folder on first use (no download needed)
local GLOW_B64 = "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"
local GRAIN_B64 = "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"
local function lookAsset(name, b64)
	local ok, id = pcall(function()
		local path = Library.Folder .. "/assets/" .. name
		if not (isfile and isfile(path)) then
			if not isfolder(Library.Folder) then makefolder(Library.Folder) end
			if not isfolder(Library.Folder .. "/assets") then makefolder(Library.Folder .. "/assets") end
			writefile(path, Library.B64Decode(b64))
		end
		return getcustomasset(path)
	end)
	return if ok and type(id) == "string" then id else ""
end

Library.Curves = { Round = 1, Soft = 0.6, Sharp = 0.25 }
Library.CurveNames = { "Round", "Soft", "Sharp" }
Library.RimStyles = { "Soft", "Bright", "Shine", "Rainbow", "Off" }
Library.Curve = Library.Curves[Library:GetPref("look_corners", "Round")] or 1



local function hueShift(c, turn)
	local h, s, v = c:ToHSV()
	return Color3.fromHSV((h + turn) % 1, s * 0.7, math.max(v * 0.85, 0.45))
end

function Library._makeBackdrop(root)
	local bd = { moves = {}, active = false }
	local glowId, grainId = lookAsset("glow_radial.png", GLOW_B64), lookAsset("grain.png", GRAIN_B64)
	local function sheet(name, props)
		props.Name, props.BackgroundTransparency, props.BorderSizePixel, props.ZIndex, props.Parent = name, 1, 0, 0, root
		return new("ImageLabel", props)
	end
	local glowA = sheet("GlowA", { Image = glowId, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.82, 0.1), Size = UDim2.fromScale(1.35, 1.35), SizeConstraint = Enum.SizeConstraint.RelativeXX })
	local glowB = sheet("GlowB", { Image = glowId, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.1, 0.98), Size = UDim2.fromScale(1.05, 1.05), SizeConstraint = Enum.SizeConstraint.RelativeXX })
	local grain = sheet("Grain", { Image = grainId, Size = UDim2.fromScale(1, 1), ScaleType = Enum.ScaleType.Tile, TileSize = UDim2.fromOffset(128, 128), ImageColor3 = WHITE })
	local line = new("Frame", { Name = "TopLine", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromScale(0.5, 0), Size = UDim2.new(0.7, 0, 0, 1), BackgroundColor3 = WHITE, BackgroundTransparency = 0.4, BorderSizePixel = 0, ZIndex = 3, Parent = root })
	local lineGrad = new("UIGradient", { Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.2), NumberSequenceKeypoint.new(1, 1) }), Parent = line })
	local spin

	local function rimPaint(accent)
		local st = Library.Window and Library.Window.RimStroke
		if not st or not st.Parent then return end
		local g = st:FindFirstChildOfClass("UIGradient")
		local style = Library:GetPref("look_rim", "Soft")
		if spin then spin:Cancel() spin = nil end
		st.Enabled = style ~= "Off"
		st.Thickness = if style == "Soft" or style == "Off" then 1 else 1.6
		if style == "Soft" or style == "Off" then
			g.Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(0.32, 0.93),
				NumberSequenceKeypoint.new(0.7, 0.95), NumberSequenceKeypoint.new(1, 0.56),
			})
			g.Color, g.Rotation = ColorSequence.new(WHITE), 62
			return
		end
		g.Transparency = NumberSequence.new(0.1)
		if style == "Bright" then
			g.Color = ColorSequence.new(accent)
			return
		end
		local keys = {}
		if style == "Rainbow" then
			for i = 0, 6 do table.insert(keys, ColorSequenceKeypoint.new(i / 6, Color3.fromHSV(i / 6 % 1, 0.6, 1))) end
		else
			local dim = accent:Lerp(Color3.new(0, 0, 0), 0.7)
			keys = { ColorSequenceKeypoint.new(0, dim), ColorSequenceKeypoint.new(0.38, dim), ColorSequenceKeypoint.new(0.5, accent:Lerp(WHITE, 0.4)), ColorSequenceKeypoint.new(0.62, dim), ColorSequenceKeypoint.new(1, dim) }
		end
		g.Color, g.Rotation = ColorSequence.new(keys), 0
		if bd.active and Library:GetPref("look_motion", true) and not Library:GetPref("look_lowlag", false) then
			spin = TweenService:Create(g, TweenInfo.new(6, EASE.Linear, DIR.InOut, -1), { Rotation = 360 })
			spin:Play()
		end
	end

	function bd.paint(a, from, to)
		local glow = Library:GetPref("look_glow", 60) / 100
		local acc = from.Accent:Lerp(to.Accent, a)
		glowA.ImageColor3 = acc
		glowB.ImageColor3 = hueShift(from.Accent, 0.12):Lerp(hueShift(to.Accent, 0.12), a)
		glowA.ImageTransparency = 1 - 0.6 * glow
		glowB.ImageTransparency = 1 - 0.45 * glow
		lineGrad.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, acc), ColorSequenceKeypoint.new(0.5, WHITE), ColorSequenceKeypoint.new(1, acc) })
		if a >= 1 then rimPaint(acc) end
	end
	function bd:Refresh()
		local low = Library:GetPref("look_lowlag", false)
		grain.Visible = not low and Library:GetPref("look_grain", true)
		grain.ImageTransparency = 0.93
		glowB.Visible = not low
		line.Visible = not low
		bd.paint(1, Library.Theme, Library.Theme)
		self:SetActive(self.active)
	end
	function bd:SetActive(on)
		self.active = on
		for _, t in self.moves do t:Cancel() end
		self.moves = {}
		if on and Library:GetPref("look_motion", true) and not Library:GetPref("look_lowlag", false) and glowId ~= "" then
			local info = TweenInfo.new(18, EASE.Sine, DIR.InOut, -1, true)
			table.insert(self.moves, TweenService:Create(glowA, info, { Position = UDim2.fromScale(0.68, 0.3) }))
			table.insert(self.moves, TweenService:Create(glowB, info, { Position = UDim2.fromScale(0.26, 0.78) }))
			for _, t in self.moves do t:Play() end
		else
			glowA.Position, glowB.Position = UDim2.fromScale(0.82, 0.1), UDim2.fromScale(0.1, 0.98)
		end
		rimPaint(Library.Theme.Accent)
	end
	table.insert(Library._fx, bd.paint)
	table.insert(Library._unload, function() for _, t in bd.moves do t:Cancel() end if spin then spin:Cancel() end end)
	bd:Refresh()
	return bd
end

-- one place that applies every look setting and remembers it
function Library:SetLook(key, value)
	savePref(key, value)
	local win = Library.Window
	if key == "look_corners" then
		Library.Curve = Library.Curves[value] or 1
		for i = #Library._corners, 1, -1 do
			local c = Library._corners[i]
			if c[1].Parent == nil then table.remove(Library._corners, i) else c[1].CornerRadius = UDim.new(0, math.floor(c[2] * Library.Curve + 0.5)) end
		end
	elseif key == "look_cards" then
		for i = #Library._cards, 1, -1 do
			local f = Library._cards[i]
			if f.Parent == nil then table.remove(Library._cards, i) else tw(f, 0.2, { BackgroundTransparency = value / 100 }) end
		end
	elseif win and win.Backdrop then
		win.Backdrop:Refresh()
	end
end

-- look codes: a short text a friend can paste to get the same look
local LOOK_KEYS = {
	look_glow = { "number", 0, 100 }, look_cards = { "number", 0, 80 }, look_corners = { "string", Library.CurveNames },
	look_rim = { "string", Library.RimStyles }, look_grain = { "boolean" }, look_motion = { "boolean" }, look_lowlag = { "boolean" },
	ambience = { "string", Library.AmbienceModes or { "Off", "Stars", "Snow", "Embers" } },
}
local LOOK_DEFAULT = { look_glow = 60, look_cards = 35, look_corners = "Round", look_rim = "Soft", look_grain = true, look_motion = true, look_lowlag = false, ambience = "Off" }
function Library:LookCode()
	local d = { theme = Library.ThemeName }
	for k, def in LOOK_DEFAULT do d[k] = Library:GetPref(k, def) end
	if Library.ThemeName == "Custom" then d.bg, d.accent = Library:GetPref("customBg"), Library:GetPref("customAccent") end
	return "VWLOOK1:" .. Library.B64Encode(HttpService:JSONEncode(d))
end
function Library:ApplyLook(code)
	local body = tostring(code or ""):match("^%s*VWLOOK1:([%w%+/=]+)%s*$")
	if not body then return false, "That is not a look code" end
	local ok, d = pcall(function() return HttpService:JSONDecode(Library.B64Decode(body)) end)
	if not ok or type(d) ~= "table" then return false, "That look code is damaged" end
	if d.theme == "Custom" and type(d.bg) == "string" and type(d.accent) == "string" and fromHex(d.bg) and fromHex(d.accent) then
		Library:SetCustomTheme(fromHex(d.bg), fromHex(d.accent))
	elseif type(d.theme) == "string" and Library.Themes[d.theme] and d.theme ~= "Custom" then
		Library:SetTheme(d.theme)
	end
	for key, rule in LOOK_KEYS do
		local v = d[key]
		if type(v) == rule[1] then
			if rule[1] == "number" then v = math.clamp(math.floor(v), rule[2], rule[3])
			elseif rule[1] == "string" and not table.find(rule[2], v) then v = nil end
			if v ~= nil then
				if key == "ambience" then
					savePref(key, v)
					if Library.Window and Library.Window.Ambience then Library.Window.Ambience:Set(v) end
				else Library:SetLook(key, v) end
				local c = Library.Controls[key]
				if c and c.SetValue then pcall(c.SetValue, c, v, true) end
			end
		end
	end
	return true
end
function Library:ResetLook()
	for k, def in LOOK_DEFAULT do
		if k == "ambience" then
			savePref(k, def)
			if Library.Window and Library.Window.Ambience then Library.Window.Ambience:Set(def) end
		else Library:SetLook(k, def) end
		local c = Library.Controls[k]
		if c and c.SetValue then pcall(c.SetValue, c, def, true) end
	end
end

-- ===== watermark: picture, name, ping, fps, players, play time (their "strip"), colour-coded =====
Library.StripParts = { "Picture", "Name", "Ping", "FPS", "Players", "Play time", "Game" }
local Watermark
local started = os.time()
function Library:SetWatermark(on)
	savePref("look_watermark", on)
	if Watermark then Watermark:Destroy() Watermark = nil end
	if not on then return end
	Watermark = new("Frame", { Name = "Watermark", Position = UDim2.fromOffset(14, 14), Size = UDim2.fromOffset(0, 30), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 0.1, BorderSizePixel = 0, ZIndex = 50, Parent = ensureGui() })
	bind(Watermark, "BackgroundColor3", "Card")
	corner(Watermark, 10)
	hairline(Watermark, 0.88)
	local wpad = pad(Watermark, 12, 0, 12, 0)
	list(Watermark, 8, Enum.FillDirection.Horizontal, nil, Enum.VerticalAlignment.Center)
	local parts = Library:GetPref("look_strip", { "Name", "Ping", "FPS" })
	local function has(n) return table.find(parts, n) ~= nil end
	local lp = svc("Players").LocalPlayer
	if has("Picture") then
		wpad.PaddingLeft = UDim.new(0, 6)
		local face = new("ImageLabel", { Size = UDim2.fromOffset(22, 22), BackgroundTransparency = 0.6, BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0, Image = "rbxthumb://type=AvatarHeadShot&id=" .. lp.UserId .. "&w=100&h=100", LayoutOrder = 1, ZIndex = 51, Parent = Watermark })
		corner(face, 6)
	end
	local label = new("TextLabel", { Size = UDim2.fromOffset(0, 30), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 1, Font = FONT_REG, TextSize = 12, RichText = true, Text = "", LayoutOrder = 2, ZIndex = 51, Parent = Watermark })
	bind(label, "TextColor3", "Sub")
	local gameName = ""
	pcall(function() gameName = svc("MarketplaceService"):GetProductInfo(game.PlaceId).Name end)
	local frames, last = 0, os.clock()
	local mine = Watermark
	connect(RunService.RenderStepped, function() frames += 1 end)
	local function hex(c) return "#" .. Library.ToHex(c) end
	task.spawn(function()
		while mine.Parent and not Library.Unloaded do
			local now = os.clock()
			local fps = math.floor(frames / math.max(now - last, 0.001) + 0.5)
			frames, last = 0, now
			local ping = 0
			pcall(function() ping = math.floor(svc("Stats").Network.ServerStatsItem["Data Ping"]:GetValue() + 0.5) end)
			local T = Library.Theme
			local function tone(v, warn, bad, inv)
				local worse = if inv then v < bad else v > bad
				local mid = if inv then v < warn else v > warn
				return hex(if worse then T.Bad elseif mid then T.Warn else T.Text)
			end
			local out = {}
			local function add(text) table.insert(out, text) end
			if has("Name") then add(('<font color="%s"><b>%s</b></font>'):format(hex(T.Text), lp.DisplayName)) end
			if has("Ping") then add(('<font color="%s"><b>%d</b></font> ms'):format(tone(ping, 130, 220), ping)) end
			if has("FPS") then add(('<font color="%s"><b>%d</b></font> fps'):format(tone(fps, 40, 20, true), fps)) end
			if has("Players") then add(('<font color="%s"><b>%d</b></font> players'):format(hex(T.Text), #svc("Players"):GetPlayers())) end
			if has("Play time") then
				local t = os.time() - started
				add(('<font color="%s"><b>%d:%02d</b></font>'):format(hex(T.Text), t // 60, t % 60))
			end
			if has("Game") and gameName ~= "" then add(gameName:sub(1, 26)) end
			label.Text = table.concat(out, ('  <font color="%s">|</font>  '):format(hex(T.Faint)))
			task.wait(0.5)
		end
	end)
end

-- a quick light sweep across the window when it opens
function Library._sweep(root)
	if Library:GetPref("look_lowlag", false) then return end
	local shine = new("Frame", { Name = "Sweep", Size = UDim2.fromScale(1, 1), BackgroundColor3 = WHITE, BorderSizePixel = 0, ZIndex = 80, Parent = root })
	local g = new("UIGradient", { Rotation = 20, Offset = Vector2.new(-1, 0), Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.4, 1), NumberSequenceKeypoint.new(0.5, 0.92), NumberSequenceKeypoint.new(0.6, 1), NumberSequenceKeypoint.new(1, 1) }), Parent = shine })
	tw(g, 0.8, { Offset = Vector2.new(1, 0) }, EASE.Sine).Completed:Once(function() shine:Destroy() end)
end

-- ===== floating buttons: pinned items as round buttons you can drag anywhere (made for touch) =====
local FLOAT_ICONS = {
	fly = "feather", esp = "eye", aim = "crosshair", farm = "zap", fruit = "sprout", chest = "package", haki = "swords", kill = "swords",
	speed = "gauge", jump = "chevrons-up", tp = "map-pin", teleport = "map-pin", hop = "server", server = "server", shop = "shopping-cart",
	buy = "shopping-cart", quest = "flag", boss = "skull", mastery = "trending-up", stat = "trending-up", noclip = "ghost", afk = "coffee",
	sell = "dollar-sign", coin = "coins", gem = "gem", heal = "heart", shield = "shield", god = "shield", light = "lightbulb", save = "save",
}
local floats, floatFolder = {}, nil
local function floatIcon(ctl)
	local name = tostring(ctl.Text):lower()
	for word, icon in FLOAT_ICONS do if name:find(word, 1, true) then return icon end end
	return if ctl.Kind == "toggle" then "zap" else "play"
end
function Library._floatRefresh()
	for id, f in floats do f:Destroy() floats[id] = nil end
	if not Library:GetPref("look_floating", isTouch()) then return end
	if Library.Window and Library.Window.IsVisible() then return end
	local n = 0
	local ids = {}
	for id in pinned do table.insert(ids, id) end
	table.sort(ids)
	for _, id in ids do
		local ctl = Library.Controls[id]
		if ctl then
			n += 1
			local saved = Library:GetPref("float_" .. id)
			local pos = if type(saved) == "table" then UDim2.fromScale(saved[1], saved[2]) else UDim2.new(1, -40, 0.3, (n - 1) * 60)
			local b = new("TextButton", { Name = "Float", AnchorPoint = Vector2.new(0.5, 0.5), Position = pos, Size = UDim2.fromOffset(46, 46), BackgroundTransparency = 0.12, Text = "", AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 52, Parent = ensureGui() })
			bind(b, "BackgroundColor3", "Card")
			corner(b, 23)
			local edge = hairline(b, 0.8)
			halo(b, 14, nil, 0.7, { ZIndex = 51 })
			local ic = iconLabel(b, floatIcon(ctl), 20, "Text")
			ic.AnchorPoint, ic.Position, ic.ZIndex = Vector2.new(0.5, 0.5), UDim2.fromScale(0.5, 0.5), 53
			local function paint()
				local on = ctl.Kind == "toggle" and ctl.Value
				edge.Color = if on then Library.Theme.Accent else WHITE
				edge.Transparency = if on then 0.1 else 0.8
				edge.Thickness = if on then 2 else 1
				ic.ImageColor3 = if on then Library.Theme.Accent else Library.Theme.Sub
			end
			paint()
			if ctl.Kind == "toggle" then ctl:OnChanged(function() if b.Parent then paint() end end) end
			local down, moved, start, origin
			connect(b.InputBegan, function(i)
				if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
					down, moved, start, origin = i, false, i.Position, b.AbsolutePosition + b.AbsoluteSize / 2
				end
			end)
			connect(UIS.InputChanged, function(i)
				if down and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
					local d = i.Position - start
					if moved or d.Magnitude > 8 then
						moved = true
						local vp = workspace.CurrentCamera.ViewportSize
						local at = origin + Vector2.new(d.X, d.Y) - ensureGui().AbsolutePosition
						b.Position = UDim2.fromOffset(math.clamp(at.X, 24, vp.X - 24), math.clamp(at.Y, 24, vp.Y - 24))
					end
				end
			end)
			connect(UIS.InputEnded, function(i)
				if i == down then
					down = nil
					if moved then
						local vp = workspace.CurrentCamera.ViewportSize
						local c = b.AbsolutePosition + b.AbsoluteSize / 2 - ensureGui().AbsolutePosition
						Library:SetPref("float_" .. id, { c.X / vp.X, c.Y / vp.Y })
						b.Position = UDim2.fromScale(c.X / vp.X, c.Y / vp.Y)
					elseif ctl.Kind == "toggle" then ctl:SetValue(not ctl.Value)
					elseif ctl.Run then ctl.Run() end
				end
			end)
			floats[id] = b
		end
	end
end

-- ===== stat panel: stats you tick with the monitor icon sit in one draggable box on the screen =====
local statShown = {} -- id -> { name, value }
local statPanel, statRows
local function statRebuild()
	local ids = {}
	for id in statShown do table.insert(ids, id) end
	table.sort(ids)
	if #ids == 0 then
		if statPanel then statPanel:Destroy() statPanel, statRows = nil, nil end
		return
	end
	if not statPanel then
		local at = Library:GetPref("statpanel", { 0.02, 0.5 })
		statPanel = new("Frame", { Name = "StatPanel", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.fromScale(at[1], at[2]), Size = UDim2.fromOffset(0, 0), AutomaticSize = Enum.AutomaticSize.XY, BackgroundTransparency = 0.1, BorderSizePixel = 0, Active = true, ZIndex = 50, Parent = ensureGui() })
		bind(statPanel, "BackgroundColor3", "Card")
		corner(statPanel, 12)
		hairline(statPanel, 0.88)
		halo(statPanel, 16, nil, 0.7, { ZIndex = 49 })
		pad(statPanel, 12, 10, 12, 10)
		list(statPanel, 4)
		new("UISizeConstraint", { MinSize = Vector2.new(150, 0), Parent = statPanel })
		local down, start, origin
		connect(statPanel.InputBegan, function(i)
			if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
				down, start, origin = i, i.Position, statPanel.AbsolutePosition - ensureGui().AbsolutePosition + Vector2.new(0, statPanel.AbsoluteSize.Y / 2)
			end
		end)
		connect(UIS.InputChanged, function(i)
			if down and statPanel and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
				local vp = workspace.CurrentCamera.ViewportSize
				local at2 = origin + Vector2.new(i.Position.X - start.X, i.Position.Y - start.Y)
				statPanel.Position = UDim2.fromOffset(math.clamp(at2.X, 0, vp.X - 60), math.clamp(at2.Y, 20, vp.Y - 20))
			end
		end)
		connect(UIS.InputEnded, function(i)
			if i == down then
				down = nil
				if statPanel then
					local vp = workspace.CurrentCamera.ViewportSize
					local p = statPanel.AbsolutePosition - ensureGui().AbsolutePosition + Vector2.new(0, statPanel.AbsoluteSize.Y / 2)
					Library:SetPref("statpanel", { p.X / vp.X, p.Y / vp.Y })
				end
			end
		end)
	end
	for _, c in statPanel:GetChildren() do if c:IsA("Frame") and c.Name == "Row" then c:Destroy() end end
	statRows = {}
	for n, id in ids do
		local r = new("Frame", { Name = "Row", Size = UDim2.new(1, 0, 0, 20), BackgroundTransparency = 1, LayoutOrder = n, Parent = statPanel })
		textLabel(r, statShown[id].name, 12, "Sub", FONT_REG, { Size = UDim2.new(0.55, 0, 1, 0), ZIndex = 51 })
		statRows[id] = textLabel(r, statShown[id].value, 13, "Text", FONT, { AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromScale(1, 0), Size = UDim2.new(0.45, 0, 1, 0), TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 51 })
	end
end
function Library._statShow(id, name, value, on)
	statShown[id] = if on then { name = name, value = value } else nil
	local mine = Library:GetPref("stats_on", {})
	local at = table.find(mine, id)
	if on and not at then table.insert(mine, id) elseif not on and at then table.remove(mine, at) end
	Library:SetPref("stats_on", mine)
	statRebuild()
end
function Library._statUpdate(id, value)
	local s = statShown[id]
	if s then
		s.value = value
		if statRows and statRows[id] then statRows[id].Text = value end
	end
end

-- text size slider: scales every label from the size it was designed at
Library.FontScale = Library:GetPref("fontScale", 1)
function Library:SetFontScale(scale)
	scale = math.clamp(tonumber(scale) or 1, 0.8, 1.3)
	Library.FontScale = scale
	savePref("fontScale", scale)
	if not Gui then return end
	for _, d in Gui:GetDescendants() do
		local base = d:GetAttribute("BaseTextSize")
		if type(base) == "number" then d.TextSize = math.clamp(math.floor(base * scale + 0.5), 8, 40) end
	end
end
-- ===== configs: save every control to a file, load it back, share it as a code =====
-- inputs are not saved unless you pass Save = true (they often hold webhooks or keys); pass NoSave = true on anything else to skip it
local function cfgDir() return Library.Folder .. "/configs/" .. tostring(game.GameId) end
local function skip(id, ctl)
	if id:find("^VW_") or id:find("^look_") then return true end
	if ctl.NoSave then return true end
	if ctl.Kind == "input" and not ctl.SaveInput then return true end
	return false
end

local function encode(ctl)
	local v = ctl.Value
	if ctl.Kind == "colorpicker" then return Library.ToHex(v) end
	if ctl.Kind == "multidropdown" then return ctl:GetList() end
	if ctl.Kind == "priority" then return ctl:GetValue() end
	return v
end

function Library:ConfigData()
	local out = {}
	for id, ctl in Library.Controls do
		if not skip(id, ctl) and ctl.Kind then
			local ok, v = pcall(encode, ctl)
			if ok and v ~= nil then out[id] = v end
		end
	end
	return out
end

function Library:ConfigApply(data)
	local applied = 0
	for id, v in data do
		local ctl = Library.Controls[id]
		if ctl and not skip(id, ctl) and ctl.SetValue then
			if pcall(ctl.SetValue, ctl, v) then applied += 1 end
		end
	end
	return applied
end

local function cleanName(name)
	name = tostring(name or ""):gsub("[^%w _%-]", ""):gsub("^%s+", ""):gsub("%s+$", "")
	return if #name > 0 and #name <= 32 then name else nil
end

function Library:ConfigList()
	local out = {}
	pcall(function()
		if not isfolder(cfgDir()) then return end
		for _, path in listfiles(cfgDir()) do
			local n = path:match("([^/\\\\]+)%.json$")
			if n then table.insert(out, n) end
		end
	end)
	table.sort(out)
	return out
end

function Library:ConfigSave(name)
	name = cleanName(name)
	if not name then return false, "Use a name of 1 to 32 letters, numbers, spaces, - or _" end
	local ok, err = pcall(function()
		for _, p in { Library.Folder, Library.Folder .. "/configs", cfgDir() } do if not isfolder(p) then makefolder(p) end end
		writefile(cfgDir() .. "/" .. name .. ".json", HttpService:JSONEncode(Library:ConfigData()))
	end)
	if ok then Library:SetPref("cfg_current_" .. game.GameId, name) end
	return ok, if ok then nil else tostring(err)
end

function Library:ConfigLoad(name)
	name = cleanName(name)
	if not name then return false, "Pick a config first" end
	local ok, data = pcall(function() return HttpService:JSONDecode(readfile(cfgDir() .. "/" .. name .. ".json")) end)
	if not ok or type(data) ~= "table" then return false, "That config could not be read" end
	Library:SetPref("cfg_current_" .. game.GameId, name)
	return true, Library:ConfigApply(data)
end

function Library:ConfigDelete(name)
	name = cleanName(name)
	if not name then return false end
	local ok = pcall(delfile, cfgDir() .. "/" .. name .. ".json")
	if Library:GetPref("cfg_auto_" .. game.GameId) == name then Library:SetPref("cfg_auto_" .. game.GameId, nil) end
	return ok
end

function Library:ConfigExport() return "VWCFG1:" .. Library.B64Encode(HttpService:JSONEncode(Library:ConfigData())) end
function Library:ConfigImport(code)
	local body = tostring(code or ""):match("^%s*VWCFG1:([%w%+/=]+)%s*$")
	if not body then return false, "That is not a config code" end
	local ok, data = pcall(function() return HttpService:JSONDecode(Library.B64Decode(body)) end)
	if not ok or type(data) ~= "table" then return false, "That config code is damaged" end
	return true, Library:ConfigApply(data)
end

-- load the config marked "load on start" once the script has built its controls
local autoDone = false
function Library:LoadAutoConfig()
	if autoDone then return end
	autoDone = true
	local name = Library:GetPref("cfg_auto_" .. game.GameId)
	if name then
		local ok, n = Library:ConfigLoad(name)
		if ok then Library:Notify({ Title = "Config loaded", Description = ("%s (%d options)"):format(name, n), Type = "success", Time = 3 }) end
	end
end

-- autosave: after any change, write the current config a moment later
local saveToken = 0
Library._onAny = function()
	if not Library:GetPref("cfg_autosave", false) then return end
	local name = Library:GetPref("cfg_current_" .. game.GameId)
	if not name then return end
	saveToken += 1
	local mine = saveToken
	task.delay(2, function() if mine == saveToken and not Library.Unloaded then Library:ConfigSave(name) end end)
end

function Groupbox:AddConfigs()
	local nameBox = self:AddInput("VW_CfgName", { Text = "Config name", Placeholder = "my farm setup", Default = Library:GetPref("cfg_current_" .. game.GameId, "") })
	local pick = self:AddDropdown("VW_CfgPick", { Text = "Saved configs", Values = Library:ConfigList(), Default = Library:GetPref("cfg_current_" .. game.GameId) })
	local function refresh()
		local list = Library:ConfigList()
		pick:SetValues(list)
		if #list > 0 and not table.find(list, pick.Value) then pick:SetValue(list[1], true) end
	end
	local function tell(ok, a, okMsg)
		Library:Notify({ Title = if ok then okMsg else "Config", Description = if ok then (if type(a) == "number" then ("%d options set"):format(a) else "") else tostring(a), Type = if ok then "success" else "warn", Time = 3 })
	end
	self:AddButton({ Text = "Save", Icon = "save", Func = function()
		local n = cleanName(nameBox.Value) or pick.Value
		local ok, e = Library:ConfigSave(n)
		tell(ok, e, "Saved " .. tostring(n))
		refresh()
	end })
	self:AddButton({ Text = "Load selected", Icon = "folder-open", Func = function()
		local ok, a = Library:ConfigLoad(pick.Value)
		tell(ok, a, "Loaded " .. tostring(pick.Value))
	end })
	self:AddButton({ Text = "Delete selected", Icon = "trash-2", Func = function()
		local n = pick.Value
		if not n then return end
		Library:Prompt({ Title = "Delete config", Message = ('Delete "%s"? This cannot be undone.'):format(n), ConfirmText = "Delete", Danger = true, OnConfirm = function()
			Library:ConfigDelete(n)
			refresh()
		end })
	end })
	self:AddToggle("VW_CfgAuto", { Text = "Load selected on start", Default = Library:GetPref("cfg_auto_" .. game.GameId) ~= nil, Callback = function(v)
		Library:SetPref("cfg_auto_" .. game.GameId, if v then pick.Value else nil)
	end })
	self:AddToggle("VW_CfgAutosave", { Text = "Save changes automatically", Tooltip = "Writes to the config you last saved or loaded", Default = Library:GetPref("cfg_autosave", false), Callback = function(v) Library:SetPref("cfg_autosave", v) end })
	self:AddButton({ Text = "Copy config code", Icon = "copy", Func = function()
		if setclipboard then setclipboard(Library:ConfigExport()) Library:Notify({ Title = "Config copied", Description = "Send the code to a friend", Type = "success", Time = 3 })
		else Library:Notify({ Description = "Your executor can't copy text", Type = "warn" }) end
	end })
	self:AddButton({ Text = "Paste config code", Icon = "clipboard", Func = function()
		local ok0, code = pcall(function() return getclipboard() end)
		local ok, a = Library:ConfigImport(if ok0 then code else "")
		tell(ok, a, "Config applied")
	end })
	task.delay(1.5, function() Library:LoadAutoConfig() end)
end

-- ===== status card (the 99 Nights day-farm board, as a widget) =====
-- steps = { { Title = "Map", Desc = "Scanning terrain" }, ... }
-- card:Update(activeStep, statusText, percentOfStep, running)
function Groupbox:AddStatusCard(id, cfg)
	local steps = cfg.Steps or {}
	local card = newCtl(id, { Text = cfg.Title or "Status" })
	card.Kind = "status"
	local wrap = new("Frame", { Size = UDim2.new(1, -16, 0, 0), AutomaticSize = Enum.AutomaticSize.None, BackgroundTransparency = 0.5, BorderSizePixel = 0, Parent = self.Body })
	wrap.AutomaticSize = Enum.AutomaticSize.Y
	bind(wrap, "BackgroundColor3", "Field")
	corner(wrap, 10)
	hairline(wrap, 0.92)
	pad(wrap, 14, 14, 14, 14)
	list(wrap, 10)
	local lay = wrap:FindFirstChildOfClass("UIListLayout")
	card.Row = wrap

	local head = new("Frame", { Size = UDim2.new(1, 0, 0, 24), BackgroundTransparency = 1, LayoutOrder = 1, Parent = wrap })
	textLabel(head, cfg.Title or "Status", 15, "Text", FONT_BOLD, { Size = UDim2.new(1, -100, 1, 0) })
	local chip = new("Frame", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.fromScale(1, 0.5), Size = UDim2.fromOffset(88, 24), BackgroundTransparency = 1, BorderSizePixel = 0, Parent = head })
	corner(chip, 12)
	hairline(chip, 0.9)
	local dot = new("Frame", { AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 10, 0.5, 0), Size = UDim2.fromOffset(6, 6), BorderSizePixel = 0, Parent = chip })
	corner(dot, 3)
	bind(dot, "BackgroundColor3", "Faint")
	local chipText = textLabel(chip, "Idle", 12, "Sub", FONT, { Position = UDim2.fromOffset(24, 0), Size = UDim2.new(1, -28, 1, 0) })

	local bar = new("Frame", { Size = UDim2.new(1, 0, 0, 4), BorderSizePixel = 0, LayoutOrder = 2, Parent = wrap })
	bind(bar, "BackgroundColor3", "Hover")
	corner(bar, 2)
	local fill = new("Frame", { Size = UDim2.fromScale(0, 1), BorderSizePixel = 0, Parent = bar })
	bind(fill, "BackgroundColor3", "Accent")
	corner(fill, 2)
	local meta = textLabel(wrap, "", 12, "Faint", FONT_REG, { Size = UDim2.new(1, 0, 0, 14), LayoutOrder = 3 })

	local rows = {}
	local pulse
	for i, s in steps do
		local r = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = 10 + i, Parent = wrap })
		local ring = new("Frame", { Position = UDim2.fromOffset(0, 1), Size = UDim2.fromOffset(18, 18), BackgroundTransparency = 1, BorderSizePixel = 0, Parent = r })
		corner(ring, 9)
		local ringStroke = new("UIStroke", { Thickness = 1.5, Color = Library.Theme.Faint, Parent = ring })
		local core = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(0, 0), BorderSizePixel = 0, Parent = ring })
		corner(core, 5)
		local tick = iconLabel(ring, "check", 12, "OnAccent")
		tick.Position = UDim2.fromOffset(3, 3)
		tick.ImageTransparency = 1
		local col = new("Frame", { Position = UDim2.fromOffset(30, 0), Size = UDim2.new(1, -30, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Parent = r })
		list(col, 2)
		local title = textLabel(col, s.Title, 13, "Sub", FONT, { Size = UDim2.new(1, 0, 0, 20) })
		local desc = textLabel(col, s.Desc or "", 12, "Faint", FONT_REG, { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true })
		local status = textLabel(col, "", 12, "Sub", FONT_REG, { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true, Visible = false })
		local sb = new("Frame", { Size = UDim2.new(1, 0, 0, 3), BorderSizePixel = 0, Visible = false, Parent = col })
		bind(sb, "BackgroundColor3", "Hover")
		corner(sb, 2)
		local sf = new("Frame", { Size = UDim2.fromScale(0, 1), BorderSizePixel = 0, Parent = sb })
		bind(sf, "BackgroundColor3", "Accent")
		corner(sf, 2)
		rows[i] = { ring = ring, stroke = ringStroke, core = core, tick = tick, title = title, desc = desc, status = status, sb = sb, sf = sf }
	end

	local function paintRow(i, state, text, percent)
		local r, th = rows[i], Library.Theme
		local color = if state == "done" then th.Good elseif state == "active" then th.Accent else th.Faint
		tw(r.stroke, 0.25, { Color = color })
		tw(r.ring, 0.25, { BackgroundTransparency = if state == "done" then 0 else 1, BackgroundColor3 = th.Good })
		tw(r.core, 0.25, { Size = if state == "active" then UDim2.fromOffset(10, 10) else UDim2.fromOffset(0, 0), BackgroundColor3 = th.Accent })
		tw(r.tick, 0.25, { ImageTransparency = if state == "done" then 0 else 1 })
		tw(r.title, 0.25, { TextColor3 = if state == "pending" then th.Sub else th.Text })
		r.desc.Visible = state ~= "done"
		r.status.Visible = state == "active" and text ~= nil and text ~= ""
		r.status.Text = text or ""
		r.sb.Visible = state == "active" and percent ~= nil
		if percent then tw(r.sf, 0.2, { Size = UDim2.fromScale(math.clamp(percent / 100, 0, 1), 1) }, EASE.Linear) end
	end

	function card:Update(active, text, percent, running)
		local total = #steps
		active = math.clamp(active or 1, 0, total + 1)
		local overall = math.max(active - 1, 0) / math.max(total, 1) * 100
		if percent and active >= 1 and active <= total then overall = overall + percent / total end
		overall = math.clamp(overall, 0, 100)
		tw(fill, 0.35, { Size = UDim2.fromScale(overall / 100, 1) }, EASE.Quad)
		for i = 1, total do
			if i < active then paintRow(i, "done")
			elseif i == active then paintRow(i, "active", text, percent)
			else paintRow(i, "pending") end
		end
		local done = active > total or (active == total and running == false and (percent or 0) >= 100)
		local state = if done then "Complete" elseif running == false then "Idle" else "Running"
		chipText.Text = state
		tw(dot, 0.25, { BackgroundColor3 = if done then Library.Theme.Good elseif running == false then Library.Theme.Faint else Library.Theme.Accent })
		meta.Text = string.format("Step %d of %d  |  %d%%", math.min(math.max(active, 1), math.max(total, 1)), total, math.floor(overall))
		if pulse then pulse:Cancel() pulse = nil dot.BackgroundTransparency = 0 end
		if state == "Running" then
			pulse = TweenService:Create(dot, TweenInfo.new(0.9, EASE.Sine, DIR.InOut, -1, true), { BackgroundTransparency = 0.65 })
			pulse:Play()
		end
	end
	function card:SetIdle() self:Update(0, nil, nil, false) end
	card:Update(0, nil, nil, false)
	register(self, card)
	return card
end

-- ===== window =====
function Library:CreateWindow(cfg)
	cfg = cfg or {}
	local gui = ensureGui()
	local vp = getgenv().VW_FAKE_VIEWPORT or workspace.CurrentCamera.ViewportSize
	local touch = isTouch()
	local MAXW, MAXH = math.max(vp.X - 16, 320), math.max(vp.Y - 16, 240)
	local MINW, MINH = 360, 260
	local saved = Library:GetPref("size")
	local W = if type(saved) == "table" and saved[1] then saved[1] elseif touch then vp.X - 24 else 744
	local H = if type(saved) == "table" and saved[2] then saved[2] elseif touch then vp.Y - 24 else 580
	W, H = math.clamp(W, MINW, MAXW), math.clamp(H, MINH, MAXH)
	local narrow, compact = W < 640, H < 440
	Library.Narrow, Library.Compact = narrow, compact
	local win = setmetatable({ Tabs = {}, _order = {}, Cfg = cfg }, WindowObj)

	-- holder carries position and scale; the shadow sits outside the clipped window
	local holder = new("Frame", { Name = "Window", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(W, H), BackgroundTransparency = 1, Visible = false, Parent = gui })
	local scale = new("UIScale", { Scale = Library:GetPref("scale", 1) * 0.97, Parent = holder })
	local shadow = halo(holder, 40, nil, 1, { Position = UDim2.new(0.5, 0, 0.5, 12) })
	local root = new("CanvasGroup", { Name = "Main", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 0.02, BorderSizePixel = 0, GroupTransparency = 1, Parent = holder })
	root.BackgroundTransparency = 1
	-- the colour lives on its own layer: a gradient on a CanvasGroup would tint everything inside it
	local rootBg = new("Frame", { Name = "Bg", Size = UDim2.fromScale(1, 1), BackgroundColor3 = WHITE, BackgroundTransparency = 0.02, BorderSizePixel = 0, ZIndex = 0, Parent = root })
	local rootGrad = new("UIGradient", { Rotation = 125, Parent = rootBg })
	local function paintRoot(a, from, to)
		rootGrad.Color = ColorSequence.new(from.Window:Lerp(to.Window, a), from.Grad:Lerp(to.Grad, a))
	end
	paintRoot(1, Library.Theme, Library.Theme)
	win.Backdrop = Library._makeBackdrop(root)
	win.Ambience = Library._makeAmbience(root)
	win.Ambience:Set(Library:GetPref("ambience", "Off"))
	table.insert(Library._fx, paintRoot)
	corner(root, 16)
	win.RimStroke = rim(root, 0.8)
	win.Root, win.Holder, win.Scale = root, holder, scale

	-- ===== header =====
	local top = new("Frame", { Size = UDim2.new(1, 0, 0, 52), BackgroundTransparency = 1, Parent = root })
	local brand = new("Frame", { Position = UDim2.fromOffset(18, 0), Size = UDim2.new(1, -200, 1, 0), BackgroundTransparency = 1, Parent = top })
	list(brand, 10, Enum.FillDirection.Horizontal, nil, Enum.VerticalAlignment.Center)
	local logo = new("TextLabel", { Size = UDim2.fromOffset(0, 24), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 1, Text = cfg.Brand or Library.Brand, Font = FONT_BOLD, TextSize = 17, LayoutOrder = 1, Parent = brand })
	bind(logo, "TextColor3", "Text")
	local sep = new("Frame", { Size = UDim2.fromOffset(1, 16), BackgroundColor3 = WHITE, BackgroundTransparency = 0.88, BorderSizePixel = 0, LayoutOrder = 2, Parent = brand })
	local live = new("Frame", { Size = UDim2.fromOffset(6, 6), BorderSizePixel = 0, LayoutOrder = 3, Parent = brand })
	corner(live, 3)
	bind(live, "BackgroundColor3", "Good")
	local gameName = tostring(cfg.Title or ""):gsub("^Voidware | ", "")
	local sub = new("TextLabel", { Size = UDim2.fromOffset(0, 24), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 1, Text = gameName, Font = FONT_REG, TextSize = 13, LayoutOrder = 4, Parent = brand })
	bind(sub, "TextColor3", "Sub")
	local headLine = new("Frame", { AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 0, 0, 52), Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = WHITE, BackgroundTransparency = 0.94, BorderSizePixel = 0, Parent = root })

	local function topBtn(iconName, x, fn)
		local b = new("TextButton", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -x, 0.5, 0), Size = UDim2.fromOffset(32, 32), BackgroundColor3 = WHITE, BackgroundTransparency = 1, Text = "", AutoButtonColor = false, Parent = top })
		corner(b, 8)
		local ic = iconLabel(b, iconName, 16, "Sub")
		ic.AnchorPoint = Vector2.new(0.5, 0.5)
		ic.Position = UDim2.fromScale(0.5, 0.5)
		connect(b.MouseEnter, function() tw(b, 0.12, { BackgroundTransparency = 0.92 }) tw(ic, 0.12, { ImageColor3 = Library.Theme.Text }) end)
		connect(b.MouseLeave, function() tw(b, 0.18, { BackgroundTransparency = 1 }) tw(ic, 0.18, { ImageColor3 = Library.Theme.Sub }) end)
		connect(b.MouseButton1Click, fn)
		return b
	end

	-- dragging
	local dragStart, startPos
	connect(top.InputBegan, function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			dragStart, startPos = i.Position, holder.Position
		end
	end)
	connect(UIS.InputChanged, function(i)
		if dragStart and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
			local d = i.Position - dragStart
			holder.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
		end
	end)
	connect(UIS.InputEnded, function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then dragStart = nil end
	end)

	-- ===== sidebar =====
	local userCollapsed = Library:GetPref("iconsOnly", false)
	local collapsed = userCollapsed or W < 600
	local SIDE_W, SIDE_C = 176, 64
	local side = new("Frame", { Position = UDim2.fromOffset(0, 53), Size = UDim2.new(0, collapsed and SIDE_C or SIDE_W, 1, -53), BackgroundTransparency = 1, Parent = root })
	local sideLine = new("Frame", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromScale(1, 0), Size = UDim2.new(0, 1, 1, 0), BackgroundColor3 = WHITE, BackgroundTransparency = 0.94, BorderSizePixel = 0, Parent = side })
	local tabsScroll = new("ScrollingFrame", { Size = UDim2.new(1, 0, 1, -52), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 0, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, Parent = side })
	pad(tabsScroll, 10, 12, 10, 8)
	list(tabsScroll, 2)
	local toggleSide = new("TextButton", { AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 10, 1, -10), Size = UDim2.new(1, -20, 0, 32), BackgroundColor3 = WHITE, BackgroundTransparency = 1, Text = "", AutoButtonColor = false, BorderSizePixel = 0, Parent = side })
	corner(toggleSide, 8)
	local tsIcon = iconLabel(toggleSide, "panel-left", 16, "Faint")
	tsIcon.AnchorPoint = Vector2.new(0, 0.5)
	tsIcon.Position = UDim2.new(0, 12, 0.5, 0)
	local tsText = textLabel(toggleSide, "Collapse", 12, "Faint", FONT_REG, { Position = UDim2.fromOffset(38, 0), Size = UDim2.new(1, -44, 1, 0), Visible = not collapsed })
	connect(toggleSide.MouseEnter, function() tw(toggleSide, 0.12, { BackgroundTransparency = 0.94 }) end)
	connect(toggleSide.MouseLeave, function() tw(toggleSide, 0.18, { BackgroundTransparency = 1 }) end)

	local content = new("Frame", { Position = UDim2.new(0, (collapsed and SIDE_C or SIDE_W) + 12, 0, 65), Size = UDim2.new(1, -((collapsed and SIDE_C or SIDE_W) + 24), 1, -77), BackgroundTransparency = 1, ClipsDescendants = true, Parent = root })

	local function applySide(instant)
		local t = instant and 0 or 0.3
		local sw = collapsed and SIDE_C or SIDE_W
		for _, tab in win._order do task.defer(function() tab:Relayout() end) end
		tw(side, t, { Size = UDim2.new(0, sw, 1, -53) })
		tw(content, t, { Position = UDim2.new(0, sw + 12, 0, 65), Size = UDim2.new(1, -(sw + 24), 1, -77) })
		tsText.Visible = not collapsed
		for _, tb in win.Tabs do tb.Label.Visible = not collapsed end
		for _, s in win._sections do s.Visible = not collapsed end
	end
	win._sections = {}
	connect(toggleSide.MouseButton1Click, function()
		userCollapsed = not collapsed
		collapsed = userCollapsed
		Library:SetPref("iconsOnly", userCollapsed)
		applySide()
	end)

	function win:AddSection(title)
		local l = textLabel(tabsScroll, title, 12, "Faint", FONT, { Size = UDim2.new(1, 0, 0, 28), LayoutOrder = #win._order * 2 + 1, Visible = not collapsed })
		pad(l, 10, 8, 0, 0)
		table.insert(win._sections, l)
		win._pendingOrder = (win._pendingOrder or 0) + 1
	end

	-- ===== tabs =====
	local activeTab
	-- one accent bar that slides between tabs
	local indicator = new("Frame", { Size = UDim2.fromOffset(3, 16), Position = UDim2.fromOffset(0, 0), BorderSizePixel = 0, ZIndex = 3, Parent = side })
	bind(indicator, "BackgroundColor3", "Accent")
	corner(indicator, 2)
	local function moveIndicator(tab, instant)
		task.defer(function()
			if not tab.Button.Parent then return end
			local sc = math.max(scale.Scale, 0.01)
			local y = (tab.Button.AbsolutePosition.Y - side.AbsolutePosition.Y) / sc + (tab.Button.AbsoluteSize.Y / sc - 16) / 2
			tw(indicator, if instant then 0 else 0.35, { Position = UDim2.fromOffset(2, y) }, EASE.Quint)
		end)
	end
	win._topBtn = topBtn
	function win:AddTab(name, icon)
		local tab = setmetatable({ Name = name, Window = win, Groups = {} }, Tab)
		local btn = new("TextButton", { Size = UDim2.new(1, 0, 0, touch and 40 or 36), BackgroundColor3 = WHITE, BackgroundTransparency = 1, Text = "", AutoButtonColor = false, BorderSizePixel = 0, LayoutOrder = #win._order * 2 + 2, Parent = tabsScroll })
		corner(btn, 8)
		local bar = new("Frame", { Visible = false, Parent = btn })
		local ic = iconLabel(btn, icon or "circle", 16, "Sub")
		ic.AnchorPoint = Vector2.new(0, 0.5)
		ic.Position = UDim2.new(0, 12, 0.5, 0)
		local lbl = textLabel(btn, name, 14, "Sub", FONT, { Position = UDim2.fromOffset(38, 0), Size = UDim2.new(1, -44, 1, 0), Visible = not collapsed, TextTruncate = Enum.TextTruncate.AtEnd })
		tab.Button, tab.Icon, tab.Label, tab.Bar = btn, ic, lbl, bar

		local page = new("ScrollingFrame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageTransparency = 0.45, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, Visible = false, Parent = content })
		bind(page, "ScrollBarImageColor3", "Hover")
		pad(page, 0, 0, 8, 12)
		list(page, 12)
		tab.Page = page
		tab.Top = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Visible = false, LayoutOrder = 1, Parent = page })
		list(tab.Top, 12)
		local cols = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = 2, Parent = page })
		local function column(name2)
			local c = new("Frame", { Name = name2, Size = UDim2.new(0.5, -6, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Parent = cols })
			list(c, 12)
			return c
		end
		tab.Left = column("Left")
		tab.Right = column("Right")
		cols.AutomaticSize = Enum.AutomaticSize.None
		function tab:Relayout()
			local sc = math.max(scale.Scale, 0.01)
			local lh, rh = tab.Left.AbsoluteSize.Y / sc, tab.Right.AbsoluteSize.Y / sc
			if Library.Narrow then
				tab.Left.Size, tab.Right.Size = UDim2.new(1, 0, 0, 0), UDim2.new(1, 0, 0, 0)
				tab.Right.Position = UDim2.new(0, 0, 0, lh + (if rh > 0 then 12 else 0))
				cols.Size = UDim2.new(1, 0, 0, lh + rh + (if rh > 0 and lh > 0 then 12 else 0))
			else
				tab.Left.Size, tab.Right.Size = UDim2.new(0.5, -6, 0, 0), UDim2.new(0.5, -6, 0, 0)
				tab.Right.Position = UDim2.new(0.5, 6, 0, 0)
				cols.Size = UDim2.new(1, 0, 0, math.max(lh, rh))
			end
		end
		connect(tab.Left:GetPropertyChangedSignal("AbsoluteSize"), function() tab:Relayout() end)
		connect(tab.Right:GetPropertyChangedSignal("AbsoluteSize"), function() tab:Relayout() end)

		connect(btn.MouseButton1Click, function() tab:Show() end)
		connect(btn.MouseEnter, function() if activeTab ~= tab then tw(btn, 0.12, { BackgroundTransparency = 0.96 }) end end)
		connect(btn.MouseLeave, function() if activeTab ~= tab then tw(btn, 0.18, { BackgroundTransparency = 1 }) end end)
		table.insert(win._order, tab)
		win.Tabs[name] = tab
		if not activeTab then tab:Show(true) end
		return tab
	end

	function Tab:Show(instant)
		if activeTab == self then return end
		local prev = activeTab
		activeTab = self
		for _, t in win._order do
			local on = t == self
			tw(t.Button, 0.2, { BackgroundColor3 = if on then Library.Theme.Accent else WHITE, BackgroundTransparency = if on then 0.84 else 1 })
			tw(t.Icon, 0.2, { ImageColor3 = if on then Library.Theme.Accent else Library.Theme.Sub })
			tw(t.Label, 0.2, { TextColor3 = if on then Library.Theme.Text else Library.Theme.Sub })
		end
		moveIndicator(self, instant)
		if prev then prev.Page.Visible = false end
		self.Page.Visible = true
		self.Page.CanvasPosition = Vector2.new()
		if not instant then
			self.Page.Position = UDim2.fromOffset(0, 8)
			tw(self.Page, 0.3, { Position = UDim2.fromOffset(0, 0) })
		end
		Library:SetPref("lastTab", self.Name)
	end
	table.insert(Library._paints, function()
		for _, t in win._order do
			local on = t == activeTab
			t.Icon.ImageColor3 = if on then Library.Theme.Accent else Library.Theme.Sub
			t.Label.TextColor3 = if on then Library.Theme.Text else Library.Theme.Sub
			tw(t.Button, 0.5, { BackgroundColor3 = if on then Library.Theme.Accent else WHITE })
		end
	end)

	-- ===== liquid glass: a thin sheet of glass in front of the camera, depth of field blurs only the game behind the window =====
	local glass = { sheet = nil, effect = nil, paused = {} }
	local function glassPossible()
		local ok, level = pcall(function() return UserSettings():GetService("UserGameSettings").SavedQualityLevel.Value end)
		return not (ok and level > 0 and level < 8)
	end
	local function glassStop()
		if glass.sheet then
			glass.sheet:Destroy() glass.effect:Destroy()
			glass.sheet, glass.effect = nil, nil
			for _, other in glass.paused do pcall(function() other.Enabled = true end) end
			table.clear(glass.paused)
		end
		tw(rootBg, 0.3, { BackgroundTransparency = 0.02 })
	end
	local function glassStart()
		if glass.sheet then return end
		local sheet = Instance.new("Part")
		sheet.Name, sheet.Material, sheet.Transparency, sheet.Color = "VoidWindGlass", Enum.Material.Glass, 0.98, WHITE
		sheet.Anchored, sheet.CanCollide, sheet.CanQuery, sheet.CanTouch, sheet.CastShadow = true, false, false, false, false
		local effect = Instance.new("DepthOfFieldEffect")
		effect.Name, effect.FarIntensity, effect.NearIntensity, effect.FocusDistance, effect.InFocusRadius = "VoidWindGlass", 0, 1, 51.6, 50
		for _, other in Lighting:GetChildren() do
			if other:IsA("DepthOfFieldEffect") and other.Enabled then table.insert(glass.paused, other) other.Enabled = false end
		end
		effect.Parent = Lighting
		glass.sheet, glass.effect = sheet, effect
		tw(rootBg, 0.4, { BackgroundTransparency = 0.14 })
	end
	local visible = false
	function win:UpdateGlass()
		if visible and Library:GetPref("glass", true) and glassPossible() then glassStart() else glassStop() end
	end
	connect(RunService.RenderStepped, function()
		local cam, sheet = workspace.CurrentCamera, glass.sheet
		if not sheet or not cam then return end
		local at, size = root.AbsolutePosition + Vector2.new(3, 3), root.AbsoluteSize - Vector2.new(6, 6)
		local first = cam:ViewportPointToRay(at.X, at.Y, 0.6).Origin
		local last = cam:ViewportPointToRay(at.X + size.X, at.Y + size.Y, 0.6).Origin
		local across = cam.CFrame:VectorToObjectSpace(last - first)
		sheet.Size = Vector3.new(math.max(math.abs(across.X), 0.01), math.max(math.abs(across.Y), 0.01), 0.01)
		sheet.CFrame = cam.CFrame.Rotation + (first + last) / 2
		if sheet.Parent ~= cam then sheet.Parent = cam end
	end)
	Library:OnUnload(glassStop)

	-- ===== responsive layout + the resize grip (bottom right) =====
	local curW, curH = W, H
	local function applyLayout()
		local nar, comp = curW < 640, curH < 440
		local wantCollapsed = userCollapsed or curW < 600
		local changed = nar ~= Library.Narrow or comp ~= Library.Compact or wantCollapsed ~= collapsed
		Library.Narrow, Library.Compact = nar, comp
		collapsed = wantCollapsed
		if changed then for _, f in Library._layoutHooks do pcall(f, nar, comp) end end
		applySide(true)
		for _, tab in win._order do tab:Relayout() end
	end
	function win:SetSize(w, h, keepTopLeft)
		w, h = math.clamp(w, MINW, MAXW), math.clamp(h, MINH, MAXH)
		if keepTopLeft then
			local sc = scale.Scale
			holder.Position = UDim2.new(holder.Position.X.Scale, holder.Position.X.Offset + (w - curW) * sc / 2, holder.Position.Y.Scale, holder.Position.Y.Offset + (h - curH) * sc / 2)
		end
		curW, curH = w, h
		holder.Size = UDim2.fromOffset(w, h)
		applyLayout()
	end
	function win:ResetSize()
		Library:SetPref("size", nil)
		win:SetSize(if touch then vp.X - 24 else 744, if touch then vp.Y - 24 else 580)
		holder.Position = UDim2.fromScale(0.5, 0.5)
	end
	local grip = new("TextButton", { AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -3, 1, -3), Size = UDim2.fromOffset(if touch then 36 else 26, if touch then 36 else 26), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 30, Parent = root })
	local gripIcon = iconLabel(grip, "move-diagonal-2", 14, "Faint")
	gripIcon.AnchorPoint = Vector2.new(1, 1)
	gripIcon.Position = UDim2.new(1, -6, 1, -6)
	gripIcon.ZIndex = 31
	connect(grip.MouseEnter, function() tw(gripIcon, 0.15, { ImageColor3 = Library.Theme.Accent }) end)
	connect(grip.MouseLeave, function() tw(gripIcon, 0.2, { ImageColor3 = Library.Theme.Faint }) end)
	local rStart, rW, rH
	connect(grip.InputBegan, function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			rStart, rW, rH = Vector2.new(i.Position.X, i.Position.Y), curW, curH
			tw(gripIcon, 0.1, { ImageColor3 = Library.Theme.Accent })
		end
	end)
	connect(UIS.InputChanged, function(i)
		if rStart and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
			local d = (Vector2.new(i.Position.X, i.Position.Y) - rStart) / math.max(scale.Scale, 0.01)
			local w, h = math.clamp(rW + d.X, MINW, MAXW), math.clamp(rH + d.Y, MINH, MAXH)
			if w ~= curW or h ~= curH then win:SetSize(w, h, true) end
		end
	end)
	connect(UIS.InputEnded, function(i)
		if rStart and (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) then
			rStart = nil
			Library:SetPref("size", { curW, curH })
			tw(gripIcon, 0.2, { ImageColor3 = Library.Theme.Faint })
		end
	end)

	-- ===== open / close =====
	local Bubble
	function win:SetVisible(v)
		visible = v
		local base = Library:GetPref("scale", 1)
		if v then
			holder.Visible = true
			scale.Scale = base * 0.97
			tw(root, 0.3, { GroupTransparency = 0 })
			tw(shadow, 0.4, { ImageTransparency = 0.45 })
			tw(scale, 0.4, { Scale = base })
		else
			closePopup()
			tw(root, 0.2, { GroupTransparency = 1 })
			tw(shadow, 0.2, { ImageTransparency = 1 })
			tw(scale, 0.2, { Scale = base * 0.97 }, EASE.Quint, DIR.In)
			task.delay(0.22, function() if not visible then holder.Visible = false end end)
		end
		win:UpdateGlass()
		win.Backdrop:SetActive(v)
		if v then Library._sweep(root) end
		if Bubble then Bubble.Visible = not v end
		refreshQuickBar()
	end
	function win:Toggle() win:SetVisible(not visible) end
	win.IsVisible = function() return visible end
	Library.Window = win
	if Library:GetPref("look_watermark", false) then Library:SetWatermark(true) end

	connect(UIS.InputBegan, function(i, gp)
		if not gp and not Library.Capturing and i.KeyCode == Library.MenuKey then win:Toggle() end
	end)

	-- ===== header buttons =====
	topBtn("x", 10, function() win:SetVisible(false) end)
	topBtn("minus", 46, function() win:SetVisible(false) end)

	-- notifications history
	local histOpen = false
	local hist = new("Frame", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 0, 58), Size = UDim2.fromOffset(300, 280), BackgroundTransparency = 0.02, Visible = false, BorderSizePixel = 0, ZIndex = 30, Parent = root })
	bind(hist, "BackgroundColor3", "Card")
	corner(hist, 12)
	hairline(hist, 0.88)
	textLabel(hist, "Notifications", 14, "Text", FONT, { Position = UDim2.fromOffset(16, 10), Size = UDim2.new(1, -32, 0, 24), ZIndex = 31 })
	local hscroll = new("ScrollingFrame", { Position = UDim2.fromOffset(0, 40), Size = UDim2.new(1, 0, 1, -44), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ZIndex = 31, Parent = hist })
	pad(hscroll, 16, 0, 16, 8)
	list(hscroll, 8)
	local function rebuildHistory()
		for _, c in hscroll:GetChildren() do if c:IsA("TextLabel") then c:Destroy() end end
		if #Library.History == 0 then
			textLabel(hscroll, "Nothing yet. Messages from the script show up here.", 13, "Faint", FONT_REG, { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true, ZIndex = 32 })
		end
		for _, h in Library.History do
			local l = textLabel(hscroll, os.date("%H:%M", h.at) .. "   " .. (if h.title then h.title .. ": " else "") .. h.text, 13, if h.kind == "error" then "Bad" elseif h.kind == "warn" then "Warn" elseif h.kind == "success" then "Good" else "Sub", FONT_REG, { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true, ZIndex = 32 })
			l.TextYAlignment = Enum.TextYAlignment.Top
		end
	end
	Library._onHistory = function() if histOpen then rebuildHistory() end end
	topBtn("bell", 82, function()
		histOpen = not histOpen
		hist.Visible = histOpen
		if histOpen then rebuildHistory() end
	end)

	-- global search
	local searchBox = new("Frame", { AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 58), Size = UDim2.new(0, math.min(W - 40, 440), 0, 0), BackgroundTransparency = 0.02, Visible = false, BorderSizePixel = 0, ZIndex = 40, ClipsDescendants = true, Parent = root })
	bind(searchBox, "BackgroundColor3", "Card")
	corner(searchBox, 12)
	hairline(searchBox, 0.86)
	local sIcon = iconLabel(searchBox, "search", 16, "Faint")
	sIcon.Position = UDim2.fromOffset(16, 17)
	sIcon.ZIndex = 41
	local sInput = new("TextBox", { Position = UDim2.fromOffset(42, 8), Size = UDim2.new(1, -58, 0, 34), BackgroundTransparency = 1, Text = "", PlaceholderText = "Search every feature", ClearTextOnFocus = false, Font = FONT_REG, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left, BorderSizePixel = 0, ZIndex = 41, Parent = searchBox })
	bind(sInput, "TextColor3", "Text")
	sInput.PlaceholderColor3 = Library.Theme.Faint
	local sDiv = new("Frame", { Position = UDim2.fromOffset(0, 49), Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = WHITE, BackgroundTransparency = 0.94, BorderSizePixel = 0, ZIndex = 41, Parent = searchBox })
	local results = new("ScrollingFrame", { Position = UDim2.fromOffset(0, 54), Size = UDim2.new(1, 0, 1, -58), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ZIndex = 41, Parent = searchBox })
	pad(results, 6, 0, 6, 4)
	list(results, 0)
	local searching = false
	local function closeSearch()
		searching = false
		tw(searchBox, 0.18, { Size = UDim2.new(0, searchBox.Size.X.Offset, 0, 0) })
		task.delay(0.2, function() searchBox.Visible = searching end)
	end
	local function flash(row)
		tw(row, 0.15, { BackgroundTransparency = 0.88 })
		task.delay(0.3, function() tw(row, 0.7, { BackgroundTransparency = 1 }) end)
	end
	local function runSearch()
		for _, c in results:GetChildren() do if c:IsA("TextButton") then c:Destroy() end end
		local q = sInput.Text:lower()
		if q == "" then return end
		local n = 0
		for _, ctl in Library.Controls do
			if ctl.Tab and ctl.Text and tostring(ctl.Text):lower():find(q, 1, true) and n < 30 then
				n = n + 1
				local b = new("TextButton", { Size = UDim2.new(1, 0, 0, 36), BackgroundColor3 = WHITE, BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 42, Parent = results })
				corner(b, 8)
				textLabel(b, tostring(ctl.Text), 13, "Text", FONT, { Position = UDim2.fromOffset(12, 0), Size = UDim2.new(0.65, 0, 1, 0), ZIndex = 43, TextTruncate = Enum.TextTruncate.AtEnd })
				textLabel(b, ctl.Tab.Name, 12, "Faint", FONT_REG, { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 0, 0), Size = UDim2.new(0.35, -12, 1, 0), TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 43 })
				connect(b.MouseEnter, function() tw(b, 0.1, { BackgroundTransparency = 0.94 }) end)
				connect(b.MouseLeave, function() tw(b, 0.15, { BackgroundTransparency = 1 }) end)
				connect(b.MouseButton1Click, function()
					ctl.Tab:Show()
					closeSearch()
					task.delay(0.4, function()
						if ctl.Row and ctl.Row.Parent then
							local pg = ctl.Tab.Page
							pg.CanvasPosition = Vector2.new(0, math.max(ctl.Row.AbsolutePosition.Y - pg.AbsolutePosition.Y + pg.CanvasPosition.Y - 40, 0))
							flash(ctl.Row)
						end
					end)
				end)
			end
		end
		if n == 0 then
			local b = new("TextButton", { Size = UDim2.new(1, 0, 0, 36), BackgroundTransparency = 1, Text = "No matches", Font = FONT_REG, TextSize = 13, ZIndex = 42, Parent = results })
			bind(b, "TextColor3", "Faint")
		end
	end
	connect(sInput:GetPropertyChangedSignal("Text"), runSearch)
	local function toggleSearch(force)
		if force ~= nil and searching == force then return end
		searching = not searching
		if searching then
			searchBox.Visible = true
			sInput.Text = ""
			tw(searchBox, 0.25, { Size = UDim2.new(0, searchBox.Size.X.Offset, 0, 280) })
			task.defer(function() sInput:CaptureFocus() end)
		else
			closeSearch()
		end
	end
	topBtn("search", 118, function() toggleSearch() end)
	-- Ctrl+F opens the search, Escape closes it
	connect(UIS.InputBegan, function(i, gp)
		if not win.IsVisible() then return end
		if i.KeyCode == Enum.KeyCode.F and (UIS:IsKeyDown(Enum.KeyCode.LeftControl) or UIS:IsKeyDown(Enum.KeyCode.RightControl) or UIS:IsKeyDown(Enum.KeyCode.LeftMeta)) then toggleSearch(true)
		elseif i.KeyCode == Enum.KeyCode.Escape and searching then toggleSearch(false) end
	end)

	-- ===== floating bubble (the way in on touch) =====
	Bubble = new("TextButton", { Name = "VWBubble", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 40, 0.5, 0), Size = UDim2.fromOffset(48, 48), Text = "VW", Font = FONT_BOLD, TextSize = 15, AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 60, Parent = gui })
	bind(Bubble, "BackgroundColor3", "Window")
	bind(Bubble, "TextColor3", "Accent")
	corner(Bubble, 24)
	rim(Bubble, 0.7)
	halo(Bubble, 14, nil, 0.6, { ZIndex = 59 })
	local bdrag, bstart, bpos, moved
	connect(Bubble.InputBegan, function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			bdrag, bstart, bpos, moved = true, i.Position, Bubble.Position, false
			tw(Bubble, 0.1, { Size = UDim2.fromOffset(42, 42) })
		end
	end)
	connect(UIS.InputChanged, function(i)
		if bdrag and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
			local d = i.Position - bstart
			if d.Magnitude > 6 then moved = true end
			if moved then Bubble.Position = UDim2.new(bpos.X.Scale, bpos.X.Offset + d.X, bpos.Y.Scale, bpos.Y.Offset + d.Y) end
		end
	end)
	connect(UIS.InputEnded, function(i)
		if bdrag and (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) then
			bdrag = false
			tw(Bubble, 0.2, { Size = UDim2.fromOffset(48, 48) })
			if not moved then win:SetVisible(true) end
		end
	end)

	-- ===== Quick Bar: pinned toggles and buttons, shown while the menu is closed =====
	local qb = new("Frame", { Name = "QuickBar", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 12), Size = UDim2.fromOffset(0, 40), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 0.08, BorderSizePixel = 0, Visible = false, ZIndex = 55, Parent = gui })
	bind(qb, "BackgroundColor3", "Window")
	corner(qb, 20)
	rim(qb, 0.7)
	pad(qb, 6, 4, 6, 4)
	list(qb, 2, Enum.FillDirection.Horizontal, nil, Enum.VerticalAlignment.Center)
	new("UIScale", { Scale = touch and 0.92 or 1, Parent = qb })
	QuickBar = {}
	function QuickBar.refresh()
		for _, c in qb:GetChildren() do if c:IsA("TextButton") or c.Name == "WhatsOn" then c:Destroy() end end
		local any = false
		-- "what is on": the newest running feature and how many more
		local on = {}
		for id, t in Toggles do
			if t.Value and not id:find("^VW_") and not id:find("^look_") then table.insert(on, t.Text) end
		end
		table.sort(on)
		if #on > 0 then
			any = true
			local chip = new("Frame", { Name = "WhatsOn", Size = UDim2.fromOffset(0, 32), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 1, LayoutOrder = -1, ZIndex = 56, Parent = qb })
			pad(chip, 30, 0, 12, 0)
			local live = new("Frame", { AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, -18, 0.5, 0), Size = UDim2.fromOffset(6, 6), BorderSizePixel = 0, ZIndex = 58, Parent = chip })
			corner(live, 3)
			bind(live, "BackgroundColor3", "Good")
			textLabel(chip, if #on == 1 then on[1] else ("%s  +%d"):format(on[1], #on - 1), 13, "Text", FONT, { Size = UDim2.fromOffset(0, 32), AutomaticSize = Enum.AutomaticSize.X, ZIndex = 58 })
		end
		local ids = {}
		for id in pinned do table.insert(ids, id) end
		table.sort(ids)
		for _, id in ids do
			local ctl = Library.Controls[id]
			if ctl then
				any = true
				local isT = ctl.Kind == "toggle"
				local b = new("TextButton", { Size = UDim2.fromOffset(0, 32), AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = WHITE, BackgroundTransparency = 1, Text = "", AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 56, Parent = qb })
				corner(b, 16)
				pad(b, 30, 0, 14, 0)
				local dotq
				if isT then
					dotq = new("Frame", { AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, -18, 0.5, 0), Size = UDim2.fromOffset(6, 6), BorderSizePixel = 0, ZIndex = 58, Parent = b })
					corner(dotq, 3)
				else
					local pi = iconLabel(b, "play", 12, "Sub")
					pi.AnchorPoint = Vector2.new(0, 0.5)
					pi.Position = UDim2.new(0, -21, 0.5, 0)
					pi.ZIndex = 58
				end
				local l = textLabel(b, tostring(ctl.Text), 13, "Sub", FONT, { Size = UDim2.fromOffset(0, 32), AutomaticSize = Enum.AutomaticSize.X, ZIndex = 58 })
				local function paint()
					if isT then
						tw(dotq, 0.2, { BackgroundColor3 = if ctl.Value then Library.Theme.Accent else Library.Theme.Faint })
						tw(l, 0.2, { TextColor3 = if ctl.Value then Library.Theme.Text else Library.Theme.Sub })
					end
				end
				paint()
				if isT then ctl:OnChanged(function() if b.Parent then paint() end end) end
				connect(b.MouseEnter, function() tw(b, 0.12, { BackgroundTransparency = 0.92 }) end)
				connect(b.MouseLeave, function() tw(b, 0.18, { BackgroundTransparency = 1 }) end)
				connect(b.MouseButton1Click, function()
					if isT then ctl:SetValue(not ctl.Value) elseif ctl.Run then ctl.Run() end
				end)
			end
		end
		qb.Visible = any and not visible
		Library._floatRefresh()
	end
	table.insert(Library._paints, QuickBar.refresh)
	Library._onToggle = function() if QuickBar then QuickBar.refresh() end end

	win.Gui = gui
	applySide(true)
	task.defer(function()
		applyLayout()
		QuickBar.refresh()
		local last = Library:GetPref("lastTab")
		if last and win.Tabs[last] then win.Tabs[last]:Show(true) end
		if cfg.AutoShow ~= false then win:SetVisible(true) else Bubble.Visible = true end
	end)
	return win
end

-- ===== settings tab (themes, scale, glass, unload) =====
-- the account tab and a small avatar chip in the header that opens it. prov: see Tab:AddProfile
function WindowObj:AddAccountTab(prov, name)
	local tab = self:AddTab(name or "Account", "user-round")
	local chip = self._topBtn("user-round", 154, function() tab:Show() end)
	local face = new("ImageLabel", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(24, 24), BackgroundTransparency = 1, Visible = false, ScaleType = Enum.ScaleType.Crop, Parent = chip })
	corner(face, 12)
	local mark = new("Frame", { AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -1, 1, -1), Size = UDim2.fromOffset(8, 8), BorderSizePixel = 0, Visible = false, ZIndex = 3, Parent = chip })
	corner(mark, 4)
	tab:AddProfile("Account", prov, function(st, asset)
		face.Visible = asset ~= nil and st.linked
		if asset then face.Image = asset end
		mark.Visible = st.linked
		bind(mark, "BackgroundColor3", "Good")
	end)
	local g = tab:AddLeftGroupbox("About accounts", "shield-check")
	g:AddLabel("Linking connects this device to your account on vapevoidware.xyz. The device id is sent as a one-way hash.", true)
	-- optional: older account clients do not have these, so each is checked before use
	if type(prov.feedback) == "function" then
		local fg = tab:AddRightGroupbox("Feedback", "message-square")
		fg:AddLabel("Found a bug or have an idea? You need a linked account to send it.", true)
		fg:AddButton({ Text = "Send feedback", Icon = "send", Func = function()
			Library:Feedback(function(kind, text)
				local co, finished, ok, why = coroutine.running(), false, false, nil
				local started = prov.feedback(kind, text, function(a, b)
					finished, ok, why = true, a, b
					if coroutine.status(co) == "suspended" then task.spawn(co) end
				end)
				if started == false and not finished then return false, "one message is already being sent" end
				if not finished then coroutine.yield() end
				return ok == true, why
			end)
		end })
	end
	if type(prov.notices) == "function" then
		task.defer(function()
			pcall(prov.notices, function(list)
				for _, n in list or {} do Library:ShowNotice({ id = n.id, text = n.text, kind = n.kind }) end
			end)
		end)
	end
	return tab
end

function WindowObj:AddSettingsTab(name)
	local tab = self:AddTab(name or "Appearance", "palette")
	local tg = tab:AddLeftGroupbox("Theme", "palette")
	tg:AddThemePicker()
	local mine = tab:AddLeftGroupbox("Your own colours", "pipette")
	local bgPick = mine:AddColorPicker("VW_CustomBg", { Text = "Background", Default = Library.Theme.Window })
	local acPick = mine:AddColorPicker("VW_CustomAccent", { Text = "Accent", Default = Library.Theme.Accent })
	mine:AddButton({ Text = "Use these colours", Icon = "check", Func = function() Library:SetCustomTheme(bgPick.Value, acPick.Value) end })
	local g = tab:AddRightGroupbox("Look and feel", "sliders-horizontal")
	g:AddSlider("VW_Scale", { Text = "Menu size", Min = 50, Max = 140, Default = math.floor(Library:GetPref("scale", 1) * 100), Rounding = 0, Suffix = "%", Callback = function(v)
		Library:SetPref("scale", v / 100)
		self.Scale.Scale = v / 100
	end })
	g:AddSlider("VW_FontScale", { Text = "Text size", Min = 80, Max = 130, Default = math.floor(Library:GetPref("fontScale", 1) * 100), Rounding = 0, Suffix = "%", Callback = function(v) Library:SetFontScale(v / 100) end })
	if setfpscap then
		g:AddSlider("VW_FpsCap", { Text = "FPS cap", Min = 30, Max = 360, Default = Library:GetPref("fpscap", 144), Rounding = 0, Suffix = " fps", Callback = function(v)
			Library:SetPref("fpscap", v)
			pcall(setfpscap, v)
		end })
	end
	g:AddToggle("VW_Glass", { Text = "Blur the game behind the menu", Default = Library:GetPref("glass", true), Callback = function(v)
		Library:SetPref("glass", v)
		self:UpdateGlass()
	end })
	g:AddDropdown("VW_Ambience", { Text = "Moving background", Values = Library.AmbienceModes, Default = Library:GetPref("ambience", "Off"), Callback = function(v)
		Library:SetPref("ambience", v)
		self.Ambience:Set(v)
	end })
	g:AddDropdown("VW_NoticeSpot", { Text = "Notifications appear", Values = Library.NoticeSpots, Default = Library:GetPref("noticeSpot", "Top"), Callback = function(v)
		Library:SetNoticeSpot(v)
		Library:Notify({ Title = "Notifications", Description = "They will appear here", Time = 3 })
	end })
	g:AddSlider("VW_NoticeTime", { Text = "Notification time", Min = 50, Max = 200, Default = math.floor(Library:GetPref("noticeTime", 1) * 100), Rounding = 0, Suffix = "%", Callback = function(v) Library:SetPref("noticeTime", v / 100) end })
	g:AddLabel("The blur needs graphics quality 8 or higher. Pin any toggle or button with its pin icon to keep it in the Quick Bar while the menu is closed.", true)
	local lk = tab:AddLeftGroupbox("Menu look", "sparkles")
	lk:AddSlider("look_glow", { Text = "Glow", Min = 0, Max = 100, Default = Library:GetPref("look_glow", 60), Rounding = 0, Suffix = "%", Callback = function(v) Library:SetLook("look_glow", v) end })
	lk:AddSlider("look_cards", { Text = "Card see-through", Min = 0, Max = 80, Default = Library:GetPref("look_cards", 35), Rounding = 0, Suffix = "%", Callback = function(v) Library:SetLook("look_cards", v) end })
	lk:AddDropdown("look_corners", { Text = "Corners", Values = Library.CurveNames, Default = Library:GetPref("look_corners", "Round"), Callback = function(v) Library:SetLook("look_corners", v) end })
	lk:AddDropdown("look_rim", { Text = "Edge", Values = Library.RimStyles, Default = Library:GetPref("look_rim", "Soft"), Callback = function(v) Library:SetLook("look_rim", v) end })
	lk:AddToggle("look_grain", { Text = "Film grain", Default = Library:GetPref("look_grain", true), Callback = function(v) Library:SetLook("look_grain", v) end })
	lk:AddToggle("look_motion", { Text = "Moving glow", Default = Library:GetPref("look_motion", true), Callback = function(v) Library:SetLook("look_motion", v) end })
	lk:AddToggle("look_lowlag", { Text = "Low lag mode", Tooltip = "Turns off the glow, grain, blur and moving effects", Default = Library:GetPref("look_lowlag", false), Callback = function(v)
		Library:SetLook("look_lowlag", v)
		self.Ambience:Set(Library:GetPref("ambience", "Off"))
		self:UpdateGlass()
	end })
	lk:AddMultiDropdown("look_strip", { Text = "Strip shows", Values = Library.StripParts, Default = Library:GetPref("look_strip", { "Name", "Ping", "FPS" }), Callback = function(set)
		local list = {}
		for _, n in Library.StripParts do if set[n] then table.insert(list, n) end end
		Library:SetPref("look_strip", list)
		if Library:GetPref("look_watermark", false) then Library:SetWatermark(true) end
	end })
	lk:AddToggle("look_floating", { Text = "Pinned buttons on screen", Tooltip = "Pinned items become round buttons you can drag, shown while the menu is closed", Default = Library:GetPref("look_floating", isTouch()), Callback = function(v) Library:SetPref("look_floating", v) Library._floatRefresh() end })
	lk:AddToggle("look_watermark", { Text = "Show fps and ping", Default = Library:GetPref("look_watermark", false), Callback = function(v) Library:SetWatermark(v) end })
	lk:AddButton({ Text = "Copy my look", Icon = "copy", Func = function()
		if setclipboard then setclipboard(Library:LookCode()) Library:Notify({ Title = "Look copied", Description = "Send it to a friend", Type = "success", Time = 3 })
		else Library:Notify({ Description = "Your executor can't copy text", Type = "warn" }) end
	end })
	lk:AddButton({ Text = "Paste a look", Icon = "clipboard", Func = function()
		local ok, code = pcall(function() return getclipboard() end)
		local done, why = Library:ApplyLook(if ok then code else "")
		Library:Notify({ Title = if done then "Look changed" else "Could not use it", Description = why or "Your menu has the new look", Type = if done then "success" else "warn", Time = 3 })
	end })
	lk:AddButton({ Text = "Reset look", Icon = "rotate-ccw", Func = function() Library:ResetLook() Library:SetTheme("Signal") end })
	tab:AddLeftGroupbox("Configs", "folder"):AddConfigs()
	local b = tab:AddRightGroupbox("Menu", "layout-dashboard")
	local savedKey = Enum.KeyCode[Library:GetPref("menuKey", "RightShift")]
	if savedKey then Library.MenuKey = savedKey end
	b:AddKeybind("VW_MenuKey", { Text = "Open and close", Default = Library.MenuKey.Name, Tooltip = "Click, then press a key. Escape clears it.", Callback = function(v)
		local k = Enum.KeyCode[v]
		if k then Library.MenuKey = k Library:SetPref("menuKey", v) end
	end })
	b:AddButton({ Text = "Take the tour", Icon = "map", Func = function() self:StartTour() end })
	b:AddButton({ Text = "Reset window size", Icon = "rotate-ccw", Func = function() self:ResetSize() end })
	b:AddButton("Hide menu", function() self:SetVisible(false) end)
	b:AddButton("Clear Quick Bar pins", function() table.clear(pinned) savePins() for _, c in Library.Controls do paintPin(c) end Library:Notify("Quick Bar cleared") end)
	b:AddButton("Unload Voidware", function() Library:Prompt({ Title = "Unload Voidware", Message = "This closes the menu and stops everything it is running. You can run the script again any time.", ConfirmText = "Unload", Danger = true, OnConfirm = function() Library:Unload() end }) end)
	return tab
end

getgenv().VoidWindLoaded = true
getgenv().VoidWindLib = Library
return Library
