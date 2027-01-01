local __VW = {}
-- VOIDWARE Blox Fruits (Aero v2 trace reconstruction) - repaired self-host build
-- Repairs: removed unused obfuscated/telemetry imports (reporter/account/VWUpdateLog);
-- restored UI instances Aero collapsed; moved top-level locals into one table so the
-- chunk fits Luau's 200-register limit. Feature logic is still only what the trace kept.

-- [aero] left out: 14 objects and connections that were made and removed at once, without effect
__VW.RunService = game:GetService("RunService")
-- [repaired] VWUpdateLog autoload removed (it chain-loads obfuscated library.lua)
__VW.Players = game:GetService("Players")
__VW.ReplicatedStorage = game:GetService("ReplicatedStorage")
__VW.Lighting = game:GetService("Lighting")
__VW.TweenService = game:GetService("TweenService")
__VW.TeleportService = game:GetService("TeleportService")
__VW.UserInputService = game:GetService("UserInputService")
__VW.GuiService = game:GetService("GuiService")
__VW.localPlayer = __VW.Players.LocalPlayer
getgenv().VW_BF_Loaded = true
-- [repaired] reporter.lua and account.lua autoloads removed (obfuscated, unused, reporter sends analytics)
getgenv().VW_BF_Perf = {
    feat = {},
    fps = 60,
    fpsMin = 1000000000,
    fpsN = 0,
    fpsSum = 0,
    freezeSent = 0,
    freezes = 0,
    secAt = 0.474898084,
    secFrames = 0,
    windowAt = 0.475141105,
    worst = 0
}
__VW.RunService.Heartbeat:Connect(function(deltaTime) end)
makefolder("voidware_bloxfruits")
makefolder("voidware_bloxfruits/configs")
__VW.library3 = loadstring(game:HttpGet("https://raw.githubusercontent.com/Dekrypte0/VOIDWARE/main/VapeVoidware/WindUI/main/voidwind/VoidWind.lua", true))()
__VW.commF = (function()
    local ok, remotes = pcall(function() return __VW.ReplicatedStorage:WaitForChild("Remotes", 15) end)
    if ok and remotes then return remotes:WaitForChild("CommF_", 15) end
    return nil
end)()
task.spawn(function()
    local quests = __VW.ReplicatedStorage:FindFirstChild("Quests")
    if quests then pcall(require, quests) end
end)
__VW.guideData = (function()
    local guideModule = __VW.ReplicatedStorage:FindFirstChild("GuideModule")
    if guideModule then return guideModule:FindFirstChild("GuideData") end
    return nil
end)()
task.spawn(function()
    if __VW.guideData then pcall(require, __VW.guideData) end
end)
__VW.window = __VW.library3:CreateWindow({
    Title = "Voidware | Blox Fruits",
    AutoShow = true,
    Center = true,
    Footer = "discord.gg/voidware",
    MenuFadeTime = 0,
    Resizable = true,
    ShowCustomCursor = true,
    TabPadding = 2
})
__VW.tab = __VW.window:AddTab("Home", "house")
__VW.tab2 = __VW.window:AddTab("Grinder", "cpu")
__VW.tab3 = __VW.window:AddTab("Farm", "swords")
__VW.tab4 = __VW.window:AddTab("Fruits", "apple")
__VW.tab5 = __VW.window:AddTab("Shop", "shopping-cart")
__VW.tab6 = __VW.window:AddTab("Teleport", "map-pin")
__VW.tab7 = __VW.window:AddTab("Visuals", "eye")
__VW.tab8 = __VW.window:AddTab("Events", "flame")
__VW.tab9 = __VW.window:AddTab("Alerts", "bell-ring")
__VW.tab10 = __VW.window:AddTab("Tools", "wrench")
__VW.tab11 = __VW.window:AddTab("Settings", "sliders-horizontal")
__VW.window:AddSettingsTab("Appearance")
__VW.rightGroupbox = __VW.tab:AddRightGroupbox("Information", "info")
__VW.rightGroupbox2 = __VW.tab:AddRightGroupbox("What you earned", "trophy")
__VW.leftGroupbox = __VW.tab2:AddLeftGroupbox("", "cpu")
__VW.leftGroupbox2 = __VW.tab3:AddLeftGroupbox("Auto Farm Level", "swords")
__VW.rightGroupbox3 = __VW.tab3:AddRightGroupbox("Farm status", "activity")
__VW.rightGroupbox4 = __VW.tab3:AddRightGroupbox("Combat", "zap")
__VW.leftGroupbox3 = __VW.tab3:AddLeftGroupbox("Auto Stats", "bar-chart-3")
__VW.leftGroupbox4 = __VW.tab3:AddLeftGroupbox("Mastery", "medal")
__VW.leftGroupbox5 = __VW.tab4:AddLeftGroupbox("Fruit finder", "apple")
__VW.leftGroupbox6 = __VW.tab5:AddLeftGroupbox("Weapons", "sword")
__VW.leftGroupbox7 = __VW.tab5:AddLeftGroupbox("Spending", "wallet")
__VW.rightGroupbox5 = __VW.tab5:AddRightGroupbox("Abilities and styles", "zap")
__VW.leftGroupbox8 = __VW.tab6:AddLeftGroupbox("Teleport", "map-pin")
__VW.rightGroupbox6 = __VW.tab6:AddRightGroupbox("Server", "server")
__VW.rightGroupbox7 = __VW.tab6:AddRightGroupbox("Server safety", "shield")
__VW.leftGroupbox9 = __VW.tab7:AddLeftGroupbox("ESP", "scan-eye")
__VW.rightGroupbox8 = __VW.tab7:AddRightGroupbox("World", "sun")
__VW.rightGroupbox9 = __VW.tab7:AddRightGroupbox("Performance", "gauge")
__VW.leftGroupbox10 = __VW.tab8:AddLeftGroupbox("Berries", "cherry")
__VW.rightGroupbox10 = __VW.tab8:AddRightGroupbox("Event bosses and bones", "skull")
__VW.leftGroupbox11 = __VW.tab8:AddLeftGroupbox("Fishing", "fish")
__VW.rightGroupbox11 = __VW.tab8:AddRightGroupbox("Quest chains", "scroll")
__VW.leftGroupbox12 = __VW.tab9:AddLeftGroupbox("Discord alerts", "webhook")
__VW.rightGroupbox12 = __VW.tab9:AddRightGroupbox("In-game notices", "bell")
__VW.leftGroupbox13 = __VW.tab10:AddLeftGroupbox("Quality of life", "wrench")
__VW.leftGroupbox14 = __VW.tab11:AddLeftGroupbox("Interface", "layout")
__VW.rightGroupbox13 = __VW.tab11:AddRightGroupbox("Settings", "save")
__VW.leftGroupbox15 = __VW.tab11:AddLeftGroupbox("Configs", "folder")
task.spawn(function()
    local ok, err = pcall(function()
        local net = __VW.ReplicatedStorage:FindFirstChild("Modules"):FindFirstChild("Net")
        local module = require(net)
        module:RemoteEvent("RegisterAttack")
        module:RemoteEvent("RegisterHit", true)
    end)
    if not ok then warn("[Voidware] Net setup skipped: " .. tostring(err)) end
end)
getgenv().VW_BF_Gen = 1
task.spawn(function()
    -- [aero] endless loop: stopped after 56 waits
end)
__VW.worldOrigin = workspace:FindFirstChild("_WorldOrigin")
__VW.data = __VW.localPlayer:FindFirstChild("Data")
getgenv().VW_BF_Session = { quests = 0, startBeli = 10000000, startLevel = 2800, status = "Idle" }
getgenv().VW_BF_Debug = function(...) end
task.spawn(function()
    -- [aero] script error: LPH:1210: LPH:314: [string "script"]:3: attempt to index nil with 'AutoFarm'
end)
__VW.leftGroupbox2:AddToggle("AutoFarm", {
    Text = "Auto Farm",
    Default = false,
    Tooltip = "Takes the best quest for your level, flies to the mobs and fights them with the game's own attacks.",
    Callback = function(...)
        -- when switched on:
        -- now a loop does:
        -- repeated 60 times with other numbers, first and last shown:
        __VW.label2:SetText("Next dealer stock in 2h 11m. Advanced dealer in 11m 58s.")
        -- ...
        __VW.label2:SetText("Next dealer stock in 2h 10m. Advanced dealer in 10m 59s.")
        -- when switched off:
        -- now a loop does:
        -- repeated 59 times with other numbers, first and last shown:
        __VW.label2:SetText("Next dealer stock in 2h 10m. Advanced dealer in 10m 58s.")
        -- ...
        __VW.label2:SetText("Next dealer stock in 2h 10m. Advanced dealer in 10m 00s.")
        __VW.label2:SetText("Next dealer stock in 2h 09m. Advanced dealer in 9m 59s.")
    end
})
__VW.leftGroupbox2:AddDropdown("FarmMode", {
    Text = "Mode",
    Default = "Level quests",
    Values = {
        "Level quests",
        "Nearby mobs",
        "Selected mob",
        "All islands",
        "Mob set",
        "All bosses",
        "Elite Hunter (untested)"
    }
})
__VW.leftGroupbox2:AddDropdown("FarmMob", { Text = "Selected mob or boss", Values = {} })
__VW.leftGroupbox2:AddToggle("FarmBosses", { Text = "Level quests: include boss quests", Default = false })
__VW.leftGroupbox2:AddToggle("SmartQuest", { Text = "Level quests: pick the most Exp per minute", Default = true })
__VW.statusCard = __VW.rightGroupbox3:AddStatusCard("FarmCard", {
    Title = "Auto Farm",
    Steps = {
        { Title = "Take quest", Desc = "Picks the best quest for your level" },
        { Title = "Fly to mobs", Desc = "Travels to the spawn area" },
        { Title = "Fight", Desc = "Attacks with the game's own remotes" },
        { Title = "Recover", Desc = "Rests in the sky when your health is low" }
    }
})
__VW.leftGroupbox2:AddDropdown("ItemHunt", {
    Text = "Item to hunt (boss drop)",
    Default = "Bisento (Greybeard)",
    Values = {
        "Bisento (Greybeard)",
        "Dragon Trident (Tide Keeper)",
        "Marine Coat (Vice Admiral)",
        "Pole 1st form (Thunder God)",
        "Saw (The Saw)",
        "Swan Glasses (Don Swan)",
        "Warden's Sword (Chief Warden)"
    }
})
__VW.leftGroupbox2:AddButton("Hunt the boss of this item", function(...)
    -- [aero] script error: LPH:1243: LPH:309: [string "script"]:3: attempt to index nil with 'ItemHunt'
end)
__VW.leftGroupbox2:AddLabel("Level quests: picks the best quest for your level, accepts it, flies to the mobs and fights them. Nearby mobs: fights whatever is closest, no quest. Selected mob: hunts one mob or boss and waits for it to respawn. All attacks are the game's own melee remotes.", true)
__VW.leftGroupbox2:AddDropdown("MobSet", {
    Text = "Mob set (drops and event kills)",
    Default = "Bones (Haunted Castle)",
    Values = {
        "Bones (Haunted Castle)",
        "Cake Land (Cake Prince kills)",
        "Conjured Cocoa",
        "Dragon Scale",
        "Ectoplasm (Sea 2 ships)",
        "Fish Tail",
        "Gunpowder",
        "Leather",
        "Magma Ore (Sea 1 / 2)",
        "Mini Tusk",
        "Mystic Droplet",
        "Radioactive Material",
        "Scrap Metal",
        "Vampire Fang"
    }
})
__VW.leftGroupbox2:AddToggle("AutoBossHop", { Text = "All bosses: hop when no boss is alive", Default = false })
__VW.leftGroupbox2:AddSlider("IslandSeconds", {
    Text = "All islands: seconds on each mob",
    Default = 90,
    Max = 300,
    Min = 30,
    Rounding = 0,
    Suffix = " s"
})
__VW.leftGroupbox2:AddToggle("SafeTravel", { Text = "Fly high between islands (fewer deaths)", Default = true })
__VW.leftGroupbox2:AddSlider("TweenSpeed", {
    Text = "Travel speed",
    Default = 300,
    Max = 400,
    Min = 80,
    Rounding = 0,
    Suffix = " studs/s"
})
__VW.rightGroupbox4:AddSlider("ClickMs", {
    Text = "Time between swings",
    Default = 150,
    Max = 900,
    Min = 100,
    Rounding = 0,
    Suffix = " ms"
})
__VW.rightGroupbox4:AddSlider("SwingMs", {
    Text = "Swing to hit delay",
    Default = 120,
    Max = 400,
    Min = 100,
    Rounding = 0,
    Suffix = " ms"
})
__VW.rightGroupbox4:AddSlider("FollowDist", {
    Text = "Distance behind the mob",
    Default = 4,
    Max = 10,
    Min = 2,
    Rounding = 0,
    Suffix = " studs"
})
__VW.rightGroupbox4:AddSlider("HoverY", {
    Text = "Height above the mob",
    Default = 14,
    Max = 30,
    Min = -2,
    Rounding = 0,
    Suffix = " studs"
})
__VW.rightGroupbox4:AddSlider("RetreatHp", {
    Text = "Rest below health",
    Default = 25,
    Max = 60,
    Min = 5,
    Rounding = 0,
    Suffix = "%",
    Tooltip = "Auto Farm flies up and rests when your health falls below this."
})
__VW.rightGroupbox4:AddDropdown("WeaponType", {
    Text = "Weapon",
    Default = "Melee",
    Values = { "Melee", "Sword", "All swords", "Blox Fruit" }
})
__VW.rightGroupbox4:AddToggle("HitAll", {
    Text = "Send a hit for every mob near the target (did not add damage in testing)",
    Default = false
})
__VW.rightGroupbox4:AddToggle("BringMobs", { Text = "Bunch mobs of the same kind onto the target (risky)", Default = false })
__VW.rightGroupbox4:AddSlider("BringRange", {
    Text = "Bunch range",
    Default = 200,
    Max = 400,
    Min = 40,
    Rounding = 0,
    Suffix = " studs"
})
__VW.rightGroupbox4:AddToggle("MultiHit", {
    Text = "Hit several mobs per swing (needs the Buddha fruit, untested)",
    Default = true
})
__VW.rightGroupbox4:AddToggle("UseSkills", { Text = "Use skills while fighting (Z X C V F)", Default = true })
__VW.rightGroupbox4:AddToggle("SkillZ", { Text = "Skill Z", Default = true })
__VW.rightGroupbox4:AddToggle("SkillX", { Text = "Skill X", Default = true })
__VW.rightGroupbox4:AddToggle("SkillC", { Text = "Skill C", Default = true })
__VW.rightGroupbox4:AddToggle("SkillV", { Text = "Skill V", Default = true })
__VW.rightGroupbox4:AddToggle("SkillF", { Text = "Skill F", Default = false })
__VW.rightGroupbox4:AddSlider("SkillHold", {
    Text = "Hold each skill for",
    Default = 300,
    Max = 1500,
    Min = 100,
    Rounding = 0,
    Suffix = " ms"
})
__VW.rightGroupbox4:AddLabel("Skills go through the game's own cast code, so mastery, energy and cooldown rules still apply and only skills you can use are cast. Gun attacks are not supported yet. Blox Fruit uses its skills only.", true)
__VW.leftGroupbox3:AddToggle("AutoStats", {
    Text = "Auto spend stat points",
    Default = false,
    Tooltip = "Spends new stat points on the stat you pick below as soon as you have them."
})
__VW.leftGroupbox3:AddDropdown("StatKey", {
    Text = "Stat",
    Default = "Melee + Defense",
    Values = { "Melee + Defense", "Melee", "Defense", "Sword", "Gun", "Demon Fruit" }
})
__VW.leftGroupbox3:AddSlider("StatAmount", { Text = "Points at a time", Default = 3, Max = 10, Min = 1, Rounding = 0, Suffix = "" })
task.spawn(function()
    -- [aero] script error: LPH:1283: LPH:314: [string "script"]:3: attempt to index nil with 'AutoStats'
end)
__VW.stat = __VW.leftGroupbox4:AddStat("MastMelee", "Melee", "-")
__VW.stat2 = __VW.leftGroupbox4:AddStat("MastSword", "Sword", "-")
__VW.stat3 = __VW.leftGroupbox4:AddStat("MastGun", "Gun", "-")
__VW.stat4 = __VW.leftGroupbox4:AddStat("MastFruit", "Fruit", "-")
__VW.leftGroupbox4:AddSlider("StopMastery", {
    Text = "Stop Auto Farm at mastery",
    Default = 0,
    Max = 600,
    Min = 0,
    Rounding = 0,
    Suffix = ""
})
__VW.leftGroupbox4:AddLabel("0 means never stop. Auto Farm swings the weapon type picked under Combat, and mastery grows with every hit. The numbers show your highest tool of each type.", true)
task.spawn(function()
    local character = __VW.localPlayer.Character
    local backpack = __VW.localPlayer:FindFirstChildOfClass("Backpack")
    -- next 4 statements repeated 29 times:
    __VW.stat4:SetValue("none")
    __VW.stat2:SetValue("none")
    __VW.stat:SetValue("none")
    __VW.stat3:SetValue("none")
    -- [aero] goes on like this
    __VW.stat4:SetValue("none")
    __VW.stat2:SetValue("none")
    __VW.stat:SetValue("none")
    __VW.stat3:SetValue("none")
    -- [aero] endless loop: stopped after 48 waits
end)
task.spawn(function()
    -- [aero] endless loop: stopped after 46 waits
end)
__VW.leftGroupbox5:AddToggle("FruitNotify", { Text = "Notify when a fruit spawns", Default = true })
__VW.leftGroupbox5:AddToggle("AutoCollectFruit", {
    Text = "Collect and store fruits",
    Default = false,
    Tooltip = "Picks up fruits lying in the world and stores them."
})
__VW.leftGroupbox5:AddToggle("FruitHunt", { Text = "Hunt: hop servers until a fruit is lying around", Default = false })
__VW.leftGroupbox5:AddLabel("Flies to a loose fruit, picks it up and stores it in your fruit inventory. Stops while Auto Farm is fighting.", true)
task.spawn(function()
    -- [aero] script error: LPH:1433: LPH:314: [string "script"]:3: attempt to index nil with 'AutoCollectFruit'
end)
__VW.rightGroupbox4:AddToggle("AllowUnder", {
    Text = "Fight mobs far above my level",
    Default = false,
    Tooltip = "Lets Auto Farm hunt mobs that are well above your level."
})
__VW.rightGroupbox4:AddToggle("AutoHaki", {
    Text = "Keep Haki on",
    Default = false,
    Tooltip = "Turns Haki back on whenever it drops."
})
task.spawn(function()
    -- [aero] script error: LPH:1449: LPH:314: [string "script"]:3: attempt to index nil with 'AutoHaki'
end)
__VW.leftGroupbox6:AddDropdown("ShopWeapon", {
    Text = "Weapon",
    Default = "Cutlass",
    Values = {
        "Cutlass",
        "Katana",
        "Iron Mace",
        "Dual Katana",
        "Triple Katana",
        "Pipe",
        "Dual-Headed Blade",
        "Bisento",
        "Slingshot",
        "Musket",
        "Flintlock",
        "Refined Slingshot",
        "Dual Flintlock",
        "Cannon"
    }
})
__VW.leftGroupbox6:AddButton("Buy weapon", function(...)
    task.spawn(function()
        -- [aero] script error: LPH:1466: LPH:309: [string "script"]:3: attempt to index nil with 'ShopWeapon'
    end)
end)
__VW.leftGroupbox6:AddLabel("Uses the game's shop call, so you can buy from anywhere. Costs real in-game Beli.", true)
__VW.rightGroupbox5:AddToggle("AutoAbilities", {
    Text = "Buy Geppo, Buso and Soru when affordable",
    Default = false,
    Tooltip = "Buys Geppo, Buso and Soru as soon as you can afford them."
})
task.spawn(function()
    -- [aero] script error: LPH:1484: LPH:314: [string "script"]:3: attempt to index nil with 'AutoAbilities'
end)
__VW.rightGroupbox5:AddButton("Buy all abilities now", function(...)
    task.spawn(function()
        __VW.commF:InvokeServer("BuyHaki", "Geppo")
        __VW.library3:Notify("Geppo: nil", 3)
        __VW.commF:InvokeServer("BuyHaki", "Buso")
        __VW.library3:Notify("Buso: nil", 3)
        __VW.commF:InvokeServer("BuyHaki", "Soru")
        __VW.library3:Notify("Soru: nil", 3)
    end)
end)
__VW.rightGroupbox5:AddDropdown("ShopStyle", { Text = "Fighting style", Default = 1, Values = { 1, 2, 3, 4, 5, 6 } })
__VW.rightGroupbox5:AddButton("Buy fighting style", function(...)
    task.spawn(function()
        -- [aero] script error: LPH:1553: LPH:309: [string "script"]:3: attempt to index nil with 'ShopStyle'
    end)
end)
__VW.rightGroupbox5:AddLabel("Styles have level and quest requirements the server checks, and some only sell in certain seas. The server's answer is shown.", true)
__VW.rightGroupbox6:AddButton("Travel to Sea 1", function(...)
    task.spawn(function()
        __VW.commF:InvokeServer("TravelMain")
        __VW.library3:Notify("Sea 1: nil", 4)
    end)
end)
__VW.rightGroupbox6:AddButton("Travel to Sea 2", function(...)
    task.spawn(function()
        __VW.commF:InvokeServer("TravelDressrosa")
        __VW.library3:Notify("Sea 2: nil", 4)
    end)
end)
__VW.rightGroupbox6:AddButton("Travel to Sea 3", function(...)
    task.spawn(function()
        __VW.commF:InvokeServer("TravelZou")
        __VW.library3:Notify("Sea 3: nil", 4)
    end)
    -- now a loop does:
    __VW.label2:SetText("Next dealer stock in 1h 58m. Advanced dealer in 1h 58m.")
end)
__VW.rightGroupbox6:AddLabel("The game decides if you may travel (level and story requirements).", true)
__VW.rightGroupbox6:AddInput("JoinJobId", { Text = "Server id", Default = "", Placeholder = "paste a job id" })
__VW.rightGroupbox6:AddButton("Join that server", function(...)
    -- [aero] script error: LPH:1568: LPH:309: [string "script"]:3: attempt to index nil with 'JoinJobId'
end)
__VW.rightGroupbox6:AddButton("Copy this server id", function(...)
    setclipboard("7b1f2c5e-3d84-4a6b-9f0e-52c8d1a7e3b9")
    __VW.library3:Notify("Server id copied", 3)
end)
__VW.leftGroupbox13:AddInput("RedeemCode", { Text = "Code", Default = "", Placeholder = "type a code" })
__VW.leftGroupbox13:AddButton("Redeem code", function(...)
    task.spawn(function()
        -- [aero] script error: LPH:1578: LPH:309: [string "script"]:3: attempt to index nil with 'RedeemCode'
    end)
end)
__VW.label = __VW.leftGroupbox5:AddLabel("Dealer stock: press refresh")
__VW.leftGroupbox5:AddDropdown("StockFruit", {
    Text = "Fruit",
    Default = "Rocket-Rocket",
    Values = {
        "Rocket-Rocket",
        "Spin-Spin",
        "Blade-Blade",
        "Spring-Spring",
        "Bomb-Bomb",
        "Smoke-Smoke",
        "Spike-Spike",
        "Flame-Flame",
        "Ice-Ice",
        "Sand-Sand",
        "Dark-Dark",
        "Eagle-Eagle",
        "Diamond-Diamond",
        "Light-Light",
        "Rubber-Rubber",
        "Ghost-Ghost",
        "Magma-Magma",
        "Quake-Quake",
        "Buddha-Buddha",
        "Love-Love",
        "Creation-Creation",
        "Spider-Spider",
        "Sound-Sound",
        "Phoenix-Phoenix",
        "Portal-Portal",
        "Lightning-Lightning",
        "Pain-Pain",
        "Blizzard-Blizzard",
        "Gravity-Gravity",
        "Mammoth-Mammoth",
        "T-Rex-T-Rex",
        "Dough-Dough",
        "Shadow-Shadow",
        "Gas-Gas",
        "Spirit-Spirit",
        "Tiger-Tiger",
        "Yeti-Yeti",
        "Magnet-Magnet",
        "Venom-Venom",
        "Kitsune-Kitsune",
        "Control-Control",
        "Dragon-Dragon"
    }
})
__VW.leftGroupbox5:AddButton("Refresh dealer stock", function(...)
    task.spawn(function()
        __VW.commF:InvokeServer("GetFruits", false)
        __VW.label:SetText("In stock now: nothing")
    end)
end)
__VW.leftGroupbox5:AddButton("Buy selected fruit", function(...)
    task.spawn(function()
        -- [aero] script error: LPH:1616: LPH:309: [string "script"]:3: attempt to index nil with 'StockFruit'
    end)
end)
__VW.leftGroupbox5:AddToggle("AutoBuyFruit", {
    Text = "Buy the selected fruit as soon as it is in stock",
    Default = false,
    Tooltip = "Buys the selected fruit the moment it is in stock."
})
__VW.leftGroupbox5:AddLabel("Checks the dealer every 30 seconds and only buys if you can afford it. Costs real in-game Beli.", true)
task.spawn(function()
    -- [aero] script error: LPH:1626: LPH:314: [string "script"]:3: attempt to index nil with 'AutoBuyFruit'
end)
__VW.label2 = __VW.leftGroupbox5:AddLabel("Next dealer stock: -", true)
__VW.leftGroupbox5:AddToggle("StockNotify", { Text = "Tell me when the dealer restocks", Default = false })
task.spawn(function()
    -- repeated 50 times with other numbers, first and last shown:
    __VW.label2:SetText("Next dealer stock in 2h 13m. Advanced dealer in 13m 00s.")
    -- ...
    __VW.label2:SetText("Next dealer stock in 2h 12m. Advanced dealer in 12m 02s.")
    __VW.label2:SetText("Next dealer stock in 1h 56m. Advanced dealer in 1h 56m.")
    -- [aero] endless loop: stopped after 52 waits
end)
__VW.leftGroupbox9:AddToggle("BossNotify", { Text = "Tell me when a boss is alive", Default = true })
task.spawn(function()
    -- [aero] script error: LPH:1676: LPH:314: [string "script"]:3: attempt to index nil with 'BossNotify'
end)
__VW.leftGroupbox5:AddToggle("AutoChest", {
    Text = "Collect chests",
    Default = false,
    Tooltip = "Flies to the nearest chest and touches it. Pauses while Auto Farm is fighting."
})
__VW.leftGroupbox5:AddLabel("Flies to the nearest chest on the map and touches it. Pauses while Auto Farm is fighting.", true)
task.spawn(function()
    -- [aero] script error: LPH:1701: LPH:314: [string "script"]:3: attempt to index nil with 'AutoChest'
end)
pcall(function()
    local npcs = workspace:FindFirstChild("NPCs")
    if npcs then
        local first = npcs:GetChildren()[1]
        if first then first:GetPivot() end
    end
end)
__VW.leftGroupbox8:AddDropdown("TpIsland", { Text = "Island", Default = "Location", Values = { "Location" } })
__VW.leftGroupbox8:AddButton("Fly to island", function(...) end)
__VW.leftGroupbox8:AddDropdown("TpNpc", { Text = "NPC", Default = "NPC", Values = { "NPC" } })
__VW.leftGroupbox8:AddButton("Fly to NPC", function(...) end)
__VW.leftGroupbox8:AddButton("Stop moving", function(...) end)
__VW.leftGroupbox8:AddButton({
    Text = "Go to my spawn point",
    Icon = "house",
    Tooltip = "The game's own Home button. It has a cooldown that the game sets.",
    Func = function(...)
        task.spawn(function()
            __VW.data = __VW.localPlayer:FindFirstChild("Data")
            __VW.commF:InvokeServer("TeleportToSpawn")
            __VW.library3:Notify("The game did not allow that right now", 4)
        end)
    end
})
__VW.rightGroupbox6:AddButton("Hop to another server", function(...)
    -- [aero] script error: LPH:1795: LPH:309: [string "script"]:3: attempt to index nil with 'HopMax'
end)
__VW.rightGroupbox6:AddButton("Rejoin this server", function(...)
    __VW.TeleportService:TeleportToPlaceInstance(7449423635, "7b1f2c5e-3d84-4a6b-9f0e-52c8d1a7e3b9", __VW.localPlayer)
end)
__VW.leftGroupbox10:AddToggle("AutoBerry", {
    Text = "Auto Farm Berry",
    Default = false,
    Callback = function(...)
        -- when switched on:
        -- now a loop does:
        -- repeated 60 times with other numbers, first and last shown:
        __VW.label2:SetText("Next dealer stock in 2h 09m. Advanced dealer in 9m 58s.")
        -- ...
        __VW.label2:SetText("Next dealer stock in 2h 08m. Advanced dealer in 8m 59s.")
        -- when switched off:
        -- now a loop does:
        -- repeated 60 times with other numbers, first and last shown:
        __VW.label2:SetText("Next dealer stock in 2h 08m. Advanced dealer in 8m 58s.")
        -- ...
        __VW.label2:SetText("Next dealer stock in 2h 07m. Advanced dealer in 7m 59s.")
    end
})
__VW.leftGroupbox10:AddToggle("AutoBerryHop", { Text = "Hop to a new server when none are left", Default = false })
__VW.leftGroupbox10:AddLabel("Flies over the islands until berry bushes appear, then picks every ripe berry with the game's own claim. Not combined with Auto Farm: turn Auto Farm off first.", true)
task.spawn(function()
    -- [aero] script error: LPH:1868: LPH:314: [string "script"]:3: attempt to index nil with 'AutoBerry'
end)
__VW.leftGroupbox6:AddButton("Check the legendary sword dealer", function(...)
    task.spawn(function()
        __VW.commF:InvokeServer("LegendarySwordDealer", "1")
        __VW.library3:Notify("No legendary sword dealer in this sea", 5)
    end)
end)
__VW.leftGroupbox6:AddButton("Buy the legendary sword (2,000,000 Beli)", function(...)
    task.spawn(function()
        __VW.data = __VW.localPlayer:FindFirstChild("Data")
        __VW.commF:InvokeServer("LegendarySwordDealer", "2")
        __VW.library3:Notify("The dealer did not sell it (nil)", 5)
    end)
end)
__VW.rightGroupbox10:AddToggle("AutoCakePrince", {
    Text = "Auto Summon and Farm Cake Prince",
    Default = false,
    Callback = function(...)
        -- when switched on:
        -- now a loop does:
        -- repeated 60 times with other numbers, first and last shown:
        __VW.label2:SetText("Next dealer stock in 2h 07m. Advanced dealer in 7m 58s.")
        -- ...
        __VW.label2:SetText("Next dealer stock in 2h 06m. Advanced dealer in 6m 59s.")
        -- when switched off:
        -- now a loop does:
        -- repeated 60 times with other numbers, first and last shown:
        __VW.label2:SetText("Next dealer stock in 2h 06m. Advanced dealer in 6m 58s.")
        -- ...
        __VW.label2:SetText("Next dealer stock in 2h 05m. Advanced dealer in 5m 59s.")
    end
})
__VW.rightGroupbox10:AddToggle("AutoDoughKing", {
    Text = "Auto Dough King",
    Default = false,
    Callback = function(...)
        -- when switched on:
        -- now a loop does:
        -- repeated 60 times with other numbers, first and last shown:
        __VW.label2:SetText("Next dealer stock in 2h 05m. Advanced dealer in 5m 58s.")
        -- ...
        __VW.label2:SetText("Next dealer stock in 2h 04m. Advanced dealer in 4m 59s.")
        -- when switched off:
        -- now a loop does:
        -- repeated 60 times with other numbers, first and last shown:
        __VW.label2:SetText("Next dealer stock in 2h 04m. Advanced dealer in 4m 58s.")
        -- ...
        __VW.label2:SetText("Next dealer stock in 2h 03m. Advanced dealer in 3m 59s.")
    end
})
__VW.rightGroupbox10:AddToggle("AutoGravestone", { Text = "Gravestone: try luck", Default = false })
__VW.rightGroupbox10:AddToggle("AutoPray", { Text = "Gravestone: pray", Default = false })
__VW.rightGroupbox10:AddToggle("AutoRandomBones", { Text = "Auto Random Bones", Default = false })
__VW.rightGroupbox10:AddLabel("Sea 3 events. They only start when the NPC or boss exists in your sea; the status line says what is missing. Not run on an account below level 700.", true)
task.spawn(function()
    local character = __VW.localPlayer.Character
    -- [aero] script error: LPH:1970: LPH:314: [string "script"]:3: attempt to index nil with 'AutoFarm'
end)
__VW.leftGroupbox11:AddButton("Get the free fishing rod", function(...)
    task.spawn(function()
        task.spawn(function()
            local module2 = require(__VW.ReplicatedStorage:FindFirstChild("JobsReplicated"))
        end)
        module2.InvokeServer("FishingNPC", "FirstTimeFreeRod")
        __VW.library3:Notify("You got the free fishing rod", 4)
    end)
    -- now a loop does:
    __VW.label2:SetText("Next dealer stock in 1h 57m. Advanced dealer in 1h 57m.")
end)
__VW.leftGroupbox11:AddButton("Craft 10 basic bait (1,000 Beli)", function(...)
    task.spawn(function()
        __VW.data = __VW.localPlayer:FindFirstChild("Data")
        local result = module:RemoteFunction("Craft")
        result:InvokeServer("Craft", "Basic Bait", 1)
        local result2 = module2.InvokeServer("FishingNPC", "Bait", "Check", "Fisherman")
        __VW.library3:Notify("Bait now: " .. result2.Total, 4)
    end)
end)
__VW.leftGroupbox11:AddButton("Equip the fishing rod", function(...)
    local character = __VW.localPlayer.Character
    local tool = __VW.localPlayer:FindFirstChildOfClass("Backpack"):GetChildren()[1]
    character:FindFirstChildOfClass("Humanoid"):EquipTool(tool)
    __VW.library3:Notify("Rod equipped", 3)
end)
__VW.leftGroupbox11:AddButton("Sell my fish", function(...)
    task.spawn(function()
        local result3 = module2.InvokeServer("FishingNPC", "SellFish")
        __VW.library3:Notify(result3, 5)
    end)
end)
__VW.leftGroupbox11:AddButton("Angler: ask for a quest", function(...)
    task.spawn(function()
        module2.InvokeServer("FishingNPC", "Angler", "AskQuest")
        __VW.library3:Notify("Angler quest asked", 5)
    end)
end)
__VW.leftGroupbox11:AddToggle("AutoFish", { Text = "Auto fish (cast, react, reel, collect)", Default = false })
__VW.leftGroupbox11:AddToggle("AutoKeepBait", { Text = "Keep at least this much bait", Default = false })
__VW.leftGroupbox11:AddSlider("BaitMin", { Text = "Bait to keep", Default = 10, Max = 100, Min = 5, Rounding = 0, Suffix = "" })
__VW.leftGroupbox11:AddLabel("Auto fish stands at the nearest shore, casts with the game's own fishing controller, reacts to the bite and plays the reel minigame by feeding the game's own controls, so the server sees ordinary casts and catches. It crafts bait when it runs out.", true)
__VW.leftGroupbox11:AddLabel("Crafts basic bait (1,000 Beli for 10) when you run low and keeps the rod in hand. Casting and reeling are yours: the game needs a real click for the bite and reports the catch from your client.", true)
task.spawn(function()
    -- [aero] script error: LPH:2066: LPH:314: [string "script"]:3: attempt to index nil with 'AutoKeepBait'
end)
__VW.rightGroupbox11:AddToggle("AutoTushita", { Text = "Tushita torches (Sea 3)", Default = false })
task.spawn(function()
    -- [aero] script error: LPH:2206: LPH:314: [string "script"]:3: attempt to index nil with 'AutoTushita'
end)
__VW.rightGroupbox11:AddToggle("AutoSaber", { Text = "Saber quest (Sea 1)", Default = false })
task.spawn(function()
    -- [aero] script error: LPH:2213: LPH:314: [string "script"]:3: attempt to index nil with 'AutoSaber'
end)
__VW.rightGroupbox11:AddDropdown("QuestCheck", {
    Text = "Chain",
    Default = "Bartilo (Sea 2)",
    Values = {
        "Bartilo (Sea 2)",
        "Citizen quest",
        "Cursed Dual Katana",
        "Cyborg trainer",
        "Dressrosa quest",
        "Observation (Ken)",
        "Race V4",
        "Saber (Sea 1)",
        "Sick Scientist",
        "Skull Guitar puzzle",
        "Temple clock",
        "Tushita torches",
        "Zou quest"
    }
})
__VW.rightGroupbox11:AddButton("Check my progress", function(...) end)
__VW.rightGroupbox11:AddLabel("Saber follows the game's own quest steps and needs level 200 for the last boss. The check button only asks the game where you are in a chain. Other chains are listed in the docs and are not automated yet.", true)
task.spawn(function()
    -- [aero] script error: LPH:2324: LPH:314: [string "script"]:3: attempt to index nil with 'AutoFish'
end)
task.spawn(function()
    -- [aero] script error: LPH:2391: LPH:314: [string "script"]:3: attempt to index nil with 'EspPlayers'
end)
__VW.leftGroupbox9:AddToggle("EspPlayers", { Text = "Players", Default = false })
__VW.leftGroupbox9:AddToggle("EspMobs", { Text = "Mobs", Default = false })
__VW.leftGroupbox9:AddToggle("EspFruits", { Text = "Loose fruits", Default = true })
__VW.leftGroupbox9:AddToggle("EspChests", { Text = "Chests", Default = false })
__VW.leftGroupbox9:AddSlider("EspRange", {
    Text = "Range",
    Default = 1500,
    Max = 4000,
    Min = 100,
    Rounding = 0,
    Suffix = " studs"
})
__VW.RunService.RenderStepped:Connect(function(deltaTime) end)
task.spawn(function()
    -- [aero] script error: LPH:2467: LPH:314: [string "script"]:3: attempt to index nil with 'Fullbright'
end)
__VW.rightGroupbox8:AddToggle("Fullbright", { Text = "Fullbright", Default = false })
__VW.rightGroupbox8:AddToggle("NoFog", { Text = "Remove fog", Default = false })
__VW.leftGroupbox13:AddToggle("AntiAfk", { Text = "Anti AFK", Default = true })
__VW.leftGroupbox13:AddDropdown("PanicKey", {
    Text = "Turn all farms off with",
    Default = "None",
    Values = { "None", "K", "P", "Home", "End", "Delete", "RightControl", "Pause" }
})
__VW.UserInputService.InputBegan:Connect(function(input, gameProcessedEvent)
    -- [aero] script error: LPH:2489: LPH:309: [string "script"]:3: attempt to index nil with 'PanicKey'
end)
__VW.localPlayer.Idled:Connect(function(time)
    -- [aero] script error: LPH:2498: LPH:314: [string "script"]:3: attempt to index nil with 'AntiAfk'
end)
__VW.tab:AddHero("HomeHero", {
    Title = "Level",
    Stats = {
        { "LvlH", "Levels per hour" },
        { "BeliH", "Beli per hour" },
        { "Quests", "Quests done" },
        { "Chests", "Chests opened" }
    }
})
__VW.leftGroupbox13:AddLabel("Everything here uses the game's own quests, input and remotes. Nothing touches Robux items, trades or other players' accounts.", true)
__VW.tab:AddBanner("HomeBanner", { Invite = "voidware" })
__VW.tab:AddTiles({
    {
        Title = "Discord",
        Icon = "message-circle",
        Sub = "Copy invite",
        Callback = function(...)
            setclipboard("https://discord.gg/voidware")
            __VW.library3:Notify("Discord invite copied", 3)
        end
    },
    {
        Title = "Website",
        Icon = "globe",
        Sub = "Copy link",
        Callback = function(...)
            setclipboard("https://vapevoidware.xyz")
            __VW.library3:Notify("Website link copied", 3)
        end
    },
    {
        Title = "Quick start",
        Icon = "rocket",
        Sub = "Farm and stats",
        Callback = function(...) end
    },
    {
        Title = "Stop all",
        Icon = "power",
        Sub = "Farms off",
        Callback = function(...)
            -- [aero] script error: LPH:2538: LPH:372: [string "script"]:3: invalid argument #1 to 'pairs' (table expected, got nil)
        end
    }
})
__VW.leftGroupbox16 = __VW.tab:AddLeftGroupbox("Your character", "user")
__VW.stat5 = __VW.leftGroupbox16:AddStat("CharBeli", "Beli", "-")
__VW.stat6 = __VW.leftGroupbox16:AddStat("CharFragments", "Fragments", "-")
__VW.stat7 = __VW.leftGroupbox16:AddStat("CharRace", "Race", "-")
__VW.stat8 = __VW.leftGroupbox16:AddStat("CharDevilFruit", "Fruit", "-")
__VW.stat9 = __VW.leftGroupbox16:AddStat("CharSea", "Sea", "-")
__VW.stat10 = __VW.rightGroupbox2:AddStat("Earntime", "Time playing", "0")
__VW.stat11 = __VW.rightGroupbox2:AddStat("Earnlevels", "Levels gained", "0")
__VW.stat12 = __VW.rightGroupbox2:AddStat("Earnexp", "Exp gained", "0")
__VW.stat13 = __VW.rightGroupbox2:AddStat("Earnbeli", "Beli gained", "0")
__VW.stat14 = __VW.rightGroupbox2:AddStat("Earnquests", "Quests done", "0")
__VW.stat15 = __VW.rightGroupbox2:AddStat("Earnchests", "Chests opened", "0")
__VW.stat16 = __VW.rightGroupbox2:AddStat("Earnfruits", "Fruits stored", "0")
__VW.stat17 = __VW.rightGroupbox2:AddStat("Earndeaths", "Deaths", "0")
__VW.rightGroupbox:AddLabel("Welcome to Voidware for Blox Fruits. Free, no key, and your settings save by themselves.", true)
__VW.rightGroupbox:AddLabel("Early version. Auto Farm was checked on Sea 1 only; Sea 2 and 3 use the same logic but are untested.", true)
task.spawn(function()
    __VW.statusCard:SetIdle()
    __VW.data = __VW.localPlayer:FindFirstChild("Data")
    __VW.stat10:SetValue("0m 00s")
    __VW.stat11:SetValue("0")
    __VW.stat12:SetValue("0")
    __VW.stat13:SetValue("+0")
    __VW.stat14:SetValue("0")
    __VW.stat15:SetValue("0")
    __VW.stat16:SetValue("0")
    __VW.stat17:SetValue("0")
    __VW.stat5:SetValue("10,000,000")
    __VW.stat6:SetValue("10,000,000")
    __VW.stat7:SetValue("")
    __VW.stat8:SetValue("None")
    __VW.stat9:SetValue("Sea 3")
    -- [aero] script error: LPH:2595: LPH:314: [string "script"]:3: attempt to index nil with 'AutoFarm'
end)
__VW.leftGroupbox:AddToggle("GrindOn", {
    Text = "Start Account Grinder",
    Default = false,
    Callback = function(...)
        -- when switched on:
        __VW.data = __VW.localPlayer:FindFirstChild("Data")
        -- [aero] script error: LPH:2698: [string "script"]:3: attempt to index nil with 'HoverY'
        -- now a loop does:
        -- repeated 60 times with other numbers, first and last shown:
        __VW.label2:SetText("Next dealer stock in 2h 03m. Advanced dealer in 3m 58s.")
        -- ...
        __VW.label2:SetText("Next dealer stock in 2h 02m. Advanced dealer in 2m 59s.")
        -- when switched off:
        -- [aero] script error: LPH:2713: [string "script"]:3: attempt to index nil with 'AutoFarm'
        -- now a loop does:
        -- repeated 60 times with other numbers, first and last shown:
        __VW.label2:SetText("Next dealer stock in 2h 02m. Advanced dealer in 2m 58s.")
        -- ...
        __VW.label2:SetText("Next dealer stock in 2h 01m. Advanced dealer in 1m 59s.")
    end
})
__VW.leftGroupbox:AddToggle("GrindTaskWin", {
    Text = "📊 Live status window (shows while the farm runs, drag the title to move it, the corner to resize)",
    Default = true
})
__VW.leftGroupbox:AddDropdown("GrindGoal", {
    Text = "Goal",
    Default = "Reach Sea 2 (level 700)",
    Values = {
        "Reach Sea 2 (level 700)",
        "Reach Sea 3 (level 1500)",
        "Max level (2550)",
        "Custom level"
    }
})
__VW.leftGroupbox:AddSlider("GrindLevel", { Text = "Custom level", Default = 700, Max = 2550, Min = 2, Rounding = 0, Suffix = "" })
__VW.leftGroupbox:AddLabel("Press Start and the grinder does the rest: it sets the best farm values, redeems the free 2x Exp codes, turns on Auto Farm, Haki, skills, stat points and shop buying, and turns off anything that would get in the way. It picks the quest with the most Exp per minute, bosses included, and leaves a quest that gets you killed. Pick a goal or a custom level and the dashboard shows how long it will take.", true)
__VW.rightGroupbox14 = __VW.tab2:AddRightGroupbox("Grinder status", "activity")
__VW.rightGroupbox15 = __VW.tab2:AddRightGroupbox("Grinder options", "settings")
__VW.rightGroupbox15:AddToggle("GrindStats", { Text = "Spend stat points (Melee and Defense)", Default = true })
__VW.rightGroupbox15:AddToggle("GrindBuy", { Text = "Buy Geppo, Buso and Soru when affordable", Default = true })
__VW.rightGroupbox15:AddToggle("GrindWeapon", {
    Text = "Pick the strongest weapon from the game's damage data (updates when your tools change)",
    Default = true
})
__VW.rightGroupbox15:AddToggle("GrindStyles", { Text = "Buy the best fighting style when affordable", Default = true })
__VW.rightGroupbox15:AddToggle("GrindKen", { Text = "Buy Instinct (Ken) when affordable", Default = true })
__VW.rightGroupbox15:AddToggle("GrindEventBoss", {
    Text = "Fight timed bosses (The Saw, Yeti, Vice Admiral and others) as soon as they spawn, if they are not too strong",
    Default = true
})
__VW.rightGroupbox15:AddToggle("GrindBuddha", { Text = "Buy and eat Buddha when affordable (uses Beli)", Default = true })
__VW.rightGroupbox15:AddToggle("GrindBring", { Text = "Bunch mobs onto the target (risky, faster)", Default = true })
__VW.rightGroupbox15:AddToggle("GrindCodes", { Text = "Redeem the free 2x Exp codes on start", Default = true })
__VW.rightGroupbox15:AddToggle("GrindFruits", {
    Text = "Fly to loose fruits and store them (fruits are worth far more than the detour)",
    Default = true
})
__VW.rightGroupbox15:AddDropdown("GrindTrain", {
    Text = "Train mastery of (a fruit does almost no damage at low mastery, so Blox Fruit is slow)",
    Default = "Off",
    Values = { "Off", "Blox Fruit", "Sword", "Gun" }
})
__VW.rightGroupbox15:AddSlider("GrindTrainTo", {
    Text = "Train until mastery",
    Default = 300,
    Max = 600,
    Min = 50,
    Rounding = 0,
    Suffix = ""
})
__VW.rightGroupbox15:AddToggle("GrindHopBeta", {
    Text = "BETA: hop to another server when the boss quest has no boss (can crash the game on some devices, needs the loader)",
    Default = false
})
__VW.rightGroupbox15:AddToggle("GrindTravel", { Text = "Travel to the next sea when the level is reached", Default = true })
__VW.rightGroupbox15:AddToggle("GrindSaber", { Text = "Do the Saber quest from level 200 (untested)", Default = false })
getgenv().VW_BF_HopMiss = 0
task.spawn(function()
    -- [aero] script error: LPH:2794: LPH:314: [string "script"]:3: attempt to index nil with 'GrindOn'
end)
task.spawn(function()
    -- [aero] script error: LPH:2869: LPH:314: [string "script"]:3: attempt to index nil with 'GrindOn'
end)
task.spawn(function()
    -- [aero] script error: LPH:2896: LPH:309: [string "script"]:3: attempt to index nil with 'GrindTrain'
end)
__VW.modules = __VW.ReplicatedStorage:FindFirstChild("Modules")
task.spawn(function()
    local weaponData = __VW.modules and __VW.modules:FindFirstChild("WeaponData")
    if weaponData then pcall(require, weaponData) end
end)
task.spawn(function()
    -- [aero] script error: LPH:2946: LPH:314: [string "script"]:3: attempt to index nil with 'GrindOn'
end)
task.spawn(function()
    -- [aero] script error: LPH:3043: LPH:314: [string "script"]:3: attempt to index nil with 'GrindOn'
end)
__VW.rightGroupbox14:AddLabel("Grinder is off", true)
-- repeated 12 times:
__VW.rightGroupbox14:AddLabel(" ", true)
task.spawn(function()
    __VW.data = __VW.localPlayer:FindFirstChild("Data")
    -- [aero] endless loop: stopped after 52 waits
end)
__VW.rightGroupbox15:AddToggle("GrindWorldFx", { Text = "Show target lines, highlights and hit effects in the world", Default = true })
for _, guiName in ipairs({ "VW_BF_TaskWindow", "VW_BF_World", "VW_BF_WorldFx" }) do
    local old = CoreGui:FindFirstChild(guiName)
    if old then old:Destroy() end
