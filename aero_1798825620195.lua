-- output by aero v2 : ) alexyearnsforu..

-- [aero] left out: 14 objects and connections that were made and removed at once, without effect
local RunService = game:GetService("RunService")
task.spawn(function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/Dekrypte0/VOIDWARE/main/VapeVoidware/VWExtra/main/VWUpdateLog.lua", true))()
end)
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")
local TeleportService = game:GetService("TeleportService")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local localPlayer = Players.LocalPlayer
getgenv().VW_BF_Loaded = true
local library = loadstring(game:HttpGet("https://raw.githubusercontent.com/Dekrypte0/VOIDWARE/main/VapeVoidware/VWRewrite/main/libraries/reporter.lua", true))()
local library2 = loadstring(game:HttpGet("https://raw.githubusercontent.com/Dekrypte0/VOIDWARE/main/VapeVoidware/VWRewrite/main/libraries/account.lua", true))()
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
RunService.Heartbeat:Connect(function(deltaTime) end)
makefolder("voidware_bloxfruits")
makefolder("voidware_bloxfruits/configs")
local library3 = loadstring(game:HttpGet("https://raw.githubusercontent.com/Dekrypte0/VOIDWARE/main/VapeVoidware/VWExtra/main/Helper.lua", true))()
local commF = ReplicatedStorage:WaitForChild("Remotes", 15):WaitForChild("CommF_", 15)
task.spawn(function()
    require(ReplicatedStorage:FindFirstChild("Quests"))
end)
local guideData = ReplicatedStorage:FindFirstChild("GuideModule"):FindFirstChild("GuideData")
task.spawn(function()
    require(guideData)
end)
local window = library3:CreateWindow({
    Title = "Voidware | Blox Fruits",
    AutoShow = true,
    Center = true,
    Footer = "discord.gg/voidware",
    MenuFadeTime = 0,
    Resizable = true,
    ShowCustomCursor = true,
    TabPadding = 2
})
local tab = window:AddTab("Home", "house")
local tab2 = window:AddTab("Grinder", "cpu")
local tab3 = window:AddTab("Farm", "swords")
local tab4 = window:AddTab("Fruits", "apple")
local tab5 = window:AddTab("Shop", "shopping-cart")
local tab6 = window:AddTab("Teleport", "map-pin")
local tab7 = window:AddTab("Visuals", "eye")
local tab8 = window:AddTab("Events", "flame")
local tab9 = window:AddTab("Alerts", "bell-ring")
local tab10 = window:AddTab("Tools", "wrench")
local tab11 = window:AddTab("Settings", "sliders-horizontal")
window:AddSettingsTab("Appearance")
local rightGroupbox = tab:AddRightGroupbox("Information", "info")
local rightGroupbox2 = tab:AddRightGroupbox("What you earned", "trophy")
local leftGroupbox = tab2:AddLeftGroupbox("", "cpu")
local leftGroupbox2 = tab3:AddLeftGroupbox("Auto Farm Level", "swords")
local rightGroupbox3 = tab3:AddRightGroupbox("Farm status", "activity")
local rightGroupbox4 = tab3:AddRightGroupbox("Combat", "zap")
local leftGroupbox3 = tab3:AddLeftGroupbox("Auto Stats", "bar-chart-3")
local leftGroupbox4 = tab3:AddLeftGroupbox("Mastery", "medal")
local leftGroupbox5 = tab4:AddLeftGroupbox("Fruit finder", "apple")
local leftGroupbox6 = tab5:AddLeftGroupbox("Weapons", "sword")
local leftGroupbox7 = tab5:AddLeftGroupbox("Spending", "wallet")
local rightGroupbox5 = tab5:AddRightGroupbox("Abilities and styles", "zap")
local leftGroupbox8 = tab6:AddLeftGroupbox("Teleport", "map-pin")
local rightGroupbox6 = tab6:AddRightGroupbox("Server", "server")
local rightGroupbox7 = tab6:AddRightGroupbox("Server safety", "shield")
local leftGroupbox9 = tab7:AddLeftGroupbox("ESP", "scan-eye")
local rightGroupbox8 = tab7:AddRightGroupbox("World", "sun")
local rightGroupbox9 = tab7:AddRightGroupbox("Performance", "gauge")
local leftGroupbox10 = tab8:AddLeftGroupbox("Berries", "cherry")
local rightGroupbox10 = tab8:AddRightGroupbox("Event bosses and bones", "skull")
local leftGroupbox11 = tab8:AddLeftGroupbox("Fishing", "fish")
local rightGroupbox11 = tab8:AddRightGroupbox("Quest chains", "scroll")
local leftGroupbox12 = tab9:AddLeftGroupbox("Discord alerts", "webhook")
local rightGroupbox12 = tab9:AddRightGroupbox("In-game notices", "bell")
local leftGroupbox13 = tab10:AddLeftGroupbox("Quality of life", "wrench")
local leftGroupbox14 = tab11:AddLeftGroupbox("Interface", "layout")
local rightGroupbox13 = tab11:AddRightGroupbox("Settings", "save")
local leftGroupbox15 = tab11:AddLeftGroupbox("Configs", "folder")
task.spawn(function()
    local net = ReplicatedStorage:FindFirstChild("Modules"):FindFirstChild("Net")
    task.spawn(function()
        local module = require(net)
    end)
    module:RemoteEvent("RegisterAttack")
    module:RemoteEvent("RegisterHit", true)
end)
getgenv().VW_BF_Gen = 1
task.spawn(function()
    -- [aero] endless loop: stopped after 56 waits
end)
local worldOrigin = workspace:FindFirstChild("_WorldOrigin")
local data = localPlayer:FindFirstChild("Data")
getgenv().VW_BF_Session = { quests = 0, startBeli = 10000000, startLevel = 2800, status = "Idle" }
getgenv().VW_BF_Debug = function(...) end
task.spawn(function()
    -- [aero] script error: LPH:1210: LPH:314: [string "script"]:3: attempt to index nil with 'AutoFarm'
end)
leftGroupbox2:AddToggle("AutoFarm", {
    Text = "Auto Farm",
    Default = false,
    Tooltip = "Takes the best quest for your level, flies to the mobs and fights them with the game's own attacks.",
    Callback = function(...)
        -- when switched on:
        -- now a loop does:
        -- repeated 60 times with other numbers, first and last shown:
        label2:SetText("Next dealer stock in 2h 11m. Advanced dealer in 11m 58s.")
        -- ...
        label2:SetText("Next dealer stock in 2h 10m. Advanced dealer in 10m 59s.")
        -- when switched off:
        -- now a loop does:
        -- repeated 59 times with other numbers, first and last shown:
        label2:SetText("Next dealer stock in 2h 10m. Advanced dealer in 10m 58s.")
        -- ...
        label2:SetText("Next dealer stock in 2h 10m. Advanced dealer in 10m 00s.")
        label2:SetText("Next dealer stock in 2h 09m. Advanced dealer in 9m 59s.")
    end
})
leftGroupbox2:AddDropdown("FarmMode", {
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
leftGroupbox2:AddDropdown("FarmMob", { Text = "Selected mob or boss", Values = {} })
leftGroupbox2:AddToggle("FarmBosses", { Text = "Level quests: include boss quests", Default = false })
leftGroupbox2:AddToggle("SmartQuest", { Text = "Level quests: pick the most Exp per minute", Default = true })
local statusCard = rightGroupbox3:AddStatusCard("FarmCard", {
    Title = "Auto Farm",
    Steps = {
        { Title = "Take quest", Desc = "Picks the best quest for your level" },
        { Title = "Fly to mobs", Desc = "Travels to the spawn area" },
        { Title = "Fight", Desc = "Attacks with the game's own remotes" },
        { Title = "Recover", Desc = "Rests in the sky when your health is low" }
    }
})
leftGroupbox2:AddDropdown("ItemHunt", {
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
leftGroupbox2:AddButton("Hunt the boss of this item", function(...)
    -- [aero] script error: LPH:1243: LPH:309: [string "script"]:3: attempt to index nil with 'ItemHunt'
end)
leftGroupbox2:AddLabel("Level quests: picks the best quest for your level, accepts it, flies to the mobs and fights them. Nearby mobs: fights whatever is closest, no quest. Selected mob: hunts one mob or boss and waits for it to respawn. All attacks are the game's own melee remotes.", true)
leftGroupbox2:AddDropdown("MobSet", {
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
leftGroupbox2:AddToggle("AutoBossHop", { Text = "All bosses: hop when no boss is alive", Default = false })
leftGroupbox2:AddSlider("IslandSeconds", {
    Text = "All islands: seconds on each mob",
    Default = 90,
    Max = 300,
    Min = 30,
    Rounding = 0,
    Suffix = " s"
})
leftGroupbox2:AddToggle("SafeTravel", { Text = "Fly high between islands (fewer deaths)", Default = true })
leftGroupbox2:AddSlider("TweenSpeed", {
    Text = "Travel speed",
    Default = 300,
    Max = 400,
    Min = 80,
    Rounding = 0,
    Suffix = " studs/s"
})
rightGroupbox4:AddSlider("ClickMs", {
    Text = "Time between swings",
    Default = 150,
    Max = 900,
    Min = 100,
    Rounding = 0,
    Suffix = " ms"
})
rightGroupbox4:AddSlider("SwingMs", {
    Text = "Swing to hit delay",
    Default = 120,
    Max = 400,
    Min = 100,
    Rounding = 0,
    Suffix = " ms"
})
rightGroupbox4:AddSlider("FollowDist", {
    Text = "Distance behind the mob",
    Default = 4,
    Max = 10,
    Min = 2,
    Rounding = 0,
    Suffix = " studs"
})
rightGroupbox4:AddSlider("HoverY", {
    Text = "Height above the mob",
    Default = 14,
    Max = 30,
    Min = -2,
    Rounding = 0,
    Suffix = " studs"
})
rightGroupbox4:AddSlider("RetreatHp", {
    Text = "Rest below health",
    Default = 25,
    Max = 60,
    Min = 5,
    Rounding = 0,
    Suffix = "%",
    Tooltip = "Auto Farm flies up and rests when your health falls below this."
})
rightGroupbox4:AddDropdown("WeaponType", {
    Text = "Weapon",
    Default = "Melee",
    Values = { "Melee", "Sword", "All swords", "Blox Fruit" }
})
rightGroupbox4:AddToggle("HitAll", {
    Text = "Send a hit for every mob near the target (did not add damage in testing)",
    Default = false
})
rightGroupbox4:AddToggle("BringMobs", { Text = "Bunch mobs of the same kind onto the target (risky)", Default = false })
rightGroupbox4:AddSlider("BringRange", {
    Text = "Bunch range",
    Default = 200,
    Max = 400,
    Min = 40,
    Rounding = 0,
    Suffix = " studs"
})
rightGroupbox4:AddToggle("MultiHit", {
    Text = "Hit several mobs per swing (needs the Buddha fruit, untested)",
    Default = true
})
rightGroupbox4:AddToggle("UseSkills", { Text = "Use skills while fighting (Z X C V F)", Default = true })
rightGroupbox4:AddToggle("SkillZ", { Text = "Skill Z", Default = true })
rightGroupbox4:AddToggle("SkillX", { Text = "Skill X", Default = true })
rightGroupbox4:AddToggle("SkillC", { Text = "Skill C", Default = true })
rightGroupbox4:AddToggle("SkillV", { Text = "Skill V", Default = true })
rightGroupbox4:AddToggle("SkillF", { Text = "Skill F", Default = false })
rightGroupbox4:AddSlider("SkillHold", {
    Text = "Hold each skill for",
    Default = 300,
    Max = 1500,
    Min = 100,
    Rounding = 0,
    Suffix = " ms"
})
rightGroupbox4:AddLabel("Skills go through the game's own cast code, so mastery, energy and cooldown rules still apply and only skills you can use are cast. Gun attacks are not supported yet. Blox Fruit uses its skills only.", true)
leftGroupbox3:AddToggle("AutoStats", {
    Text = "Auto spend stat points",
    Default = false,
    Tooltip = "Spends new stat points on the stat you pick below as soon as you have them."
})
leftGroupbox3:AddDropdown("StatKey", {
    Text = "Stat",
    Default = "Melee + Defense",
    Values = { "Melee + Defense", "Melee", "Defense", "Sword", "Gun", "Demon Fruit" }
})
leftGroupbox3:AddSlider("StatAmount", { Text = "Points at a time", Default = 3, Max = 10, Min = 1, Rounding = 0, Suffix = "" })
task.spawn(function()
    -- [aero] script error: LPH:1283: LPH:314: [string "script"]:3: attempt to index nil with 'AutoStats'
end)
local stat = leftGroupbox4:AddStat("MastMelee", "Melee", "-")
local stat2 = leftGroupbox4:AddStat("MastSword", "Sword", "-")
local stat3 = leftGroupbox4:AddStat("MastGun", "Gun", "-")
local stat4 = leftGroupbox4:AddStat("MastFruit", "Fruit", "-")
leftGroupbox4:AddSlider("StopMastery", {
    Text = "Stop Auto Farm at mastery",
    Default = 0,
    Max = 600,
    Min = 0,
    Rounding = 0,
    Suffix = ""
})
leftGroupbox4:AddLabel("0 means never stop. Auto Farm swings the weapon type picked under Combat, and mastery grows with every hit. The numbers show your highest tool of each type.", true)
task.spawn(function()
    local character = localPlayer.Character
    local backpack = localPlayer:FindFirstChildOfClass("Backpack")
    -- next 4 statements repeated 29 times:
    stat4:SetValue("none")
    stat2:SetValue("none")
    stat:SetValue("none")
    stat3:SetValue("none")
    -- [aero] goes on like this
    stat4:SetValue("none")
    stat2:SetValue("none")
    stat:SetValue("none")
    stat3:SetValue("none")
    -- [aero] endless loop: stopped after 48 waits
end)
task.spawn(function()
    -- [aero] endless loop: stopped after 46 waits
end)
leftGroupbox5:AddToggle("FruitNotify", { Text = "Notify when a fruit spawns", Default = true })
leftGroupbox5:AddToggle("AutoCollectFruit", {
    Text = "Collect and store fruits",
    Default = false,
    Tooltip = "Picks up fruits lying in the world and stores them."
})
leftGroupbox5:AddToggle("FruitHunt", { Text = "Hunt: hop servers until a fruit is lying around", Default = false })
leftGroupbox5:AddLabel("Flies to a loose fruit, picks it up and stores it in your fruit inventory. Stops while Auto Farm is fighting.", true)
task.spawn(function()
    -- [aero] script error: LPH:1433: LPH:314: [string "script"]:3: attempt to index nil with 'AutoCollectFruit'
end)
rightGroupbox4:AddToggle("AllowUnder", {
    Text = "Fight mobs far above my level",
    Default = false,
    Tooltip = "Lets Auto Farm hunt mobs that are well above your level."
})
rightGroupbox4:AddToggle("AutoHaki", {
    Text = "Keep Haki on",
    Default = false,
    Tooltip = "Turns Haki back on whenever it drops."
})
task.spawn(function()
    -- [aero] script error: LPH:1449: LPH:314: [string "script"]:3: attempt to index nil with 'AutoHaki'
end)
leftGroupbox6:AddDropdown("ShopWeapon", {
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
leftGroupbox6:AddButton("Buy weapon", function(...)
    task.spawn(function()
        -- [aero] script error: LPH:1466: LPH:309: [string "script"]:3: attempt to index nil with 'ShopWeapon'
    end)
end)
leftGroupbox6:AddLabel("Uses the game's shop call, so you can buy from anywhere. Costs real in-game Beli.", true)
rightGroupbox5:AddToggle("AutoAbilities", {
    Text = "Buy Geppo, Buso and Soru when affordable",
    Default = false,
    Tooltip = "Buys Geppo, Buso and Soru as soon as you can afford them."
})
task.spawn(function()
    -- [aero] script error: LPH:1484: LPH:314: [string "script"]:3: attempt to index nil with 'AutoAbilities'
end)
rightGroupbox5:AddButton("Buy all abilities now", function(...)
    task.spawn(function()
        commF:InvokeServer("BuyHaki", "Geppo")
        library3:Notify("Geppo: nil", 3)
        commF:InvokeServer("BuyHaki", "Buso")
        library3:Notify("Buso: nil", 3)
        commF:InvokeServer("BuyHaki", "Soru")
        library3:Notify("Soru: nil", 3)
    end)
end)
rightGroupbox5:AddDropdown("ShopStyle", { Text = "Fighting style", Default = 1, Values = { 1, 2, 3, 4, 5, 6 } })
rightGroupbox5:AddButton("Buy fighting style", function(...)
    task.spawn(function()
        -- [aero] script error: LPH:1553: LPH:309: [string "script"]:3: attempt to index nil with 'ShopStyle'
    end)
end)
rightGroupbox5:AddLabel("Styles have level and quest requirements the server checks, and some only sell in certain seas. The server's answer is shown.", true)
rightGroupbox6:AddButton("Travel to Sea 1", function(...)
    task.spawn(function()
        commF:InvokeServer("TravelMain")
        library3:Notify("Sea 1: nil", 4)
    end)
end)
rightGroupbox6:AddButton("Travel to Sea 2", function(...)
    task.spawn(function()
        commF:InvokeServer("TravelDressrosa")
        library3:Notify("Sea 2: nil", 4)
    end)
end)
rightGroupbox6:AddButton("Travel to Sea 3", function(...)
    task.spawn(function()
        commF:InvokeServer("TravelZou")
        library3:Notify("Sea 3: nil", 4)
    end)
    -- now a loop does:
    label2:SetText("Next dealer stock in 1h 58m. Advanced dealer in 1h 58m.")
end)
rightGroupbox6:AddLabel("The game decides if you may travel (level and story requirements).", true)
rightGroupbox6:AddInput("JoinJobId", { Text = "Server id", Default = "", Placeholder = "paste a job id" })
rightGroupbox6:AddButton("Join that server", function(...)
    -- [aero] script error: LPH:1568: LPH:309: [string "script"]:3: attempt to index nil with 'JoinJobId'
end)
rightGroupbox6:AddButton("Copy this server id", function(...)
    setclipboard("7b1f2c5e-3d84-4a6b-9f0e-52c8d1a7e3b9")
    library3:Notify("Server id copied", 3)
end)
leftGroupbox13:AddInput("RedeemCode", { Text = "Code", Default = "", Placeholder = "type a code" })
leftGroupbox13:AddButton("Redeem code", function(...)
    task.spawn(function()
        -- [aero] script error: LPH:1578: LPH:309: [string "script"]:3: attempt to index nil with 'RedeemCode'
    end)
end)
local label = leftGroupbox5:AddLabel("Dealer stock: press refresh")
leftGroupbox5:AddDropdown("StockFruit", {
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
leftGroupbox5:AddButton("Refresh dealer stock", function(...)
    task.spawn(function()
        commF:InvokeServer("GetFruits", false)
        label:SetText("In stock now: nothing")
    end)
end)
leftGroupbox5:AddButton("Buy selected fruit", function(...)
    task.spawn(function()
        -- [aero] script error: LPH:1616: LPH:309: [string "script"]:3: attempt to index nil with 'StockFruit'
    end)
end)
leftGroupbox5:AddToggle("AutoBuyFruit", {
    Text = "Buy the selected fruit as soon as it is in stock",
    Default = false,
    Tooltip = "Buys the selected fruit the moment it is in stock."
})
leftGroupbox5:AddLabel("Checks the dealer every 30 seconds and only buys if you can afford it. Costs real in-game Beli.", true)
task.spawn(function()
    -- [aero] script error: LPH:1626: LPH:314: [string "script"]:3: attempt to index nil with 'AutoBuyFruit'
end)
local label2 = leftGroupbox5:AddLabel("Next dealer stock: -", true)
leftGroupbox5:AddToggle("StockNotify", { Text = "Tell me when the dealer restocks", Default = false })
task.spawn(function()
    -- repeated 50 times with other numbers, first and last shown:
    label2:SetText("Next dealer stock in 2h 13m. Advanced dealer in 13m 00s.")
    -- ...
    label2:SetText("Next dealer stock in 2h 12m. Advanced dealer in 12m 02s.")
    label2:SetText("Next dealer stock in 1h 56m. Advanced dealer in 1h 56m.")
    -- [aero] endless loop: stopped after 52 waits
end)
leftGroupbox9:AddToggle("BossNotify", { Text = "Tell me when a boss is alive", Default = true })
task.spawn(function()
    -- [aero] script error: LPH:1676: LPH:314: [string "script"]:3: attempt to index nil with 'BossNotify'
end)
leftGroupbox5:AddToggle("AutoChest", {
    Text = "Collect chests",
    Default = false,
    Tooltip = "Flies to the nearest chest and touches it. Pauses while Auto Farm is fighting."
})
leftGroupbox5:AddLabel("Flies to the nearest chest on the map and touches it. Pauses while Auto Farm is fighting.", true)
task.spawn(function()
    -- [aero] script error: LPH:1701: LPH:314: [string "script"]:3: attempt to index nil with 'AutoChest'
end)
workspace:FindFirstChild("NPCs"):GetChildren()[1]:GetPivot()
leftGroupbox8:AddDropdown("TpIsland", { Text = "Island", Default = "Location", Values = { "Location" } })
leftGroupbox8:AddButton("Fly to island", function(...) end)
leftGroupbox8:AddDropdown("TpNpc", { Text = "NPC", Default = "NPC", Values = { "NPC" } })
leftGroupbox8:AddButton("Fly to NPC", function(...) end)
leftGroupbox8:AddButton("Stop moving", function(...) end)
leftGroupbox8:AddButton({
    Text = "Go to my spawn point",
    Icon = "house",
    Tooltip = "The game's own Home button. It has a cooldown that the game sets.",
    Func = function(...)
        task.spawn(function()
            data = localPlayer:FindFirstChild("Data")
            commF:InvokeServer("TeleportToSpawn")
            library3:Notify("The game did not allow that right now", 4)
        end)
    end
})
rightGroupbox6:AddButton("Hop to another server", function(...)
    -- [aero] script error: LPH:1795: LPH:309: [string "script"]:3: attempt to index nil with 'HopMax'
end)
rightGroupbox6:AddButton("Rejoin this server", function(...)
    TeleportService:TeleportToPlaceInstance(7449423635, "7b1f2c5e-3d84-4a6b-9f0e-52c8d1a7e3b9", localPlayer)
end)
leftGroupbox10:AddToggle("AutoBerry", {
    Text = "Auto Farm Berry",
    Default = false,
    Callback = function(...)
        -- when switched on:
        -- now a loop does:
        -- repeated 60 times with other numbers, first and last shown:
        label2:SetText("Next dealer stock in 2h 09m. Advanced dealer in 9m 58s.")
        -- ...
        label2:SetText("Next dealer stock in 2h 08m. Advanced dealer in 8m 59s.")
        -- when switched off:
        -- now a loop does:
        -- repeated 60 times with other numbers, first and last shown:
        label2:SetText("Next dealer stock in 2h 08m. Advanced dealer in 8m 58s.")
        -- ...
        label2:SetText("Next dealer stock in 2h 07m. Advanced dealer in 7m 59s.")
    end
})
leftGroupbox10:AddToggle("AutoBerryHop", { Text = "Hop to a new server when none are left", Default = false })
leftGroupbox10:AddLabel("Flies over the islands until berry bushes appear, then picks every ripe berry with the game's own claim. Not combined with Auto Farm: turn Auto Farm off first.", true)
task.spawn(function()
    -- [aero] script error: LPH:1868: LPH:314: [string "script"]:3: attempt to index nil with 'AutoBerry'
end)
leftGroupbox6:AddButton("Check the legendary sword dealer", function(...)
    task.spawn(function()
        commF:InvokeServer("LegendarySwordDealer", "1")
        library3:Notify("No legendary sword dealer in this sea", 5)
    end)
end)
leftGroupbox6:AddButton("Buy the legendary sword (2,000,000 Beli)", function(...)
    task.spawn(function()
        data = localPlayer:FindFirstChild("Data")
        commF:InvokeServer("LegendarySwordDealer", "2")
        library3:Notify("The dealer did not sell it (nil)", 5)
    end)
end)
rightGroupbox10:AddToggle("AutoCakePrince", {
    Text = "Auto Summon and Farm Cake Prince",
    Default = false,
    Callback = function(...)
        -- when switched on:
        -- now a loop does:
        -- repeated 60 times with other numbers, first and last shown:
        label2:SetText("Next dealer stock in 2h 07m. Advanced dealer in 7m 58s.")
        -- ...
        label2:SetText("Next dealer stock in 2h 06m. Advanced dealer in 6m 59s.")
        -- when switched off:
        -- now a loop does:
        -- repeated 60 times with other numbers, first and last shown:
        label2:SetText("Next dealer stock in 2h 06m. Advanced dealer in 6m 58s.")
        -- ...
        label2:SetText("Next dealer stock in 2h 05m. Advanced dealer in 5m 59s.")
    end
})
rightGroupbox10:AddToggle("AutoDoughKing", {
    Text = "Auto Dough King",
    Default = false,
    Callback = function(...)
        -- when switched on:
        -- now a loop does:
        -- repeated 60 times with other numbers, first and last shown:
        label2:SetText("Next dealer stock in 2h 05m. Advanced dealer in 5m 58s.")
        -- ...
        label2:SetText("Next dealer stock in 2h 04m. Advanced dealer in 4m 59s.")
        -- when switched off:
        -- now a loop does:
        -- repeated 60 times with other numbers, first and last shown:
        label2:SetText("Next dealer stock in 2h 04m. Advanced dealer in 4m 58s.")
        -- ...
        label2:SetText("Next dealer stock in 2h 03m. Advanced dealer in 3m 59s.")
    end
})
rightGroupbox10:AddToggle("AutoGravestone", { Text = "Gravestone: try luck", Default = false })
rightGroupbox10:AddToggle("AutoPray", { Text = "Gravestone: pray", Default = false })
rightGroupbox10:AddToggle("AutoRandomBones", { Text = "Auto Random Bones", Default = false })
rightGroupbox10:AddLabel("Sea 3 events. They only start when the NPC or boss exists in your sea; the status line says what is missing. Not run on an account below level 700.", true)
task.spawn(function()
    local character = localPlayer.Character
    -- [aero] script error: LPH:1970: LPH:314: [string "script"]:3: attempt to index nil with 'AutoFarm'
end)
leftGroupbox11:AddButton("Get the free fishing rod", function(...)
    task.spawn(function()
        task.spawn(function()
            local module2 = require(ReplicatedStorage:FindFirstChild("JobsReplicated"))
        end)
        module2.InvokeServer("FishingNPC", "FirstTimeFreeRod")
        library3:Notify("You got the free fishing rod", 4)
    end)
    -- now a loop does:
    label2:SetText("Next dealer stock in 1h 57m. Advanced dealer in 1h 57m.")
end)
leftGroupbox11:AddButton("Craft 10 basic bait (1,000 Beli)", function(...)
    task.spawn(function()
        data = localPlayer:FindFirstChild("Data")
        local result = module:RemoteFunction("Craft")
        result:InvokeServer("Craft", "Basic Bait", 1)
        local result2 = module2.InvokeServer("FishingNPC", "Bait", "Check", "Fisherman")
        library3:Notify("Bait now: " .. result2.Total, 4)
    end)
end)
leftGroupbox11:AddButton("Equip the fishing rod", function(...)
    local character = localPlayer.Character
    local tool = localPlayer:FindFirstChildOfClass("Backpack"):GetChildren()[1]
    character:FindFirstChildOfClass("Humanoid"):EquipTool(tool)
    library3:Notify("Rod equipped", 3)
end)
leftGroupbox11:AddButton("Sell my fish", function(...)
    task.spawn(function()
        local result3 = module2.InvokeServer("FishingNPC", "SellFish")
        library3:Notify(result3, 5)
    end)
end)
leftGroupbox11:AddButton("Angler: ask for a quest", function(...)
    task.spawn(function()
        module2.InvokeServer("FishingNPC", "Angler", "AskQuest")
        library3:Notify("Angler quest asked", 5)
    end)
end)
leftGroupbox11:AddToggle("AutoFish", { Text = "Auto fish (cast, react, reel, collect)", Default = false })
leftGroupbox11:AddToggle("AutoKeepBait", { Text = "Keep at least this much bait", Default = false })
leftGroupbox11:AddSlider("BaitMin", { Text = "Bait to keep", Default = 10, Max = 100, Min = 5, Rounding = 0, Suffix = "" })
leftGroupbox11:AddLabel("Auto fish stands at the nearest shore, casts with the game's own fishing controller, reacts to the bite and plays the reel minigame by feeding the game's own controls, so the server sees ordinary casts and catches. It crafts bait when it runs out.", true)
leftGroupbox11:AddLabel("Crafts basic bait (1,000 Beli for 10) when you run low and keeps the rod in hand. Casting and reeling are yours: the game needs a real click for the bite and reports the catch from your client.", true)
task.spawn(function()
    -- [aero] script error: LPH:2066: LPH:314: [string "script"]:3: attempt to index nil with 'AutoKeepBait'
end)
rightGroupbox11:AddToggle("AutoTushita", { Text = "Tushita torches (Sea 3)", Default = false })
task.spawn(function()
    -- [aero] script error: LPH:2206: LPH:314: [string "script"]:3: attempt to index nil with 'AutoTushita'
end)
rightGroupbox11:AddToggle("AutoSaber", { Text = "Saber quest (Sea 1)", Default = false })
task.spawn(function()
    -- [aero] script error: LPH:2213: LPH:314: [string "script"]:3: attempt to index nil with 'AutoSaber'
end)
rightGroupbox11:AddDropdown("QuestCheck", {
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
rightGroupbox11:AddButton("Check my progress", function(...) end)
rightGroupbox11:AddLabel("Saber follows the game's own quest steps and needs level 200 for the last boss. The check button only asks the game where you are in a chain. Other chains are listed in the docs and are not automated yet.", true)
task.spawn(function()
    -- [aero] script error: LPH:2324: LPH:314: [string "script"]:3: attempt to index nil with 'AutoFish'
end)
task.spawn(function()
    -- [aero] script error: LPH:2391: LPH:314: [string "script"]:3: attempt to index nil with 'EspPlayers'
end)
leftGroupbox9:AddToggle("EspPlayers", { Text = "Players", Default = false })
leftGroupbox9:AddToggle("EspMobs", { Text = "Mobs", Default = false })
leftGroupbox9:AddToggle("EspFruits", { Text = "Loose fruits", Default = true })
leftGroupbox9:AddToggle("EspChests", { Text = "Chests", Default = false })
leftGroupbox9:AddSlider("EspRange", {
    Text = "Range",
    Default = 1500,
    Max = 4000,
    Min = 100,
    Rounding = 0,
    Suffix = " studs"
})
RunService.RenderStepped:Connect(function(deltaTime) end)
task.spawn(function()
    -- [aero] script error: LPH:2467: LPH:314: [string "script"]:3: attempt to index nil with 'Fullbright'
end)
rightGroupbox8:AddToggle("Fullbright", { Text = "Fullbright", Default = false })
rightGroupbox8:AddToggle("NoFog", { Text = "Remove fog", Default = false })
leftGroupbox13:AddToggle("AntiAfk", { Text = "Anti AFK", Default = true })
leftGroupbox13:AddDropdown("PanicKey", {
    Text = "Turn all farms off with",
    Default = "None",
    Values = { "None", "K", "P", "Home", "End", "Delete", "RightControl", "Pause" }
})
UserInputService.InputBegan:Connect(function(input, gameProcessedEvent)
    -- [aero] script error: LPH:2489: LPH:309: [string "script"]:3: attempt to index nil with 'PanicKey'
end)
localPlayer.Idled:Connect(function(time)
    -- [aero] script error: LPH:2498: LPH:314: [string "script"]:3: attempt to index nil with 'AntiAfk'
end)
tab:AddHero("HomeHero", {
    Title = "Level",
    Stats = {
        { "LvlH", "Levels per hour" },
        { "BeliH", "Beli per hour" },
        { "Quests", "Quests done" },
        { "Chests", "Chests opened" }
    }
})
leftGroupbox13:AddLabel("Everything here uses the game's own quests, input and remotes. Nothing touches Robux items, trades or other players' accounts.", true)
tab:AddBanner("HomeBanner", { Invite = "voidware" })
tab:AddTiles({
    {
        Title = "Discord",
        Icon = "message-circle",
        Sub = "Copy invite",
        Callback = function(...)
            setclipboard("https://discord.gg/voidware")
            library3:Notify("Discord invite copied", 3)
        end
    },
    {
        Title = "Website",
        Icon = "globe",
        Sub = "Copy link",
        Callback = function(...)
            setclipboard("https://vapevoidware.xyz")
            library3:Notify("Website link copied", 3)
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
local leftGroupbox16 = tab:AddLeftGroupbox("Your character", "user")
local stat5 = leftGroupbox16:AddStat("CharBeli", "Beli", "-")
local stat6 = leftGroupbox16:AddStat("CharFragments", "Fragments", "-")
local stat7 = leftGroupbox16:AddStat("CharRace", "Race", "-")
local stat8 = leftGroupbox16:AddStat("CharDevilFruit", "Fruit", "-")
local stat9 = leftGroupbox16:AddStat("CharSea", "Sea", "-")
local stat10 = rightGroupbox2:AddStat("Earntime", "Time playing", "0")
local stat11 = rightGroupbox2:AddStat("Earnlevels", "Levels gained", "0")
local stat12 = rightGroupbox2:AddStat("Earnexp", "Exp gained", "0")
local stat13 = rightGroupbox2:AddStat("Earnbeli", "Beli gained", "0")
local stat14 = rightGroupbox2:AddStat("Earnquests", "Quests done", "0")
local stat15 = rightGroupbox2:AddStat("Earnchests", "Chests opened", "0")
local stat16 = rightGroupbox2:AddStat("Earnfruits", "Fruits stored", "0")
local stat17 = rightGroupbox2:AddStat("Earndeaths", "Deaths", "0")
rightGroupbox:AddLabel("Welcome to Voidware for Blox Fruits. Free, no key, and your settings save by themselves.", true)
rightGroupbox:AddLabel("Early version. Auto Farm was checked on Sea 1 only; Sea 2 and 3 use the same logic but are untested.", true)
task.spawn(function()
    statusCard:SetIdle()
    data = localPlayer:FindFirstChild("Data")
    stat10:SetValue("0m 00s")
    stat11:SetValue("0")
    stat12:SetValue("0")
    stat13:SetValue("+0")
    stat14:SetValue("0")
    stat15:SetValue("0")
    stat16:SetValue("0")
    stat17:SetValue("0")
    stat5:SetValue("10,000,000")
    stat6:SetValue("10,000,000")
    stat7:SetValue("")
    stat8:SetValue("None")
    stat9:SetValue("Sea 3")
    -- [aero] script error: LPH:2595: LPH:314: [string "script"]:3: attempt to index nil with 'AutoFarm'
end)
leftGroupbox:AddToggle("GrindOn", {
    Text = "Start Account Grinder",
    Default = false,
    Callback = function(...)
        -- when switched on:
        data = localPlayer:FindFirstChild("Data")
        -- [aero] script error: LPH:2698: [string "script"]:3: attempt to index nil with 'HoverY'
        -- now a loop does:
        -- repeated 60 times with other numbers, first and last shown:
        label2:SetText("Next dealer stock in 2h 03m. Advanced dealer in 3m 58s.")
        -- ...
        label2:SetText("Next dealer stock in 2h 02m. Advanced dealer in 2m 59s.")
        -- when switched off:
        -- [aero] script error: LPH:2713: [string "script"]:3: attempt to index nil with 'AutoFarm'
        -- now a loop does:
        -- repeated 60 times with other numbers, first and last shown:
        label2:SetText("Next dealer stock in 2h 02m. Advanced dealer in 2m 58s.")
        -- ...
        label2:SetText("Next dealer stock in 2h 01m. Advanced dealer in 1m 59s.")
    end
})
leftGroupbox:AddToggle("GrindTaskWin", {
    Text = "📊 Live status window (shows while the farm runs, drag the title to move it, the corner to resize)",
    Default = true
})
leftGroupbox:AddDropdown("GrindGoal", {
    Text = "Goal",
    Default = "Reach Sea 2 (level 700)",
    Values = {
        "Reach Sea 2 (level 700)",
        "Reach Sea 3 (level 1500)",
        "Max level (2550)",
        "Custom level"
    }
})
leftGroupbox:AddSlider("GrindLevel", { Text = "Custom level", Default = 700, Max = 2550, Min = 2, Rounding = 0, Suffix = "" })
leftGroupbox:AddLabel("Press Start and the grinder does the rest: it sets the best farm values, redeems the free 2x Exp codes, turns on Auto Farm, Haki, skills, stat points and shop buying, and turns off anything that would get in the way. It picks the quest with the most Exp per minute, bosses included, and leaves a quest that gets you killed. Pick a goal or a custom level and the dashboard shows how long it will take.", true)
local rightGroupbox14 = tab2:AddRightGroupbox("Grinder status", "activity")
local rightGroupbox15 = tab2:AddRightGroupbox("Grinder options", "settings")
rightGroupbox15:AddToggle("GrindStats", { Text = "Spend stat points (Melee and Defense)", Default = true })
rightGroupbox15:AddToggle("GrindBuy", { Text = "Buy Geppo, Buso and Soru when affordable", Default = true })
rightGroupbox15:AddToggle("GrindWeapon", {
    Text = "Pick the strongest weapon from the game's damage data (updates when your tools change)",
    Default = true
})
rightGroupbox15:AddToggle("GrindStyles", { Text = "Buy the best fighting style when affordable", Default = true })
rightGroupbox15:AddToggle("GrindKen", { Text = "Buy Instinct (Ken) when affordable", Default = true })
rightGroupbox15:AddToggle("GrindEventBoss", {
    Text = "Fight timed bosses (The Saw, Yeti, Vice Admiral and others) as soon as they spawn, if they are not too strong",
    Default = true
})
rightGroupbox15:AddToggle("GrindBuddha", { Text = "Buy and eat Buddha when affordable (uses Beli)", Default = true })
rightGroupbox15:AddToggle("GrindBring", { Text = "Bunch mobs onto the target (risky, faster)", Default = true })
rightGroupbox15:AddToggle("GrindCodes", { Text = "Redeem the free 2x Exp codes on start", Default = true })
rightGroupbox15:AddToggle("GrindFruits", {
    Text = "Fly to loose fruits and store them (fruits are worth far more than the detour)",
    Default = true
})
rightGroupbox15:AddDropdown("GrindTrain", {
    Text = "Train mastery of (a fruit does almost no damage at low mastery, so Blox Fruit is slow)",
    Default = "Off",
    Values = { "Off", "Blox Fruit", "Sword", "Gun" }
})
rightGroupbox15:AddSlider("GrindTrainTo", {
    Text = "Train until mastery",
    Default = 300,
    Max = 600,
    Min = 50,
    Rounding = 0,
    Suffix = ""
})
rightGroupbox15:AddToggle("GrindHopBeta", {
    Text = "BETA: hop to another server when the boss quest has no boss (can crash the game on some devices, needs the loader)",
    Default = false
})
rightGroupbox15:AddToggle("GrindTravel", { Text = "Travel to the next sea when the level is reached", Default = true })
rightGroupbox15:AddToggle("GrindSaber", { Text = "Do the Saber quest from level 200 (untested)", Default = false })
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
local modules = ReplicatedStorage:FindFirstChild("Modules")
task.spawn(function()
    require(modules:FindFirstChild("WeaponData"))
end)
task.spawn(function()
    -- [aero] script error: LPH:2946: LPH:314: [string "script"]:3: attempt to index nil with 'GrindOn'
end)
task.spawn(function()
    -- [aero] script error: LPH:3043: LPH:314: [string "script"]:3: attempt to index nil with 'GrindOn'
end)
rightGroupbox14:AddLabel("Grinder is off", true)
-- repeated 12 times:
rightGroupbox14:AddLabel(" ", true)
task.spawn(function()
    data = localPlayer:FindFirstChild("Data")
    -- [aero] endless loop: stopped after 52 waits
end)
rightGroupbox15:AddToggle("GrindWorldFx", { Text = "Show target lines, highlights and hit effects in the world", Default = true })
CoreGui:FindFirstChild("VW_BF_TaskWindow"):Destroy()
CoreGui:FindFirstChild("VW_BF_World"):Destroy()
CoreGui:FindFirstChild("VW_BF_WorldFx"):Destroy()
local folder = Instance.new("Folder")
folder.Name = "VW_BF_WorldFx"
folder.Parent = CoreGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "VW_BF_World"
screenGui.DisplayOrder = 6
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = true
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = nil
local frame = Instance.new("Frame")
frame.AnchorPoint = Vector2.new(0.5, 0.5)
frame.Visible = false
frame.BackgroundColor3 = Color3.new(1, 1, 1)
frame.BorderSizePixel = 0
frame.Size = UDim2.new(0, 0, 0, 3)
frame.Parent = screenGui
local uIGradient = Instance.new("UIGradient")
uIGradient.Color = ColorSequence.new(Color3.fromRGB(72, 196, 255), Color3.fromRGB(72, 196, 255))
uIGradient.Rotation = 0
uIGradient.Parent = frame
uIGradient.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.9), NumberSequenceKeypoint.new(1, 0.1) })
local frame2 = Instance.new("Frame")
frame2.AnchorPoint = Vector2.new(0.5, 0.5)
frame2.Visible = false
frame2.BackgroundColor3 = Color3.new(1, 1, 1)
frame2.BorderSizePixel = 0
frame2.Size = UDim2.new(0, 7, 0, 7)
frame2.Parent = screenGui
local uICorner = Instance.new("UICorner")
uICorner.CornerRadius = UDim.new(0, 4)
uICorner.Parent = frame2
local frame3 = Instance.new("Frame")
frame3.AnchorPoint = Vector2.new(0.5, 0.5)
frame3.Visible = false
frame3.BackgroundColor3 = Color3.new(1, 1, 1)
frame3.BorderSizePixel = 0
frame3.Size = UDim2.new(0, 7, 0, 7)
frame3.Parent = screenGui
local uICorner2 = Instance.new("UICorner")
uICorner2.CornerRadius = UDim.new(0, 4)
uICorner2.Parent = frame3
local frame4 = Instance.new("Frame")
frame4.AnchorPoint = Vector2.new(0.5, 0.5)
frame4.Visible = false
frame4.BackgroundColor3 = Color3.new(1, 1, 1)
frame4.BorderSizePixel = 0
frame4.Size = UDim2.new(0, 7, 0, 7)
frame4.Parent = screenGui
local uICorner3 = Instance.new("UICorner")
uICorner3.CornerRadius = UDim.new(0, 4)
uICorner3.Parent = frame4
local frame5 = Instance.new("Frame")
frame5.AnchorPoint = Vector2.new(0.5, 0.5)
frame5.Visible = false
frame5.BackgroundColor3 = Color3.new(1, 1, 1)
frame5.BorderSizePixel = 0
frame5.Size = UDim2.new(0, 7, 0, 7)
frame5.Parent = screenGui
local uICorner4 = Instance.new("UICorner")
uICorner4.CornerRadius = UDim.new(0, 4)
uICorner4.Parent = frame5
-- [aero] 13 statements like before, only with other names or numbers: local frame6 = Instance.new("Frame")
frame7.BackgroundTransparency = 1
frame7.Size = UDim2.new(0, 150, 0, 46)
frame7.Parent = screenGui
local frame8 = Instance.new("Frame")
frame8.AnchorPoint = Vector2.new(0.5, 0)
frame8.BackgroundTransparency = 1
frame8.Position = UDim2.new(0.5, 0, 0, 0)
frame8.Rotation = 45
frame8.Size = UDim2.new(0, 22, 0, 22)
frame8.Parent = frame7
local uIStroke = Instance.new("UIStroke")
uIStroke.Color = Color3.fromRGB(255, 208, 96)
uIStroke.Thickness = 2.5
uIStroke.Parent = frame8
local frame9 = Instance.new("Frame")
frame9.AnchorPoint = Vector2.new(0.5, 0.5)
frame9.Position = UDim2.new(0.5, 0, 0.5, 0)
frame9.BackgroundColor3 = Color3.fromRGB(255, 208, 96)
frame9.BorderSizePixel = 0
frame9.Size = UDim2.new(0, 8, 0, 8)
frame9.Parent = frame8
local textLabel = Instance.new("TextLabel")
textLabel.TextColor3 = Color3.fromRGB(255, 208, 96)
textLabel.Text = ""
textLabel.Font = Enum.Font.Highway
textLabel.BackgroundTransparency = 1
textLabel.TextXAlignment = Enum.TextXAlignment.Center
textLabel.TextTruncate = Enum.TextTruncate.AtEnd
textLabel.Position = UDim2.new(0, 0, 0, 26)
textLabel.TextSize = 14
textLabel.Size = UDim2.new(1, 0, 0, 18)
textLabel.Parent = frame7
local uIStroke2 = Instance.new("UIStroke")
uIStroke2.Color = Color3.new(0, 0, 0)
uIStroke2.Transparency = 0.3
uIStroke2.Thickness = 1.5
uIStroke2.Parent = textLabel
local highlight = Instance.new("Highlight")
highlight.FillColor = Color3.fromRGB(72, 196, 255)
highlight.OutlineTransparency = 0.1
highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
highlight.OutlineColor = Color3.new(1, 1, 1)
highlight.FillTransparency = 0.82
highlight.Parent = folder
highlight.Enabled = false
local billboardGui = Instance.new("BillboardGui")
billboardGui.LightInfluence = 0
billboardGui.Enabled = false
billboardGui.StudsOffset = Vector3.new(0, 5, 0)
billboardGui.AlwaysOnTop = true
billboardGui.Size = UDim2.new(0, 200, 0, 54)
billboardGui.Parent = folder
local textLabel2 = Instance.new("TextLabel")
textLabel2.TextColor3 = Color3.new(1, 1, 1)
textLabel2.Font = Enum.Font.Highway
textLabel2.BackgroundTransparency = 1
textLabel2.TextXAlignment = Enum.TextXAlignment.Center
textLabel2.TextTruncate = Enum.TextTruncate.AtEnd
textLabel2.Text = ""
textLabel2.TextSize = 18
textLabel2.Size = UDim2.new(1, 0, 0, 22)
textLabel2.Parent = billboardGui
local uIStroke3 = Instance.new("UIStroke")
uIStroke3.Color = Color3.new(0, 0, 0)
uIStroke3.Transparency = 0.2
uIStroke3.Thickness = 1.5
uIStroke3.Parent = textLabel2
local frame10 = Instance.new("Frame")
frame10.BackgroundTransparency = 0.35
frame10.Position = UDim2.new(0.1, 0, 0, 26)
frame10.Size = UDim2.new(0.8, 0, 0, 9)
frame10.BorderSizePixel = 0
frame10.BackgroundColor3 = Color3.new(0, 0, 0)
frame10.Parent = billboardGui
local uICorner6 = Instance.new("UICorner")
uICorner6.CornerRadius = UDim.new(0, 5)
uICorner6.Parent = frame10
local uIStroke4 = Instance.new("UIStroke")
uIStroke4.Color = Color3.new(1, 1, 1)
uIStroke4.Transparency = 0.6
uIStroke4.Thickness = 1
uIStroke4.Parent = frame10
local frame11 = Instance.new("Frame")
frame11.BackgroundColor3 = Color3.new(1, 1, 1)
frame11.BorderSizePixel = 0
frame11.Size = UDim2.new(1, 0, 1, 0)
frame11.Parent = frame10
local uICorner7 = Instance.new("UICorner")
uICorner7.CornerRadius = UDim.new(0, 5)
uICorner7.Parent = frame11
local uIGradient2 = Instance.new("UIGradient")
uIGradient2.Color = ColorSequence.new(Color3.fromRGB(96, 228, 150), Color3.fromRGB(96, 228, 150))
uIGradient2.Rotation = 0
uIGradient2.Parent = frame11
local textLabel3 = Instance.new("TextLabel")
textLabel3.TextColor3 = Color3.new(1, 1, 1)
textLabel3.TextTransparency = 0.15
textLabel3.Text = ""
textLabel3.Font = Enum.Font.Highway
textLabel3.BackgroundTransparency = 1
textLabel3.Position = UDim2.new(0, 0, 0, 36)
textLabel3.TextXAlignment = Enum.TextXAlignment.Center
textLabel3.TextTruncate = Enum.TextTruncate.AtEnd
textLabel3.TextSize = 13
textLabel3.Size = UDim2.new(1, 0, 0, 16)
textLabel3.Parent = billboardGui
local uIStroke5 = Instance.new("UIStroke")
uIStroke5.Color = Color3.new(0, 0, 0)
uIStroke5.Transparency = 0.3
uIStroke5.Thickness = 1.2
uIStroke5.Parent = textLabel3
local billboardGui2 = Instance.new("BillboardGui")
billboardGui2.LightInfluence = 0
billboardGui2.Enabled = false
billboardGui2.AlwaysOnTop = true
billboardGui2.Size = UDim2.new(0, 96, 0, 96)
billboardGui2.Parent = folder
local frame12 = Instance.new("Frame")
frame12.AnchorPoint = Vector2.new(0.5, 0.5)
frame12.Size = UDim2.new(0.8, 0, 0.8, 0)
frame12.BackgroundTransparency = 1
frame12.Position = UDim2.new(0.5, 0, 0.5, 0)
frame12.Parent = billboardGui2
local frame13 = Instance.new("Frame")
frame13.AnchorPoint = Vector2.new(0, 0)
frame13.Position = UDim2.new(0, 0, 0, 0)
frame13.BackgroundColor3 = Color3.fromRGB(72, 196, 255)
frame13.BorderSizePixel = 0
frame13.Size = UDim2.new(0, 16, 0, 3)
frame13.Parent = frame12
local frame14 = Instance.new("Frame")
frame14.AnchorPoint = Vector2.new(0, 0)
frame14.Position = UDim2.new(0, 0, 0, 0)
frame14.BackgroundColor3 = Color3.fromRGB(72, 196, 255)
frame14.BorderSizePixel = 0
frame14.Size = UDim2.new(0, 3, 0, 16)
frame14.Parent = frame12
local frame15 = Instance.new("Frame")
frame15.AnchorPoint = Vector2.new(1, 0)
frame15.Position = UDim2.new(1, 0, 0, 0)
frame15.BackgroundColor3 = Color3.fromRGB(72, 196, 255)
frame15.BorderSizePixel = 0
frame15.Size = UDim2.new(0, 16, 0, 3)
frame15.Parent = frame12
local frame16 = Instance.new("Frame")
frame16.AnchorPoint = Vector2.new(1, 0)
frame16.Position = UDim2.new(1, 0, 0, 0)
frame16.BackgroundColor3 = Color3.fromRGB(72, 196, 255)
frame16.BorderSizePixel = 0
frame16.Size = UDim2.new(0, 3, 0, 16)
frame16.Parent = frame12
local frame17 = Instance.new("Frame")
frame17.AnchorPoint = Vector2.new(0, 1)
frame17.Position = UDim2.new(0, 0, 1, 0)
frame17.BackgroundColor3 = Color3.fromRGB(72, 196, 255)
frame17.BorderSizePixel = 0
frame17.Size = UDim2.new(0, 16, 0, 3)
frame17.Parent = frame12
-- [aero] 23 statements like before, only with other names or numbers: local frame18 = Instance.new("Frame")
frame21.Size = UDim2.new(0.5, 0, 0.5, 0)
frame21.BackgroundTransparency = 1
frame21.Position = UDim2.new(0.5, 0, 0.5, 0)
frame21.Parent = billboardGui2
local uIStroke6 = Instance.new("UIStroke")
uIStroke6.Thickness = 2
uIStroke6.Transparency = 0.2
uIStroke6.Color = Color3.fromRGB(72, 196, 255)
uIStroke6.Parent = frame21
local uICorner8 = Instance.new("UICorner")
uICorner8.CornerRadius = UDim.new(0, 60)
uICorner8.Parent = frame21
local tween = TweenService:Create(frame21, TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, -1), { Size = UDim2.new(1, 0, 1, 0) })
tween:Play()
local tween2 = TweenService:Create(uIStroke6, TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, -1), { Transparency = 1 })
tween2:Play()
RunService.RenderStepped:Connect(function(deltaTime)
    screenGui.Enabled = false
end)
screenGui.Parent = CoreGui
local currentCamera = workspace.CurrentCamera
getgenv().VW_BF_TaskWin = { h = 456, open = true, v = 5, w = 316, x = 8, y = 108 }
local vW_BF_TaskWindow2 = Instance.new("ScreenGui")
vW_BF_TaskWindow2.Name = "VW_BF_TaskWindow"
vW_BF_TaskWindow2.DisplayOrder = 8
vW_BF_TaskWindow2.ResetOnSpawn = false
vW_BF_TaskWindow2.IgnoreGuiInset = true
vW_BF_TaskWindow2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
vW_BF_TaskWindow2.Parent = nil
local window2 = Instance.new("Frame")
window2.ClipsDescendants = true
window2.Name = "Window"
window2.Position = UDim2.new(0, 8, 0, 108)
window2.BackgroundColor3 = Color3.new(1, 1, 1)
window2.BackgroundTransparency = 0.03
window2.BorderSizePixel = 0
window2.Size = UDim2.new(0, 316, 0, 456)
window2.Parent = vW_BF_TaskWindow2
local uIGradient3 = Instance.new("UIGradient")
uIGradient3.Color = ColorSequence.new(Color3.fromRGB(16, 52, 92), Color3.fromRGB(6, 20, 40))
uIGradient3.Rotation = 90
uIGradient3.Parent = window2
local uICorner9 = Instance.new("UICorner")
uICorner9.CornerRadius = UDim.new(0, 10)
uICorner9.Parent = window2
local uIScale = Instance.new("UIScale")
uIScale.Parent = window2
uIScale.Scale = 1
local uIStroke7 = Instance.new("UIStroke")
uIStroke7.Color = Color3.fromRGB(72, 196, 255)
uIStroke7.Transparency = 0.7
uIStroke7.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
uIStroke7.Thickness = 1
uIStroke7.Parent = window2
local frame22 = Instance.new("Frame")
frame22.BackgroundTransparency = 0.3
frame22.Active = true
frame22.BackgroundColor3 = Color3.new(1, 1, 1)
frame22.BorderSizePixel = 0
frame22.Size = UDim2.new(1, 0, 0, 34)
frame22.Parent = window2
local uIGradient4 = Instance.new("UIGradient")
uIGradient4.Color = ColorSequence.new(Color3.new(0, 0, 0), Color3.fromRGB(12, 40, 72))
uIGradient4.Rotation = 0
uIGradient4.Parent = frame22
local frame23 = Instance.new("Frame")
frame23.Position = UDim2.new(0, 12, 0, 0)
frame23.BackgroundTransparency = 1
frame23.Size = UDim2.new(1, -170, 1, 0)
frame23.Parent = frame22
local uIListLayout = Instance.new("UIListLayout")
uIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
uIListLayout.FillDirection = Enum.FillDirection.Horizontal
uIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
uIListLayout.Padding = UDim.new(0, 10)
uIListLayout.Parent = frame23
local questsLabel = Instance.new("TextLabel")
questsLabel.LayoutOrder = 1
questsLabel.TextColor3 = Color3.new(1, 1, 1)
questsLabel.Text = "QUESTS"
questsLabel.Font = Enum.Font.Highway
questsLabel.BackgroundTransparency = 1
questsLabel.TextTruncate = Enum.TextTruncate.AtEnd
questsLabel.TextXAlignment = Enum.TextXAlignment.Left
questsLabel.AutomaticSize = Enum.AutomaticSize.X
questsLabel.TextSize = 22
questsLabel.Size = UDim2.new(0, 0, 0, 30)
questsLabel.Parent = frame23
questsLabel.Font = Enum.Font.Bangers
local discordGgVoidwareButton = Instance.new("TextButton")
discordGgVoidwareButton.LayoutOrder = 2
discordGgVoidwareButton.TextColor3 = Color3.fromRGB(72, 196, 255)
discordGgVoidwareButton.Text = "discord.gg/voidware"
discordGgVoidwareButton.AutoButtonColor = false
discordGgVoidwareButton.Font = Enum.Font.Highway
discordGgVoidwareButton.BackgroundTransparency = 1
discordGgVoidwareButton.AutomaticSize = Enum.AutomaticSize.X
discordGgVoidwareButton.TextSize = 13
discordGgVoidwareButton.Size = UDim2.new(0, 0, 0, 30)
discordGgVoidwareButton.Parent = frame23
discordGgVoidwareButton.MouseEnter:Connect(function(x, y)
    local tween6 = TweenService:Create(discordGgVoidwareButton, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { TextColor3 = Color3.new(1, 1, 1) })
    tween6:Play()
end)
discordGgVoidwareButton.MouseLeave:Connect(function(x, y)
    local tween7 = TweenService:Create(discordGgVoidwareButton, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { TextColor3 = Color3.fromRGB(72, 196, 255) })
    tween7:Play()
end)
discordGgVoidwareButton.MouseButton1Click:Connect(function()
    setclipboard("https://discord.gg/voidware")
    library3:Notify("Discord link copied", 3)
end)
local textButton = Instance.new("TextButton")
textButton.Font = Enum.Font.Highway
textButton.BackgroundTransparency = 1
textButton.Position = UDim2.new(1, -38, 0, 0)
textButton.TextColor3 = Color3.new(1, 1, 1)
textButton.Text = "–"
textButton.TextSize = 24
textButton.Size = UDim2.new(0, 38, 1, 0)
textButton.Parent = frame22
local frame24 = Instance.new("Frame")
frame24.Position = UDim2.new(0, 0, 0, 34)
frame24.BackgroundTransparency = 1
frame24.Size = UDim2.new(1, 0, 1, -34)
frame24.Parent = window2
local frame25 = Instance.new("Frame")
frame25.Size = UDim2.new(1, -24, 0.095, 0)
frame25.BackgroundTransparency = 1
frame25.Position = UDim2.new(0, 12, 0.02, 0)
frame25.Parent = frame24
local frame26 = Instance.new("Frame")
frame26.BackgroundColor3 = Color3.new(1, 1, 1)
frame26.BorderSizePixel = 0
frame26.Size = UDim2.new(0, 46, 0, 36)
frame26.Parent = frame25
local uIGradient5 = Instance.new("UIGradient")
uIGradient5.Color = ColorSequence.new(Color3.fromRGB(255, 226, 130), Color3.fromRGB(224, 150, 40))
uIGradient5.Rotation = 90
uIGradient5.Parent = frame26
local uICorner10 = Instance.new("UICorner")
uICorner10.CornerRadius = UDim.new(0, 7)
uICorner10.Parent = frame26
local textLabel4 = Instance.new("TextLabel")
textLabel4.Font = Enum.Font.Highway
textLabel4.BackgroundTransparency = 1
textLabel4.TextColor3 = Color3.fromRGB(40, 24, 0)
textLabel4.TextTruncate = Enum.TextTruncate.AtEnd
textLabel4.Text = "1"
textLabel4.TextXAlignment = Enum.TextXAlignment.Center
textLabel4.Size = UDim2.new(1, 0, 1, 0)
textLabel4.Parent = frame26
textLabel4.TextScaled = true
local uITextSizeConstraint = Instance.new("UITextSizeConstraint")
uITextSizeConstraint.MaxTextSize = 22
uITextSizeConstraint.MinTextSize = 7
uITextSizeConstraint.Parent = textLabel4
local frame27 = Instance.new("Frame")
frame27.BackgroundTransparency = 1
frame27.Size = UDim2.new(1, 0, 1, 0)
frame27.Parent = frame25
local level1Label = Instance.new("TextLabel")
level1Label.Font = Enum.Font.Highway
level1Label.BackgroundTransparency = 1
level1Label.TextColor3 = Color3.new(1, 1, 1)
level1Label.TextTruncate = Enum.TextTruncate.AtEnd
level1Label.Text = "Level 1"
level1Label.TextXAlignment = Enum.TextXAlignment.Left
level1Label.Size = UDim2.new(0.55, 0, 0.5, 0)
level1Label.Parent = frame27
level1Label.TextScaled = true
local uITextSizeConstraint2 = Instance.new("UITextSizeConstraint")
uITextSizeConstraint2.MaxTextSize = 15
uITextSizeConstraint2.MinTextSize = 7
uITextSizeConstraint2.Parent = level1Label
local textLabel5 = Instance.new("TextLabel")
textLabel5.TextColor3 = Color3.new(1, 1, 1)
textLabel5.TextTransparency = 0.25
textLabel5.Text = " "
textLabel5.Font = Enum.Font.Highway
textLabel5.BackgroundTransparency = 1
textLabel5.TextXAlignment = Enum.TextXAlignment.Right
textLabel5.TextTruncate = Enum.TextTruncate.AtEnd
textLabel5.Position = UDim2.new(0.55, 0, 0, 0)
textLabel5.Size = UDim2.new(0.45, 0, 0.5, 0)
textLabel5.Parent = frame27
textLabel5.TextScaled = true
local uITextSizeConstraint3 = Instance.new("UITextSizeConstraint")
uITextSizeConstraint3.MaxTextSize = 13
uITextSizeConstraint3.MinTextSize = 7
uITextSizeConstraint3.Parent = textLabel5
local frame28 = Instance.new("Frame")
frame28.BackgroundTransparency = 0.45
frame28.Position = UDim2.new(0, 0, 0.64, 0)
frame28.BackgroundColor3 = Color3.new(0, 0, 0)
frame28.BorderSizePixel = 0
frame28.Size = UDim2.new(1, 0, 0.28, 0)
frame28.Parent = frame27
local uICorner11 = Instance.new("UICorner")
uICorner11.CornerRadius = UDim.new(0, 20)
uICorner11.Parent = frame28
local frame29 = Instance.new("Frame")
frame29.ClipsDescendants = true
frame29.BackgroundColor3 = Color3.new(1, 1, 1)
frame29.BorderSizePixel = 0
frame29.Size = UDim2.new(0, 0, 1, 0)
frame29.Parent = frame28
local uIGradient6 = Instance.new("UIGradient")
uIGradient6.Color = ColorSequence.new(Color3.fromRGB(72, 196, 255), Color3.fromRGB(96, 228, 150))
uIGradient6.Rotation = 0
uIGradient6.Parent = frame29
local uICorner12 = Instance.new("UICorner")
uICorner12.CornerRadius = UDim.new(0, 20)
uICorner12.Parent = frame29
local frame30 = Instance.new("Frame")
frame30.BackgroundTransparency = 0.7
frame30.Position = UDim2.new(-0.3, 0, 0, 0)
frame30.BackgroundColor3 = Color3.new(1, 1, 1)
frame30.BorderSizePixel = 0
frame30.Size = UDim2.new(0.25, 0, 1, 0)
frame30.Parent = frame29
local tween3 = TweenService:Create(frame30, TweenInfo.new(1.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1), { Position = UDim2.new(1.1, 0, 0, 0) })
tween3:Play()
frame25:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
    frame26.Size = UDim2.new(0, 50, 0, 40)
    frame27.Position = UDim2.new(0, 60, 0, 0)
    frame27.Size = UDim2.new(1, -60, 1, 0)
end)
local frame31 = Instance.new("Frame")
frame31.Size = UDim2.new(1, -24, 0.28, 0)
frame31.BackgroundTransparency = 1
frame31.Position = UDim2.new(0, 12, 0.13, 0)
frame31.Parent = frame24
local frame32 = Instance.new("Frame")
frame32.Size = UDim2.new(1, 0, 0.17, 0)
frame32.BackgroundTransparency = 1
frame32.Position = UDim2.new(0, 0, 0, 0)
frame32.Parent = frame31
local imageLabel = Instance.new("ImageLabel")
imageLabel.ScaleType = Enum.ScaleType.Fit
imageLabel.BackgroundTransparency = 1
imageLabel.Position = UDim2.new(0, 0, 0.1, 0)
imageLabel.ImageTransparency = 0.5
imageLabel.Size = UDim2.new(0.8, 0, 0.8, 0)
imageLabel.Parent = frame32
local uIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint")
uIAspectRatioConstraint.AspectRatio = 1
uIAspectRatioConstraint.Parent = imageLabel
local textLabel6 = Instance.new("TextLabel")
textLabel6.TextColor3 = Color3.new(1, 1, 1)
textLabel6.TextTransparency = 0.5
textLabel6.Text = " "
textLabel6.Font = Enum.Font.Highway
textLabel6.BackgroundTransparency = 1
textLabel6.Position = UDim2.new(0, 24, 0, 0)
textLabel6.TextTruncate = Enum.TextTruncate.AtEnd
textLabel6.TextXAlignment = Enum.TextXAlignment.Left
textLabel6.Size = UDim2.new(1, -24, 1, 0)
textLabel6.Parent = frame32
textLabel6.TextScaled = true
local uITextSizeConstraint4 = Instance.new("UITextSizeConstraint")
uITextSizeConstraint4.MaxTextSize = 14
uITextSizeConstraint4.MinTextSize = 7
uITextSizeConstraint4.Parent = textLabel6
local frame33 = Instance.new("Frame")
frame33.Size = UDim2.new(1, 0, 0.17, 0)
frame33.BackgroundTransparency = 1
frame33.Position = UDim2.new(0, 0, 0.83, 0)
frame33.Parent = frame31
local imageLabel2 = Instance.new("ImageLabel")
imageLabel2.ScaleType = Enum.ScaleType.Fit
imageLabel2.BackgroundTransparency = 1
imageLabel2.Position = UDim2.new(0, 0, 0.1, 0)
imageLabel2.ImageTransparency = 0.5
imageLabel2.Size = UDim2.new(0.8, 0, 0.8, 0)
imageLabel2.Parent = frame33
local uIAspectRatioConstraint2 = Instance.new("UIAspectRatioConstraint")
uIAspectRatioConstraint2.AspectRatio = 1
uIAspectRatioConstraint2.Parent = imageLabel2
local textLabel7 = Instance.new("TextLabel")
textLabel7.TextColor3 = Color3.new(1, 1, 1)
textLabel7.TextTransparency = 0.5
textLabel7.Text = " "
textLabel7.Font = Enum.Font.Highway
textLabel7.BackgroundTransparency = 1
textLabel7.Position = UDim2.new(0, 24, 0, 0)
textLabel7.TextTruncate = Enum.TextTruncate.AtEnd
textLabel7.TextXAlignment = Enum.TextXAlignment.Left
textLabel7.Size = UDim2.new(1, -24, 1, 0)
textLabel7.Parent = frame33
textLabel7.TextScaled = true
local uITextSizeConstraint5 = Instance.new("UITextSizeConstraint")
uITextSizeConstraint5.MaxTextSize = 14
uITextSizeConstraint5.MinTextSize = 7
uITextSizeConstraint5.Parent = textLabel7
local frame34 = Instance.new("Frame")
frame34.BackgroundTransparency = 0.08
frame34.Position = UDim2.new(0, 0, 0.2, 0)
frame34.ClipsDescendants = true
frame34.Size = UDim2.new(1, 0, 0.6, 0)
frame34.BorderSizePixel = 0
frame34.BackgroundColor3 = Color3.new(1, 1, 1)
frame34.Parent = frame31
local uIGradient7 = Instance.new("UIGradient")
uIGradient7.Color = ColorSequence.new(Color3.fromRGB(34, 104, 164), Color3.fromRGB(14, 48, 88))
uIGradient7.Rotation = 0
uIGradient7.Parent = frame34
local uICorner13 = Instance.new("UICorner")
uICorner13.CornerRadius = UDim.new(0, 8)
uICorner13.Parent = frame34
local uIStroke8 = Instance.new("UIStroke")
uIStroke8.Color = Color3.fromRGB(72, 196, 255)
uIStroke8.Transparency = 0.5
uIStroke8.Thickness = 1.2
uIStroke8.Parent = frame34
local frame35 = Instance.new("Frame")
frame35.BackgroundColor3 = Color3.fromRGB(72, 196, 255)
frame35.BorderSizePixel = 0
frame35.Size = UDim2.new(0, 4, 1, 0)
frame35.Parent = frame34
local tween4 = TweenService:Create(frame35, TweenInfo.new(0.9, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { BackgroundTransparency = 0.7 })
tween4:Play()
local frame36 = Instance.new("Frame")
frame36.Rotation = 0
frame36.BackgroundTransparency = 0.88
frame36.Position = UDim2.new(-0.3, 0, 0, 0)
frame36.BackgroundColor3 = Color3.new(1, 1, 1)
frame36.BorderSizePixel = 0
frame36.Size = UDim2.new(0.18, 0, 1, 0)
frame36.Parent = frame34
local frame37 = Instance.new("Frame")
frame37.AnchorPoint = Vector2.new(0, 0.5)
frame37.BackgroundTransparency = 0.5
frame37.Position = UDim2.new(0, 14, 0.5, 0)
frame37.BackgroundColor3 = Color3.new(0, 0, 0)
frame37.BorderSizePixel = 0
frame37.Size = UDim2.new(0.7, 0, 0.7, 0)
frame37.Parent = frame34
local uIAspectRatioConstraint3 = Instance.new("UIAspectRatioConstraint")
uIAspectRatioConstraint3.AspectRatio = 1
uIAspectRatioConstraint3.Parent = frame37
local uICorner14 = Instance.new("UICorner")
uICorner14.CornerRadius = UDim.new(0, 8)
uICorner14.Parent = frame37
local uIStroke9 = Instance.new("UIStroke")
uIStroke9.Color = Color3.fromRGB(72, 196, 255)
uIStroke9.Transparency = 0.4
uIStroke9.Thickness = 1.5
uIStroke9.Parent = frame37
local imageLabel3 = Instance.new("ImageLabel")
imageLabel3.Position = UDim2.new(0.07, 0, 0.07, 0)
imageLabel3.ScaleType = Enum.ScaleType.Fit
imageLabel3.BackgroundTransparency = 1
imageLabel3.Size = UDim2.new(0.86, 0, 0.86, 0)
imageLabel3.Parent = frame37
local uICorner15 = Instance.new("UICorner")
uICorner15.CornerRadius = UDim.new(0, 6)
uICorner15.Parent = imageLabel3
local uIScale2 = Instance.new("UIScale")
uIScale2.Parent = frame37
local idleLabel = Instance.new("TextLabel")
idleLabel.TextColor3 = Color3.new(1, 1, 1)
idleLabel.Text = "IDLE"
idleLabel.TextTruncate = Enum.TextTruncate.AtEnd
idleLabel.AnchorPoint = Vector2.new(1, 0)
idleLabel.Font = Enum.Font.Highway
idleLabel.BackgroundTransparency = 1
idleLabel.TextXAlignment = Enum.TextXAlignment.Center
idleLabel.BackgroundColor3 = Color3.fromRGB(140, 170, 200)
idleLabel.Position = UDim2.new(1, -8, 0, 7)
idleLabel.TextSize = 11
idleLabel.Size = UDim2.new(0, 60, 0, 16)
idleLabel.Parent = frame34
idleLabel.BackgroundTransparency = 0.45
local uICorner16 = Instance.new("UICorner")
uICorner16.CornerRadius = UDim.new(0, 8)
uICorner16.Parent = idleLabel
local frame38 = Instance.new("Frame")
frame38.Size = UDim2.new(1, 0, 1, 0)
frame38.BackgroundTransparency = 1
frame38.Position = UDim2.new(0, 0, 0, 0)
frame38.Parent = frame34
frame34:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
    frame38.Position = UDim2.new(0, 75, 0, 0)
    frame38.Size = UDim2.new(1, -83, 1, 0)
end)
uIScale:GetPropertyChangedSignal("Scale"):Connect(function()
    frame26.Size = UDim2.new(0, 50, 0, 40)
    frame27.Position = UDim2.new(0, 60, 0, 0)
    frame27.Size = UDim2.new(1, -60, 1, 0)
    frame38.Position = UDim2.new(0, 75, 0, 0)
    frame38.Size = UDim2.new(1, -83, 1, 0)
end)
local startingLabel = Instance.new("TextLabel")
startingLabel.TextTruncate = Enum.TextTruncate.AtEnd
startingLabel.Font = Enum.Font.Highway
startingLabel.BackgroundTransparency = 1
startingLabel.Position = UDim2.new(0, 0, 0.2, 0)
startingLabel.TextXAlignment = Enum.TextXAlignment.Left
startingLabel.Text = "Starting"
startingLabel.TextColor3 = Color3.new(1, 1, 1)
startingLabel.Size = UDim2.new(1, -66, 0.34, 0)
startingLabel.Parent = frame38
startingLabel.TextScaled = true
local uITextSizeConstraint6 = Instance.new("UITextSizeConstraint")
uITextSizeConstraint6.MaxTextSize = 22
uITextSizeConstraint6.MinTextSize = 7
uITextSizeConstraint6.Parent = startingLabel
local textLabel8 = Instance.new("TextLabel")
textLabel8.TextColor3 = Color3.new(1, 1, 1)
textLabel8.TextTransparency = 0.2
textLabel8.Text = " "
textLabel8.Font = Enum.Font.Highway
textLabel8.BackgroundTransparency = 1
textLabel8.Position = UDim2.new(0, 0, 0.56, 0)
textLabel8.TextTruncate = Enum.TextTruncate.AtEnd
-- [aero] 8 statements like before, only with other names or numbers: textLabel8.TextXAlignment = Enum.TextXAlignment.Left
local textLabel9 = Instance.new("TextLabel")
textLabel9.TextTruncate = Enum.TextTruncate.AtEnd
textLabel9.Font = Enum.Font.Highway
textLabel9.BackgroundTransparency = 1
textLabel9.Position = UDim2.new(0.6, 0, 0.56, 0)
textLabel9.TextColor3 = Color3.fromRGB(255, 208, 96)
textLabel9.Text = " "
textLabel9.TextXAlignment = Enum.TextXAlignment.Right
-- [aero] 8 statements like before, only with other names or numbers: textLabel9.Size = UDim2.new(0.4, 0, 0.22, 0)
frame39.BackgroundTransparency = 0.5
frame39.Position = UDim2.new(0, 0, 0.84, 0)
frame39.Size = UDim2.new(1, 0, 0.06, 0)
frame39.BorderSizePixel = 0
frame39.BackgroundColor3 = Color3.new(0, 0, 0)
frame39.Parent = frame38
local uICorner17 = Instance.new("UICorner")
uICorner17.CornerRadius = UDim.new(0, 10)
uICorner17.Parent = frame39
local frame40 = Instance.new("Frame")
frame40.BackgroundColor3 = Color3.new(1, 1, 1)
frame40.BorderSizePixel = 0
frame40.Size = UDim2.new(0, 0, 1, 0)
-- [aero] 8 statements like before, only with other names or numbers: frame40.Parent = frame39
local frame41 = Instance.new("Frame")
frame41.BackgroundTransparency = 0.4
frame41.Position = UDim2.new(0, 12, 0.42, 0)
frame41.ClipsDescendants = true
frame41.Size = UDim2.new(1, -24, 0.19, 0)
frame41.BorderSizePixel = 0
frame41.BackgroundColor3 = Color3.new(0, 0, 0)
frame41.Parent = frame24
local uICorner19 = Instance.new("UICorner")
uICorner19.CornerRadius = UDim.new(0, 8)
uICorner19.Parent = frame41
local uIStroke10 = Instance.new("UIStroke")
uIStroke10.Color = Color3.fromRGB(72, 196, 255)
uIStroke10.Transparency = 0.8
uIStroke10.Thickness = 1
uIStroke10.Parent = frame41
local frame42 = Instance.new("Frame")
frame42.BackgroundTransparency = 1
-- [aero] 9 statements like before, only with other names or numbers: frame42.Size = UDim2.new(1, 0, 0.21, 0)
local uICorner20 = Instance.new("UICorner")
uICorner20.CornerRadius = UDim.new(0, 4)
uICorner20.Parent = frame43
local tween5 = TweenService:Create(frame43, TweenInfo.new(0.7, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { BackgroundTransparency = 0.75 })
tween5:Play()
local agentLabel = Instance.new("TextLabel")
agentLabel.TextTruncate = Enum.TextTruncate.AtEnd
agentLabel.Font = Enum.Font.GothamBold
agentLabel.BackgroundTransparency = 1
agentLabel.Position = UDim2.new(0, 24, 0, 0)
agentLabel.TextXAlignment = Enum.TextXAlignment.Left
agentLabel.Text = "AGENT"
agentLabel.TextColor3 = Color3.fromRGB(72, 196, 255)
-- [aero] 8 statements like before, only with other names or numbers: agentLabel.Size = UDim2.new(0.3, 0, 1, 0)
textLabel10.TextColor3 = Color3.new(1, 1, 1)
textLabel10.TextTransparency = 0.35
textLabel10.Text = " "
textLabel10.Font = Enum.Font.Highway
textLabel10.BackgroundTransparency = 1
textLabel10.TextXAlignment = Enum.TextXAlignment.Right
textLabel10.TextTruncate = Enum.TextTruncate.AtEnd
textLabel10.Position = UDim2.new(0.3, 0, 0, 0)
-- [aero] 8 statements like before, only with other names or numbers: textLabel10.Size = UDim2.new(0.7, -10, 1, 0)
frame44.ClipsDescendants = true
frame44.Size = UDim2.new(1, 0, 0.75, 0)
frame44.BackgroundTransparency = 1
frame44.Position = UDim2.new(0, 0, 0.23, 0)
frame44.Parent = frame41
local frame45 = Instance.new("Frame")
frame45.Size = UDim2.new(1, -24, 0.12, 0)
frame45.BackgroundTransparency = 1
frame45.Position = UDim2.new(0, 12, 0.815, 0)
frame45.Parent = frame24
local uIGridLayout = Instance.new("UIGridLayout")
uIGridLayout.FillDirection = Enum.FillDirection.Horizontal
uIGridLayout.CellPadding = UDim2.new(0, 8, 0, 0)
uIGridLayout.CellSize = UDim2.new(0.25, -6, 1, 0)
uIGridLayout.Parent = frame45
local frame46 = Instance.new("Frame")
frame46.ClipsDescendants = true
frame46.BorderSizePixel = 0
frame46.BackgroundTransparency = 0.5
frame46.BackgroundColor3 = Color3.new(0, 0, 0)
frame46.Parent = frame45
local uICorner21 = Instance.new("UICorner")
uICorner21.CornerRadius = UDim.new(0, 6)
uICorner21.Parent = frame46
local frame47 = Instance.new("Frame")
frame47.AnchorPoint = Vector2.new(0, 1)
frame47.BackgroundTransparency = 0.7
frame47.Position = UDim2.new(0, 1, 1, 0)
frame47.BackgroundColor3 = Color3.fromRGB(72, 196, 255)
frame47.BorderSizePixel = 0
frame47.Size = UDim2.new(0.071428575, -2, 0, 0)
frame47.Parent = frame46
local frame48 = Instance.new("Frame")
frame48.AnchorPoint = Vector2.new(0, 1)
frame48.BackgroundTransparency = 0.7
frame48.Position = UDim2.new(0.071428575, 1, 1, 0)
frame48.BackgroundColor3 = Color3.fromRGB(72, 196, 255)
frame48.BorderSizePixel = 0
frame48.Size = UDim2.new(0.071428575, -2, 0, 0)
frame48.Parent = frame46
local frame49 = Instance.new("Frame")
frame49.AnchorPoint = Vector2.new(0, 1)
frame49.BackgroundTransparency = 0.7
frame49.Position = UDim2.new(0.14285715, 1, 1, 0)
frame49.BackgroundColor3 = Color3.fromRGB(72, 196, 255)
frame49.BorderSizePixel = 0
frame49.Size = UDim2.new(0.071428575, -2, 0, 0)
frame49.Parent = frame46
-- [aero] 88 statements like before, only with other names or numbers: local frame50 = Instance.new("Frame")
local textLabel11 = Instance.new("TextLabel")
textLabel11.TextTruncate = Enum.TextTruncate.AtEnd
textLabel11.Font = Enum.Font.GothamBold
textLabel11.BackgroundTransparency = 1
textLabel11.Position = UDim2.new(0.06, 0, 0.05, 0)
textLabel11.TextXAlignment = Enum.TextXAlignment.Left
textLabel11.Text = "-"
textLabel11.TextColor3 = Color3.fromRGB(255, 208, 96)
-- [aero] 10 statements like before, only with other names or numbers: textLabel11.Size = UDim2.new(0.88, 0, 0.5, 0)
expMinLabel.Text = "Exp / min"
-- [aero] 13 statements like before, only with other names or numbers: expMinLabel.Font = Enum.Font.Highway
textLabel12.TextTruncate = Enum.TextTruncate.AtEnd
textLabel12.Font = Enum.Font.Highway
textLabel12.BackgroundTransparency = 1
textLabel12.Position = UDim2.new(0.06, 0, 0.77, 0)
textLabel12.TextXAlignment = Enum.TextXAlignment.Left
textLabel12.Text = " "
textLabel12.TextColor3 = Color3.fromRGB(96, 228, 150)
-- [aero] 8 statements like before, only with other names or numbers: textLabel12.Size = UDim2.new(0.88, 0, 0.2, 0)
frame61.ClipsDescendants = true
frame61.BorderSizePixel = 0
frame61.BackgroundTransparency = 0.5
frame61.BackgroundColor3 = Color3.new(0, 0, 0)
frame61.Parent = frame45
local uICorner22 = Instance.new("UICorner")
uICorner22.CornerRadius = UDim.new(0, 6)
uICorner22.Parent = frame61
local textLabel13 = Instance.new("TextLabel")
textLabel13.TextTruncate = Enum.TextTruncate.AtEnd
textLabel13.Font = Enum.Font.GothamBold
textLabel13.BackgroundTransparency = 1
textLabel13.Position = UDim2.new(0.06, 0, 0.05, 0)
textLabel13.TextXAlignment = Enum.TextXAlignment.Left
textLabel13.Text = "-"
-- [aero] 11 statements like before, only with other names or numbers: textLabel13.TextColor3 = Color3.fromRGB(255, 208, 96)
levelsHourLabel.Text = "Levels / hour"
-- [aero] 13 statements like before, only with other names or numbers: levelsHourLabel.Font = Enum.Font.Highway
textLabel14.TextTruncate = Enum.TextTruncate.AtEnd
textLabel14.Font = Enum.Font.Highway
textLabel14.BackgroundTransparency = 1
textLabel14.Position = UDim2.new(0.06, 0, 0.77, 0)
textLabel14.TextXAlignment = Enum.TextXAlignment.Left
textLabel14.Text = " "
-- [aero] 9 statements like before, only with other names or numbers: textLabel14.TextColor3 = Color3.fromRGB(96, 228, 150)
frame62.ClipsDescendants = true
frame62.BorderSizePixel = 0
frame62.BackgroundTransparency = 0.5
frame62.BackgroundColor3 = Color3.new(0, 0, 0)
frame62.Parent = frame45
local uICorner23 = Instance.new("UICorner")
uICorner23.CornerRadius = UDim.new(0, 6)
uICorner23.Parent = frame62
local textLabel15 = Instance.new("TextLabel")
textLabel15.TextTruncate = Enum.TextTruncate.AtEnd
textLabel15.Font = Enum.Font.GothamBold
textLabel15.BackgroundTransparency = 1
textLabel15.Position = UDim2.new(0.06, 0, 0.05, 0)
textLabel15.TextXAlignment = Enum.TextXAlignment.Left
textLabel15.Text = "-"
-- [aero] 11 statements like before, only with other names or numbers: textLabel15.TextColor3 = Color3.fromRGB(255, 208, 96)
beliLabel.Text = "Beli"
-- [aero] 17 statements like before, only with other names or numbers: beliLabel.Font = Enum.Font.Highway
textLabel16.TextXAlignment = Enum.TextXAlignment.Left
textLabel16.Text = " "
-- [aero] 10 statements like before, only with other names or numbers: textLabel16.TextColor3 = Color3.fromRGB(96, 228, 150)
frame63.BorderSizePixel = 0
frame63.BackgroundTransparency = 0.5
frame63.BackgroundColor3 = Color3.new(0, 0, 0)
frame63.Parent = frame45
local uICorner24 = Instance.new("UICorner")
uICorner24.CornerRadius = UDim.new(0, 6)
uICorner24.Parent = frame63
-- [aero] 18 statements like before, only with other names or numbers: local textLabel17 = Instance.new("TextLabel")
runningLabel.Text = "Running"
-- [aero] 30 statements like before, only with other names or numbers: runningLabel.Font = Enum.Font.Highway
frame64.ClipsDescendants = true
frame64.Size = UDim2.new(1, -24, 0.17, 0)
frame64.BorderSizePixel = 0
frame64.BackgroundColor3 = Color3.new(0, 0, 0)
frame64.Parent = frame24
-- [aero] 8 statements like before, only with other names or numbers: local uICorner25 = Instance.new("UICorner")
local forecastLabel = Instance.new("TextLabel")
forecastLabel.TextTruncate = Enum.TextTruncate.AtEnd
forecastLabel.Font = Enum.Font.GothamBold
forecastLabel.BackgroundTransparency = 1
forecastLabel.Position = UDim2.new(0, 10, 0, 0)
forecastLabel.TextXAlignment = Enum.TextXAlignment.Left
forecastLabel.Text = "FORECAST"
-- [aero] 11 statements like before, only with other names or numbers: forecastLabel.TextColor3 = Color3.fromRGB(255, 208, 96)
averageOfTheLabel.Text = "average of the last 5 minutes"
averageOfTheLabel.Font = Enum.Font.Highway
averageOfTheLabel.BackgroundTransparency = 1
averageOfTheLabel.TextXAlignment = Enum.TextXAlignment.Right
averageOfTheLabel.TextTruncate = Enum.TextTruncate.AtEnd
averageOfTheLabel.Position = UDim2.new(0.4, 0, 0, 0)
-- [aero] 8 statements like before, only with other names or numbers: averageOfTheLabel.Size = UDim2.new(0.6, -10, 0.2, 0)
frame65.Size = UDim2.new(1, 0, 0.26, 0)
frame65.BackgroundTransparency = 1
frame65.Position = UDim2.new(0, 0, 0.21, 0)
frame65.Parent = frame64
local imageLabel4 = Instance.new("ImageLabel")
imageLabel4.Size = UDim2.new(0.7, 0, 0.7, 0)
imageLabel4.ScaleType = Enum.ScaleType.Fit
imageLabel4.BackgroundTransparency = 1
imageLabel4.Position = UDim2.new(0, 10, 0.12, 0)
imageLabel4.Parent = frame65
local uIAspectRatioConstraint4 = Instance.new("UIAspectRatioConstraint")
uIAspectRatioConstraint4.AspectRatio = 1
uIAspectRatioConstraint4.Parent = imageLabel4
local textLabel19 = Instance.new("TextLabel")
textLabel19.TextTruncate = Enum.TextTruncate.AtEnd
textLabel19.Font = Enum.Font.Highway
textLabel19.BackgroundTransparency = 1
textLabel19.Position = UDim2.new(0, 32, 0, 0)
textLabel19.TextXAlignment = Enum.TextXAlignment.Left
textLabel19.Text = " "
textLabel19.TextColor3 = Color3.new(1, 1, 1)
-- [aero] 9 statements like before, only with other names or numbers: textLabel19.Size = UDim2.new(0.6, -32, 0.85, 0)
textLabel20.Font = Enum.Font.GothamBold
textLabel20.BackgroundTransparency = 1
textLabel20.Position = UDim2.new(0.6, 0, 0, 0)
textLabel20.TextColor3 = Color3.fromRGB(255, 208, 96)
textLabel20.Text = " "
textLabel20.TextXAlignment = Enum.TextXAlignment.Right
-- [aero] 10 statements like before, only with other names or numbers: textLabel20.Size = UDim2.new(0.4, -10, 0.85, 0)
frame66.Size = UDim2.new(1, -42, 0, 2)
frame66.BorderSizePixel = 0
frame66.BackgroundColor3 = Color3.new(1, 1, 1)
frame66.Parent = frame65
local frame67 = Instance.new("Frame")
frame67.BackgroundColor3 = Color3.fromRGB(255, 208, 96)
frame67.BorderSizePixel = 0
frame67.Size = UDim2.new(0, 0, 1, 0)
frame67.Parent = frame66
local frame68 = Instance.new("Frame")
frame68.Size = UDim2.new(1, 0, 0.26, 0)
frame68.BackgroundTransparency = 1
frame68.Position = UDim2.new(0, 0, 0.47, 0)
frame68.Parent = frame64
local imageLabel5 = Instance.new("ImageLabel")
imageLabel5.Size = UDim2.new(0.7, 0, 0.7, 0)
imageLabel5.ScaleType = Enum.ScaleType.Fit
imageLabel5.BackgroundTransparency = 1
imageLabel5.Position = UDim2.new(0, 10, 0.12, 0)
imageLabel5.Parent = frame68
local uIAspectRatioConstraint5 = Instance.new("UIAspectRatioConstraint")
uIAspectRatioConstraint5.AspectRatio = 1
uIAspectRatioConstraint5.Parent = imageLabel5
local textLabel21 = Instance.new("TextLabel")
textLabel21.TextTruncate = Enum.TextTruncate.AtEnd
textLabel21.Font = Enum.Font.Highway
textLabel21.BackgroundTransparency = 1
textLabel21.Position = UDim2.new(0, 32, 0, 0)
textLabel21.TextXAlignment = Enum.TextXAlignment.Left
textLabel21.Text = " "
textLabel21.TextColor3 = Color3.new(1, 1, 1)
-- [aero] 9 statements like before, only with other names or numbers: textLabel21.Size = UDim2.new(0.6, -32, 0.85, 0)
textLabel22.Font = Enum.Font.GothamBold
textLabel22.BackgroundTransparency = 1
textLabel22.Position = UDim2.new(0.6, 0, 0, 0)
textLabel22.TextColor3 = Color3.fromRGB(255, 208, 96)
textLabel22.Text = " "
textLabel22.TextXAlignment = Enum.TextXAlignment.Right
-- [aero] 10 statements like before, only with other names or numbers: textLabel22.Size = UDim2.new(0.4, -10, 0.85, 0)
frame69.Size = UDim2.new(1, -42, 0, 2)
frame69.BorderSizePixel = 0
frame69.BackgroundColor3 = Color3.new(1, 1, 1)
frame69.Parent = frame68
local frame70 = Instance.new("Frame")
frame70.BackgroundColor3 = Color3.fromRGB(255, 208, 96)
frame70.BorderSizePixel = 0
frame70.Size = UDim2.new(0, 0, 1, 0)
frame70.Parent = frame69
local frame71 = Instance.new("Frame")
frame71.Size = UDim2.new(1, 0, 0.26, 0)
frame71.BackgroundTransparency = 1
frame71.Position = UDim2.new(0, 0, 0.73, 0)
frame71.Parent = frame64
local imageLabel6 = Instance.new("ImageLabel")
imageLabel6.Size = UDim2.new(0.7, 0, 0.7, 0)
imageLabel6.ScaleType = Enum.ScaleType.Fit
imageLabel6.BackgroundTransparency = 1
imageLabel6.Position = UDim2.new(0, 10, 0.12, 0)
imageLabel6.Parent = frame71
local uIAspectRatioConstraint6 = Instance.new("UIAspectRatioConstraint")
uIAspectRatioConstraint6.AspectRatio = 1
uIAspectRatioConstraint6.Parent = imageLabel6
local textLabel23 = Instance.new("TextLabel")
textLabel23.TextTruncate = Enum.TextTruncate.AtEnd
textLabel23.Font = Enum.Font.Highway
textLabel23.BackgroundTransparency = 1
textLabel23.Position = UDim2.new(0, 32, 0, 0)
textLabel23.TextXAlignment = Enum.TextXAlignment.Left
textLabel23.Text = " "
-- [aero] 10 statements like before, only with other names or numbers: textLabel23.TextColor3 = Color3.new(1, 1, 1)
textLabel24.Font = Enum.Font.GothamBold
-- [aero] 19 statements like before, only with other names or numbers: textLabel24.BackgroundTransparency = 1
local frame73 = Instance.new("Frame")
frame73.BackgroundColor3 = Color3.fromRGB(255, 208, 96)
frame73.BorderSizePixel = 0
frame73.Size = UDim2.new(0, 0, 1, 0)
frame73.Parent = frame72
local frame74 = Instance.new("Frame")
frame74.AnchorPoint = Vector2.new(0, 1)
frame74.Size = UDim2.new(1, -24, 0, 16)
frame74.BackgroundTransparency = 1
frame74.Position = UDim2.new(0, 12, 1, -6)
frame74.Parent = frame24
local frame75 = Instance.new("Frame")
frame75.BackgroundTransparency = 1
frame75.Size = UDim2.new(1, 0, 1, 0)
frame75.Parent = frame74
local uIListLayout2 = Instance.new("UIListLayout")
uIListLayout2.VerticalAlignment = Enum.VerticalAlignment.Center
uIListLayout2.FillDirection = Enum.FillDirection.Horizontal
uIListLayout2.Padding = UDim.new(0, 10)
uIListLayout2.Parent = frame75
local frame76 = Instance.new("Frame")
frame76.BackgroundTransparency = 1
frame76.AutomaticSize = Enum.AutomaticSize.X
frame76.Size = UDim2.new(0, 0, 0, 16)
frame76.Parent = frame75
local uIListLayout3 = Instance.new("UIListLayout")
uIListLayout3.VerticalAlignment = Enum.VerticalAlignment.Center
uIListLayout3.FillDirection = Enum.FillDirection.Horizontal
uIListLayout3.Padding = UDim.new(0, 4)
uIListLayout3.Parent = frame76
local frame77 = Instance.new("Frame")
frame77.BorderSizePixel = 0
frame77.BackgroundColor3 = Color3.new(1, 1, 1)
frame77.BackgroundTransparency = 0.7
frame77.Size = UDim2.new(0, 6, 0, 6)
frame77.Parent = frame76
local uICorner26 = Instance.new("UICorner")
uICorner26.CornerRadius = UDim.new(0, 3)
uICorner26.Parent = frame77
local farmLabel = Instance.new("TextLabel")
farmLabel.AutomaticSize = Enum.AutomaticSize.X
farmLabel.Font = Enum.Font.Highway
farmLabel.BackgroundTransparency = 1
farmLabel.TextColor3 = Color3.new(1, 1, 1)
farmLabel.TextTransparency = 0.6
farmLabel.Text = "Farm"
farmLabel.TextSize = 11
farmLabel.Size = UDim2.new(0, 0, 0, 16)
farmLabel.Parent = frame76
local frame78 = Instance.new("Frame")
frame78.BackgroundTransparency = 1
frame78.AutomaticSize = Enum.AutomaticSize.X
frame78.Size = UDim2.new(0, 0, 0, 16)
frame78.Parent = frame75
local uIListLayout4 = Instance.new("UIListLayout")
uIListLayout4.VerticalAlignment = Enum.VerticalAlignment.Center
uIListLayout4.FillDirection = Enum.FillDirection.Horizontal
uIListLayout4.Padding = UDim.new(0, 4)
uIListLayout4.Parent = frame78
local frame79 = Instance.new("Frame")
frame79.BorderSizePixel = 0
frame79.BackgroundColor3 = Color3.new(1, 1, 1)
frame79.BackgroundTransparency = 0.7
frame79.Size = UDim2.new(0, 6, 0, 6)
frame79.Parent = frame78
local uICorner27 = Instance.new("UICorner")
uICorner27.CornerRadius = UDim.new(0, 3)
uICorner27.Parent = frame79
local statsLabel = Instance.new("TextLabel")
statsLabel.AutomaticSize = Enum.AutomaticSize.X
statsLabel.Font = Enum.Font.Highway
statsLabel.BackgroundTransparency = 1
statsLabel.TextColor3 = Color3.new(1, 1, 1)
statsLabel.TextTransparency = 0.6
statsLabel.Text = "Stats"
statsLabel.TextSize = 11
statsLabel.Size = UDim2.new(0, 0, 0, 16)
statsLabel.Parent = frame78
local frame80 = Instance.new("Frame")
frame80.BackgroundTransparency = 1
frame80.AutomaticSize = Enum.AutomaticSize.X
-- [aero] 8 statements like before, only with other names or numbers: frame80.Size = UDim2.new(0, 0, 0, 16)
frame81.BorderSizePixel = 0
frame81.BackgroundColor3 = Color3.new(1, 1, 1)
frame81.BackgroundTransparency = 0.7
frame81.Size = UDim2.new(0, 6, 0, 6)
frame81.Parent = frame80
local uICorner28 = Instance.new("UICorner")
uICorner28.CornerRadius = UDim.new(0, 3)
uICorner28.Parent = frame81
local hakiLabel = Instance.new("TextLabel")
hakiLabel.AutomaticSize = Enum.AutomaticSize.X
hakiLabel.Font = Enum.Font.Highway
hakiLabel.BackgroundTransparency = 1
hakiLabel.TextColor3 = Color3.new(1, 1, 1)
hakiLabel.TextTransparency = 0.6
hakiLabel.Text = "Haki"
hakiLabel.TextSize = 11
hakiLabel.Size = UDim2.new(0, 0, 0, 16)
hakiLabel.Parent = frame80
-- [aero] 25 statements like before, only with other names or numbers: local frame82 = Instance.new("Frame")
skillsLabel.Text = "Skills"
-- [aero] 28 statements like before, only with other names or numbers: skillsLabel.TextSize = 11
shopLabel.Text = "Shop"
-- [aero] 28 statements like before, only with other names or numbers: shopLabel.TextSize = 11
fruitsLabel.Text = "Fruits"
-- [aero] 28 statements like before, only with other names or numbers: fruitsLabel.TextSize = 11
saberLabel.Text = "Saber"
saberLabel.TextSize = 11
saberLabel.Size = UDim2.new(0, 0, 0, 16)
saberLabel.Parent = frame88
local textLabel25 = Instance.new("TextLabel")
textLabel25.TextWrapped = false
textLabel25.TextColor3 = Color3.new(1, 1, 1)
textLabel25.TextTransparency = 0.45
textLabel25.Text = " "
textLabel25.AnchorPoint = Vector2.new(1, 0)
-- [aero] 12 statements like before, only with other names or numbers: textLabel25.Font = Enum.Font.Highway
textLabel25.TextWrapped = false
local textButton2 = Instance.new("TextButton")
textButton2.Visible = true
textButton2.TextColor3 = Color3.new(1, 1, 1)
textButton2.TextTransparency = 0.5
textButton2.Text = "◢"
textButton2.Font = Enum.Font.Highway
textButton2.BackgroundTransparency = 1
textButton2.Position = UDim2.new(1, -22, 1, -22)
textButton2.ZIndex = 5
textButton2.TextSize = 14
textButton2.Size = UDim2.new(0, 22, 0, 22)
textButton2.Parent = window2
frame22.InputBegan:Connect(function(input) end)
textButton2.InputBegan:Connect(function(input) end)
UserInputService.InputChanged:Connect(function(input, gameProcessedEvent) end)
UserInputService.InputEnded:Connect(function(input, gameProcessedEvent) end)
textButton.MouseButton1Click:Connect(function()
    textButton.Text = "+"
    textButton2.Visible = false
    local tween8 = TweenService:Create(window2, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Size = UDim2.new(0, 316, 0, 34) })
    tween8:Play()
    uIScale.Scale = 1
end)
window2.Size = UDim2.new(0, 316, 0, 456)
uIScale.Scale = 1
window2.Position = UDim2.new(0, 8, 0, 108)
local connection = currentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
    window2.Size = UDim2.new(0, 316, 0, 456)
    uIScale.Scale = 1
    window2.Position = UDim2.new(0, 8, 0, 108)
end)
workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
    connection:Disconnect()
    currentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
        window2.Size = UDim2.new(0, 316, 0, 34)
        uIScale.Scale = 1
        window2.Position = UDim2.new(0, 8, 0, 108)
    end)
    window2.Size = UDim2.new(0, 316, 0, 456)
    uIScale.Scale = 1
    window2.Position = UDim2.new(0, 8, 0, 108)
end)
vW_BF_TaskWindow2.Parent = CoreGui
task.defer(function()
    frame26.Size = UDim2.new(0, 50, 0, 40)
    frame27.Position = UDim2.new(0, 60, 0, 0)
    frame27.Size = UDim2.new(1, -60, 1, 0)
    frame38.Position = UDim2.new(0, 75, 0, 0)
    frame38.Size = UDim2.new(1, -83, 1, 0)
end)
task.spawn(function()
    -- [aero] endless loop: stopped after 57 waits
end)
leftGroupbox12:AddInput("WebhookUrl", {
    Text = "Webhook URL",
    Default = "",
    Placeholder = "https://discord.com/api/webhooks/...",
    Tooltip = "Create one in your own Discord server: channel settings, Integrations, Webhooks. It is saved on this computer only, never in configs.",
    Callback = function(...)
        writefile("voidware_bloxfruits/webhook.txt", "https://discord.com/api/webhooks/1/example")
        -- [aero] script error: LPH:3994: LPH:380: [string "script"]:3: attempt to index nil with 'WebhookUrl'
    end
})
leftGroupbox12:AddToggle("WhLevel", { Text = "Level ups", Default = false })
leftGroupbox12:AddToggle("WhFruit", { Text = "Fruit spawns", Default = false })
leftGroupbox12:AddToggle("WhBoss", { Text = "Bosses alive", Default = false })
leftGroupbox12:AddToggle("WhDeath", { Text = "Deaths", Default = false })
leftGroupbox12:AddToggle("WhStock", { Text = "Dealer restocks", Default = false })
leftGroupbox12:AddToggle("WhMastery", { Text = "Mastery stop reached", Default = false })
leftGroupbox12:AddButton({
    Text = "Send a test message",
    Icon = "send",
    Func = function(...)
        -- [aero] script error: LPH:4003: LPH:380: [string "script"]:3: attempt to index nil with 'WebhookUrl'
    end
})
leftGroupbox12:AddLabel("Messages never ping anyone. Each kind of alert is limited to one every few seconds.", true)
rightGroupbox12:AddToggle("NoticeLevel", { Text = "Tell me when I level up", Default = true })
rightGroupbox12:AddToggle("FruitDistance", { Text = "Show how far a spawned fruit is", Default = true })
rightGroupbox12:AddLabel("Fruit spawn and boss notices are in the Fruits and Visuals tabs.", true)
data:FindFirstChild("Level").Changed:Connect(function(value) end)
local character = localPlayer.Character
task.spawn(function()
    character:WaitForChild("Humanoid", 10).Died:Connect(function()
        -- [aero] script error: LPH:4027: LPH:314: [string "script"]:3: attempt to index nil with 'WhDeath'
    end)
end)
localPlayer.CharacterAdded:Connect(function(character)
    task.spawn(function()
        character:WaitForChild("Humanoid", 10).Died:Connect(function()
            -- [aero] script error: LPH:4027: LPH:314: [string "script"]:3: attempt to index nil with 'WhDeath'
        end)
    end)
end)
leftGroupbox7:AddSlider("BeliKeep", {
    Text = "Beli to keep",
    Default = 0,
    Max = 1000000,
    Min = 0,
    Rounding = 0,
    Suffix = " Beli"
})
leftGroupbox7:AddLabel("Auto buy features (fruits, abilities) leave this much Beli in your pocket. Abilities only check that you have more than this before asking the shop, because the shop sets the price.", true)
rightGroupbox7:AddSlider("HopMax", {
    Text = "Max players in a new server",
    Default = 8,
    Max = 12,
    Min = 1,
    Rounding = 0,
    Suffix = ""
})
rightGroupbox7:AddToggle("HopNear", { Text = "Hop if a player stays close", Default = false })
rightGroupbox7:AddSlider("HopNearDist", {
    Text = "Close means within",
    Default = 150,
    Max = 1000,
    Min = 30,
    Rounding = 0,
    Suffix = " studs"
})
rightGroupbox7:AddSlider("HopNearTime", { Text = "For at least", Default = 15, Max = 120, Min = 5, Rounding = 0, Suffix = " s" })
rightGroupbox7:AddToggle("LeaveBusy", { Text = "Leave servers with too many players", Default = false })
rightGroupbox7:AddToggle("AutoRejoin", { Text = "Rejoin after a kick or disconnect", Default = false })
rightGroupbox7:AddLabel("Both start checking 25 seconds after the script loads, so you can turn them off first. Hopping only brings Voidware along when it was started with the loader.", true)
task.spawn(function()
    -- [aero] script error: LPH:4052: LPH:314: [string "script"]:3: attempt to index nil with 'HopNear'
end)
task.spawn(function()
    -- [aero] script error: LPH:4077: LPH:314: [string "script"]:3: attempt to index nil with 'LeaveBusy'
end)
GuiService.ErrorMessageChanged:Connect(function(newErrorMessage)
    -- [aero] script error: LPH:4086: LPH:314: [string "script"]:3: attempt to index nil with 'AutoRejoin'
end)
TeleportService.TeleportInitFailed:Connect(function(player, teleportResult, errorMessage, placeId, teleportOptions)
    library3:Notify("Could not teleport (Enum.TeleportResult.Success)", 5)
end)
task.spawn(function()
    -- [aero] script error: LPH:4107: LPH:314: [string "script"]:3: attempt to index nil with 'FruitHunt'
end)
rightGroupbox9:AddToggle("GpuSaver", {
    Text = "GPU saver (hide the 3D world)",
    Default = false,
    Callback = function(...)
        -- when switched on:
        RunService:Set3dRenderingEnabled(false)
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
        data = localPlayer:FindFirstChild("Data")
        gpuSaverIsLabel.Text = "GPU saver is on\nLevel 2800 | Idle | 0h 11m\nPress Right Shift to open the menu and turn it off"
        -- now a loop does:
        -- repeated 60 times with other numbers, first and last shown:
        label2:SetText("Next dealer stock in 2h 01m. Advanced dealer in 1m 53s.")
        -- ...
        label2:SetText("Next dealer stock in 2h 00m. Advanced dealer in 0m 54s.")
        -- when switched off:
        RunService:Set3dRenderingEnabled(true)
        vWSaver:Destroy()
        -- now a loop does:
        -- repeated 53 times with other numbers, first and last shown:
        label2:SetText("Next dealer stock in 2h 00m. Advanced dealer in 0m 53s.")
        -- ...
        label2:SetText("Next dealer stock in 2h 00m. Advanced dealer in 0m 01s.")
        label2:SetText("Next dealer stock in 2h 00m. Advanced dealer in 2h 00m.")
        label2:SetText("Next dealer stock in 1h 59m. Advanced dealer in 1h 59m.")
    end
})
task.spawn(function()
    -- [aero] endless loop: stopped after 50 waits
end)
rightGroupbox9:AddToggle("BoostFps", {
    Text = "Lower graphics (shadows, effects, quality)",
    Default = false,
    Callback = function(...)
        -- when switched on:
        local rendering = settings().Rendering
        Lighting.GlobalShadows = false
        rendering.QualityLevel = Enum.QualityLevel.Level01
        local effect = Lighting:GetChildren()[1]
        effect.Enabled = false
        -- when switched off:
        Lighting.GlobalShadows = true
        rendering.QualityLevel = Enum.QualityLevel.Automatic
        effect.Enabled = true
    end
})
rightGroupbox9:AddLabel("GPU saver keeps farming while the screen is black. Turn it off before you try to look at the game.", true)
rightGroupbox3:AddButton({
    Text = "Turn all farms off",
    Icon = "power",
    Func = function(...)
        -- [aero] script error: LPH:4180: LPH:372: [string "script"]:3: invalid argument #1 to 'pairs' (table expected, got nil)
    end
})
leftGroupbox14:AddButton({
    Text = "Unload Voidware",
    Icon = "power",
    Func = function(...)
        library3:Unload()
    end
})
rightGroupbox13:AddLabel("Your changes save automatically.")
rightGroupbox13:AddButton("Reset settings to default", function(...)
    -- [aero] script error: LPH:4213: LPH:4199: [string "script"]:3: attempt to index nil with 'WhDeath'
end)
leftGroupbox15:AddInput("ConfigName", { Text = "Config name", Default = "", Placeholder = "my config" })
leftGroupbox15:AddDropdown("ConfigList", { Text = "Saved configs", AllowNull = true, Values = {} })
leftGroupbox15:AddButton("Save config", function(...)
    -- [aero] script error: LPH:4232: [string "script"]:3: attempt to index nil with 'ConfigName'
    -- now a loop does:
    label2:SetText("Next dealer stock in 1h 56m. Advanced dealer in 1h 56m.")
end)
leftGroupbox15:AddButton("Load config", function(...)
    -- [aero] script error: LPH:4239: [string "script"]:3: attempt to index nil with 'ConfigList'
end)
leftGroupbox15:AddButton("Delete config", function(...)
    -- [aero] script error: LPH:4246: [string "script"]:3: attempt to index nil with 'ConfigList'
end)
local runtimeLib = library3.RuntimeLib
runtimeLib:LoadThemes()
readfile("voidware_bloxfruits/settings.json")
local tab12 = rightGroupbox._tab
tab12:Select()
-- [aero] script error: LPH:4259: LPH:4188: [string "script"]:3: attempt to index nil with 'AutoBossHop'
