-- VOIDWARE boot orchestrator (entry point executed by loader.lua).
-- 1. Fresh-fetch helper: request() bypasses Vanta's URL-keyed HttpGet cache.
-- 2. If a previous VOIDWARE instance is still loaded, unload it cleanly.
-- 3. Fetch + load the NightZ front-end library into getgenv().__VOIDWARE.NightZ.
-- 4. Hand the Vanta wiring/core their host + boot nonce and run the wiring,
--    which loads core_clean.lua and ui.luau (the Vanta UI shim for NightZ).

local DEFAULT_HOST = "https://raw.githubusercontent.com/Dekrypte0/VOIDWARE/main/"
local VERSION = "v2.0.0"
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

local okNightZ, NightZ = pcall(function()
    return loadstring(fetch(HOST .. "nightz_uilibrary.lua?v=" .. nonce))()
end)

if not okNightZ or type(NightZ) ~= "table" or type(NightZ.CreateWindow) ~= "function" then
    error("[VOIDWARE] failed to load NightZ front end: " .. tostring(NightZ))
end

genv.__VOIDWARE = {
    Host = HOST,
    Nonce = nonce,
    NightZ = NightZ,
    Version = VERSION,
    Unloaded = false,
    Cleanups = {},
}

loadstring(fetch(HOST .. "vanta_wiring.lua?v=" .. nonce))()