end
__VW.folder = Instance.new("Folder")
__VW.folder.Name = "VW_BF_WorldFx"
__VW.folder.Parent = CoreGui
__VW.screenGui = Instance.new("ScreenGui")
__VW.screenGui.Name = "VW_BF_World"
__VW.screenGui.DisplayOrder = 6
__VW.screenGui.ResetOnSpawn = false
__VW.screenGui.IgnoreGuiInset = true
__VW.screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
__VW.screenGui.Parent = nil
__VW.frame = Instance.new("Frame")
__VW.frame.AnchorPoint = Vector2.new(0.5, 0.5)
__VW.frame.Visible = false
__VW.frame.BackgroundColor3 = Color3.new(1, 1, 1)
__VW.frame.BorderSizePixel = 0
__VW.frame.Size = UDim2.new(0, 0, 0, 3)
__VW.frame.Parent = __VW.screenGui
__VW.uIGradient = Instance.new("UIGradient")
__VW.uIGradient.Color = ColorSequence.new(Color3.fromRGB(72, 196, 255), Color3.fromRGB(72, 196, 255))
__VW.uIGradient.Rotation = 0
__VW.uIGradient.Parent = __VW.frame
__VW.uIGradient.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.9), NumberSequenceKeypoint.new(1, 0.1) })
__VW.frame2 = Instance.new("Frame")
__VW.frame2.AnchorPoint = Vector2.new(0.5, 0.5)
__VW.frame2.Visible = false
__VW.frame2.BackgroundColor3 = Color3.new(1, 1, 1)
__VW.frame2.BorderSizePixel = 0
__VW.frame2.Size = UDim2.new(0, 7, 0, 7)
__VW.frame2.Parent = __VW.screenGui
__VW.uICorner = Instance.new("UICorner")
__VW.uICorner.CornerRadius = UDim.new(0, 4)
__VW.uICorner.Parent = __VW.frame2
__VW.frame3 = Instance.new("Frame")
__VW.frame3.AnchorPoint = Vector2.new(0.5, 0.5)
__VW.frame3.Visible = false
__VW.frame3.BackgroundColor3 = Color3.new(1, 1, 1)
__VW.frame3.BorderSizePixel = 0
__VW.frame3.Size = UDim2.new(0, 7, 0, 7)
__VW.frame3.Parent = __VW.screenGui
__VW.uICorner2 = Instance.new("UICorner")
__VW.uICorner2.CornerRadius = UDim.new(0, 4)
__VW.uICorner2.Parent = __VW.frame3
__VW.frame4 = Instance.new("Frame")
__VW.frame4.AnchorPoint = Vector2.new(0.5, 0.5)
__VW.frame4.Visible = false
__VW.frame4.BackgroundColor3 = Color3.new(1, 1, 1)
__VW.frame4.BorderSizePixel = 0
__VW.frame4.Size = UDim2.new(0, 7, 0, 7)
__VW.frame4.Parent = __VW.screenGui
__VW.uICorner3 = Instance.new("UICorner")
__VW.uICorner3.CornerRadius = UDim.new(0, 4)
__VW.uICorner3.Parent = __VW.frame4
__VW.frame5 = Instance.new("Frame")
__VW.frame5.AnchorPoint = Vector2.new(0.5, 0.5)
__VW.frame5.Visible = false
__VW.frame5.BackgroundColor3 = Color3.new(1, 1, 1)
__VW.frame5.BorderSizePixel = 0
__VW.frame5.Size = UDim2.new(0, 7, 0, 7)
__VW.frame5.Parent = __VW.screenGui
__VW.uICorner4 = Instance.new("UICorner")
__VW.uICorner4.CornerRadius = UDim.new(0, 4)
__VW.uICorner4.Parent = __VW.frame5
-- [aero] 13 statements like before, only with other names or numbers: local frame6 = Instance.new("Frame")
__VW.frame7 = Instance.new("Frame")
__VW.frame7.BackgroundTransparency = 1
__VW.frame7.Size = UDim2.new(0, 150, 0, 46)
__VW.frame7.Parent = __VW.screenGui
__VW.frame8 = Instance.new("Frame")
__VW.frame8.AnchorPoint = Vector2.new(0.5, 0)
__VW.frame8.BackgroundTransparency = 1
__VW.frame8.Position = UDim2.new(0.5, 0, 0, 0)
__VW.frame8.Rotation = 45
__VW.frame8.Size = UDim2.new(0, 22, 0, 22)
__VW.frame8.Parent = __VW.frame7
__VW.uIStroke = Instance.new("UIStroke")
__VW.uIStroke.Color = Color3.fromRGB(255, 208, 96)
__VW.uIStroke.Thickness = 2.5
__VW.uIStroke.Parent = __VW.frame8
__VW.frame9 = Instance.new("Frame")
__VW.frame9.AnchorPoint = Vector2.new(0.5, 0.5)
__VW.frame9.Position = UDim2.new(0.5, 0, 0.5, 0)
__VW.frame9.BackgroundColor3 = Color3.fromRGB(255, 208, 96)
__VW.frame9.BorderSizePixel = 0
__VW.frame9.Size = UDim2.new(0, 8, 0, 8)
__VW.frame9.Parent = __VW.frame8
__VW.textLabel = Instance.new("TextLabel")
__VW.textLabel.TextColor3 = Color3.fromRGB(255, 208, 96)
__VW.textLabel.Text = ""
__VW.textLabel.Font = Enum.Font.Highway
__VW.textLabel.BackgroundTransparency = 1
__VW.textLabel.TextXAlignment = Enum.TextXAlignment.Center
__VW.textLabel.TextTruncate = Enum.TextTruncate.AtEnd
__VW.textLabel.Position = UDim2.new(0, 0, 0, 26)
__VW.textLabel.TextSize = 14
__VW.textLabel.Size = UDim2.new(1, 0, 0, 18)
__VW.textLabel.Parent = __VW.frame7
__VW.uIStroke2 = Instance.new("UIStroke")
__VW.uIStroke2.Color = Color3.new(0, 0, 0)
__VW.uIStroke2.Transparency = 0.3
__VW.uIStroke2.Thickness = 1.5
__VW.uIStroke2.Parent = __VW.textLabel
__VW.highlight = Instance.new("Highlight")
__VW.highlight.FillColor = Color3.fromRGB(72, 196, 255)
__VW.highlight.OutlineTransparency = 0.1
__VW.highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
__VW.highlight.OutlineColor = Color3.new(1, 1, 1)
__VW.highlight.FillTransparency = 0.82
__VW.highlight.Parent = __VW.folder
__VW.highlight.Enabled = false
__VW.billboardGui = Instance.new("BillboardGui")
__VW.billboardGui.LightInfluence = 0
__VW.billboardGui.Enabled = false
__VW.billboardGui.StudsOffset = Vector3.new(0, 5, 0)
__VW.billboardGui.AlwaysOnTop = true
__VW.billboardGui.Size = UDim2.new(0, 200, 0, 54)
__VW.billboardGui.Parent = __VW.folder
__VW.textLabel2 = Instance.new("TextLabel")
__VW.textLabel2.TextColor3 = Color3.new(1, 1, 1)
__VW.textLabel2.Font = Enum.Font.Highway
__VW.textLabel2.BackgroundTransparency = 1
__VW.textLabel2.TextXAlignment = Enum.TextXAlignment.Center
__VW.textLabel2.TextTruncate = Enum.TextTruncate.AtEnd
__VW.textLabel2.Text = ""
__VW.textLabel2.TextSize = 18
__VW.textLabel2.Size = UDim2.new(1, 0, 0, 22)
__VW.textLabel2.Parent = __VW.billboardGui
__VW.uIStroke3 = Instance.new("UIStroke")
__VW.uIStroke3.Color = Color3.new(0, 0, 0)
__VW.uIStroke3.Transparency = 0.2
__VW.uIStroke3.Thickness = 1.5
__VW.uIStroke3.Parent = __VW.textLabel2
__VW.frame10 = Instance.new("Frame")
__VW.frame10.BackgroundTransparency = 0.35
__VW.frame10.Position = UDim2.new(0.1, 0, 0, 26)
__VW.frame10.Size = UDim2.new(0.8, 0, 0, 9)
__VW.frame10.BorderSizePixel = 0
__VW.frame10.BackgroundColor3 = Color3.new(0, 0, 0)
__VW.frame10.Parent = __VW.billboardGui
__VW.uICorner6 = Instance.new("UICorner")
__VW.uICorner6.CornerRadius = UDim.new(0, 5)
__VW.uICorner6.Parent = __VW.frame10
__VW.uIStroke4 = Instance.new("UIStroke")
__VW.uIStroke4.Color = Color3.new(1, 1, 1)
__VW.uIStroke4.Transparency = 0.6
__VW.uIStroke4.Thickness = 1
__VW.uIStroke4.Parent = __VW.frame10
__VW.frame11 = Instance.new("Frame")
__VW.frame11.BackgroundColor3 = Color3.new(1, 1, 1)
__VW.frame11.BorderSizePixel = 0
__VW.frame11.Size = UDim2.new(1, 0, 1, 0)
__VW.frame11.Parent = __VW.frame10
__VW.uICorner7 = Instance.new("UICorner")
__VW.uICorner7.CornerRadius = UDim.new(0, 5)
__VW.uICorner7.Parent = __VW.frame11
__VW.uIGradient2 = Instance.new("UIGradient")
__VW.uIGradient2.Color = ColorSequence.new(Color3.fromRGB(96, 228, 150), Color3.fromRGB(96, 228, 150))
__VW.uIGradient2.Rotation = 0
__VW.uIGradient2.Parent = __VW.frame11
__VW.textLabel3 = Instance.new("TextLabel")
__VW.textLabel3.TextColor3 = Color3.new(1, 1, 1)
__VW.textLabel3.TextTransparency = 0.15
__VW.textLabel3.Text = ""
__VW.textLabel3.Font = Enum.Font.Highway
__VW.textLabel3.BackgroundTransparency = 1
__VW.textLabel3.Position = UDim2.new(0, 0, 0, 36)
__VW.textLabel3.TextXAlignment = Enum.TextXAlignment.Center
__VW.textLabel3.TextTruncate = Enum.TextTruncate.AtEnd
__VW.textLabel3.TextSize = 13
__VW.textLabel3.Size = UDim2.new(1, 0, 0, 16)
__VW.textLabel3.Parent = __VW.billboardGui
__VW.uIStroke5 = Instance.new("UIStroke")
__VW.uIStroke5.Color = Color3.new(0, 0, 0)
__VW.uIStroke5.Transparency = 0.3
__VW.uIStroke5.Thickness = 1.2
__VW.uIStroke5.Parent = __VW.textLabel3
__VW.billboardGui2 = Instance.new("BillboardGui")
__VW.billboardGui2.LightInfluence = 0
__VW.billboardGui2.Enabled = false
__VW.billboardGui2.AlwaysOnTop = true
__VW.billboardGui2.Size = UDim2.new(0, 96, 0, 96)
__VW.billboardGui2.Parent = __VW.folder
__VW.frame12 = Instance.new("Frame")
__VW.frame12.AnchorPoint = Vector2.new(0.5, 0.5)
__VW.frame12.Size = UDim2.new(0.8, 0, 0.8, 0)
__VW.frame12.BackgroundTransparency = 1
__VW.frame12.Position = UDim2.new(0.5, 0, 0.5, 0)
__VW.frame12.Parent = __VW.billboardGui2
__VW.frame13 = Instance.new("Frame")
__VW.frame13.AnchorPoint = Vector2.new(0, 0)
__VW.frame13.Position = UDim2.new(0, 0, 0, 0)
__VW.frame13.BackgroundColor3 = Color3.fromRGB(72, 196, 255)
__VW.frame13.BorderSizePixel = 0
__VW.frame13.Size = UDim2.new(0, 16, 0, 3)
__VW.frame13.Parent = __VW.frame12
__VW.frame14 = Instance.new("Frame")
__VW.frame14.AnchorPoint = Vector2.new(0, 0)
__VW.frame14.Position = UDim2.new(0, 0, 0, 0)
__VW.frame14.BackgroundColor3 = Color3.fromRGB(72, 196, 255)
__VW.frame14.BorderSizePixel = 0
__VW.frame14.Size = UDim2.new(0, 3, 0, 16)
__VW.frame14.Parent = __VW.frame12
__VW.frame15 = Instance.new("Frame")
__VW.frame15.AnchorPoint = Vector2.new(1, 0)
__VW.frame15.Position = UDim2.new(1, 0, 0, 0)
__VW.frame15.BackgroundColor3 = Color3.fromRGB(72, 196, 255)
__VW.frame15.BorderSizePixel = 0
__VW.frame15.Size = UDim2.new(0, 16, 0, 3)
__VW.frame15.Parent = __VW.frame12
__VW.frame16 = Instance.new("Frame")
__VW.frame16.AnchorPoint = Vector2.new(1, 0)
__VW.frame16.Position = UDim2.new(1, 0, 0, 0)
__VW.frame16.BackgroundColor3 = Color3.fromRGB(72, 196, 255)
__VW.frame16.BorderSizePixel = 0
__VW.frame16.Size = UDim2.new(0, 3, 0, 16)
__VW.frame16.Parent = __VW.frame12
__VW.frame17 = Instance.new("Frame")
__VW.frame17.AnchorPoint = Vector2.new(0, 1)
__VW.frame17.Position = UDim2.new(0, 0, 1, 0)
__VW.frame17.BackgroundColor3 = Color3.fromRGB(72, 196, 255)
__VW.frame17.BorderSizePixel = 0
__VW.frame17.Size = UDim2.new(0, 16, 0, 3)
__VW.frame17.Parent = __VW.frame12
-- [aero] 23 statements like before, only with other names or numbers: local frame18 = Instance.new("Frame")
__VW.frame21 = Instance.new("Frame")
__VW.frame21.Size = UDim2.new(0.5, 0, 0.5, 0)
__VW.frame21.BackgroundTransparency = 1
__VW.frame21.Position = UDim2.new(0.5, 0, 0.5, 0)
__VW.frame21.Parent = __VW.billboardGui2
__VW.uIStroke6 = Instance.new("UIStroke")
__VW.uIStroke6.Thickness = 2
__VW.uIStroke6.Transparency = 0.2
__VW.uIStroke6.Color = Color3.fromRGB(72, 196, 255)
__VW.uIStroke6.Parent = __VW.frame21
__VW.uICorner8 = Instance.new("UICorner")
__VW.uICorner8.CornerRadius = UDim.new(0, 60)
__VW.uICorner8.Parent = __VW.frame21
__VW.tween = __VW.TweenService:Create(__VW.frame21, TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, -1), { Size = UDim2.new(1, 0, 1, 0) })
__VW.tween:Play()
__VW.tween2 = __VW.TweenService:Create(__VW.uIStroke6, TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, -1), { Transparency = 1 })
__VW.tween2:Play()
__VW.RunService.RenderStepped:Connect(function(deltaTime)
    __VW.screenGui.Enabled = false
end)
__VW.screenGui.Parent = CoreGui
__VW.currentCamera = workspace.CurrentCamera
getgenv().VW_BF_TaskWin = { h = 456, open = true, v = 5, w = 316, x = 8, y = 108 }
__VW.vW_BF_TaskWindow2 = Instance.new("ScreenGui")
__VW.vW_BF_TaskWindow2.Name = "VW_BF_TaskWindow"
__VW.vW_BF_TaskWindow2.DisplayOrder = 8
__VW.vW_BF_TaskWindow2.ResetOnSpawn = false
__VW.vW_BF_TaskWindow2.IgnoreGuiInset = true
__VW.vW_BF_TaskWindow2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
__VW.vW_BF_TaskWindow2.Parent = nil
__VW.window2 = Instance.new("Frame")
__VW.window2.ClipsDescendants = true
__VW.window2.Name = "Window"
__VW.window2.Position = UDim2.new(0, 8, 0, 108)
__VW.window2.BackgroundColor3 = Color3.new(1, 1, 1)
__VW.window2.BackgroundTransparency = 0.03
__VW.window2.BorderSizePixel = 0
__VW.window2.Size = UDim2.new(0, 316, 0, 456)
__VW.window2.Parent = __VW.vW_BF_TaskWindow2
__VW.uIGradient3 = Instance.new("UIGradient")
__VW.uIGradient3.Color = ColorSequence.new(Color3.fromRGB(16, 52, 92), Color3.fromRGB(6, 20, 40))
__VW.uIGradient3.Rotation = 90
__VW.uIGradient3.Parent = __VW.window2
__VW.uICorner9 = Instance.new("UICorner")
__VW.uICorner9.CornerRadius = UDim.new(0, 10)
__VW.uICorner9.Parent = __VW.window2
__VW.uIScale = Instance.new("UIScale")
__VW.uIScale.Parent = __VW.window2
__VW.uIScale.Scale = 1
__VW.uIStroke7 = Instance.new("UIStroke")
__VW.uIStroke7.Color = Color3.fromRGB(72, 196, 255)
__VW.uIStroke7.Transparency = 0.7
__VW.uIStroke7.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
__VW.uIStroke7.Thickness = 1
__VW.uIStroke7.Parent = __VW.window2
__VW.frame22 = Instance.new("Frame")
__VW.frame22.BackgroundTransparency = 0.3
__VW.frame22.Active = true
__VW.frame22.BackgroundColor3 = Color3.new(1, 1, 1)
__VW.frame22.BorderSizePixel = 0
__VW.frame22.Size = UDim2.new(1, 0, 0, 34)
__VW.frame22.Parent = __VW.window2
__VW.uIGradient4 = Instance.new("UIGradient")
__VW.uIGradient4.Color = ColorSequence.new(Color3.new(0, 0, 0), Color3.fromRGB(12, 40, 72))
__VW.uIGradient4.Rotation = 0
__VW.uIGradient4.Parent = __VW.frame22
__VW.frame23 = Instance.new("Frame")
__VW.frame23.Position = UDim2.new(0, 12, 0, 0)
__VW.frame23.BackgroundTransparency = 1
__VW.frame23.Size = UDim2.new(1, -170, 1, 0)
__VW.frame23.Parent = __VW.frame22
__VW.uIListLayout = Instance.new("UIListLayout")
__VW.uIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
__VW.uIListLayout.FillDirection = Enum.FillDirection.Horizontal
__VW.uIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
__VW.uIListLayout.Padding = UDim.new(0, 10)
__VW.uIListLayout.Parent = __VW.frame23
__VW.questsLabel = Instance.new("TextLabel")
__VW.questsLabel.LayoutOrder = 1
__VW.questsLabel.TextColor3 = Color3.new(1, 1, 1)
__VW.questsLabel.Text = "QUESTS"
__VW.questsLabel.Font = Enum.Font.Highway
__VW.questsLabel.BackgroundTransparency = 1
__VW.questsLabel.TextTruncate = Enum.TextTruncate.AtEnd
__VW.questsLabel.TextXAlignment = Enum.TextXAlignment.Left
__VW.questsLabel.AutomaticSize = Enum.AutomaticSize.X
__VW.questsLabel.TextSize = 22
__VW.questsLabel.Size = UDim2.new(0, 0, 0, 30)
__VW.questsLabel.Parent = __VW.frame23
__VW.questsLabel.Font = Enum.Font.Bangers
__VW.discordGgVoidwareButton = Instance.new("TextButton")
__VW.discordGgVoidwareButton.LayoutOrder = 2
__VW.discordGgVoidwareButton.TextColor3 = Color3.fromRGB(72, 196, 255)
__VW.discordGgVoidwareButton.Text = "discord.gg/voidware"
__VW.discordGgVoidwareButton.AutoButtonColor = false
__VW.discordGgVoidwareButton.Font = Enum.Font.Highway
__VW.discordGgVoidwareButton.BackgroundTransparency = 1
__VW.discordGgVoidwareButton.AutomaticSize = Enum.AutomaticSize.X
__VW.discordGgVoidwareButton.TextSize = 13
__VW.discordGgVoidwareButton.Size = UDim2.new(0, 0, 0, 30)
__VW.discordGgVoidwareButton.Parent = __VW.frame23
__VW.discordGgVoidwareButton.MouseEnter:Connect(function(x, y)
    local tween6 = __VW.TweenService:Create(__VW.discordGgVoidwareButton, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { TextColor3 = Color3.new(1, 1, 1) })
    tween6:Play()
end)
__VW.discordGgVoidwareButton.MouseLeave:Connect(function(x, y)
    local tween7 = __VW.TweenService:Create(__VW.discordGgVoidwareButton, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { TextColor3 = Color3.fromRGB(72, 196, 255) })
    tween7:Play()
end)
__VW.discordGgVoidwareButton.MouseButton1Click:Connect(function()
    setclipboard("https://discord.gg/voidware")
    __VW.library3:Notify("Discord link copied", 3)
end)
__VW.textButton = Instance.new("TextButton")
__VW.textButton.Font = Enum.Font.Highway
__VW.textButton.BackgroundTransparency = 1
__VW.textButton.Position = UDim2.new(1, -38, 0, 0)
__VW.textButton.TextColor3 = Color3.new(1, 1, 1)
__VW.textButton.Text = "–"
__VW.textButton.TextSize = 24
__VW.textButton.Size = UDim2.new(0, 38, 1, 0)
__VW.textButton.Parent = __VW.frame22
__VW.frame24 = Instance.new("Frame")
__VW.frame24.Position = UDim2.new(0, 0, 0, 34)
__VW.frame24.BackgroundTransparency = 1
__VW.frame24.Size = UDim2.new(1, 0, 1, -34)
__VW.frame24.Parent = __VW.window2
__VW.frame25 = Instance.new("Frame")
__VW.frame25.Size = UDim2.new(1, -24, 0.095, 0)
__VW.frame25.BackgroundTransparency = 1
__VW.frame25.Position = UDim2.new(0, 12, 0.02, 0)
__VW.frame25.Parent = __VW.frame24
__VW.frame26 = Instance.new("Frame")
__VW.frame26.BackgroundColor3 = Color3.new(1, 1, 1)
__VW.frame26.BorderSizePixel = 0
__VW.frame26.Size = UDim2.new(0, 46, 0, 36)
__VW.frame26.Parent = __VW.frame25
__VW.uIGradient5 = Instance.new("UIGradient")
__VW.uIGradient5.Color = ColorSequence.new(Color3.fromRGB(255, 226, 130), Color3.fromRGB(224, 150, 40))
__VW.uIGradient5.Rotation = 90
__VW.uIGradient5.Parent = __VW.frame26
__VW.uICorner10 = Instance.new("UICorner")
__VW.uICorner10.CornerRadius = UDim.new(0, 7)
__VW.uICorner10.Parent = __VW.frame26
__VW.textLabel4 = Instance.new("TextLabel")
__VW.textLabel4.Font = Enum.Font.Highway
__VW.textLabel4.BackgroundTransparency = 1
__VW.textLabel4.TextColor3 = Color3.fromRGB(40, 24, 0)
__VW.textLabel4.TextTruncate = Enum.TextTruncate.AtEnd
__VW.textLabel4.Text = "1"
__VW.textLabel4.TextXAlignment = Enum.TextXAlignment.Center
__VW.textLabel4.Size = UDim2.new(1, 0, 1, 0)
__VW.textLabel4.Parent = __VW.frame26
__VW.textLabel4.TextScaled = true
__VW.uITextSizeConstraint = Instance.new("UITextSizeConstraint")
__VW.uITextSizeConstraint.MaxTextSize = 22
__VW.uITextSizeConstraint.MinTextSize = 7
__VW.uITextSizeConstraint.Parent = __VW.textLabel4
__VW.frame27 = Instance.new("Frame")
__VW.frame27.BackgroundTransparency = 1
__VW.frame27.Size = UDim2.new(1, 0, 1, 0)
__VW.frame27.Parent = __VW.frame25
__VW.level1Label = Instance.new("TextLabel")
__VW.level1Label.Font = Enum.Font.Highway
__VW.level1Label.BackgroundTransparency = 1
__VW.level1Label.TextColor3 = Color3.new(1, 1, 1)
__VW.level1Label.TextTruncate = Enum.TextTruncate.AtEnd
__VW.level1Label.Text = "Level 1"
__VW.level1Label.TextXAlignment = Enum.TextXAlignment.Left
__VW.level1Label.Size = UDim2.new(0.55, 0, 0.5, 0)
__VW.level1Label.Parent = __VW.frame27
__VW.level1Label.TextScaled = true
__VW.uITextSizeConstraint2 = Instance.new("UITextSizeConstraint")
__VW.uITextSizeConstraint2.MaxTextSize = 15
__VW.uITextSizeConstraint2.MinTextSize = 7
__VW.uITextSizeConstraint2.Parent = __VW.level1Label
__VW.textLabel5 = Instance.new("TextLabel")
__VW.textLabel5.TextColor3 = Color3.new(1, 1, 1)
__VW.textLabel5.TextTransparency = 0.25
__VW.textLabel5.Text = " "
__VW.textLabel5.Font = Enum.Font.Highway
__VW.textLabel5.BackgroundTransparency = 1
__VW.textLabel5.TextXAlignment = Enum.TextXAlignment.Right
__VW.textLabel5.TextTruncate = Enum.TextTruncate.AtEnd
__VW.textLabel5.Position = UDim2.new(0.55, 0, 0, 0)
__VW.textLabel5.Size = UDim2.new(0.45, 0, 0.5, 0)
__VW.textLabel5.Parent = __VW.frame27
__VW.textLabel5.TextScaled = true
__VW.uITextSizeConstraint3 = Instance.new("UITextSizeConstraint")
__VW.uITextSizeConstraint3.MaxTextSize = 13
__VW.uITextSizeConstraint3.MinTextSize = 7
__VW.uITextSizeConstraint3.Parent = __VW.textLabel5
__VW.frame28 = Instance.new("Frame")
__VW.frame28.BackgroundTransparency = 0.45
__VW.frame28.Position = UDim2.new(0, 0, 0.64, 0)
__VW.frame28.BackgroundColor3 = Color3.new(0, 0, 0)
__VW.frame28.BorderSizePixel = 0
__VW.frame28.Size = UDim2.new(1, 0, 0.28, 0)
__VW.frame28.Parent = __VW.frame27
__VW.uICorner11 = Instance.new("UICorner")
__VW.uICorner11.CornerRadius = UDim.new(0, 20)
__VW.uICorner11.Parent = __VW.frame28
__VW.frame29 = Instance.new("Frame")
__VW.frame29.ClipsDescendants = true
__VW.frame29.BackgroundColor3 = Color3.new(1, 1, 1)
__VW.frame29.BorderSizePixel = 0
__VW.frame29.Size = UDim2.new(0, 0, 1, 0)
__VW.frame29.Parent = __VW.frame28
__VW.uIGradient6 = Instance.new("UIGradient")
__VW.uIGradient6.Color = ColorSequence.new(Color3.fromRGB(72, 196, 255), Color3.fromRGB(96, 228, 150))
__VW.uIGradient6.Rotation = 0
__VW.uIGradient6.Parent = __VW.frame29
__VW.uICorner12 = Instance.new("UICorner")
__VW.uICorner12.CornerRadius = UDim.new(0, 20)
__VW.uICorner12.Parent = __VW.frame29
__VW.frame30 = Instance.new("Frame")
__VW.frame30.BackgroundTransparency = 0.7
__VW.frame30.Position = UDim2.new(-0.3, 0, 0, 0)
__VW.frame30.BackgroundColor3 = Color3.new(1, 1, 1)
__VW.frame30.BorderSizePixel = 0
__VW.frame30.Size = UDim2.new(0.25, 0, 1, 0)
__VW.frame30.Parent = __VW.frame29
__VW.tween3 = __VW.TweenService:Create(__VW.frame30, TweenInfo.new(1.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1), { Position = UDim2.new(1.1, 0, 0, 0) })
__VW.tween3:Play()
__VW.frame25:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
    __VW.frame26.Size = UDim2.new(0, 50, 0, 40)
    __VW.frame27.Position = UDim2.new(0, 60, 0, 0)
    __VW.frame27.Size = UDim2.new(1, -60, 1, 0)
