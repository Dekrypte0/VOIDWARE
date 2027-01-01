local timedFunction = function(call, timeout, resFunction)
	timeout = timeout or 3
	local suc, err
	task.spawn(function()
		suc, err = pcall(function()
			return call()
		end)
	end)
	local start = tick()
	repeat
		task.wait()
	until suc ~= nil or tick() - start >= timeout
	if not suc then
		warn(debug.traceback(err))
	end
	if resFunction ~= nil then
		return resFunction(suc, err)
	end
	return suc, err
end

-- Opt-in new UI: a game script sets shared.NewWindUI = true before loading this file and gets VoidWind (same Linoria-style
-- API, sets getgenv().Options/Toggles itself). Without the flag, or if VoidWind fails to load, nothing below changes.
if shared.NewWindUI then
	local src = shared.WindUIDevMode and isfile("voidwind_dev.lua") and readfile("voidwind_dev.lua")
	if not src then
		timedFunction(function()
			return game:HttpGet(
				"https://raw.githubusercontent.com/Dekrypte0/VOIDWARE/main/VapeVoidware/WindUI/" .. tostring(shared.VOIDWIND_CUSTOM_COMMIT or "main") .. "/voidwind/VoidWind.lua",
				true
			)
		end, 8, function(suc, res)
			src = suc and res
		end)
	end
	local ok, lib = pcall(function()
		return loadstring(src)()
	end)
	if ok and type(lib) == "table" and lib.CreateWindow then
		return lib
	end
	warn("[Voidware] New UI failed to load, using the classic one: " .. tostring(lib))
end

local WindUI

local function vwdebug(txt)
	if not shared.VOIDWARE_LOADING_DEBUG then return end
	warn("[VOIDWARE DEBUG]: "..tostring(txt))
end

local commit = shared.WIND_UI_CUSTOM_COMMIT or "7e8d7651387e4b9fb8c77162df0f983de27e9c27"
local approved, res = false, nil
for i = 1, 5 do
	timedFunction(
		function()
			return shared.WindUIDevMode
					and isfolder("vwdev")
					and isfile("vwdev/windui.lua")
					and readfile("vwdev/windui.lua")
				or game:HttpGet(
					"https://raw.githubusercontent.com/Dekrypte0/VOIDWARE/main/VapeVoidware/WindUI/" .. tostring(commit) .. "/dist/main.lua",
					true
				)
		end,
		5,
		function(suc, err)
			approved = suc
			res = suc and err
		end
	)
	if approved then
		break
	end
	task.wait(1)
end
WindUI = loadstring(res)()
-- Dropdown menus live in their own ScreenGui; at the same DisplayOrder as the window they render underneath it and look dead.
pcall(function()
	WindUI.DropdownGui.DisplayOrder = 10
end)

getgenv().Toggles = getgenv().Toggles or {}
getgenv().Options = getgenv().Options or {}

for _, v in
	{
		"NightsInTheForest",
		"VoidwareForsaken",
		"VoidwareDoors",
		"VoidwareHypershot",
		"VoidwareInkGame",
		"PlantsVSBrainrots",
		"TheForge",
		"LavaBrainrots",
		"GardenHorizons",
		"VoidwareAnimePixelLegends",
		"VoidwareJujutsuShenanigans",
		"VoidwareMurderMystery2",
		"VoidwareSlimeRNG",
		"VoidwareGrowAGarden2",
	}
do
	if shared[v] then
		shared.VoidwareCustom = true
		break
	end
end

local WindUIAdapter = {}

local function wrapElement(name, element, isToggle)
	local mt = {
		__index = function(self, k)
			if k == "Value" then
				return self:Get()
			elseif k == "Set" then
				return function(_, v)
					self:Set(v)
				end
			else
				return rawget(self, k) or element[k]
			end
		end,
	}
	local wrapper = setmetatable({
		_element = element,
		Get = function(self)
			if
				tostring(self._element.__type) == "Slider"
				and type(self._element.Value) == "table"
				and self._element.Value.Default ~= nil
			then
				return self._element.Value.Default
			elseif tostring(self._element.__type) == "Colorpicker" and self._element.Default ~= nil then
				return self._element.Default
			else
				return self._element.Value
			end
		end,
		Set = function(self, v)
			if self._element.Set then
				self._element:Set(v)
			elseif self._element.Select then
				self._element:Select(v)
			else
				self._element.Value = v
			end
		end,
		SetValue = function(self, v)
			return self:Set(v)
		end,
		SetVisible = function(self, vis)
			if not (self._element ~= nil and self._element.Visible ~= nil) then
				return
			end
			if vis == nil then
				vis = not self._element.Visible
			end
			self._element.Visible = vis
		end,
	}, mt)
	if isToggle then
		wrapper.Get = function(self)
			return self._element.Value
		end
		wrapper.Set = function(self, v)
			self._element:Set(v)
		end
	end
	return wrapper
end

local HttpService = game:GetService("HttpService")

local folderPath = "WindUI"
-- Some executors run from a workspace Windows will not let them write to (C:\Windows\System32\workspace), where makefolder throws.
-- Make it fail quietly for the Helper and the library so the script still loads; saving settings just does nothing there.
-- shortcut: this replaces the executor's global makefolder for the session, move it into the library if more of its file calls need guarding.
if makefolder and not getgenv().VW_SAFE_MAKEFOLDER then
	local rawMakefolder = makefolder
	getgenv().makefolder = function(...)
		return pcall(rawMakefolder, ...)
	end
	getgenv().VW_SAFE_MAKEFOLDER = true
end
pcall(function()
	if not isfolder(folderPath) then
		makefolder(folderPath)
	end
end)

local function SaveFile(fileName, data)
	local filePath = folderPath .. "/" .. fileName .. ".json"
	local jsonData = HttpService:JSONEncode(data)
	writefile(filePath, jsonData)
end

local function LoadFile(fileName)
	local filePath = folderPath .. "/" .. fileName .. ".json"
	if isfile(filePath) then
		local jsonData = readfile(filePath)
		return HttpService:JSONDecode(jsonData)
	end
end

local function ListFiles()
	local files = {}
	local listed, found = pcall(listfiles, folderPath)
	for _, file in ipairs(listed and found or {}) do
		local fileName = file:match("([^/]+)%.json$")
		if fileName then
			table.insert(files, fileName)
		end
	end
	return files
end

-- Window preferences (theme, transparency, menu key). Nothing saved them, and the theme was forced back to "Easter" on
-- every load. One small file shared by every game, since these are about the window and not the script.
local UIPrefs = {
	_path = "voidware_linoria/ui_prefs_" .. tostring(game.GameId) .. ".json", -- per game: another game's theme or menu key must not leak in
	_data = nil,
}

function UIPrefs:_load()
	if self._data then
		return self._data
	end
	self._data = {}
	pcall(function()
		if isfile(self._path) then
			local decoded = HttpService:JSONDecode(readfile(self._path))
			if type(decoded) == "table" then
				self._data = decoded
			end
		end
	end)
	return self._data
end

function UIPrefs:get(key)
	return self:_load()[key]
end

function UIPrefs:set(key, value)
	local data = self:_load()
	if data[key] == value then
		return
	end
	data[key] = value
	pcall(function()
		if not isfolder("voidware_linoria") then
			makefolder("voidware_linoria")
		end
		writefile(self._path, HttpService:JSONEncode(data))
	end)
end

local Section_Meta = {
	main = {
		"fun",
		"automation",
		"bring stuff",
		"main",
		"teleport",
		"visuals",
		"local player",
	},
	other = {
		"information",
		"misc",
		"theme",
		"config",
	},
}

local section = setmetatable({
	_cache = {},
	register = function(self, _win)
		self._win = _win
	end,
}, {
	__call = function(self, name)
		if self._cache[name] then
			return self._cache[name]
		end
		self._cache[name] = self._win:Section({
			Title = name,
			Opened = true,
		})
		return self._cache[name]
	end,
})

local LanguageFlags = {
	["en"] = "🇺🇸", -- English (United States default)
	["en-GB"] = "🇬🇧", -- English (United Kingdom)
	["en-CA"] = "🇨🇦", -- English (Canada)
	["fr"] = "🇫🇷", -- French
	["fr-CA"] = "🇨🇦", -- French (Canada)
	["es"] = "🇪🇸", -- Spanish (Spain)
	["es-CA"] = "🇪🇸", -- Spanish (Catalan)
	["ca"] = "🇪🇸", -- Spanish (Catalan)
	["da"] = "🇩🇰", -- Danish
	["es-MX"] = "🇲🇽", -- Spanish (Mexico)
	["pt"] = "🇵🇹", -- Portuguese
	["pt-BR"] = "🇧🇷", -- Portuguese (Brazil)
	["de"] = "🇩🇪", -- German
	["it"] = "🇮🇹", -- Italian
	["nl"] = "🇳🇱", -- Dutch
	["ru"] = "🇷🇺", -- Russian
	["uk"] = "🇺🇦", -- Ukrainian
	["pl"] = "🇵🇱", -- Polish
	["cs"] = "🇨🇿", -- Czech
	["sk"] = "🇸🇰", -- Slovak
	["sl"] = "🇸🇮", -- Slovenian
	["hr"] = "🇭🇷", -- Croatian
	["sr"] = "🇷🇸", -- Serbian
	["bs"] = "🇧🇦", -- Bosnian
	["mk"] = "🇲🇰", -- Macedonian
	["bg"] = "🇧🇬", -- Bulgarian
	["ro"] = "🇷🇴", -- Romanian
	["hu"] = "🇭🇺", -- Hungarian
	["tr"] = "🇹🇷", -- Turkish
	["el"] = "🇬🇷", -- Greek
	["he"] = "🇮🇱", -- Hebrew
	["ar"] = "🇸🇦", -- Arabic (default: Saudi Arabia)
	["fa"] = "🇮🇷", -- Persian
	["ur"] = "🇵🇰", -- Urdu
	["hi"] = "🇮🇳", -- Hindi
	["bn"] = "🇧🇩", -- Bengali
	["ta"] = "🇮🇳", -- Tamil (India)
	["te"] = "🇮🇳", -- Telugu
	["ml"] = "🇮🇳", -- Malayalam
	["kn"] = "🇮🇳", -- Kannada
	["pa"] = "🇮🇳", -- Punjabi
	["gu"] = "🇮🇳", -- Gujarati
	["ne"] = "🇳🇵", -- Nepali
	["si"] = "🇱🇰", -- Sinhala
	["th"] = "🇹🇭", -- Thai
	["lo"] = "🇱🇦", -- Lao
	["km"] = "🇰🇭", -- Khmer
	["vi"] = "🇻🇳", -- Vietnamese
	["id"] = "🇮🇩", -- Indonesian
	["ms"] = "🇲🇾", -- Malay
	["fil"] = "🇵🇭", -- Filipino
	["zh"] = "🇨🇳", -- Chinese (Simplified default: China)
	["zh-CN"] = "🇨🇳", -- Simplified Chinese
	["zh-Hans"] = "🇨🇳", -- Simplified Chinese
	["zh-TW"] = "🇹🇼", -- Traditional Chinese (Taiwan)
	["zh-HK"] = "🇭🇰", -- Traditional Chinese (Hong Kong)
	["ja"] = "🇯🇵", -- Japanese
	["ko"] = "🇰🇷", -- Korean
	["mn"] = "🇲🇳", -- Mongolian
	["am"] = "🇪🇹", -- Amharic
	["sw"] = "🇰🇪", -- Swahili
	["zu"] = "🇿🇦", -- Zulu
	["xh"] = "🇿🇦", -- Xhosa
	["st"] = "🇿🇦", -- Sotho
	["af"] = "🇿🇦", -- Afrikaans
	["yo"] = "🇳🇬", -- Yoruba
	["ig"] = "🇳🇬", -- Igbo
	["ha"] = "🇳🇬", -- Hausa
	["so"] = "🇸🇴", -- Somali,
	["no"] = "🇳🇴", -- Norwegian
}

