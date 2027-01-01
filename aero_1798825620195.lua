-- VOIDWARE boot orchestrator (entry point executed by loader.lua).
-- 1. Fetch + load the NightZ front-end library into getgenv().__VOIDWARE.NightZ.
-- 2. Hand the Vanta wiring/core their host + boot nonce so every asset is pulled
--    from this repository with cache-busting query strings.
-- 3. Run the Vanta wiring, which loads core_clean.lua and ui.luau (the Vanta UI
--    shim that renders Vanta's control tree through NightZ).

local HOST = "https://raw.githubusercontent.com/Dekrypte0/VOIDWARE/main/"
local VERSION = "v2.0.0"

local nonce = tostring(os.clock()) .. "_" .. tostring(math.random(100000, 999999))

getgenv().VANTA_HOST = HOST
getgenv().VANTA_BOOT_NONCE = nonce

local okNightZ, NightZ = pcall(function()
    return loadstring(game:HttpGet(HOST .. "nightz_uilibrary.lua?v=" .. nonce))()
end)

if not okNightZ or type(NightZ) ~= "table" or type(NightZ.CreateWindow) ~= "function" then
    error("[VOIDWARE] failed to load NightZ front end: " .. tostring(NightZ))
end

getgenv().__VOIDWARE = {
    Host = HOST,
    Nonce = nonce,
    NightZ = NightZ,
    Version = VERSION,
}

loadstring(game:HttpGet(HOST .. "vanta_wiring.lua?v=" .. nonce))()