end)
__VW.frame31 = Instance.new("Frame")
__VW.frame31.Size = UDim2.new(1, -24, 0.28, 0)
__VW.frame31.BackgroundTransparency = 1
__VW.frame31.Position = UDim2.new(0, 12, 0.13, 0)
__VW.frame31.Parent = __VW.frame24
__VW.frame32 = Instance.new("Frame")
__VW.frame32.Size = UDim2.new(1, 0, 0.17, 0)
__VW.frame32.BackgroundTransparency = 1
__VW.frame32.Position = UDim2.new(0, 0, 0, 0)
__VW.frame32.Parent = __VW.frame31
__VW.imageLabel = Instance.new("ImageLabel")
__VW.imageLabel.ScaleType = Enum.ScaleType.Fit
__VW.imageLabel.BackgroundTransparency = 1
__VW.imageLabel.Position = UDim2.new(0, 0, 0.1, 0)
__VW.imageLabel.ImageTransparency = 0.5
__VW.imageLabel.Size = UDim2.new(0.8, 0, 0.8, 0)
__VW.imageLabel.Parent = __VW.frame32
__VW.uIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint")
__VW.uIAspectRatioConstraint.AspectRatio = 1
__VW.uIAspectRatioConstraint.Parent = __VW.imageLabel
__VW.textLabel6 = Instance.new("TextLabel")
__VW.textLabel6.TextColor3 = Color3.new(1, 1, 1)
__VW.textLabel6.TextTransparency = 0.5
__VW.textLabel6.Text = " "
__VW.textLabel6.Font = Enum.Font.Highway
__VW.textLabel6.BackgroundTransparency = 1
__VW.textLabel6.Position = UDim2.new(0, 24, 0, 0)
__VW.textLabel6.TextTruncate = Enum.TextTruncate.AtEnd
__VW.textLabel6.TextXAlignment = Enum.TextXAlignment.Left
__VW.textLabel6.Size = UDim2.new(1, -24, 1, 0)
__VW.textLabel6.Parent = __VW.frame32
__VW.textLabel6.TextScaled = true
__VW.uITextSizeConstraint4 = Instance.new("UITextSizeConstraint")
__VW.uITextSizeConstraint4.MaxTextSize = 14
__VW.uITextSizeConstraint4.MinTextSize = 7
__VW.uITextSizeConstraint4.Parent = __VW.textLabel6
__VW.frame33 = Instance.new("Frame")
__VW.frame33.Size = UDim2.new(1, 0, 0.17, 0)
__VW.frame33.BackgroundTransparency = 1
__VW.frame33.Position = UDim2.new(0, 0, 0.83, 0)
__VW.frame33.Parent = __VW.frame31
__VW.imageLabel2 = Instance.new("ImageLabel")
__VW.imageLabel2.ScaleType = Enum.ScaleType.Fit
__VW.imageLabel2.BackgroundTransparency = 1
__VW.imageLabel2.Position = UDim2.new(0, 0, 0.1, 0)
__VW.imageLabel2.ImageTransparency = 0.5
__VW.imageLabel2.Size = UDim2.new(0.8, 0, 0.8, 0)
__VW.imageLabel2.Parent = __VW.frame33
__VW.uIAspectRatioConstraint2 = Instance.new("UIAspectRatioConstraint")
__VW.uIAspectRatioConstraint2.AspectRatio = 1
__VW.uIAspectRatioConstraint2.Parent = __VW.imageLabel2
__VW.textLabel7 = Instance.new("TextLabel")
__VW.textLabel7.TextColor3 = Color3.new(1, 1, 1)
__VW.textLabel7.TextTransparency = 0.5
__VW.textLabel7.Text = " "
__VW.textLabel7.Font = Enum.Font.Highway
__VW.textLabel7.BackgroundTransparency = 1
__VW.textLabel7.Position = UDim2.new(0, 24, 0, 0)
__VW.textLabel7.TextTruncate = Enum.TextTruncate.AtEnd
__VW.textLabel7.TextXAlignment = Enum.TextXAlignment.Left
__VW.textLabel7.Size = UDim2.new(1, -24, 1, 0)
__VW.textLabel7.Parent = __VW.frame33
__VW.textLabel7.TextScaled = true
__VW.uITextSizeConstraint5 = Instance.new("UITextSizeConstraint")
__VW.uITextSizeConstraint5.MaxTextSize = 14
__VW.uITextSizeConstraint5.MinTextSize = 7
__VW.uITextSizeConstraint5.Parent = __VW.textLabel7
__VW.frame34 = Instance.new("Frame")
__VW.frame34.BackgroundTransparency = 0.08
__VW.frame34.Position = UDim2.new(0, 0, 0.2, 0)
__VW.frame34.ClipsDescendants = true
__VW.frame34.Size = UDim2.new(1, 0, 0.6, 0)
__VW.frame34.BorderSizePixel = 0
__VW.frame34.BackgroundColor3 = Color3.new(1, 1, 1)
__VW.frame34.Parent = __VW.frame31
__VW.uIGradient7 = Instance.new("UIGradient")
__VW.uIGradient7.Color = ColorSequence.new(Color3.fromRGB(34, 104, 164), Color3.fromRGB(14, 48, 88))
__VW.uIGradient7.Rotation = 0
__VW.uIGradient7.Parent = __VW.frame34
__VW.uICorner13 = Instance.new("UICorner")
__VW.uICorner13.CornerRadius = UDim.new(0, 8)
__VW.uICorner13.Parent = __VW.frame34
__VW.uIStroke8 = Instance.new("UIStroke")
__VW.uIStroke8.Color = Color3.fromRGB(72, 196, 255)
__VW.uIStroke8.Transparency = 0.5
__VW.uIStroke8.Thickness = 1.2
__VW.uIStroke8.Parent = __VW.frame34
__VW.frame35 = Instance.new("Frame")
__VW.frame35.BackgroundColor3 = Color3.fromRGB(72, 196, 255)
__VW.frame35.BorderSizePixel = 0
__VW.frame35.Size = UDim2.new(0, 4, 1, 0)
__VW.frame35.Parent = __VW.frame34
__VW.tween4 = __VW.TweenService:Create(__VW.frame35, TweenInfo.new(0.9, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { BackgroundTransparency = 0.7 })
__VW.tween4:Play()
__VW.frame36 = Instance.new("Frame")
__VW.frame36.Rotation = 0
__VW.frame36.BackgroundTransparency = 0.88
__VW.frame36.Position = UDim2.new(-0.3, 0, 0, 0)
__VW.frame36.BackgroundColor3 = Color3.new(1, 1, 1)
__VW.frame36.BorderSizePixel = 0
__VW.frame36.Size = UDim2.new(0.18, 0, 1, 0)
__VW.frame36.Parent = __VW.frame34
__VW.frame37 = Instance.new("Frame")
__VW.frame37.AnchorPoint = Vector2.new(0, 0.5)
__VW.frame37.BackgroundTransparency = 0.5
__VW.frame37.Position = UDim2.new(0, 14, 0.5, 0)
__VW.frame37.BackgroundColor3 = Color3.new(0, 0, 0)
__VW.frame37.BorderSizePixel = 0
__VW.frame37.Size = UDim2.new(0.7, 0, 0.7, 0)
__VW.frame37.Parent = __VW.frame34
__VW.uIAspectRatioConstraint3 = Instance.new("UIAspectRatioConstraint")
__VW.uIAspectRatioConstraint3.AspectRatio = 1
__VW.uIAspectRatioConstraint3.Parent = __VW.frame37
__VW.uICorner14 = Instance.new("UICorner")
__VW.uICorner14.CornerRadius = UDim.new(0, 8)
__VW.uICorner14.Parent = __VW.frame37
__VW.uIStroke9 = Instance.new("UIStroke")
__VW.uIStroke9.Color = Color3.fromRGB(72, 196, 255)
__VW.uIStroke9.Transparency = 0.4
__VW.uIStroke9.Thickness = 1.5
__VW.uIStroke9.Parent = __VW.frame37
__VW.imageLabel3 = Instance.new("ImageLabel")
__VW.imageLabel3.Position = UDim2.new(0.07, 0, 0.07, 0)
__VW.imageLabel3.ScaleType = Enum.ScaleType.Fit
__VW.imageLabel3.BackgroundTransparency = 1
__VW.imageLabel3.Size = UDim2.new(0.86, 0, 0.86, 0)
__VW.imageLabel3.Parent = __VW.frame37
__VW.uICorner15 = Instance.new("UICorner")
__VW.uICorner15.CornerRadius = UDim.new(0, 6)
__VW.uICorner15.Parent = __VW.imageLabel3
__VW.uIScale2 = Instance.new("UIScale")
__VW.uIScale2.Parent = __VW.frame37
__VW.idleLabel = Instance.new("TextLabel")
__VW.idleLabel.TextColor3 = Color3.new(1, 1, 1)
__VW.idleLabel.Text = "IDLE"
__VW.idleLabel.TextTruncate = Enum.TextTruncate.AtEnd
__VW.idleLabel.AnchorPoint = Vector2.new(1, 0)
__VW.idleLabel.Font = Enum.Font.Highway
__VW.idleLabel.BackgroundTransparency = 1
__VW.idleLabel.TextXAlignment = Enum.TextXAlignment.Center
__VW.idleLabel.BackgroundColor3 = Color3.fromRGB(140, 170, 200)
__VW.idleLabel.Position = UDim2.new(1, -8, 0, 7)
__VW.idleLabel.TextSize = 11
__VW.idleLabel.Size = UDim2.new(0, 60, 0, 16)
__VW.idleLabel.Parent = __VW.frame34
__VW.idleLabel.BackgroundTransparency = 0.45
__VW.uICorner16 = Instance.new("UICorner")
__VW.uICorner16.CornerRadius = UDim.new(0, 8)
__VW.uICorner16.Parent = __VW.idleLabel
__VW.frame38 = Instance.new("Frame")
__VW.frame38.Size = UDim2.new(1, 0, 1, 0)
__VW.frame38.BackgroundTransparency = 1
__VW.frame38.Position = UDim2.new(0, 0, 0, 0)
__VW.frame38.Parent = __VW.frame34
__VW.frame34:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
    __VW.frame38.Position = UDim2.new(0, 75, 0, 0)
    __VW.frame38.Size = UDim2.new(1, -83, 1, 0)
end)
__VW.uIScale:GetPropertyChangedSignal("Scale"):Connect(function()
    __VW.frame26.Size = UDim2.new(0, 50, 0, 40)
    __VW.frame27.Position = UDim2.new(0, 60, 0, 0)
    __VW.frame27.Size = UDim2.new(1, -60, 1, 0)
    __VW.frame38.Position = UDim2.new(0, 75, 0, 0)
    __VW.frame38.Size = UDim2.new(1, -83, 1, 0)
end)
__VW.startingLabel = Instance.new("TextLabel")
__VW.startingLabel.TextTruncate = Enum.TextTruncate.AtEnd
__VW.startingLabel.Font = Enum.Font.Highway
__VW.startingLabel.BackgroundTransparency = 1
__VW.startingLabel.Position = UDim2.new(0, 0, 0.2, 0)
__VW.startingLabel.TextXAlignment = Enum.TextXAlignment.Left
__VW.startingLabel.Text = "Starting"
__VW.startingLabel.TextColor3 = Color3.new(1, 1, 1)
__VW.startingLabel.Size = UDim2.new(1, -66, 0.34, 0)
__VW.startingLabel.Parent = __VW.frame38
__VW.startingLabel.TextScaled = true
__VW.uITextSizeConstraint6 = Instance.new("UITextSizeConstraint")
__VW.uITextSizeConstraint6.MaxTextSize = 22
__VW.uITextSizeConstraint6.MinTextSize = 7
__VW.uITextSizeConstraint6.Parent = __VW.startingLabel
__VW.textLabel8 = Instance.new("TextLabel")
__VW.textLabel8.TextColor3 = Color3.new(1, 1, 1)
__VW.textLabel8.TextTransparency = 0.2
__VW.textLabel8.Text = " "
__VW.textLabel8.Font = Enum.Font.Highway
__VW.textLabel8.BackgroundTransparency = 1
__VW.textLabel8.Position = UDim2.new(0, 0, 0.56, 0)
__VW.textLabel8.TextTruncate = Enum.TextTruncate.AtEnd
-- [aero] 8 statements like before, only with other names or numbers: textLabel8.TextXAlignment = Enum.TextXAlignment.Left
__VW.textLabel9 = Instance.new("TextLabel")
__VW.textLabel9.TextTruncate = Enum.TextTruncate.AtEnd
__VW.textLabel9.Font = Enum.Font.Highway
__VW.textLabel9.BackgroundTransparency = 1
__VW.textLabel9.Position = UDim2.new(0.6, 0, 0.56, 0)
__VW.textLabel9.TextColor3 = Color3.fromRGB(255, 208, 96)
__VW.textLabel9.Text = " "
__VW.textLabel9.TextXAlignment = Enum.TextXAlignment.Right
-- [aero] 8 statements like before, only with other names or numbers: textLabel9.Size = UDim2.new(0.4, 0, 0.22, 0)
__VW.frame39 = Instance.new("Frame")
__VW.frame39.BackgroundTransparency = 0.5
__VW.frame39.Position = UDim2.new(0, 0, 0.84, 0)
__VW.frame39.Size = UDim2.new(1, 0, 0.06, 0)
__VW.frame39.BorderSizePixel = 0
__VW.frame39.BackgroundColor3 = Color3.new(0, 0, 0)
__VW.frame39.Parent = __VW.frame38
__VW.uICorner17 = Instance.new("UICorner")
__VW.uICorner17.CornerRadius = UDim.new(0, 10)
__VW.uICorner17.Parent = __VW.frame39
__VW.frame40 = Instance.new("Frame")
__VW.frame40.BackgroundColor3 = Color3.new(1, 1, 1)
__VW.frame40.BorderSizePixel = 0
__VW.frame40.Size = UDim2.new(0, 0, 1, 0)
-- [aero] 8 statements like before, only with other names or numbers: frame40.Parent = frame39
__VW.frame41 = Instance.new("Frame")
__VW.frame41.BackgroundTransparency = 0.4
__VW.frame41.Position = UDim2.new(0, 12, 0.42, 0)
__VW.frame41.ClipsDescendants = true
__VW.frame41.Size = UDim2.new(1, -24, 0.19, 0)
__VW.frame41.BorderSizePixel = 0
__VW.frame41.BackgroundColor3 = Color3.new(0, 0, 0)
__VW.frame41.Parent = __VW.frame24
__VW.uICorner19 = Instance.new("UICorner")
__VW.uICorner19.CornerRadius = UDim.new(0, 8)
__VW.uICorner19.Parent = __VW.frame41
__VW.uIStroke10 = Instance.new("UIStroke")
__VW.uIStroke10.Color = Color3.fromRGB(72, 196, 255)
__VW.uIStroke10.Transparency = 0.8
__VW.uIStroke10.Thickness = 1
__VW.uIStroke10.Parent = __VW.frame41
__VW.frame42 = Instance.new("Frame")
__VW.frame42.BackgroundTransparency = 1
-- [aero] 9 statements like before, only with other names or numbers: frame42.Size = UDim2.new(1, 0, 0.21, 0)
__VW.uICorner20 = Instance.new("UICorner")
__VW.uICorner20.CornerRadius = UDim.new(0, 4)
__VW.frame43 = Instance.new("Frame")
__VW.uICorner20.Parent = __VW.frame43
__VW.tween5 = __VW.TweenService:Create(__VW.frame43, TweenInfo.new(0.7, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { BackgroundTransparency = 0.75 })
__VW.tween5:Play()
__VW.agentLabel = Instance.new("TextLabel")
__VW.agentLabel.TextTruncate = Enum.TextTruncate.AtEnd
__VW.agentLabel.Font = Enum.Font.GothamBold
__VW.agentLabel.BackgroundTransparency = 1
__VW.agentLabel.Position = UDim2.new(0, 24, 0, 0)
__VW.agentLabel.TextXAlignment = Enum.TextXAlignment.Left
__VW.agentLabel.Text = "AGENT"
__VW.agentLabel.TextColor3 = Color3.fromRGB(72, 196, 255)
-- [aero] 8 statements like before, only with other names or numbers: agentLabel.Size = UDim2.new(0.3, 0, 1, 0)
__VW.textLabel10 = Instance.new("TextLabel")
__VW.textLabel10.TextColor3 = Color3.new(1, 1, 1)
__VW.textLabel10.TextTransparency = 0.35
__VW.textLabel10.Text = " "
__VW.textLabel10.Font = Enum.Font.Highway
__VW.textLabel10.BackgroundTransparency = 1
__VW.textLabel10.TextXAlignment = Enum.TextXAlignment.Right
__VW.textLabel10.TextTruncate = Enum.TextTruncate.AtEnd
__VW.textLabel10.Position = UDim2.new(0.3, 0, 0, 0)
-- [aero] 8 statements like before, only with other names or numbers: textLabel10.Size = UDim2.new(0.7, -10, 1, 0)
__VW.frame44 = Instance.new("Frame")
__VW.frame44.ClipsDescendants = true
__VW.frame44.Size = UDim2.new(1, 0, 0.75, 0)
__VW.frame44.BackgroundTransparency = 1
__VW.frame44.Position = UDim2.new(0, 0, 0.23, 0)
__VW.frame44.Parent = __VW.frame41
__VW.frame45 = Instance.new("Frame")
__VW.frame45.Size = UDim2.new(1, -24, 0.12, 0)
__VW.frame45.BackgroundTransparency = 1
__VW.frame45.Position = UDim2.new(0, 12, 0.815, 0)
__VW.frame45.Parent = __VW.frame24
__VW.uIGridLayout = Instance.new("UIGridLayout")
__VW.uIGridLayout.FillDirection = Enum.FillDirection.Horizontal
__VW.uIGridLayout.CellPadding = UDim2.new(0, 8, 0, 0)
__VW.uIGridLayout.CellSize = UDim2.new(0.25, -6, 1, 0)
__VW.uIGridLayout.Parent = __VW.frame45
__VW.frame46 = Instance.new("Frame")
__VW.frame46.ClipsDescendants = true
__VW.frame46.BorderSizePixel = 0
__VW.frame46.BackgroundTransparency = 0.5
__VW.frame46.BackgroundColor3 = Color3.new(0, 0, 0)
__VW.frame46.Parent = __VW.frame45
__VW.uICorner21 = Instance.new("UICorner")
__VW.uICorner21.CornerRadius = UDim.new(0, 6)
__VW.uICorner21.Parent = __VW.frame46
__VW.frame47 = Instance.new("Frame")
__VW.frame47.AnchorPoint = Vector2.new(0, 1)
__VW.frame47.BackgroundTransparency = 0.7
__VW.frame47.Position = UDim2.new(0, 1, 1, 0)
__VW.frame47.BackgroundColor3 = Color3.fromRGB(72, 196, 255)
__VW.frame47.BorderSizePixel = 0
__VW.frame47.Size = UDim2.new(0.071428575, -2, 0, 0)
__VW.frame47.Parent = __VW.frame46
__VW.frame48 = Instance.new("Frame")
__VW.frame48.AnchorPoint = Vector2.new(0, 1)
__VW.frame48.BackgroundTransparency = 0.7
__VW.frame48.Position = UDim2.new(0.071428575, 1, 1, 0)
__VW.frame48.BackgroundColor3 = Color3.fromRGB(72, 196, 255)
__VW.frame48.BorderSizePixel = 0
__VW.frame48.Size = UDim2.new(0.071428575, -2, 0, 0)
__VW.frame48.Parent = __VW.frame46
__VW.frame49 = Instance.new("Frame")
__VW.frame49.AnchorPoint = Vector2.new(0, 1)
__VW.frame49.BackgroundTransparency = 0.7
__VW.frame49.Position = UDim2.new(0.14285715, 1, 1, 0)
__VW.frame49.BackgroundColor3 = Color3.fromRGB(72, 196, 255)
__VW.frame49.BorderSizePixel = 0
__VW.frame49.Size = UDim2.new(0.071428575, -2, 0, 0)
__VW.frame49.Parent = __VW.frame46
-- [aero] 88 statements like before, only with other names or numbers: local frame50 = Instance.new("Frame")
__VW.textLabel11 = Instance.new("TextLabel")
__VW.textLabel11.TextTruncate = Enum.TextTruncate.AtEnd
__VW.textLabel11.Font = Enum.Font.GothamBold
__VW.textLabel11.BackgroundTransparency = 1
__VW.textLabel11.Position = UDim2.new(0.06, 0, 0.05, 0)
__VW.textLabel11.TextXAlignment = Enum.TextXAlignment.Left
__VW.textLabel11.Text = "-"
__VW.textLabel11.TextColor3 = Color3.fromRGB(255, 208, 96)
-- [aero] 10 statements like before, only with other names or numbers: textLabel11.Size = UDim2.new(0.88, 0, 0.5, 0)
__VW.expMinLabel = Instance.new("TextLabel")
__VW.expMinLabel.Text = "Exp / min"
-- [aero] 13 statements like before, only with other names or numbers: expMinLabel.Font = Enum.Font.Highway
__VW.textLabel12 = Instance.new("TextLabel")
__VW.textLabel12.TextTruncate = Enum.TextTruncate.AtEnd
__VW.textLabel12.Font = Enum.Font.Highway
__VW.textLabel12.BackgroundTransparency = 1
__VW.textLabel12.Position = UDim2.new(0.06, 0, 0.77, 0)
__VW.textLabel12.TextXAlignment = Enum.TextXAlignment.Left
__VW.textLabel12.Text = " "
__VW.textLabel12.TextColor3 = Color3.fromRGB(96, 228, 150)
-- [aero] 8 statements like before, only with other names or numbers: textLabel12.Size = UDim2.new(0.88, 0, 0.2, 0)
__VW.frame61 = Instance.new("Frame")
__VW.frame61.ClipsDescendants = true
__VW.frame61.BorderSizePixel = 0
__VW.frame61.BackgroundTransparency = 0.5
__VW.frame61.BackgroundColor3 = Color3.new(0, 0, 0)
__VW.frame61.Parent = __VW.frame45
__VW.uICorner22 = Instance.new("UICorner")
__VW.uICorner22.CornerRadius = UDim.new(0, 6)
__VW.uICorner22.Parent = __VW.frame61
__VW.textLabel13 = Instance.new("TextLabel")
__VW.textLabel13.TextTruncate = Enum.TextTruncate.AtEnd
__VW.textLabel13.Font = Enum.Font.GothamBold
__VW.textLabel13.BackgroundTransparency = 1
__VW.textLabel13.Position = UDim2.new(0.06, 0, 0.05, 0)
__VW.textLabel13.TextXAlignment = Enum.TextXAlignment.Left
__VW.textLabel13.Text = "-"
-- [aero] 11 statements like before, only with other names or numbers: textLabel13.TextColor3 = Color3.fromRGB(255, 208, 96)
__VW.levelsHourLabel = Instance.new("TextLabel")
__VW.levelsHourLabel.Text = "Levels / hour"
-- [aero] 13 statements like before, only with other names or numbers: levelsHourLabel.Font = Enum.Font.Highway
__VW.textLabel14 = Instance.new("TextLabel")
__VW.textLabel14.TextTruncate = Enum.TextTruncate.AtEnd
__VW.textLabel14.Font = Enum.Font.Highway
__VW.textLabel14.BackgroundTransparency = 1
__VW.textLabel14.Position = UDim2.new(0.06, 0, 0.77, 0)
__VW.textLabel14.TextXAlignment = Enum.TextXAlignment.Left
__VW.textLabel14.Text = " "
-- [aero] 9 statements like before, only with other names or numbers: textLabel14.TextColor3 = Color3.fromRGB(96, 228, 150)
__VW.frame62 = Instance.new("Frame")
__VW.frame62.ClipsDescendants = true
__VW.frame62.BorderSizePixel = 0
__VW.frame62.BackgroundTransparency = 0.5
__VW.frame62.BackgroundColor3 = Color3.new(0, 0, 0)
__VW.frame62.Parent = __VW.frame45
__VW.uICorner23 = Instance.new("UICorner")
__VW.uICorner23.CornerRadius = UDim.new(0, 6)
__VW.uICorner23.Parent = __VW.frame62
__VW.textLabel15 = Instance.new("TextLabel")
__VW.textLabel15.TextTruncate = Enum.TextTruncate.AtEnd
__VW.textLabel15.Font = Enum.Font.GothamBold
__VW.textLabel15.BackgroundTransparency = 1
__VW.textLabel15.Position = UDim2.new(0.06, 0, 0.05, 0)
__VW.textLabel15.TextXAlignment = Enum.TextXAlignment.Left
__VW.textLabel15.Text = "-"
-- [aero] 11 statements like before, only with other names or numbers: textLabel15.TextColor3 = Color3.fromRGB(255, 208, 96)
__VW.beliLabel = Instance.new("TextLabel")
__VW.beliLabel.Text = "Beli"
-- [aero] 17 statements like before, only with other names or numbers: beliLabel.Font = Enum.Font.Highway
__VW.textLabel16 = Instance.new("TextLabel")
__VW.textLabel16.TextXAlignment = Enum.TextXAlignment.Left
__VW.textLabel16.Text = " "
-- [aero] 10 statements like before, only with other names or numbers: textLabel16.TextColor3 = Color3.fromRGB(96, 228, 150)
__VW.frame63 = Instance.new("Frame")
__VW.frame63.BorderSizePixel = 0
__VW.frame63.BackgroundTransparency = 0.5
__VW.frame63.BackgroundColor3 = Color3.new(0, 0, 0)
__VW.frame63.Parent = __VW.frame45
__VW.uICorner24 = Instance.new("UICorner")
__VW.uICorner24.CornerRadius = UDim.new(0, 6)
__VW.uICorner24.Parent = __VW.frame63
-- [aero] 18 statements like before, only with other names or numbers: local textLabel17 = Instance.new("TextLabel")
__VW.runningLabel = Instance.new("TextLabel")
__VW.runningLabel.Text = "Running"
-- [aero] 30 statements like before, only with other names or numbers: runningLabel.Font = Enum.Font.Highway
__VW.frame64 = Instance.new("Frame")
__VW.frame64.ClipsDescendants = true
__VW.frame64.Size = UDim2.new(1, -24, 0.17, 0)
__VW.frame64.BorderSizePixel = 0
__VW.frame64.BackgroundColor3 = Color3.new(0, 0, 0)
__VW.frame64.Parent = __VW.frame24
-- [aero] 8 statements like before, only with other names or numbers: local uICorner25 = Instance.new("UICorner")
__VW.forecastLabel = Instance.new("TextLabel")
__VW.forecastLabel.TextTruncate = Enum.TextTruncate.AtEnd
__VW.forecastLabel.Font = Enum.Font.GothamBold
__VW.forecastLabel.BackgroundTransparency = 1
__VW.forecastLabel.Position = UDim2.new(0, 10, 0, 0)
__VW.forecastLabel.TextXAlignment = Enum.TextXAlignment.Left
__VW.forecastLabel.Text = "FORECAST"
-- [aero] 11 statements like before, only with other names or numbers: forecastLabel.TextColor3 = Color3.fromRGB(255, 208, 96)
__VW.averageOfTheLabel = Instance.new("TextLabel")
__VW.averageOfTheLabel.Text = "average of the last 5 minutes"
__VW.averageOfTheLabel.Font = Enum.Font.Highway
__VW.averageOfTheLabel.BackgroundTransparency = 1
__VW.averageOfTheLabel.TextXAlignment = Enum.TextXAlignment.Right
__VW.averageOfTheLabel.TextTruncate = Enum.TextTruncate.AtEnd
__VW.averageOfTheLabel.Position = UDim2.new(0.4, 0, 0, 0)
-- [aero] 8 statements like before, only with other names or numbers: averageOfTheLabel.Size = UDim2.new(0.6, -10, 0.2, 0)
__VW.frame65 = Instance.new("Frame")
__VW.frame65.Size = UDim2.new(1, 0, 0.26, 0)
__VW.frame65.BackgroundTransparency = 1
__VW.frame65.Position = UDim2.new(0, 0, 0.21, 0)
__VW.frame65.Parent = __VW.frame64
__VW.imageLabel4 = Instance.new("ImageLabel")
__VW.imageLabel4.Size = UDim2.new(0.7, 0, 0.7, 0)
__VW.imageLabel4.ScaleType = Enum.ScaleType.Fit
__VW.imageLabel4.BackgroundTransparency = 1
__VW.imageLabel4.Position = UDim2.new(0, 10, 0.12, 0)
__VW.imageLabel4.Parent = __VW.frame65
__VW.uIAspectRatioConstraint4 = Instance.new("UIAspectRatioConstraint")
__VW.uIAspectRatioConstraint4.AspectRatio = 1
__VW.uIAspectRatioConstraint4.Parent = __VW.imageLabel4
__VW.textLabel19 = Instance.new("TextLabel")
__VW.textLabel19.TextTruncate = Enum.TextTruncate.AtEnd
__VW.textLabel19.Font = Enum.Font.Highway
__VW.textLabel19.BackgroundTransparency = 1
__VW.textLabel19.Position = UDim2.new(0, 32, 0, 0)
__VW.textLabel19.TextXAlignment = Enum.TextXAlignment.Left
__VW.textLabel19.Text = " "
__VW.textLabel19.TextColor3 = Color3.new(1, 1, 1)
-- [aero] 9 statements like before, only with other names or numbers: textLabel19.Size = UDim2.new(0.6, -32, 0.85, 0)
__VW.textLabel20 = Instance.new("TextLabel")
__VW.textLabel20.Font = Enum.Font.GothamBold
__VW.textLabel20.BackgroundTransparency = 1
__VW.textLabel20.Position = UDim2.new(0.6, 0, 0, 0)
__VW.textLabel20.TextColor3 = Color3.fromRGB(255, 208, 96)
__VW.textLabel20.Text = " "
__VW.textLabel20.TextXAlignment = Enum.TextXAlignment.Right
-- [aero] 10 statements like before, only with other names or numbers: textLabel20.Size = UDim2.new(0.4, -10, 0.85, 0)
__VW.frame66 = Instance.new("Frame")
__VW.frame66.Size = UDim2.new(1, -42, 0, 2)
__VW.frame66.BorderSizePixel = 0
__VW.frame66.BackgroundColor3 = Color3.new(1, 1, 1)
__VW.frame66.Parent = __VW.frame65
__VW.frame67 = Instance.new("Frame")
__VW.frame67.BackgroundColor3 = Color3.fromRGB(255, 208, 96)
__VW.frame67.BorderSizePixel = 0
__VW.frame67.Size = UDim2.new(0, 0, 1, 0)
__VW.frame67.Parent = __VW.frame66
__VW.frame68 = Instance.new("Frame")
__VW.frame68.Size = UDim2.new(1, 0, 0.26, 0)
__VW.frame68.BackgroundTransparency = 1
__VW.frame68.Position = UDim2.new(0, 0, 0.47, 0)
__VW.frame68.Parent = __VW.frame64
__VW.imageLabel5 = Instance.new("ImageLabel")
__VW.imageLabel5.Size = UDim2.new(0.7, 0, 0.7, 0)
__VW.imageLabel5.ScaleType = Enum.ScaleType.Fit
__VW.imageLabel5.BackgroundTransparency = 1
__VW.imageLabel5.Position = UDim2.new(0, 10, 0.12, 0)
__VW.imageLabel5.Parent = __VW.frame68
__VW.uIAspectRatioConstraint5 = Instance.new("UIAspectRatioConstraint")
__VW.uIAspectRatioConstraint5.AspectRatio = 1
__VW.uIAspectRatioConstraint5.Parent = __VW.imageLabel5
__VW.textLabel21 = Instance.new("TextLabel")
__VW.textLabel21.TextTruncate = Enum.TextTruncate.AtEnd
__VW.textLabel21.Font = Enum.Font.Highway
__VW.textLabel21.BackgroundTransparency = 1
__VW.textLabel21.Position = UDim2.new(0, 32, 0, 0)
__VW.textLabel21.TextXAlignment = Enum.TextXAlignment.Left
__VW.textLabel21.Text = " "
__VW.textLabel21.TextColor3 = Color3.new(1, 1, 1)
-- [aero] 9 statements like before, only with other names or numbers: textLabel21.Size = UDim2.new(0.6, -32, 0.85, 0)
__VW.textLabel22 = Instance.new("TextLabel")
__VW.textLabel22.Font = Enum.Font.GothamBold
__VW.textLabel22.BackgroundTransparency = 1
__VW.textLabel22.Position = UDim2.new(0.6, 0, 0, 0)
__VW.textLabel22.TextColor3 = Color3.fromRGB(255, 208, 96)
__VW.textLabel22.Text = " "
__VW.textLabel22.TextXAlignment = Enum.TextXAlignment.Right
-- [aero] 10 statements like before, only with other names or numbers: textLabel22.Size = UDim2.new(0.4, -10, 0.85, 0)
__VW.frame69 = Instance.new("Frame")
__VW.frame69.Size = UDim2.new(1, -42, 0, 2)
__VW.frame69.BorderSizePixel = 0
__VW.frame69.BackgroundColor3 = Color3.new(1, 1, 1)
__VW.frame69.Parent = __VW.frame68
__VW.frame70 = Instance.new("Frame")
__VW.frame70.BackgroundColor3 = Color3.fromRGB(255, 208, 96)
__VW.frame70.BorderSizePixel = 0
__VW.frame70.Size = UDim2.new(0, 0, 1, 0)
__VW.frame70.Parent = __VW.frame69
__VW.frame71 = Instance.new("Frame")
__VW.frame71.Size = UDim2.new(1, 0, 0.26, 0)
__VW.frame71.BackgroundTransparency = 1
__VW.frame71.Position = UDim2.new(0, 0, 0.73, 0)
__VW.frame71.Parent = __VW.frame64
__VW.imageLabel6 = Instance.new("ImageLabel")
__VW.imageLabel6.Size = UDim2.new(0.7, 0, 0.7, 0)
__VW.imageLabel6.ScaleType = Enum.ScaleType.Fit
__VW.imageLabel6.BackgroundTransparency = 1
__VW.imageLabel6.Position = UDim2.new(0, 10, 0.12, 0)
__VW.imageLabel6.Parent = __VW.frame71
__VW.uIAspectRatioConstraint6 = Instance.new("UIAspectRatioConstraint")
__VW.uIAspectRatioConstraint6.AspectRatio = 1
__VW.uIAspectRatioConstraint6.Parent = __VW.imageLabel6
__VW.textLabel23 = Instance.new("TextLabel")
__VW.textLabel23.TextTruncate = Enum.TextTruncate.AtEnd
__VW.textLabel23.Font = Enum.Font.Highway
__VW.textLabel23.BackgroundTransparency = 1
__VW.textLabel23.Position = UDim2.new(0, 32, 0, 0)
__VW.textLabel23.TextXAlignment = Enum.TextXAlignment.Left
__VW.textLabel23.Text = " "
-- [aero] 10 statements like before, only with other names or numbers: textLabel23.TextColor3 = Color3.new(1, 1, 1)
__VW.textLabel24 = Instance.new("TextLabel")
__VW.textLabel24.Font = Enum.Font.GothamBold
-- [aero] 19 statements like before, only with other names or numbers: textLabel24.BackgroundTransparency = 1
__VW.frame73 = Instance.new("Frame")
__VW.frame73.BackgroundColor3 = Color3.fromRGB(255, 208, 96)
__VW.frame73.BorderSizePixel = 0
__VW.frame73.Size = UDim2.new(0, 0, 1, 0)
__VW.frame72 = Instance.new("Frame")
__VW.frame73.Parent = __VW.frame72
__VW.frame74 = Instance.new("Frame")
__VW.frame74.AnchorPoint = Vector2.new(0, 1)
__VW.frame74.Size = UDim2.new(1, -24, 0, 16)
__VW.frame74.BackgroundTransparency = 1
__VW.frame74.Position = UDim2.new(0, 12, 1, -6)
__VW.frame74.Parent = __VW.frame24
__VW.frame75 = Instance.new("Frame")
__VW.frame75.BackgroundTransparency = 1
__VW.frame75.Size = UDim2.new(1, 0, 1, 0)
__VW.frame75.Parent = __VW.frame74
__VW.uIListLayout2 = Instance.new("UIListLayout")
__VW.uIListLayout2.VerticalAlignment = Enum.VerticalAlignment.Center
__VW.uIListLayout2.FillDirection = Enum.FillDirection.Horizontal
__VW.uIListLayout2.Padding = UDim.new(0, 10)
__VW.uIListLayout2.Parent = __VW.frame75
__VW.frame76 = Instance.new("Frame")
__VW.frame76.BackgroundTransparency = 1
__VW.frame76.AutomaticSize = Enum.AutomaticSize.X
__VW.frame76.Size = UDim2.new(0, 0, 0, 16)
__VW.frame76.Parent = __VW.frame75
__VW.uIListLayout3 = Instance.new("UIListLayout")
__VW.uIListLayout3.VerticalAlignment = Enum.VerticalAlignment.Center
__VW.uIListLayout3.FillDirection = Enum.FillDirection.Horizontal
__VW.uIListLayout3.Padding = UDim.new(0, 4)
__VW.uIListLayout3.Parent = __VW.frame76
__VW.frame77 = Instance.new("Frame")
__VW.frame77.BorderSizePixel = 0
__VW.frame77.BackgroundColor3 = Color3.new(1, 1, 1)
__VW.frame77.BackgroundTransparency = 0.7
__VW.frame77.Size = UDim2.new(0, 6, 0, 6)
__VW.frame77.Parent = __VW.frame76
__VW.uICorner26 = Instance.new("UICorner")
__VW.uICorner26.CornerRadius = UDim.new(0, 3)
__VW.uICorner26.Parent = __VW.frame77
__VW.farmLabel = Instance.new("TextLabel")
__VW.farmLabel.AutomaticSize = Enum.AutomaticSize.X
__VW.farmLabel.Font = Enum.Font.Highway
__VW.farmLabel.BackgroundTransparency = 1
__VW.farmLabel.TextColor3 = Color3.new(1, 1, 1)
__VW.farmLabel.TextTransparency = 0.6
__VW.farmLabel.Text = "Farm"
__VW.farmLabel.TextSize = 11
__VW.farmLabel.Size = UDim2.new(0, 0, 0, 16)
__VW.farmLabel.Parent = __VW.frame76
__VW.frame78 = Instance.new("Frame")
__VW.frame78.BackgroundTransparency = 1
__VW.frame78.AutomaticSize = Enum.AutomaticSize.X
__VW.frame78.Size = UDim2.new(0, 0, 0, 16)
__VW.frame78.Parent = __VW.frame75
__VW.uIListLayout4 = Instance.new("UIListLayout")
__VW.uIListLayout4.VerticalAlignment = Enum.VerticalAlignment.Center
__VW.uIListLayout4.FillDirection = Enum.FillDirection.Horizontal
__VW.uIListLayout4.Padding = UDim.new(0, 4)
__VW.uIListLayout4.Parent = __VW.frame78
__VW.frame79 = Instance.new("Frame")
__VW.frame79.BorderSizePixel = 0
__VW.frame79.BackgroundColor3 = Color3.new(1, 1, 1)
__VW.frame79.BackgroundTransparency = 0.7
__VW.frame79.Size = UDim2.new(0, 6, 0, 6)
__VW.frame79.Parent = __VW.frame78
__VW.uICorner27 = Instance.new("UICorner")
__VW.uICorner27.CornerRadius = UDim.new(0, 3)
__VW.uICorner27.Parent = __VW.frame79
__VW.statsLabel = Instance.new("TextLabel")
__VW.statsLabel.AutomaticSize = Enum.AutomaticSize.X
__VW.statsLabel.Font = Enum.Font.Highway
__VW.statsLabel.BackgroundTransparency = 1
__VW.statsLabel.TextColor3 = Color3.new(1, 1, 1)
__VW.statsLabel.TextTransparency = 0.6
__VW.statsLabel.Text = "Stats"
__VW.statsLabel.TextSize = 11
__VW.statsLabel.Size = UDim2.new(0, 0, 0, 16)
__VW.statsLabel.Parent = __VW.frame78
__VW.frame80 = Instance.new("Frame")
__VW.frame80.BackgroundTransparency = 1
__VW.frame80.AutomaticSize = Enum.AutomaticSize.X
-- [aero] 8 statements like before, only with other names or numbers: frame80.Size = UDim2.new(0, 0, 0, 16)
__VW.frame81 = Instance.new("Frame")
__VW.frame81.BorderSizePixel = 0
__VW.frame81.BackgroundColor3 = Color3.new(1, 1, 1)
__VW.frame81.BackgroundTransparency = 0.7
__VW.frame81.Size = UDim2.new(0, 6, 0, 6)
__VW.frame81.Parent = __VW.frame80
__VW.uICorner28 = Instance.new("UICorner")
__VW.uICorner28.CornerRadius = UDim.new(0, 3)
__VW.uICorner28.Parent = __VW.frame81
__VW.hakiLabel = Instance.new("TextLabel")
__VW.hakiLabel.AutomaticSize = Enum.AutomaticSize.X
__VW.hakiLabel.Font = Enum.Font.Highway
__VW.hakiLabel.BackgroundTransparency = 1
__VW.hakiLabel.TextColor3 = Color3.new(1, 1, 1)
__VW.hakiLabel.TextTransparency = 0.6
__VW.hakiLabel.Text = "Haki"
__VW.hakiLabel.TextSize = 11
__VW.hakiLabel.Size = UDim2.new(0, 0, 0, 16)
__VW.hakiLabel.Parent = __VW.frame80
-- [aero] 25 statements like before, only with other names or numbers: local frame82 = Instance.new("Frame")
__VW.skillsLabel = Instance.new("TextLabel")
__VW.skillsLabel.Text = "Skills"
-- [aero] 28 statements like before, only with other names or numbers: skillsLabel.TextSize = 11
__VW.shopLabel = Instance.new("TextLabel")
__VW.shopLabel.Text = "Shop"
-- [aero] 28 statements like before, only with other names or numbers: shopLabel.TextSize = 11
__VW.fruitsLabel = Instance.new("TextLabel")
__VW.fruitsLabel.Text = "Fruits"
-- [aero] 28 statements like before, only with other names or numbers: fruitsLabel.TextSize = 11
__VW.saberLabel = Instance.new("TextLabel")
__VW.saberLabel.Text = "Saber"
__VW.saberLabel.TextSize = 11
__VW.saberLabel.Size = UDim2.new(0, 0, 0, 16)
__VW.frame88 = Instance.new("Frame")
__VW.saberLabel.Parent = __VW.frame88
__VW.textLabel25 = Instance.new("TextLabel")
__VW.textLabel25.TextWrapped = false
__VW.textLabel25.TextColor3 = Color3.new(1, 1, 1)
__VW.textLabel25.TextTransparency = 0.45
__VW.textLabel25.Text = " "
__VW.textLabel25.AnchorPoint = Vector2.new(1, 0)
-- [aero] 12 statements like before, only with other names or numbers: textLabel25.Font = Enum.Font.Highway
__VW.textLabel25.TextWrapped = false
__VW.textButton2 = Instance.new("TextButton")
__VW.textButton2.Visible = true
__VW.textButton2.TextColor3 = Color3.new(1, 1, 1)
__VW.textButton2.TextTransparency = 0.5
__VW.textButton2.Text = "◢"
__VW.textButton2.Font = Enum.Font.Highway
__VW.textButton2.BackgroundTransparency = 1
__VW.textButton2.Position = UDim2.new(1, -22, 1, -22)
__VW.textButton2.ZIndex = 5
__VW.textButton2.TextSize = 14
__VW.textButton2.Size = UDim2.new(0, 22, 0, 22)
__VW.textButton2.Parent = __VW.window2
__VW.frame22.InputBegan:Connect(function(input) end)
__VW.textButton2.InputBegan:Connect(function(input) end)
__VW.UserInputService.InputChanged:Connect(function(input, gameProcessedEvent) end)
__VW.UserInputService.InputEnded:Connect(function(input, gameProcessedEvent) end)
__VW.textButton.MouseButton1Click:Connect(function()
    __VW.textButton.Text = "+"
    __VW.textButton2.Visible = false
    local tween8 = __VW.TweenService:Create(__VW.window2, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Size = UDim2.new(0, 316, 0, 34) })
    tween8:Play()
    __VW.uIScale.Scale = 1
end)
__VW.window2.Size = UDim2.new(0, 316, 0, 456)
__VW.uIScale.Scale = 1
__VW.window2.Position = UDim2.new(0, 8, 0, 108)
__VW.connection = __VW.currentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
    __VW.window2.Size = UDim2.new(0, 316, 0, 456)
    __VW.uIScale.Scale = 1
    __VW.window2.Position = UDim2.new(0, 8, 0, 108)