local RuntimeLib = {
	Init = function(self, _win)
		if shared.VoidwareCustom then
			self.Sections = setmetatable({}, {
				__index = function(self, key)
					return _win
				end,
			})
			--[[section:register(_win)
            self.Sections.Main = section("Main")
            self.Sections.Other = section("Other")
            self.Sections = setmetatable({
                Main = section("Main"),
                Other = section("Other")
            }, {
                __index = function(self, key)
                    return self.Sections.Other
                end
            })--]]
		else
			self.Sections.Games = _win:Section({
				Title = shared.VoidwareCustom and "Main" or "Games",
				Opened = true,
			})
			if shared.VoidwareCustom then
				WindUIAdapter._maintab = self.Sections.Games:Tab({ Title = "Main", Icon = "superscript" })
			end
			self.Sections.ESP = _win:Section({
				Title = "ESP",
				Opened = true,
			})
			self.Sections.Config = _win:Section({
				Title = "Config",
				Opened = true,
				Visible = false,
			})
			self.Sections.Other = _win:Section({
				Title = "Other",
				Opened = true,
			})
		end
		shared.CREATE_TAG_FUNCTION_WIND_UI = function(...)
			local args = { ... }
			pcall(function()
				_win:Tag(unpack(args))
			end)
		end
		pcall(function()
			if shared.TargetLanguage and LanguageFlags[tostring(shared.TargetLanguage)] then
				_win:Tag({
					Title = tostring(shared.TargetLanguage) .. " " .. tostring(
						LanguageFlags[tostring(shared.TargetLanguage)]
					),
					Color = Color3.fromHex("#ffffff"),
				})
			end
			if shared.VoidDev then
				if shared.ExternalDev then
					_win:Tag({
						Title = "🔥 Gay Mode",
						Color = Color3.fromHex("#5500ffff"),
					})
				else
					_win:Tag({
						Title = "🔥 Dev Mode",
						Color = Color3.fromHex("#9370DB"),
					})
				end
			end
			if shared.TestingMode or shared.StagingMode then
				_win:Tag({
					Title = "🛠️ Testing Mode",
					Color = Color3.fromHex("#FFD700"),
				})
			end
			if tostring(shared.environment) == "translator_env" then
				_win:Tag({
					Title = "✍️ (Translation) Testing Mode",
					Color = Color3.fromHex("#32CD32"),
				})
			end
		end)
		self._loaded = true
		WindUI._win = _win
		WindUI.OnUnload = _win.OnDestroy
	end,
	Sections = {},
	_loaded = false,
	GetSection = function(self, title)
		assert(self._loaded, "[RuntimeLib]: Tried getting section before being loaded.")
		title = string.lower(title)
		if shared.VoidwareCustom then
			if table.find(Section_Meta.main, title) then
				return self.Sections.Main
			elseif table.find(Section_Meta.other, title) then
				return self.Sections.Other
			else
				return WindUI._win
			end
		else
			if string.find(title, "esp") or string.find(title, "self") then
				return self.Sections.ESP
			elseif
				string.find(title, "misc")
				or string.find(title, "information")
				or string.find(title, "security")
				or string.find(title, "performance")
				or string.find(title, "useful")
				or string.find(title, "ui section")
				or string.find(title, "ambient")
			then
				return self.Sections.Other
			else
				return self.Sections.Games
			end
		end
	end,
	HandleSection = function(self, title, tab)
		if title ~= "Information" then
			return
		end

		if WindUI._win then
			for i, v in pairs(WindUI._win.TabModule.Tabs) do
				if v.Title == "Information" then
					WindUI._win:SelectTab(i)
					break
				end
			end
		end

		pcall(function()
			if shared.VW_AUTOFARM_SCRIPT then
				tab:Section({
					Title = "Voidware Auto Farm Script 🎉 ",
					TextXAlignment = "Left",
					TextSize = 20,
				})
			end
		end)

		shared.WindUI = WindUI

		if not shared.VoidwareCSInit then
			local InviteCode = "voidware"
			local DiscordAPI = "https://discord.com/api/v10/invites/"
				.. InviteCode
				.. "?with_counts=true&with_expiration=true"

			local suc, Response
			task.spawn(function()
				local ok, result = pcall(function()
					return WindUI.Creator.Request({
						Url = DiscordAPI,
						Method = "GET",
						Headers = {
							["User-Agent"] = "RobloxBot/1.0",
							["Accept"] = "application/json",
						},
					})
				end)
				if ok and result and result.Body then
					local decoded = HttpService:JSONDecode(result.Body)
					suc, Response = true, decoded
				else
					suc, Response = false, result
				end
			end)

			local start = tick()
			repeat
				task.wait()
			until suc ~= nil or tick() - start >= 5

			if suc and Response and Response.guild then
				local DiscordInfo = tab:Paragraph({
					Title = Response.guild.name,
					Thumbnail = "https://cdn.discordapp.com/banners/1143463175019302942/1aeaf6910d47902a25094a0258714961.webp?size=512",
					Desc = ' <font color="#52525b">•</font> Member Count : '
						.. tostring(Response.approximate_member_count)
						.. '\n <font color="#16a34a">•</font> Online Count : '
						.. tostring(Response.approximate_presence_count),
					Image = "https://cdn.discordapp.com/icons/"
						.. Response.guild.id
						.. "/"
						.. Response.guild.icon
						.. ".png?size=1024",
					ImageSize = 42,
				})

				tab:Button({
					Title = shared.TRANSLATION_FUNCTION and shared.TRANSLATION_FUNCTION("Update Discord Info")
						or "Update Discord Info",
					Image = "refresh-ccw",
					Callback = function()
						local UpdatedResponse = HttpService:JSONDecode(WindUI.Creator.Request({
							Url = DiscordAPI,
							Method = "GET",
						}).Body)
						if UpdatedResponse and UpdatedResponse.guild then
							DiscordInfo:SetDesc(
								' <font color="#52525b">•</font> Member Count : '
									.. tostring(UpdatedResponse.approximate_member_count)
									.. '\n <font color="#16a34a">•</font> Online Count : '
									.. tostring(UpdatedResponse.approximate_presence_count)
							)
						end
					end,
				})
			end
		else
			local ChannelID = "UCxzH512TVLFHTSme89LXyiA"
			local ChannelName = "PedrinTravasOFC"
			local ChannelPFP =
				"https://yt3.googleusercontent.com/L5q8RzOVaiD8VVpyZpbuiqoekSLic8Zg43tjH9tjiah0u91-DJIQR2HmAG6sCg6nVSwILMRi=s160-c-k-c0x00ffffff-no-rj"
			local ChannelBanner =
				"https://yt3.googleusercontent.com/mNqqWUAlCf1iZ75dunc6NRbidAbyL_n1P8YvOegyUjdHUe-uKZYvEDxxRtEoY9xW3mvOAfaH=w2276-fcrop64=1,00005a57ffffa5a8-k-c0xffffffff-no-nd-rj"

			task.spawn(function()
				local ok, result = pcall(function()
					return WindUI.Creator.Request({
						Url = "https://www.youtube.com/feeds/videos.xml?channel_id=" .. ChannelID,
						Method = "GET",
					})
				end)
				if ok and result and result.Body then
					local name = result.Body:match("<title>(.-)</title>")
					if name and name ~= "" then
						ChannelName = name
					end
				end
			end)

			tab:Paragraph({
				Title = ChannelName,
				Thumbnail = ChannelBanner,
				Desc = ' <font color="#ff0000">•</font> YouTube Channel'
					.. '\n <font color="#52525b">•</font> Click below to subscribe! 🔔',
				Image = ChannelPFP,
				ImageSize = 42,
			})

			tab:Button({
				Title = "🔔 Subscribe",
				Image = "youtube",
				Callback = function()
					setclipboard("https://www.youtube.com/channel/" .. ChannelID .. "?sub_confirmation=1")
					WindUIAdapter:Notify("YouTube", "Subscribe link copied! Open your browser 🔔", 3, true)
				end,
			})
		end

		local keybind = shared.VoidwareInkGame and "M" or "RightShift"
		local savedKey = UIPrefs:get("toggleKey")
		if type(savedKey) == "string" and pcall(function() return Enum.KeyCode[savedKey] end) and Enum.KeyCode[savedKey] then
			keybind = savedKey
		end
		local kbtext = shared.VoidwareCSInit and "Pedrin Hub Keybind" or "Voidware Keybind"
		tab:Keybind({
			Title = shared.TRANSLATION_FUNCTION and shared.TRANSLATION_FUNCTION(kbtext) or kbtext,
			Desc = shared.TRANSLATION_FUNCTION and shared.TRANSLATION_FUNCTION("Keybind to open ui")
				or "Keybind to open ui",
			Value = keybind,
			Callback = function(v)
				keybind = tostring(v)
				WindUI._win:SetToggleKey(Enum.KeyCode[v])
				UIPrefs:set("toggleKey", keybind)
			end,
		})

		pcall(function()
			WindUI._win:SetToggleKey(Enum.KeyCode[keybind])
		end)

		WindUI._win:OnClose(function()
			WindUIAdapter:Notify("Window Closed", `Press {tostring(keybind)} to open Voidware again`, 1.5, true)
		end)
	end,
	LoadSaving = function(self)
		assert(self._loaded, "[RuntimeLib]: Tried loading saving before being loaded.")

		--local SavingTab = self.Sections.Config:Tab({ Title = "Saving" })
		--local LoadingTab = self.Sections.Config:Tab({ Title = "Loading" })

		local ConfigTab = self.Sections.Config:Tab({ Title = "Config" })
		local HttpService = game:GetService("HttpService")
		local FileSystem = {
			_verify_path = function(self, path)
				local folderPath = path:match("(.+)/[^/]+$") or path:match("(.+)\\[^\\]+$")

				if folderPath then
					local folders = {}
					local currentPath = ""
					for folder in folderPath:gmatch("[^/\\]+") do
						table.insert(folders, folder)
					end

					for _, folder in ipairs(folders) do
						currentPath = currentPath .. (currentPath == "" and "" or "/") .. folder
						local suc, err = self:addFolder(currentPath)
						if not suc then
							return false, err
						end
					end
				end
				return true
			end,
			addFolder = function(self, name)
				if not isfolder(name) then
					local suc, err = pcall(makefolder, name)
					if not suc then
						warn(err)
					end
					return suc, err
				end
				return true, nil
			end,
			addFile = function(self, path, contents, ignoreIfExists)
				self:_verify_path(path)

				if isfile(path) and ignoreIfExists then
					return
				end

				local suc, err = pcall(writefile, path, contents)
				if not suc then
					warn("Failed to write file: " .. tostring(err))
					return false, err
				end
				return true, nil
			end,
			fetchFile = function(self, path)
				self:_verify_path(path)
				return isfile(path) and readfile(path)
			end,
			encodeTable = function(self, tbl)
				local suc, res = pcall(function()
					return HttpService:JSONEncode(tbl)
				end)
				if not suc then
					warn(res)
					return nil
				end
				return res
			end,
			decodeTable = function(self, str)
				local suc, res = pcall(function()
					return HttpService:JSONDecode(str)
				end)
				if not suc then
					warn(res)
					return nil
				end
				return res
			end,
		}

		FileSystem:addFolder("voidware_linoria")

		local default_metatable
		default_metatable = setmetatable({}, {
			__call = function()
				return default_metatable
			end,
			__index = function()
				return default_metatable
			end,
			__default_metatableindex = function()
				return default_metatable
			end,
		})

		local ConfigManager = setmetatable({
			__config = "default",
			__resolver = {
				_cache = {},
				_resolveKey = function(self, key: string)
					key = tostring(key)
					if self._cache[key] then
						return self._cache[key]
					end
					local res
					if key == "Colorpicker" then
						res = "ColorPicker"
					else
						res = key
					end
					self._cache[key] = res
					return res
				end,
				_resolveValue = function(self, key, tbl)
					local _type = self:_resolveKey(key.__type)
					if _type == "ColorPicker" then
						tbl.transparency = key.Transparency
						tbl.value = tostring(Color3.fromHSV(key.Hue, key.Sat, key.Vib):ToHex())
					elseif _type == "Slider" then
						tbl.value = key.Value.Default
					elseif _type == "Input" then
						tbl.text = key.Value
					elseif _type == "Dropdown" then
						if not key.Multi then
							tbl.value = key.Value
						end
					else
						tbl.value = key.Value
					end
				end,
			},
			__loader = {
				_return = setmetatable({}, {
					__call = function(self, res, info)
						return {
							res = res,
							info = info,
						}
					end,
				}),
				_load_object = function(self, obj, config)
					local suc, err = pcall(function()
						local key = config.__registry[obj.idx]
						if not key then
							return self._return(false, "key not found!")
						end
						if obj.type == "ColorPicker" then
							if key.__type ~= "Colorpicker" then
								return self._return(false, "type mismatch (" .. tostring(obj.type) .. ")")
							end
							key:Update(Color3.fromHex(obj.value), obj.transparency)
						elseif obj.type == "Dropdown" then
							if key.__type ~= "Dropdown" then
								return self._return(false, "type mismatch (" .. tostring(obj.type) .. ")")
							end
							if key.Multi then
								return self._return(false, "dropdown with [multi] enabled")
							end
							key:Refresh({ key.value })
						else
							if key.Set then
								key:Set(obj.value)
							elseif key.Select then
								key:Select(obj.value)
							else
								key.Value = obj.value
							end
						end
						return self._return(true, "")
					end)
					if not suc then
						warn(
							"[_load_object]: Failure for "
								.. tostring(
									obj ~= nil and type(obj) == "table" and tostring(obj.idx) or "[invalid obj format]"
								)
								.. ": "
								.. tostring(err)
						)
					else
						if not err.res then
							warn("[_load_object]: Failure for " .. tostring(obj.idx) .. ": " .. tostring(err.err))
						end
					end
				end,
				load = function(self, data, config)
					for _, v in pairs(data) do
						task.spawn(function()
							self:_load_object(v, config)
						end)
					end
				end,
			},
		}, {
			__call = function(self)
				return self
			end,
			__index = function(self, key)
				if key == "CreateConfig" then
					return function(self, name)
						self._main_path = "voidware_linoria/" .. tostring(name)
						self._file_path = self._main_path .. "/settings/" .. tostring(name) .. ".json"
						FileSystem:addFolder(self._main_path)
						FileSystem:addFolder(self._main_path .. "/themes")
						FileSystem:addFolder(self._main_path .. "/settings")
						FileSystem:addFile(self._main_path .. "/settings/autoload.txt", tostring(name))
						FileSystem:addFile(self._file_path, FileSystem:encodeTable({ objects = {} }), true)
						self.__config = setmetatable({
							__main = self,
							__registry = {},
							__loader = self.__loader,
							__resolver = self.__resolver,
							__current_data = { objects = {} },
							Save = function(self)
								for i, v in pairs(self.__current_data.objects) do
									local reg = self.__registry[v.idx]
									if not reg then
										warn(
											"[__current_data]: Data table found for "
												.. tostring(v.idx)
												.. " but not in the registry???"
										)
										table.remove(self.__current_data.objects, i)
										continue
									end
									self.__resolver:_resolveValue(reg, v)
								end
								FileSystem:addFile(self._file_path, FileSystem:encodeTable(self.__current_data))
							end,
							Load = function(self)
								local file = FileSystem:fetchFile(self._file_path)
								if not file then
									warn("no config file found!")
									return
								end
								local data = FileSystem:decodeTable(file)
								if not data then
									warn("error fetching the data!")
									return
								end
								self.__loader:load(data.objects, self)
							end,
							Register = function(self, index, key)
								assert(
									not self.__registry[index],
									"[__config:Register]: Key with index " .. tostring(index) .. " already exists!"
								)
								self.__registry[index] = key
								local forIndex = {
									idx = index,
									type = self.__resolver:_resolveKey(key.__type),
								}
								self.__resolver:_resolveValue(key, forIndex)
								table.insert(self.__current_data.objects, forIndex)
							end,
						}, {
							__tostring = "__config",
							__index = function(self, key)
								warn("Unknown key given to __config: " .. tostring(key) .. "! Returning default val.")
								return default_metatable
							end,
						})
						return self.__config
					end
				else
					warn("Unknown key given to ConfigManager: " .. tostring(key) .. "! Returning default val.")
					return self
				end
			end,
		})
		ConfigManager = WindUI._win.ConfigManager
		local config = ConfigManager:CreateConfig("default")
		WindUI._config = config

		ConfigTab:Button({
			Title = "Save",
			Desc = "Saves elements to config",
			Callback = function()
				config:Save()
			end,
		})

		ConfigTab:Button({
			Title = "Load",
			Desc = "Loads elements from config",
			Callback = function()
				config:Load()
			end,
		})

		-- Off by default: a saved config re-enables whatever was on, so saving behind the user's back would surprise them.
		-- shortcut: a 30 s timer instead of hooking every element's callback; change it if 30 s of lost changes matters.
		WindUIAdapter._autoSave = UIPrefs:get("autoSave") == true
		ConfigTab:Toggle({
			Title = "Auto-save settings",
			Desc = "Saves your toggles and sliders every 30 seconds and when the window closes",
			Value = WindUIAdapter._autoSave,
			Callback = function(on)
				WindUIAdapter._autoSave = on
				UIPrefs:set("autoSave", on)
			end,
		})
		task.spawn(function()
			while not WindUIAdapter.Unloaded do
				task.wait(30)
				if WindUIAdapter._autoSave and not WindUIAdapter.Unloaded then
					pcall(function()
						config:Save()
					end)
				end
			end
		end)

		config:Load()

		--[[local fileNameInput = ""
        SavingTab:Input({
            Title = "Write File Name",
            PlaceholderText = "Enter file name",
            Callback = function(text)
                fileNameInput = text
            end
        })

        SavingTab:Button({
            Title = "Save File",
            Callback = function()
                if fileNameInput ~= "" then
                    SaveFile(fileNameInput, { Transparent = WindUI:GetTransparency(), Theme = WindUI:GetCurrentTheme() })
                end
            end
        })

        local filesDropdown
        local files = ListFiles()

        filesDropdown = LoadingTab:Dropdown({
            Title = "Select File",
            Multi = false,
            AllowNone = true,
            Values = files,
            Callback = function(selectedFile)
                fileNameInput = selectedFile
            end
        })

        LoadingTab:Button({
            Title = "Load File",
            Callback = function()
                if fileNameInput ~= "" then
                    local data = LoadFile(fileNameInput)
                    if data then
                        WindUI:Notify({
                            Title = "File Loaded",
                            Content = "Loaded data: " .. HttpService:JSONEncode(data),
                            Duration = 5,
                        })
                        if data.Transparent then 
                            WindUI._win:ToggleTransparency(data.Transparent)
                            ToggleTransparency:SetValue(data.Transparent)
                        end
                        if data.Theme then WindUI:SetTheme(data.Theme) end
                    end
                end
            end
        })

        LoadingTab:Button({
            Title = "Overwrite File",
            Callback = function()
                if fileNameInput ~= "" then
                    SaveFile(fileNameInput, { Transparent = WindUI:GetTransparency(), Theme = WindUI:GetCurrentTheme() })
                end
            end
        })

        LoadingTab:Button({
            Title = "Refresh List",
            Callback = function()
                filesDropdown:Refresh(ListFiles())
            end
        })--]]
	end,
	LoadThemes = function(self)
		local ThemesTab = self.Sections.Config:Tab({ Title = "Theme", Icon = "app-window-mac" })
		local themeValues = {}
		for name, _ in pairs(WindUI:GetThemes()) do
			table.insert(themeValues, name)
		end

		local themeDropdown = ThemesTab:Dropdown({
			Title = "Select Theme",
			Multi = false,
			AllowNone = false,
			Value = nil,
			Values = themeValues,
			Callback = function(theme)
				WindUI:SetTheme(theme)
				UIPrefs:set("theme", theme)
			end,
		})
		local savedTheme = UIPrefs:get("theme")
		if type(savedTheme) == "string" and WindUI:GetThemes()[savedTheme] then
			pcall(function()
				WindUI:SetTheme(savedTheme)
			end)
		elseif shared.VoidwareForsaken then
			pcall(function()
				WindUI:SetTheme("Red")
			end)
		elseif shared.VoidwareCSInit then
			pcall(function()
				WindUI:SetTheme("PhantomStorm")
			end)
		elseif shared.VoidwareMurderMystery2 then
			pcall(function()
				WindUI:SetTheme(WindUI:GetThemes().Indigo and "Indigo" or "Dark")
			end)
		elseif shared.VoidwareJujutsuShenanigans then
			pcall(function()
				WindUI:SetTheme(WindUI:GetThemes().Violet and "Violet" or "Dark")
			end)
		elseif shared.VoidwareAnimePixelLegends then
			pcall(function()
				WindUI:SetTheme(WindUI:GetThemes().Violet and "Violet" or "Dark")
			end)
		else
			pcall(function()
				WindUI:SetTheme(WindUI:GetThemes().Christmas and "Christmas" or "Easter")
			end)
		end
		themeDropdown:Select(WindUI:GetCurrentTheme())

		local ToggleTransparency = ThemesTab:Toggle({
			Title = "Toggle Window Transparency",
			Callback = function(e)
				WindUI._win:ToggleTransparency(e)
				UIPrefs:set("transparent", e)
			end,
			Value = WindUI:GetTransparency(),
		})
		if type(UIPrefs:get("transparent")) == "boolean" and UIPrefs:get("transparent") ~= WindUI:GetTransparency() then
			pcall(function()
				WindUI._win:ToggleTransparency(UIPrefs:get("transparent"))
				ToggleTransparency:Set(UIPrefs:get("transparent"))
			end)
		end

		local currentThemeName = WindUI:GetCurrentTheme()
		local themes = WindUI:GetThemes()

		local ThemeAccent = themes[currentThemeName].Accent
		local ThemeOutline = themes[currentThemeName].Outline
		local ThemeText = themes[currentThemeName].Text
		local ThemePlaceholderText = themes[currentThemeName].Placeholder

		function updateTheme()
			WindUI:AddTheme({
				Name = currentThemeName,
				Accent = ThemeAccent,
				Outline = ThemeOutline,
				Text = ThemeText,
				Placeholder = ThemePlaceholderText,
			})
			WindUI:SetTheme(currentThemeName)
		end

		local CreateInput = ThemesTab:Input({
			Title = "Theme Name",
			Value = currentThemeName,
			Callback = function(name)
				currentThemeName = name
			end,
		})

		ThemesTab:Colorpicker({
			Title = "Background Color",
			Default = ThemeAccent,
			Callback = function(color)
				ThemeAccent = color:ToHex()
			end,
		})

		ThemesTab:Colorpicker({
			Title = "Outline Color",
			Default = ThemeOutline,
			Callback = function(color)
				ThemeOutline = color:ToHex()
			end,
		})

		ThemesTab:Colorpicker({
			Title = "Text Color",
			Default = ThemeText,
			Callback = function(color)
				ThemeText = color:ToHex()
			end,
		})

		ThemesTab:Colorpicker({
			Title = "Placeholder Text Color",
			Default = ThemePlaceholderText,
			Callback = function(color)
				ThemePlaceholderText = color:ToHex()
			end,
		})

		ThemesTab:Button({
			Title = "Update Theme",
			Callback = function()
				updateTheme()
			end,
		})
	end,
	RegisterSavingObject = function(self, index, obj)
		task.spawn(function()
			repeat
				task.wait()
			until WindUI._config ~= nil or WindUI.Unloaded
			WindUI._config:Register(index, obj)
		end)
	end,
}

