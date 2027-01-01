-- VOIDWARE boot orchestrator (entry point executed by loader.lua).
-- 1. Fresh-fetch helper: request() bypasses Vanta's URL-keyed HttpGet cache.
-- 2. If a previous VOIDWARE instance is still loaded, unload it cleanly.
-- 3. Fetch + load the old VoidWind (Voidware/WindUI) front end and its Lucide
--    icon map into getgenv().__VOIDWARE.VoidWind / .Icons.
-- 4. Hand the Vanta wiring/core their host + boot nonce and run the wiring,
--    which loads core_clean.lua and ui.luau (the Vanta UI shim for VoidWind).

local DEFAULT_HOST = "https://raw.githubusercontent.com/Dekrypte0/VOIDWARE/main/"
local VERSION = "v2.0.0"
local VW_DIR = "VapeVoidware/WindUI/main/voidwind/"
local genv = getgenv()

-- loader.lua picks a fresh random-case owner/repo base each boot (Vanta caches
-- HttpGet/request by exact URL string). Honor it so every module fetch misses
-- the cache; fall back to the canonical host when aero is run directly.
local HOST = DEFAULT_HOST
if type(genv) == "table" then
    -- Normal indexing on purpose: Vanta's getgenv() is a proxy where rawget
    -- returns nil even for keys that were just assigned (loader.lua sets this).
    local okPreset, preset = pcall(function()
        return genv.VANTA_HOST
    end)
    if okPreset and type(preset) == "string" and preset ~= "" then
        HOST = preset
    end
end

-- Vanta caches game:HttpGet responses by URL string; executor request() returns
-- fresh bytes, so prefer it and fall back to HttpGet when request is missing or
-- fails (offline harness / other executors).
local function fetch(url)
    local reqFn
    if type(request) == "function" then
        reqFn = request
    elseif type(genv.request) == "function" then
        reqFn = genv.request
    end
    if reqFn then
        local ok, resp = pcall(reqFn, {
            Url = url,
            Method = "GET",
            Headers = { ["Cache-Control"] = "no-cache" },
        })
        if ok and type(resp) == "table" then
            local body = resp.Body or resp.body
            local code = tonumber(resp.StatusCode or resp.Status or resp.status_code or resp.status or 0)
            if type(body) == "string" and #body > 0 and (code == 0 or code == 200 or resp.Success == true) then
                return body
            end
        end
    end
    return game:HttpGet(url)
end
genv.__vantaFetch = fetch

if type(genv.__VOIDWARE) == "table" and type(genv.__VOIDWARE.Unload) == "function" then
    pcall(genv.__VOIDWARE.Unload)
end
genv.VantaUnloaded = false

local nonce = tostring(os.clock()) .. "_" .. tostring(math.random(100000, 999999))

genv.VANTA_HOST = HOST
genv.VANTA_BOOT_NONCE = nonce

-- Lucide icon map used by VoidWind's sidebar, chevrons and toasts.
local icons = nil
do
    local okIcons, loaded = pcall(function()
        return loadstring(fetch(HOST .. VW_DIR .. "Icons.lua?v=" .. nonce))()
    end)
    if okIcons and type(loaded) == "table" then
        icons = loaded
    end
end
genv.__VW_ICONS = icons

-- A fresh VoidWind chunk unloads any previous getgenv().VoidWindLib itself;
-- clear the stale handle after the boot-level unload so it cannot interfere.
pcall(function()
    genv.VoidWindLib = nil
end)

local okVW, VoidWind = pcall(function()
    return loadstring(fetch(HOST .. VW_DIR .. "VoidWind.lua?v=" .. nonce))()
end)

if not okVW or type(VoidWind) ~= "table" or type(VoidWind.CreateWindow) ~= "function" then
    error("[VOIDWARE] failed to load VoidWind front end: " .. tostring(VoidWind))
end

genv.__VOIDWARE = {
    Host = HOST,
    Nonce = nonce,
    VoidWind = VoidWind,
    Icons = icons,
    Version = VERSION,
    Unloaded = false,
    Cleanups = {},
}

-- Vanta hands every loadstring chunk its own environment table, so bare
-- globals written by core_clean.lua (replicated, plr, Remotes, _tp, ...) were
-- invisible to vanta_wiring.lua. Detect that split (a probe chunk's global
-- write does not land in getgenv) and run wiring + core against one shared env
-- table whose reads fall through to getgenv. On executors (and the offline
-- harness) where chunks already share getgenv, keep the plain path.
local sharedChunkEnv = false
do
    local probe = loadstring("__vanta_env_probe = 1")
    if probe then
        pcall(probe)
        local okRead, seen = pcall(function()
            return genv.__vanta_env_probe
        end)
        sharedChunkEnv = okRead and seen == 1
        pcall(function()
            genv.__vanta_env_probe = nil
        end)
    end
end

local wiringChunk, wiringErr = loadstring(fetch(HOST .. "vanta_wiring.lua?v=" .. nonce))
if not wiringChunk then
    error("[VOIDWARE] failed to compile wiring: " .. tostring(wiringErr))
end
if not sharedChunkEnv then
    local bootEnv = setmetatable({}, { __index = genv })
    genv.__VOIDWARE_BOOT_ENV = bootEnv
    local okSetEnv = pcall(setfenv, wiringChunk, bootEnv)
    if not okSetEnv then
        error("[VOIDWARE] failed to bind shared boot environment")
    end
end
wiringChunk()