end)
workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
    __VW.connection:Disconnect()
    __VW.currentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
        __VW.window2.Size = UDim2.new(0, 316, 0, 34)
        __VW.uIScale.Scale = 1
        __VW.window2.Position = UDim2.new(0, 8, 0, 108)
    end)
    __VW.window2.Size = UDim2.new(0, 316, 0, 456)
    __VW.uIScale.Scale = 1
    __VW.window2.Position = UDim2.new(0, 8, 0, 108)
end)
__VW.vW_BF_TaskWindow2.Parent = CoreGui
task.defer(function()
    __VW.frame26.Size = UDim2.new(0, 50, 0, 40)
    __VW.frame27.Position = UDim2.new(0, 60, 0, 0)
    __VW.frame27.Size = UDim2.new(1, -60, 1, 0)
    __VW.frame38.Position = UDim2.new(0, 75, 0, 0)
    __VW.frame38.Size = UDim2.new(1, -83, 1, 0)
end)
task.spawn(function()
    -- [aero] endless loop: stopped after 57 waits
end)
__VW.leftGroupbox12:AddInput("WebhookUrl", {
    Text = "Webhook URL",
    Default = "",
    Placeholder = "https://discord.com/api/webhooks/...",
    Tooltip = "Create one in your own Discord server: channel settings, Integrations, Webhooks. It is saved on this computer only, never in configs.",
    Callback = function(...)
        writefile("voidware_bloxfruits/webhook.txt", "https://discord.com/api/webhooks/1/example")
        -- [aero] script error: LPH:3994: LPH:380: [string "script"]:3: attempt to index nil with 'WebhookUrl'
    end
})
__VW.leftGroupbox12:AddToggle("WhLevel", { Text = "Level ups", Default = false })
__VW.leftGroupbox12:AddToggle("WhFruit", { Text = "Fruit spawns", Default = false })
__VW.leftGroupbox12:AddToggle("WhBoss", { Text = "Bosses alive", Default = false })
__VW.leftGroupbox12:AddToggle("WhDeath", { Text = "Deaths", Default = false })
__VW.leftGroupbox12:AddToggle("WhStock", { Text = "Dealer restocks", Default = false })
__VW.leftGroupbox12:AddToggle("WhMastery", { Text = "Mastery stop reached", Default = false })
__VW.leftGroupbox12:AddButton({
    Text = "Send a test message",
    Icon = "send",
    Func = function(...)
        -- [aero] script error: LPH:4003: LPH:380: [string "script"]:3: attempt to index nil with 'WebhookUrl'
    end
})
__VW.leftGroupbox12:AddLabel("Messages never ping anyone. Each kind of alert is limited to one every few seconds.", true)
__VW.rightGroupbox12:AddToggle("NoticeLevel", { Text = "Tell me when I level up", Default = true })
__VW.rightGroupbox12:AddToggle("FruitDistance", { Text = "Show how far a spawned fruit is", Default = true })
__VW.rightGroupbox12:AddLabel("Fruit spawn and boss notices are in the Fruits and Visuals tabs.", true)
do
    local levelValue = __VW.data and __VW.data:FindFirstChild("Level")
    if levelValue then levelValue.Changed:Connect(function(value) end) end