WindUIAdapter.RuntimeLib = RuntimeLib

local UserInputService = game:GetService("UserInputService")
local ismobile = UserInputService.TouchEnabled
	and not UserInputService.KeyboardEnabled
	and not UserInputService.MouseEnabled

local isDelta = timedFunction(
	function()
		return string.find(string.lower(tostring(identifyexecutor())), "delta")
	end,
	5,
	function(suc, err)
		return suc and err
	end
)
-- Wind extras (favourites, theme gallery, slider steppers, folding sidebar, Quick Bar). Runs once the window exists.
local function loadWindExtras()
	-- Wind UI extras: a star on every toggle plus a Favorites tab that mirrors the starred ones.
	-- Loaded after the window exists (Helper.lua, or by hand while testing). Safe to run twice: the old copy is torn down.
	local HttpService = game:GetService("HttpService")
	local WindUI = shared.WindUI
	local window = WindUI and WindUI._win
	if not window then
		return
	end
	if shared.VoidwareWindExtras then
		pcall(shared.VoidwareWindExtras.Unload)
	end

	local FILE = "VoidwareFavorites.json"
	local KEY = tostring(game.GameId)
	local ON, OFF = Color3.fromRGB(255, 206, 84), Color3.fromRGB(130, 130, 130)

	local saved = {}
	pcall(function()
		saved = HttpService:JSONDecode(readfile(FILE))
	end)
	local favorites = type(saved[KEY]) == "table" and saved[KEY] or {} -- ordered list of toggle titles
	local function save()
		saved[KEY] = favorites
		pcall(writefile, FILE, HttpService:JSONEncode(saved))
	end

	-- Some Wind elements (Paragraph) leave their frame behind on :Destroy(), so the frame goes too.
	local function remove(element)
		pcall(element.Destroy, element)
		pcall(function()
			element.ElementFrame:Destroy()
		end)
	end

	local function isFavorite(title)
		return table.find(favorites, title) ~= nil
	end

	local Extras = { Alive = true }
	local stars = {} -- toggle -> star button
	local mirrors = {} -- toggle title -> mirror toggle in the Favorites tab
	Extras.Mirrors = mirrors
	local favoritesTab, themeTab
	local rebuild

	local function paint(toggle)
		local star = stars[toggle]
		if star then
			star.TextColor3 = isFavorite(toggle.Title) and ON or OFF
			star.Text = isFavorite(toggle.Title) and "★" or "☆"
		end
	end

	local toggles = {} -- title -> toggle that owns the real setting (first one found wins)

	local function addStar(toggle)
		if stars[toggle] or not (toggle.ToggleFrame and toggle.ToggleFrame.UIElements.Main) then
			return
		end
		local old = toggle.ToggleFrame.UIElements.Main:FindFirstChild("VWFavorite")
		if old then
			old:Destroy()
		end
		local star = Instance.new("TextButton")
		star.Name = "VWFavorite"
		star.BackgroundTransparency = 1
		star.AnchorPoint = Vector2.new(1, 0.5)
		star.Position = UDim2.new(1, -52, 0.5, 0)
		star.Size = UDim2.fromOffset(24, 24)
		star.Font = Enum.Font.SourceSansBold
		star.TextSize = 20
		star.ZIndex = 5
		star.Parent = toggle.ToggleFrame.UIElements.Main
		stars[toggle] = star
		toggles[toggle.Title] = toggles[toggle.Title] or toggle
		paint(toggle)
		star.MouseButton1Click:Connect(function()
			local at = table.find(favorites, toggle.Title)
			if at then
				table.remove(favorites, at)
			else
				table.insert(favorites, toggle.Title)
			end
			save()
			for other in pairs(stars) do
				if other.Title == toggle.Title then
					paint(other)
				end
			end
			rebuild()
		end)
	end


	-- Slider steppers: a - and + button for fine adjustment without dragging.
	local function addSteppers(slider)
		local container = slider.UIElements and slider.UIElements.SliderContainer
		if not container or not container.Parent then
			return
		end
		local row = container.Parent
		if row:FindFirstChild("VWStepper") then
			return
		end
		container.Size = UDim2.new(0, 96, 0, 0)
		container.Position = UDim2.new(1, -50, 0.5, 0)
		local function button(text, offset, direction)
			local b = Instance.new("TextButton")
			b.Name = "VWStepper"
			b.AutoButtonColor = false
			b.AnchorPoint = Vector2.new(1, 0.5)
			b.Position = UDim2.new(1, offset, 0.5, 0)
			b.Size = UDim2.fromOffset(20, 20)
			b.BackgroundColor3 = Color3.new(1, 1, 1)
			b.BackgroundTransparency = 0.88
			b.Font = Enum.Font.GothamBold
			b.TextSize = 15
			b.TextColor3 = Color3.fromRGB(235, 235, 245)
			b.Text = text
			b.ZIndex = 5
			b.Parent = row
			Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
			b.MouseButton1Click:Connect(function()
				local range = slider.Value
				local step = tonumber(slider.Step) or 1
				local now = tonumber(range.Default) or range.Min
				slider:Set(math.clamp(now + direction * step, range.Min, range.Max))
			end)
		end
		button("-", -26, -1)
		button("+", -2, 1)
	end

	local function scan(elements)
		for _, element in pairs(elements or {}) do
			if element.__type == "Toggle" and element.Title and not element._vwMirror then
				addStar(element)
			elseif element.__type == "Slider" then
				pcall(addSteppers, element)
			end
			if element.Elements then
				scan(element.Elements)
			end
		end
	end

	function rebuild()
		if not favoritesTab then
			return
		end
		for _, mirror in pairs(mirrors) do
			remove(mirror)
		end
		table.clear(mirrors)
		local any = false
		for _, title in ipairs(favorites) do
			local source = toggles[title]
			if source then
				any = true
				local mirror
				mirror = favoritesTab:Toggle({
					Title = title,
					Value = source.Value,
					Callback = function(value)
						if source.Value ~= value then
							source:Set(value)
						end
					end,
				})
				mirror._vwMirror = true
				mirrors[title] = mirror
			end
		end
		if not any then
			mirrors["\0empty"] = favoritesTab:Paragraph({
				Title = "Nothing starred yet",
				Desc = "Press the star next to a toggle in any tab to pin it here.",
			})
		end
	end

	-- Keep the mirror in step when the real toggle changes (config load, keybind, game events).
	local function follow(toggle)
		if toggle._vwSet then
			return
		end
		toggle._vwSet = toggle.Set
		toggle.Set = function(self, value, ...)
			toggle._vwSet(self, value, ...)
			local current = shared.VoidwareWindExtras -- looked up live so a reloaded copy of this file takes over
			local mirror = current and current.Mirrors[self.Title]
			if mirror and mirror.Value ~= value then
				mirror:Set(value)
			end
		end
	end

	local function scanAll()
		for _, tab in pairs(window.TabModule.Tabs) do
			if tab ~= favoritesTab and tab ~= themeTab then
				scan(tab.Elements)
			end
		end
		for _, toggle in pairs(toggles) do
			follow(toggle)
		end
	end

	-- Theme gallery -----------------------------------------------------------------------------------------------------
	-- name|accent colours (same list Rise uses). Each becomes a Wind theme with a gradient window background.
	local THEME_DATA = [[
	Aubergine|aa076b,61045f
	Aqua|b9faff,4fc7c8
	Banana|fdecb1,ffffff
	Blend|47fda0,4794fd
	Blossom|7396a5,a5b0cd
	Bubblegum|f391d8,98a5f3
	Candy Cane|ff4d4d,ffb3b3
	Cherry|dc87b5,ebaad2
	Christmas|ff4040,ffffff,40ff40
	Coral|f4a896,348597
	Digital Horizon|5fc3e4,e55d87
	Gothic|6c6a6a,c4bebe
	Halogen|ff416c,ff4b2b
	Lime Water|12fff7,b3ffab
	Lush|a8e063,56ab2f
	Magic|4a00e0,8e2de2
	Orange Juice|fc4a1a,f7b733
	Pastel|f39bb2,cfc4f3
	Pumpkin|f1a662,ffd8a9,e38b2a
	Purple|524391,755fcf
	Neon Blue|00ffff,0096ff
	Neon Green|39ff14,00ff7f
	Neon Orange|ff4500,ff8c00
	Neon Yellow|ffff00,ffd700
	Cyberpunk|ff00ff,00ffff
	Synthwave|ff0080,8000ff
	Outrun|ff0080,ff8000
	Matrix|00ff00,008000
	Aurora|00ff7f,8a2be2
	Sunset|ff4500,ff1493
	Ocean|00bfff,1e50c8
	Desert|ff8c00,ffd700
	Forest|46b446,148c14
	Volcano|ff4500,a01414
	Ice|00bfff,ffffff
	Metal|b4b4b4,787878
	Gold|ffd700,ffa500
	Emerald|00ff7f,14963c
	Ruby|ff3232,a01414
	Sapphire|3c5aff,2828b4
	Amethyst|a050f0,6428b4
	Spectrum|ff0000,ffff00,00ff00,00ffff,0000ff,ff00ff
	Grayscale|505050,b4b4b4,ffffff
	Sepia|a05c28,cd853f
	Retro|ff1493,ffd700,00ffff
	Royal|8a2be2,ffd700]]

	local function shade(color, value, cap)
		local h, s = color:ToHSV()
		return Color3.fromHSV(h, math.min(s, cap or 0.8), value)
	end

	local galleryThemes = {}
	for line in THEME_DATA:gmatch("[^\n]+") do
		local name, colors = line:match("^%s*([^|]+)|(.+)$")
		local list = {}
		for hex in colors:gmatch("%x+") do
			table.insert(list, Color3.fromHex(hex))
		end
		local first, last = list[1], list[#list]
		local text = Color3.fromRGB(242, 244, 250)
		WindUI:AddTheme({
			Name = "VW " .. name, -- prefixed so Wind's own Christmas, Ocean, Aurora... stay as they are
			Accent = first,
			Button = first,
			Dialog = shade(first, 0.2, 0.9),
			Outline = last,
			Text = text,
			Placeholder = text:Lerp(shade(first, 0.5, 0.3), 0.6),
			Icon = first:Lerp(Color3.new(1, 1, 1), 0.45),
			Background = WindUI:Gradient({
				["0"] = { Color = shade(first, 0.3, 0.9), Transparency = 0 },
				["100"] = { Color = shade(last, 0.14, 0.9), Transparency = 0 },
			}, { Rotation = 135 }),
		})
		table.insert(galleryThemes, { Name = name, Key = "VW " .. name, Colors = list })
	end
	table.sort(galleryThemes, function(a, b)
		return a.Name < b.Name
	end)

	for _, tab in pairs(window.TabModule.Tabs) do
		if tab.Title == "Themes" then
			themeTab = tab
			break
		end
	end
	themeTab = themeTab or window:Tab({ Title = "Themes", Icon = "palette" })
	local gallery
	local function buildGallery()
		if gallery then
			gallery:Destroy()
		end
		local parent = themeTab.UIElements.ContainerFrame
		local stale = parent:FindFirstChild("VWThemeGallery")
		if stale then
			stale:Destroy()
		end
		gallery = Instance.new("Frame")
		gallery.Name = "VWThemeGallery"
		gallery.BackgroundTransparency = 1
		gallery.Size = UDim2.new(1, 0, 0, 0)
		gallery.AutomaticSize = Enum.AutomaticSize.Y
		gallery.Parent = parent
		local grid = Instance.new("UIGridLayout")
		grid.CellSize = UDim2.new(0.5, -6, 0, 44)
		grid.CellPadding = UDim2.fromOffset(8, 8)
		grid.SortOrder = Enum.SortOrder.LayoutOrder
		grid.Parent = gallery
		local current = WindUI:GetCurrentTheme()
		local cards = {}
		for index, theme in ipairs(galleryThemes) do
			local card = Instance.new("TextButton")
			card.Name = theme.Name
			card.LayoutOrder = index
			card.AutoButtonColor = false
			card.Text = ""
			card.BackgroundColor3 = Color3.new(1, 1, 1)
			card.Parent = gallery
			Instance.new("UICorner", card).CornerRadius = UDim.new(0, 10)
			local fill = Instance.new("UIGradient", card)
			local keys = {}
			for step, color in ipairs(theme.Colors) do
				table.insert(keys, ColorSequenceKeypoint.new((step - 1) / math.max(#theme.Colors - 1, 1), shade(color, 0.55, 1)))
			end
			if #keys < 2 then
				table.insert(keys, keys[1])
			end
			fill.Color = ColorSequence.new(keys)
			fill.Rotation = 20
			local ring = Instance.new("UIStroke", card)
			ring.Thickness = 2
			ring.Color = Color3.new(1, 1, 1)
			ring.Transparency = theme.Key == current and 0 or 1
			cards[theme.Key] = ring
			local label = Instance.new("TextLabel")
			label.BackgroundTransparency = 1
			label.Size = UDim2.new(1, -16, 1, 0)
			label.Position = UDim2.fromOffset(12, 0)
			label.Font = Enum.Font.GothamMedium
			label.TextSize = 15
			label.TextXAlignment = Enum.TextXAlignment.Left
			label.TextColor3 = Color3.new(1, 1, 1)
			label.Text = theme.Name
			label.Parent = card
			local shadow = Instance.new("UIStroke", label)
			shadow.Thickness = 1
			shadow.Transparency = 0.6
			card.MouseButton1Click:Connect(function()
				WindUI:SetTheme(theme.Key)
				pcall(function()
					saved.theme = theme.Key
					save()
				end)
				for name, stroke in pairs(cards) do
					stroke.Transparency = name == theme.Key and 0 or 1
				end
			end)
		end
	end
	buildGallery()
	if type(saved.theme) == "string" and WindUI:GetThemes()[saved.theme] then
		pcall(WindUI.SetTheme, WindUI, saved.theme)
	end

	-- Wind's Tab:Destroy leaves a dead sidebar entry behind, so a reload reuses the tab it made the first time.
	for _, tab in pairs(window.TabModule.Tabs) do
		if tab.Title == "Favorites" then
			favoritesTab = tab
			break
		end
	end
	favoritesTab = favoritesTab or window:Tab({ Title = "Favorites", Icon = "star" })
	scanAll()
	rebuild()

	task.spawn(function()
		while Extras.Alive and not window.Destroyed do
			task.wait(3)
			local before = 0
			for _ in pairs(toggles) do
				before += 1
			end
			scanAll()
			local after = 0
			for _ in pairs(toggles) do
				after += 1
			end
			if after ~= before then
				rebuild()
			end
		end
	end)

	-- Icons-only sidebar ---------------------------------------------------------------------------------------------------
	-- A topbar button folds the sidebar to its icons and back. The choice is remembered.
	local collapseState = { hidden = {} }
	local function sidebarParts()
		local first = window.TabModule.Tabs[1]
		local title = first and first.Title
		if not title then
			return
		end
		local root = (gethui and gethui()) or game:GetService("CoreGui")
		for _, label in ipairs(root:GetDescendants()) do
			if label:IsA("TextLabel") and label.Text == title and label.AbsoluteSize.X > 0 then
				local side = label.Parent.Parent.Parent.Parent.Parent -- label > row > button > tab list > scroller > sidebar
				return side, side.Parent
			end
		end
	end

	local function setCollapsed(on)
		local ok, side, main = pcall(sidebarParts)
		if not ok or not side then
			return
		end
		local content
		for _, child in ipairs(main:GetChildren()) do
			if child:IsA("Frame") and child.Size.X.Scale == 1 and child.Size.X.Offset < 0 and child ~= side then
				content = child
			end
		end
		local width = on and 64 or 200
		side.Size = UDim2.new(0, width, side.Size.Y.Scale, side.Size.Y.Offset)
		if content then
			content.Size = UDim2.new(1, -width, content.Size.Y.Scale, content.Size.Y.Offset)
		end
		local parts = side:GetDescendants()
		for _, child in ipairs(main:GetChildren()) do
			if child:IsA("TextButton") then -- the profile card in the bottom corner
				child.Size = UDim2.new(0, on and 50 or 193, child.Size.Y.Scale, child.Size.Y.Offset)
				for _, inner in ipairs(child:GetDescendants()) do
					table.insert(parts, inner)
				end
			end
		end
		for _, item in ipairs(parts) do
			if item:IsA("TextLabel") or item:IsA("TextBox") then
				if on then
					if item.Visible then
						collapseState.hidden[item] = true
						item.Visible = false
					end
				elseif collapseState.hidden[item] then
					item.Visible = true
				end
			end
		end
		if not on then
			table.clear(collapseState.hidden)
		end
		-- Wind only re-wraps long titles when the window itself resizes, so give it a one-pixel-wide nudge.
		local win = main.Parent
		if win and win:IsA("Frame") then
			local size = win.Size
			win.Size = size + UDim2.fromOffset(2, 0)
			task.delay(0.05, function()
				win.Size = size
			end)
		end
		saved.collapsed = on
		save()
		collapseState.on = on
	end
	for index, button in pairs(window.TopBarButtons or {}) do -- a reload must not stack a second button
		if button.Name == "VWCollapse" then
			pcall(button.Object.Destroy, button.Object)
			window.TopBarButtons[index] = nil
		end
	end
	pcall(function()
		window:CreateTopbarButton("VWCollapse", "panel-left", function()
			setCollapsed(not collapseState.on)
		end, 990)
	end)
	if saved.collapsed then
		task.delay(0.5, setCollapsed, true)
	end

	-- Settings: Quick Bar on/off and menu size (the size slider is what makes the menu usable on phones) -----------------------
	local controls = {}
	table.insert(controls, themeTab:Toggle({
		Title = "Quick Bar",
		Desc = "Small pill with the active features while the menu is closed. Tap it to reopen.",
		Value = saved.quickBarOff ~= true,
		Callback = function(on)
			saved.quickBarOff = not on
			save()
		end,
	}))
	table.insert(controls, themeTab:Slider({
		Title = "Menu size",
		Desc = "Scales the whole window.",
		Value = { Min = 60, Max = 140, Default = math.floor((tonumber(saved.menuScale) or 1) * 100 + 0.5) },
		Step = 5,
		Callback = function(value)
			saved.menuScale = value / 100
			save()
			pcall(window.SetUIScale, window, value / 100)
		end,
	}))
	if saved.menuScale then
		pcall(window.SetUIScale, window, tonumber(saved.menuScale))
	end

	-- Quick Bar ---------------------------------------------------------------------------------------------------------
	-- A small pill that stays on screen while the menu is closed: status dot, what is switched on, tap to reopen.
	local container = (gethui and gethui()) or game:GetService("CoreGui")
	local UserInputService = game:GetService("UserInputService")
	local stale = container:FindFirstChild("VWQuickBar")
	if stale then
		stale:Destroy()
	end
	local barGui = Instance.new("ScreenGui")
	barGui.Name = "VWQuickBar"
	barGui.ResetOnSpawn = false
	barGui.DisplayOrder = 6
	barGui.Parent = container

	local TweenService = game:GetService("TweenService")
	local ACCENT = Color3.fromRGB(150, 110, 255)
	local TEXT_MAIN = Color3.fromRGB(238, 238, 246)
	local TEXT_LINK = Color3.fromRGB(178, 152, 255)
	local TEXT_MUTED = Color3.fromRGB(140, 140, 158)
	local GREEN = Color3.fromRGB(80, 220, 120)
	local BG = Color3.fromRGB(14, 14, 20)
	local MAX_ROWS, ROW_H = 8, 24

	local function qbLabel(parent, props)
		local l = Instance.new("TextLabel")
		l.BackgroundTransparency = 1
		l.Font = Enum.Font.GothamMedium
		l.TextSize = 13
		l.TextColor3 = TEXT_MAIN
		l.TextXAlignment = Enum.TextXAlignment.Left
		l.TextTruncate = Enum.TextTruncate.AtEnd
		for k, v in pairs(props) do
			l[k] = v
		end
		l.Parent = parent
		return l
	end

	-- collapsed: brand, game and how many modules are on. tap: the list opens below it.
	local bar = Instance.new("TextButton")
	bar.AutoButtonColor = false
	bar.Text = ""
	bar.AnchorPoint = Vector2.new(0.5, 0)
	bar.Size = UDim2.fromOffset(236, 38)
	local place = saved.quickbar
	bar.Position = type(place) == "table" and UDim2.new(place[1], place[2], place[3], place[4]) or UDim2.new(0.5, 0, 0, 10)
	bar.BackgroundColor3 = BG
	bar.BackgroundTransparency = 0.08
	bar.Visible = false
	bar.Parent = barGui
	Instance.new("UICorner", bar).CornerRadius = UDim.new(1, 0)
	local barStroke = Instance.new("UIStroke", bar)
	barStroke.Thickness = 1
	barStroke.Color = ACCENT
	barStroke.Transparency = 0.55
	-- smaller on phones so the pill never crowds the top edge
	Instance.new("UIScale", bar).Scale = (UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled) and 0.85 or 1

	local dot = Instance.new("Frame")
	dot.AnchorPoint = Vector2.new(0, 0.5)
	dot.Position = UDim2.new(0, 16, 0.5, 0)
	dot.Size = UDim2.fromOffset(8, 8)
	dot.BackgroundColor3 = Color3.fromRGB(90, 90, 100)
	dot.Parent = bar
	Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)

	qbLabel(bar, { Position = UDim2.fromOffset(32, 0), Size = UDim2.fromOffset(64, 38), Text = "Voidware", Font = Enum.Font.GothamBold, TextSize = 14 })
	local gameLabel = qbLabel(bar, { Position = UDim2.fromOffset(100, 0), Size = UDim2.new(1, -170, 1, 0), Text = "", TextSize = 12, TextColor3 = TEXT_MUTED })
	local count = qbLabel(bar, { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -30, 0.5, 0), Size = UDim2.fromOffset(44, 20), Text = "idle", TextSize = 12, TextColor3 = TEXT_MUTED, TextXAlignment = Enum.TextXAlignment.Right })
	local chevron = qbLabel(bar, { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0), Size = UDim2.fromOffset(12, 20), Text = "v", TextSize = 11, TextColor3 = TEXT_MUTED, TextXAlignment = Enum.TextXAlignment.Center })

	task.spawn(function()
		local ok, info = pcall(game:GetService("MarketplaceService").GetProductInfo, game:GetService("MarketplaceService"), game.PlaceId)
		if ok and info and info.Name then
			gameLabel.Text = (info.Name:gsub("%b[]", ""):gsub("^%s+", ""):gsub("%s+$", ""))
		end
	end)

	-- the list
	local panel = Instance.new("Frame")
	panel.Active = true -- sinks taps so the bar underneath does not collapse it
	panel.AnchorPoint = Vector2.new(0.5, 0)
	panel.Position = UDim2.new(0.5, 0, 1, 8)
	panel.Size = UDim2.fromOffset(268, 0)
	panel.BackgroundColor3 = BG
	panel.BackgroundTransparency = 0.06
	panel.ClipsDescendants = true
	panel.Visible = false
	panel.Parent = bar
	Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 16)
	local panelStroke = Instance.new("UIStroke", panel)
	panelStroke.Thickness = 1
	panelStroke.Color = Color3.new(1, 1, 1)
	panelStroke.Transparency = 0.9

	local rows = {}
	for i = 1, MAX_ROWS + 1 do
		local row = Instance.new("Frame")
		row.BackgroundTransparency = 1
		row.Position = UDim2.fromOffset(0, 10 + (i - 1) * ROW_H)
		row.Size = UDim2.new(1, 0, 0, ROW_H)
		row.Visible = false
		row.Parent = panel
		local d = Instance.new("Frame")
		d.AnchorPoint = Vector2.new(0, 0.5)
		d.Position = UDim2.new(0, 18, 0.5, 0)
		d.Size = UDim2.fromOffset(6, 6)
		d.BackgroundColor3 = GREEN
		d.Parent = row
		Instance.new("UICorner", d).CornerRadius = UDim.new(1, 0)
		rows[i] = { row = row, dot = d, text = qbLabel(row, { Position = UDim2.fromOffset(34, 0), Size = UDim2.new(1, -50, 1, 0), Text = "" }) }
	end

	local footer = Instance.new("Frame")
	footer.AnchorPoint = Vector2.new(0, 1)
	footer.Position = UDim2.new(0, 0, 1, 0)
	footer.Size = UDim2.new(1, 0, 0, 46)
	footer.BackgroundTransparency = 1
	footer.Parent = panel
	local rule = Instance.new("Frame")
	rule.Size = UDim2.new(1, -32, 0, 1)
	rule.Position = UDim2.fromOffset(16, 0)
	rule.BackgroundColor3 = Color3.new(1, 1, 1)
	rule.BackgroundTransparency = 0.92
	rule.BorderSizePixel = 0
	rule.Parent = footer
	qbLabel(footer, { Position = UDim2.fromOffset(18, 1), Size = UDim2.new(1, -120, 1, -1), Text = "discord.gg/voidware", TextSize = 12, TextColor3 = TEXT_LINK })
	local openBtn = Instance.new("TextButton")
	openBtn.AutoButtonColor = false
	openBtn.AnchorPoint = Vector2.new(1, 0.5)
	openBtn.Position = UDim2.new(1, -12, 0.5, 1)
	openBtn.Size = UDim2.fromOffset(88, 28)
	openBtn.BackgroundColor3 = ACCENT
	openBtn.BackgroundTransparency = 0.15
	openBtn.Font = Enum.Font.GothamBold
	openBtn.TextSize = 12
	openBtn.TextColor3 = Color3.new(1, 1, 1)
	openBtn.Text = "Open menu"
	openBtn.Parent = footer
	Instance.new("UICorner", openBtn).CornerRadius = UDim.new(0, 10)
	openBtn.MouseEnter:Connect(function()
		TweenService:Create(openBtn, TweenInfo.new(0.15), { BackgroundTransparency = 0 }):Play()
	end)
	openBtn.MouseLeave:Connect(function()
		TweenService:Create(openBtn, TweenInfo.new(0.15), { BackgroundTransparency = 0.15 }):Play()
	end)

	local expanded = false
	local panelH = 0
	local function setExpanded(on)
		expanded = on
		chevron.Text = on and "^" or "v"
		if on then
			panel.Visible = true
		end
		TweenService:Create(panel, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Size = UDim2.fromOffset(268, on and panelH or 0) }):Play()
		if not on then
			task.delay(0.32, function()
				if not expanded then
					panel.Visible = false
				end
			end)
		end
	end
	openBtn.Activated:Connect(function()
		setExpanded(false)
		window:Open()
	end)

	-- Tap opens the menu, dragging moves the bar (and remembers where it was left).
	do
		local startInput, startPos, moved
		bar.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				startInput, startPos, moved = input, bar.Position, false
			end
		end)
		UserInputService.InputChanged:Connect(function(input)
			if startInput and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
				local delta = input.Position - startInput.Position
				if delta.Magnitude > 6 then
					moved = true
				end
				if moved then
					bar.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
				end
			end
		end)
		UserInputService.InputEnded:Connect(function(input)
			if input == startInput then
				startInput = nil
				if moved then
					local p = bar.Position
					saved.quickbar = { p.X.Scale, p.X.Offset, p.Y.Scale, p.Y.Offset }
					save()
				else
					setExpanded(not expanded)
				end
			end
		end)
	end

	task.spawn(function()
		local dotOn, lastKey
		while barGui.Parent and not window.Destroyed do
			local names = {}
			for _, toggle in pairs(toggles) do
				if toggle.Value == true then
					table.insert(names, toggle.Title)
				end
			end
			table.sort(names)
			local visible = window.Closed == true and saved.quickBarOff ~= true
			bar.Visible = visible
			if not visible and expanded then
				setExpanded(false)
			end
			local on = #names > 0
			if on ~= dotOn then
				dotOn = on
				TweenService:Create(dot, TweenInfo.new(0.3), { BackgroundColor3 = on and GREEN or Color3.fromRGB(90, 90, 100) }):Play()
			end
			count.Text = on and (#names .. " on") or "idle"
			count.TextColor3 = on and TEXT_MAIN or TEXT_MUTED
			local key = table.concat(names, "|")
			if key ~= lastKey then
				lastKey = key
				local shown = math.min(#names, MAX_ROWS)
				local used = math.max(shown, 1) + (#names > MAX_ROWS and 1 or 0)
				for i, r in ipairs(rows) do
					r.row.Visible = i <= used
					if i <= shown then
						r.text.Text, r.text.TextColor3 = names[i], TEXT_MAIN
						r.dot.BackgroundColor3 = GREEN
					elseif i == used then
						r.text.Text = #names == 0 and "Nothing running" or ("+" .. (#names - MAX_ROWS) .. " more")
						r.text.TextColor3 = TEXT_MUTED
						r.dot.BackgroundColor3 = Color3.fromRGB(90, 90, 100)
					end
				end
				panelH = 10 + used * ROW_H + 8 + 46
				if expanded then
					TweenService:Create(panel, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Size = UDim2.fromOffset(268, panelH) }):Play()
				end
			end
			task.wait(0.3)
		end
	end)

	function Extras.Unload()
		Extras.Alive = false
		barGui:Destroy()
		for _, control in ipairs(controls) do
			remove(control)
		end
		for _, star in pairs(stars) do
			pcall(function()
				star:Destroy()
			end)
		end
		for _, mirror in pairs(mirrors) do
			remove(mirror)
		end
		shared.VoidwareWindExtras = nil
	end

	Extras.SetQuickBarOpen = setExpanded
	shared.VoidwareWindExtras = Extras
	return Extras
end

function WindUIAdapter:CreateWindow(opts)
	local win = WindUI:CreateWindow({
		Title = opts.Title or "Window",
		Icon = opts.Icon or "door-open",
		Background = opts.Background,
		Author = opts.Footer,
		NewElements = true,
		Folder = opts.Folder or "WindUIAdapter",
		Size = opts.Size or (isDelta and UDim2.fromOffset(720, 620) or UDim2.fromOffset(520, 420)),
		-- opts.Size or ismobile and shared.MobileSizeTesting and UDim2.fromOffset(320, 240) or UDim2.fromOffset(580, 460),
		Theme = opts.Theme or "Dark",
		HideSearchBar = opts.HideSearchBar == true, -- WindUI hides it unless told otherwise; with 70+ features it is the fastest way to find one
		ScrollBarEnabled = false,
		User = { Enabled = opts.UserEnabled },
		Topbar = {
			Height = 44,
			ButtonsType = "Mac",
		},
	})
	RuntimeLib:Init(win)
	task.spawn(function()
		task.wait(3) -- the game builds its tabs after CreateWindow returns; the extras also rescan every 3 s
		local ok, err = pcall(loadWindExtras)
		if not ok and shared.VoidDev then
			warn("[Wind extras] " .. tostring(err))
		end
	end)
	local obj = setmetatable({ _win = win }, { __index = WindUIAdapter.Window })
	--obj.Unload = WindUIAdapter.Unload
	obj.Unloaded = false
	return obj
end

WindUIAdapter.Window = {}

function WindUIAdapter.Window:AddTab(title, icon)
	--local tab = self._win:Tab({ Title = title, Icon = icon })
	--return setmetatable({ _tab = tab }, { __index = WindUIAdapter.Tab })
	return setmetatable({ _win = self._win, _title = title, _icon = icon }, { __index = WindUIAdapter.TempTab })
end

local function GetTab(name)
	if shared.TRANSLATION_FUNCTION then
		name = shared.TRANSLATION_FUNCTION(name)
	end
	for i, v in pairs(WindUI._win.TabModule.Tabs) do
		if v.Title == name then
			return v
		end
	end
end

local function GetMiscTab()
	if WindUI._misctab then
		return WindUI._misctab
	end
	WindUI._misctab = GetTab("Misc")
	return WindUI._misctab
end

local function GetAutomationTab()
	if WindUI._automationtab then
		return WindUI._automationtab
	end
	WindUI._automationtab = GetTab("Automation") or GetTab("Auto")
	return WindUI._automationtab
end

local Tabs_Meta = {
	maintab = {
		"hitbox expansion",
		"tree farm",
		--"taming",
		"infintie saplings",
		"infinite acorns",
		"entity godmode",
		--"fishing",
		"kill aura",
		"farm settings",
		--"mine aura",
		"ice aura",
		"ore aura",
		"aura",
		"health",
		"auto bandage",
		"other",
		"auto eat",
		"infinitefly",
		"security",
		"anti afk",
		"plant value",
		"auto vote",
		"interaction",
		"killaura",
		"webhook message",
		"anti death",
		"infinite stamina",
		"full bright",
		"player attach",
		"gun mods",
		"anti hit",
	},
	automation = {
		"auto sell",
		"auto buy",
		"auto plant",
		"auto pickup",
		"auto fuse",
		"auto buy seed",
		"auto chest",
		"auto favorite",
		"auto crock pot",
		"auto stun",
		"auto campfire",
		"auto collect",
		"plant stuff",
		"plant & build stuff",
		"auto open seed boxes",
		"auto brainrot invasion",
		"auto complete flow game",
		"plant",
		"harvest",
		"sell",
		"shop"
	},
	playertab = {
		"fly",
		--"performance",
		"security",
		"player",
		"ambient",
		"self",
		"teleport",
	},
	misc = {
		"useful stuff",
		"coordinates",
		"credits",
		"misc",
		"performance"
	},
	visuals = {
		"main esp",
		"esp",
		"esp settings",
		"hide and seek esp",
	},
	upgrades = {
		"auto upgrade",
		"buy by category",
	},
	farm = {
		"farm control",
		"priority 1",
		"priority 2",
		"priority 3",
		"priority 4",
		"priority 5",
		"priority 6",
	},
	rebel = {
		"rebel",
		"aimbot",
		"auto shoot",
	},
	vip = {
		"vip",
		"title choice",
	},
	updatefocused = {
		--"update focused",
		"christmas update",
		"halloween update",
		"bee update",
		"alien update",
		"easter update",
		"jungle update",
		"valentines update",
		"hard mode update",
		"fairy update",
		"christmas",
		"classes",
		"thanksgiving",
		"injured deer",
		"fishing",
		"taming",
		"halloween",
		"candy farm",
		"maze",
	},
}

local Sec_Meta = {
	"bring settings",
}

if shared.VoidwareInkGame then
	table.insert(Tabs_Meta.misc, "performance")
else
	Tabs_Meta.rebel = nil
	Tabs_Meta.vip = nil
	if shared.TheForge then
		local id1, id2 = table.find(Tabs_Meta.maintab, "kill aura"), table.find(Tabs_Meta.maintab, "mine aura")
		if id1 then
			table.remove(Tabs_Meta.maintab, id1)
		end
		if id2 then
			table.remove(Tabs_Meta.maintab, id2)
		end
		table.insert(Tabs_Meta.visuals, "performance")
		table.remove(Tabs_Meta.misc, table.find(Tabs_Meta.misc, "useful stuff"))
		table.insert(Tabs_Meta.visuals, "useful stuff")
	end
end

WindUIAdapter.TempTabBox = {}
function WindUIAdapter.TempTabBox:AddTab(title, icon)
	return WindUIAdapter.TempTab:handleGroupBox(title, icon)
end

WindUIAdapter.TempTab = {}
function WindUIAdapter.TempTab:AddRightTabbox()
	return setmetatable({ _win = self._win }, { __index = WindUIAdapter.TempTabBox })
end
if shared.NightsInTheForest then
	table.insert(Tabs_Meta.visuals, "survival hud")
end

function WindUIAdapter.TempTab:handleGroupBox(title, icon)
	local searchIndex = shared.REVERT_TRANSLATION_META and shared.REVERT_TRANSLATION_META[title] or title
	-- 99 Nights: the keybind and Unload already sit on Information, so "Menu" would only be an empty page
	if shared.NightsInTheForest and searchIndex == "Menu" then
		local nothing
		nothing = setmetatable({}, {
			__index = function()
				return function()
					return nothing
				end
			end,
		})
		return nothing
	end
	local section = RuntimeLib:GetSection(title) or self._win
	-- Opt-in layout (shared.VoidwareTabSections): the script's own tabs stay tabs and every groupbox becomes a section
	-- inside its tab, so a big script has a handful of tabs instead of one page per groupbox. "Information" keeps its own
	-- page because HandleSection fills it with the Discord card and the menu keybind.
	if shared.VoidwareTabSections and shared.VoidwareCustom and self._title and title ~= "Information" then
		WindUIAdapter._sectiontabs = WindUIAdapter._sectiontabs or {}
		local tab = WindUIAdapter._sectiontabs[self._title]
		if not tab then
			tab = section:Tab({ Title = self._title, Icon = self._icon })
			WindUIAdapter._sectiontabs[self._title] = tab
			-- the first tab's sections start open so the core features are visible without hunting; the rest start closed
			WindUIAdapter._sectiontabsOpen = WindUIAdapter._sectiontabsOpen or self._title
		end
		-- an empty title adds the controls straight onto the tab: always visible, nothing to open
		if title == "" then
			return setmetatable({ _tab = tab }, {
				__index = function(_, key)
					return WindUIAdapter.Tab[key] or tab[key]
				end,
			})
		end
		local sec = tab:Section({
			Title = title,
			TextXAlignment = "Left",
			Icon = icon,
			TextSize = 17,
			Opened = WindUIAdapter._sectiontabsOpen == self._title,
		})
		return setmetatable({ _tab = sec }, {
			__index = function(_, key)
				return WindUIAdapter.Tab[key] or sec[key]
			end,
		})
	end
	if shared.VoidwareCustom then
		if string.find(string.lower(searchIndex), "bring") then
			WindUIAdapter._bringitemstab = WindUIAdapter._bringitemstab
				or section:Tab({ Title = "Bring Stuff", Icon = "bring-to-front" })
			local sec = WindUIAdapter._bringitemstab:Section({
				Title = title,
				TextXAlignment = "Left",
				Icon = icon,
				TextSize = 17,
			})
			local result = setmetatable({ _tab = sec }, {
				__index = function(self, key)
					return WindUIAdapter.Tab[key] or sec[key]
				end,
			})
			return result
		elseif table.find(Tabs_Meta.maintab, string.lower(searchIndex)) then
			WindUIAdapter._maintab = WindUIAdapter._maintab or section:Tab({ Title = "Main", Icon = "superscript" })
			local sec = WindUIAdapter._maintab:Section({
				Title = title,
				TextXAlignment = "Left",
				Icon = icon,
				TextSize = 17,
			})
			local result = setmetatable({ _tab = sec }, {
				__index = function(self, key)
					return WindUIAdapter.Tab[key] or sec[key]
				end,
			})
			return result
		elseif Tabs_Meta.updatefocused ~= nil and table.find(Tabs_Meta.updatefocused, string.lower(searchIndex)) then
			WindUIAdapter._updatefocusedtab = WindUIAdapter._updatefocusedtab
				or GetTab("Update Focused")
				or section:Tab({ Title = "Update Focused", Icon = "sparkles" })

			if shared.VoidwareCSInit then
				pcall(function()
					WindUIAdapter._updatefocusedtab:SetTabTitle("Game Updates")
				end)
			end
			local sec = WindUIAdapter._updatefocusedtab:Section({
				Title = title,
				TextXAlignment = "Left",
				Icon = icon,
				TextSize = 17,
			})
			local result = setmetatable({ _tab = sec }, {
				__index = function(self, key)
					return WindUIAdapter.Tab[key] or sec[key]
				end,
			})
			return result
		elseif Tabs_Meta.vip ~= nil and table.find(Tabs_Meta.vip, string.lower(searchIndex)) then
			WindUIAdapter._viptab = WindUIAdapter._viptab or section:Tab({ Title = "VIP", Icon = "star" })
			WindUIAdapter._viptab:Section({
				Title = title,
				TextXAlignment = "Left",
				Icon = icon,
				TextSize = 17,
			})
			local result = setmetatable({ _tab = WindUIAdapter._viptab }, {
				__index = function(self, key)
					return WindUIAdapter.Tab[key] or WindUIAdapter._viptab[key]
				end,
			})
			return result
		elseif Tabs_Meta.rebel ~= nil and table.find(Tabs_Meta.rebel, string.lower(searchIndex)) then
			WindUIAdapter._rebeltab = WindUIAdapter._rebeltab or section:Tab({ Title = "Rebel", Icon = "sword" })
			WindUIAdapter._rebeltab:Section({
				Title = title,
				TextXAlignment = "Left",
				Icon = icon,
				TextSize = 17,
			})
			local result = setmetatable({ _tab = WindUIAdapter._rebeltab }, {
				__index = function(self, key)
					return WindUIAdapter.Tab[key] or WindUIAdapter._rebeltab[key]
				end,
			})
			return result
		elseif table.find(Tabs_Meta.automation, string.lower(searchIndex)) then
			local tab = GetAutomationTab()
			if string.lower(title) == "auto chest" then
				title = "Auto Chest [BETA]"
			end
			if shared.TRANSLATION_FUNCTION then
				title = shared.TRANSLATION_FUNCTION(title)
			end
			local sec = tab:Section({
				Title = title,
				TextXAlignment = "Left",
				Icon = icon,
				TextSize = 17,
			})
			local result = setmetatable({ _tab = sec }, {
				__index = function(self, key)
					return WindUIAdapter.Tab[key] or sec[key]
				end,
			})
			return result
		elseif table.find(Tabs_Meta.playertab, string.lower(searchIndex)) then
			WindUIAdapter._playertab = WindUIAdapter._playertab
				or section:Tab({
					Title = shared.TRANSLATION_FUNCTION and shared.TRANSLATION_FUNCTION("Local Player")
						or "Local Player",
					Icon = "circle-user",
				})
			if title == "Player" then
				title = "Movement"
			end
			WindUIAdapter._playertab:Section({
				Title = title,
				TextXAlignment = "Left",
				Icon = icon,
				TextSize = 17,
			})
			local result = setmetatable({ _tab = WindUIAdapter._playertab }, {
				__index = function(self, key)
					return WindUIAdapter.Tab[key] or WindUIAdapter._playertab[key]
				end,
			})
			return result
		elseif table.find(Tabs_Meta.misc, string.lower(searchIndex)) then
			local tab = GetMiscTab() or section:Tab({ Title = "Misc", Icon = "wrench" })
			tab:Section({
				Title = title,
				TextXAlignment = "Left",
				Icon = icon,
				TextSize = 17,
			})
			local result = setmetatable({ _tab = tab }, {
				__index = function(self, key)
					return WindUIAdapter.Tab[key] or tab[key]
				end,
			})
			return result
		elseif Tabs_Meta.upgrades ~= nil and table.find(Tabs_Meta.upgrades, string.lower(searchIndex)) then
			WindUIAdapter._upgradestab = WindUIAdapter._upgradestab
				or section:Tab({ Title = "Upgrades", Icon = "arrow-up-circle" })
			local sec = WindUIAdapter._upgradestab:Section({
				Title = title,
				TextXAlignment = "Left",
				Icon = icon,
				TextSize = 17,
			})
			local result = setmetatable({ _tab = sec }, {
				__index = function(self, key)
					return WindUIAdapter.Tab[key] or sec[key]
				end,
			})
			return result
		elseif Tabs_Meta.farm ~= nil and table.find(Tabs_Meta.farm, string.lower(searchIndex)) then
			WindUIAdapter._farmtab = WindUIAdapter._farmtab or section:Tab({ Title = "Farm", Icon = "sprout" })
			local sec = WindUIAdapter._farmtab:Section({
				Title = title,
				TextXAlignment = "Left",
				Icon = icon,
				TextSize = 17,
			})
			local result = setmetatable({ _tab = sec }, {
				__index = function(self, key)
					return WindUIAdapter.Tab[key] or sec[key]
				end,
			})
			return result
		elseif table.find(Tabs_Meta.visuals, string.lower(searchIndex)) then
			WindUIAdapter._visualstab = WindUIAdapter._visualstab
				or section:Tab({
					Title = shared.TRANSLATION_FUNCTION and shared.TRANSLATION_FUNCTION("Visuals") or "Visuals",
					Icon = "eye",
				})
			if
				title ~= "ESP" and ((not shared.VoidwareForsaken) or (shared.VoidwareForsaken and title ~= "Main ESP"))
			then
				WindUIAdapter._visualstab:Section({
					Title = title,
					TextXAlignment = "Left",
					Icon = icon,
					TextSize = 17,
				})
			end
			local result = setmetatable({ _tab = WindUIAdapter._visualstab }, {
				__index = function(self, key)
					return WindUIAdapter.Tab[key] or WindUIAdapter._visualstab[key]
				end,
			})
			return result
		end
	end
	local tab = section:Tab({ Title = title, Icon = icon })
	local result = setmetatable({ _tab = tab }, {
		__index = function(self, key)
			return WindUIAdapter.Tab[key] or tab[key]
		end,
	})
	RuntimeLib:HandleSection(title, tab)
	return result
end

function WindUIAdapter.TempTab:AddLeftGroupbox(...)
	return self:handleGroupBox(...)
end

function WindUIAdapter.TempTab:AddRightGroupbox(...)
	return self:handleGroupBox(...)
end

WindUIAdapter.Tab = {}

function WindUIAdapter.Tab:AddLeftGroupbox()
	return self
end

function WindUIAdapter.Tab:AddRightGroupbox()
	return self
end

--[[function WindUIAdapter.Tab:Section(opts)
    return self._tab:Section(opts)
end--]]

function WindUIAdapter.Tab:AddToggle(name, opts)
	local changedListeners = {}
	local toggle = self._tab:Toggle({
		Title = opts.Name or opts.Text or opts.Title or name,
		Value = opts.Default,
		Callback = function(v)
			if opts.Callback then
				pcall(opts.Callback, v)
			end
			for i, func in pairs(changedListeners) do
				if type(func) ~= "function" then
					table.remove(changedListeners, i)
					continue
				end
				pcall(func, v)
			end
		end,
		Desc = opts.Desc,
		Icon = opts.Icon or "check",
		Type = opts.Type,
	})
	RuntimeLib:RegisterSavingObject(name, toggle)
	local real_tab = self._tab
	local runtime_self = self
	local wrapper = wrapElement(name, toggle, true)
	local result = setmetatable({ _toggle = toggle, _wrapper = wrapper }, {
		__index = function(self, k)
			if k == "AddColorPicker" then
				return function(_, cname, copts)
					runtime_self:AddColorPicker(cname, copts)
				end
			elseif k == "AddKeyPicker" then
				return function(_, kname, kopts)
					if shared.VoidwareInkGame then
						if not kopts.Callback then
							kopts.Callback = function()
								self._wrapper:SetValue(not self._wrapper.Value)
							end
						end
						runtime_self:AddKeyPicker(kname, kopts)
					end
				end
			elseif k == "SetVisible" then
				return function(_, vis)
					if vis == nil then
						vis = not toggle.Visible
					end
					toggle.Visible = vis
				end
			elseif k == "OnChanged" then
				return function(_, func)
					table.insert(changedListeners, func)
				end
			else
				return wrapper[k]
			end
		end,
	})
	getgenv().Toggles[name] = result
	return result
end

function WindUIAdapter.Tab:AddButton(name, callback, desc, locked, patched)
	if type(name) == "table" then
		return self._tab:Button({
			Title = name.Text or name.Title or "Button",
			Callback = name.Callback,
			Desc = name.Desc,
			Icon = name.Icon,
			Locked = name.Patched or name.Locked,
			LockText = name.Patched and "Patched",
		})
	else
		return self._tab:Button({
			Title = name,
			Callback = callback,
			Desc = desc,
			Locked = patched or locked,
			LockText = patched and "Patched",
		})
	end
end

function WindUIAdapter.Tab:AddSlider(name, opts)
	local changedListeners = {}
	local slider = self._tab:Slider({
		Title = opts.Text or opts.Title or name,
		Value = {
			Min = opts.Min or 0,
			Max = opts.Max or 100,
			Default = opts.Default or 0,
		},
		-- Rounding = 0 (whole numbers in Obsidian) used to reach Wind as Step = 0, which makes the value NaN
		Step = math.max(opts.Rounding or opts.Step or 1, 1),
		Callback = function(v)
			if opts.Callback then
				pcall(opts.Callback, v)
			end
			for i, func in pairs(changedListeners) do
				if type(func) ~= "function" then
					table.remove(changedListeners, i)
					continue
				end
				pcall(func, v)
			end
		end,
		Desc = opts.Desc,
	})
	RuntimeLib:RegisterSavingObject(name, slider)
	local wrapper = wrapElement(name, slider)
	function wrapper:OnChanged(func)
		table.insert(changedListeners, func)
	end
	getgenv().Options[name] = wrapper
	return wrapper
end

function WindUIAdapter.Tab:AddDropdown(name, opts)
	local changedListeners = {}
	opts.AllowNone = opts.AllowNull
	opts.Values = opts.Values or {}
	if opts.SearchBarEnabled == nil then
		opts.SearchBarEnabled = #opts.Values > 5
	end
	local dropdown = self._tab:Dropdown({
		Title = opts.Text or opts.Title or name,
		Values = opts.Values,
		Value = opts.Default,
		SearchBarEnabled = opts.SearchBarEnabled,
		Multi = opts.Multi,
		AllowNone = opts.AllowNone,
		HideSearchBar = false,
		Callback = function(v)
			if opts.Callback then
				pcall(opts.Callback, v)
			end
			for i, func in pairs(changedListeners) do
				if type(func) ~= "function" then
					table.remove(changedListeners, i)
					continue
				end
				pcall(func, v)
			end
		end,
		Desc = opts.Desc,
	})
	RuntimeLib:RegisterSavingObject(name, dropdown)
	local wrapper = wrapElement(name, dropdown)
	function wrapper:SetValues(newValues)
		if dropdown.Refresh then
			dropdown:Refresh(newValues)
		end
	end
	function wrapper:OnChanged(func)
		table.insert(changedListeners, func)
	end
	getgenv().Options[name] = wrapper
	return wrapper
end

function WindUIAdapter.Tab:AddColorPicker(name, opts)
	local changedListeners = {}
	local cp = self._tab:Colorpicker({
		Title = opts.Text or opts.Title or name,
		Default = opts.Default or Color3.new(1, 1, 1),
		Callback = function(v)
			if opts.Callback then
				pcall(opts.Callback, v)
			end
			for i, func in pairs(changedListeners) do
				if type(func) ~= "function" then
					table.remove(changedListeners, i)
					continue
				end
				pcall(func, v)
			end
		end,
		Desc = opts.Desc,
		Transparency = opts.Transparency,
	})
	RuntimeLib:RegisterSavingObject(name, cp)
	local wrapper = wrapElement(name, cp)
	function wrapper:OnChanged(func)
		table.insert(changedListeners, func)
	end
	getgenv().Options[name] = wrapper
	return wrapper
end

function WindUIAdapter.Tab:AddKeyPicker(name, opts)
	local changedListeners = {}
	local kp = self._tab:Keybind({
		Title = opts.Text or opts.Title or name,
		Value = opts.Default,
		Callback = function(v)
			if opts.Callback then
				pcall(opts.Callback, v)
			end
			for i, func in pairs(changedListeners) do
				if type(func) ~= "function" then
					table.remove(changedListeners, i)
					continue
				end
				pcall(func, v)
			end
		end,
		Desc = opts.Desc,
		CanChange = opts.CanChange,
	})
	RuntimeLib:RegisterSavingObject(name, kp)
	local wrapper = wrapElement(name, kp)
	function wrapper:OnChanged(func)
		table.insert(changedListeners, func)
	end
	getgenv().Options[name] = wrapper
	return wrapper
end

function WindUIAdapter.Tab:AddLabel(text)
	return setmetatable({ AddKeyPicker = function() end }, { __index = self._tab:Paragraph({ Title = text }) })
end

function WindUIAdapter.Tab:AddDivider()
	return self._tab:Divider()
end

function WindUIAdapter.Tab:AddInput(name, opts)
	local changedListeners = {}
	local inp = self._tab:Input({
		Title = opts.Text or opts.Title or name,
		Value = opts.Default or opts.Value,
		Placeholder = opts.Placeholder,
		Callback = function(v)
			if opts.Callback then
				pcall(opts.Callback, v)
			end
			for i, func in pairs(changedListeners) do
				if type(func) ~= "function" then
					table.remove(changedListeners, i)
					continue
				end
				pcall(func, v)
			end
		end,
		Desc = opts.Desc,
		Type = opts.Type,
		InputIcon = opts.InputIcon,
		ClearTextOnFocus = opts.ClearTextOnFocus,
	})
	local wrapper = wrapElement(name, inp)
	function wrapper:OnChanged(func)
		table.insert(changedListeners, func)
	end
	getgenv().Options[name] = wrapper
	return wrapper
end

function WindUIAdapter:GiveSignal(signal)
	self._signals = self._signals or {}
	table.insert(self._signals, signal)
end

-- GiveSignal only stored the signals, so every handler a script registered through it (46 in the 99 Nights script)
-- kept running after Unload, and a reload stacked a second copy on top of the first.
local function releaseSignal(signal)
	pcall(function()
		local kind = typeof(signal)
		if kind == "RBXScriptConnection" then
			signal:Disconnect()
		elseif kind == "Instance" then
			signal:Destroy()
		elseif kind == "thread" then
			task.cancel(signal)
		elseif kind == "function" then
			signal()
		elseif kind == "table" then
			if signal.Disconnect then
				signal:Disconnect()
			elseif signal.Destroy then
				signal:Destroy()
			end
		end
	end)
end

function WindUIAdapter:Unload()
	pcall(function()
		shared.CREATE_TAG_FUNCTION_WIND_UI = nil
	end)
	pcall(function()
		if self._autoSave and WindUI._config then
			WindUI._config:Save() -- write any change from the last few seconds before the window goes away
		end
	end)
	if self._win then
		pcall(function()
			self._win:Close():Destroy()
		end)
		local signals = self._signals
		self._signals = {}
		for _, signal in ipairs(signals or {}) do
			releaseSignal(signal)
		end
		task.spawn(function()
			task.wait(0.5)
			pcall(function()
				local a = game.CoreGui
				--a["WindUI"]:Destroy()
				a["WindUI/Dropdowns"]:Destroy()
				a["WindUI/Notifications"]:Destroy()
			end)
		end)
	end
	self.Unloaded = true
	getgenv().voidware_loaded = false
	shared.Voidware_LavaBrainrots_Library = nil
	shared.Voidware_InkGame_Library = nil
	shared.Voidware_Forsaken_Library = nil
	shared.Voidware_Hypershot_Library = nil
	shared.Voidware_GardenHorizons_Library = nil
	shared.Voidware_NightsInTheForest_Library = nil
end

function WindUIAdapter:Notify(title, msg, dur, check)
	if setthreadidentity and type(setthreadidentity) == "function" then
		pcall(setthreadidentity, 8)
	end
	local stitle = shared.VoidwareCSInit and "Pedrin Hub" or "Voidware"
	if not check then
		dur = msg
		msg = title
		title = stitle
	else
		title = stitle .. " | " .. tostring(title)
	end
	-- Auto features alert on every attempt, which filled the screen with the same toast. Drop an identical one shown in the
	-- last 2 seconds, and never show more than 6 in any 2 seconds.
	local now = os.clock()
	local recent = WindUIAdapter._recentNotify
	if not recent then
		recent = { byText = {}, times = {} }
		WindUIAdapter._recentNotify = recent
	end
	if now - (recent.pruned or 0) > 30 then
		recent.byText, recent.pruned = {}, now -- only the last 2 seconds matter, so don't let unique messages pile up
	end
	local key = tostring(title) .. "\0" .. tostring(msg)
	if recent.byText[key] and now - recent.byText[key] < 2 then
		return nil
	end
	local kept = {}
	for _, t in ipairs(recent.times) do
		if now - t < 2 then
			kept[#kept + 1] = t
		end
	end
	if #kept >= 6 then
		recent.times = kept
		return nil
	end
	kept[#kept + 1] = now
	recent.times = kept
	recent.byText[key] = now
	return WindUI:Notify({
		Title = title,
		Content = msg,
		Icon = "bell",
		Duration = dur or 5,
	})
end

return setmetatable(WindUIAdapter, { __index = WindUI })