end
__VW.character = __VW.localPlayer.Character
task.spawn(function()
    local humanoid = __VW.character and __VW.character:WaitForChild("Humanoid", 10)
    if humanoid then humanoid.Died:Connect(function()
        -- [aero] script error: LPH:4027: LPH:314: [string "script"]:3: attempt to index nil with 'WhDeath'
    end) end
end)
__VW.localPlayer.CharacterAdded:Connect(function(character)
    task.spawn(function()
        local charHumanoid = character and character:WaitForChild("Humanoid", 10)
        if charHumanoid then charHumanoid.Died:Connect(function()
            -- [aero] script error: LPH:4027: LPH:314: [string "script"]:3: attempt to index nil with 'WhDeath'
        end) end
    end)
end)
__VW.leftGroupbox7:AddSlider("BeliKeep", {
    Text = "Beli to keep",
    Default = 0,
    Max = 1000000,
    Min = 0,
    Rounding = 0,
    Suffix = " Beli"
})
__VW.leftGroupbox7:AddLabel("Auto buy features (fruits, abilities) leave this much Beli in your pocket. Abilities only check that you have more than this before asking the shop, because the shop sets the price.", true)
__VW.rightGroupbox7:AddSlider("HopMax", {
    Text = "Max players in a new server",
    Default = 8,
    Max = 12,
    Min = 1,
    Rounding = 0,
    Suffix = ""
})
__VW.rightGroupbox7:AddToggle("HopNear", { Text = "Hop if a player stays close", Default = false })
__VW.rightGroupbox7:AddSlider("HopNearDist", {
    Text = "Close means within",
    Default = 150,
    Max = 1000,
    Min = 30,
    Rounding = 0,
    Suffix = " studs"
})
__VW.rightGroupbox7:AddSlider("HopNearTime", { Text = "For at least", Default = 15, Max = 120, Min = 5, Rounding = 0, Suffix = " s" })
__VW.rightGroupbox7:AddToggle("LeaveBusy", { Text = "Leave servers with too many players", Default = false })
__VW.rightGroupbox7:AddToggle("AutoRejoin", { Text = "Rejoin after a kick or disconnect", Default = false })
__VW.rightGroupbox7:AddLabel("Both start checking 25 seconds after the script loads, so you can turn them off first. Hopping only brings Voidware along when it was started with the loader.", true)
task.spawn(function()
    -- [aero] script error: LPH:4052: LPH:314: [string "script"]:3: attempt to index nil with 'HopNear'
end)
task.spawn(function()
    -- [aero] script error: LPH:4077: LPH:314: [string "script"]:3: attempt to index nil with 'LeaveBusy'
end)
__VW.GuiService.ErrorMessageChanged:Connect(function(newErrorMessage)
    -- [aero] script error: LPH:4086: LPH:314: [string "script"]:3: attempt to index nil with 'AutoRejoin'
end)
__VW.TeleportService.TeleportInitFailed:Connect(function(player, teleportResult, errorMessage, placeId, teleportOptions)
    __VW.library3:Notify("Could not teleport (Enum.TeleportResult.Success)", 5)
end)
task.spawn(function()
    -- [aero] script error: LPH:4107: LPH:314: [string "script"]:3: attempt to index nil with 'FruitHunt'
end)
__VW.rightGroupbox9:AddToggle("GpuSaver", {
    Text = "GPU saver (hide the 3D world)",
    Default = false,
    Callback = function(...)
        -- when switched on:
        __VW.RunService:Set3dRenderingEnabled(false)
        local vWSaver = Instance.new("ScreenGui")
        vWSaver.Name = "VWSaver"
        vWSaver.DisplayOrder = 5
        vWSaver.IgnoreGuiInset = true
        vWSaver.ResetOnSpawn = false
        local frame90 = Instance.new("Frame")
        frame90.Size = UDim2.new(1, 0, 1, 0)
        frame90.BackgroundColor3 = Color3.fromRGB(8, 10, 12)
        frame90.BorderSizePixel = 0
        frame90.Parent = vWSaver
        local gpuSaverIsLabel = Instance.new("TextLabel")
        gpuSaverIsLabel.BackgroundTransparency = 1
        gpuSaverIsLabel.AnchorPoint = Vector2.new(0.5, 0.5)
        gpuSaverIsLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
        gpuSaverIsLabel.Size = UDim2.new(0, 520, 0, 120)
        gpuSaverIsLabel.Font = Enum.Font.GothamMedium
        gpuSaverIsLabel.TextSize = 18
        gpuSaverIsLabel.TextColor3 = Color3.fromRGB(170, 180, 190)
        gpuSaverIsLabel.Parent = frame90
        vWSaver.Parent = CoreGui
        -- now a loop does:
        __VW.data = __VW.localPlayer:FindFirstChild("Data")
        gpuSaverIsLabel.Text = "GPU saver is on\nLevel 2800 | Idle | 0h 11m\nPress Right Shift to open the menu and turn it off"
        -- now a loop does:
        -- repeated 60 times with other numbers, first and last shown:
        __VW.label2:SetText("Next dealer stock in 2h 01m. Advanced dealer in 1m 53s.")
        -- ...
        __VW.label2:SetText("Next dealer stock in 2h 00m. Advanced dealer in 0m 54s.")
        -- when switched off:
        __VW.RunService:Set3dRenderingEnabled(true)
        vWSaver:Destroy()
        -- now a loop does:
        -- repeated 53 times with other numbers, first and last shown:
        __VW.label2:SetText("Next dealer stock in 2h 00m. Advanced dealer in 0m 53s.")
        -- ...
        __VW.label2:SetText("Next dealer stock in 2h 00m. Advanced dealer in 0m 01s.")
        __VW.label2:SetText("Next dealer stock in 2h 00m. Advanced dealer in 2h 00m.")
        __VW.label2:SetText("Next dealer stock in 1h 59m. Advanced dealer in 1h 59m.")
    end
})
task.spawn(function()
    -- [aero] endless loop: stopped after 50 waits
end)
__VW.rightGroupbox9:AddToggle("BoostFps", {
    Text = "Lower graphics (shadows, effects, quality)",
    Default = false,
    Callback = function(...)
        -- when switched on:
        local rendering = settings().Rendering
        __VW.Lighting.GlobalShadows = false
        rendering.QualityLevel = Enum.QualityLevel.Level01
        local effect = __VW.Lighting:GetChildren()[1]
        effect.Enabled = false
        -- when switched off:
        __VW.Lighting.GlobalShadows = true
        rendering.QualityLevel = Enum.QualityLevel.Automatic
        effect.Enabled = true
    end
})
__VW.rightGroupbox9:AddLabel("GPU saver keeps farming while the screen is black. Turn it off before you try to look at the game.", true)
__VW.rightGroupbox3:AddButton({
    Text = "Turn all farms off",
    Icon = "power",
    Func = function(...)
        -- [aero] script error: LPH:4180: LPH:372: [string "script"]:3: invalid argument #1 to 'pairs' (table expected, got nil)
    end
})
__VW.leftGroupbox14:AddButton({
    Text = "Unload Voidware",
    Icon = "power",
    Func = function(...)
        __VW.library3:Unload()
    end
})
__VW.rightGroupbox13:AddLabel("Your changes save automatically.")
__VW.rightGroupbox13:AddButton("Reset settings to default", function(...)
    -- [aero] script error: LPH:4213: LPH:4199: [string "script"]:3: attempt to index nil with 'WhDeath'
end)
__VW.leftGroupbox15:AddInput("ConfigName", { Text = "Config name", Default = "", Placeholder = "my config" })
__VW.leftGroupbox15:AddDropdown("ConfigList", { Text = "Saved configs", AllowNull = true, Values = {} })
__VW.leftGroupbox15:AddButton("Save config", function(...)
    -- [aero] script error: LPH:4232: [string "script"]:3: attempt to index nil with 'ConfigName'
    -- now a loop does:
    __VW.label2:SetText("Next dealer stock in 1h 56m. Advanced dealer in 1h 56m.")
end)
__VW.leftGroupbox15:AddButton("Load config", function(...)
    -- [aero] script error: LPH:4239: [string "script"]:3: attempt to index nil with 'ConfigList'
end)
__VW.leftGroupbox15:AddButton("Delete config", function(...)
    -- [aero] script error: LPH:4246: [string "script"]:3: attempt to index nil with 'ConfigList'
end)
__VW.runtimeLib = __VW.library3.RuntimeLib
if __VW.runtimeLib and __VW.runtimeLib.LoadThemes then __VW.runtimeLib:LoadThemes() end
pcall(readfile, "voidware_bloxfruits/settings.json")
__VW.tab12 = __VW.rightGroupbox.Tab or __VW.rightGroupbox._tab
if __VW.tab12 then
    if __VW.tab12.Select then __VW.tab12:Select() elseif __VW.tab12.Show then __VW.tab12:Show() end
end
-- [aero] script error: LPH:4259: LPH:4188: [string "script"]:3: attempt to index nil with 'AutoBossHop'
