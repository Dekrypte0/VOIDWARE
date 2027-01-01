-- Voidware Blox Fruits loader (self-hosted from this repo)
-- Vanta caches game:HttpGet and request() responses by exact URL string and
-- ignores query strings, so this loader picks a fresh random-case owner/repo
-- path each boot (raw.githubusercontent.com resolves it case-insensitively)
-- and hands that base to aero/wiring for every module fetch.
local OWNER = "Dekrypte0"
local REPO = "VOIDWARE"
local CANON = "https://raw.githubusercontent.com/Dekrypte0/VOIDWARE/main/"

local function mixCase(s)
    local out = {}
    for i = 1, #s do
        local c = s:sub(i, i)
        if c:match("%a") and math.random(2) == 1 then
            out[i] = c:upper()
        else
            out[i] = c:lower()
        end
    end
    return table.concat(out)
end

math.randomseed((os.clock() * 1000003) % 2147483647)
local base
repeat
    base = "https://raw.githubusercontent.com/" .. mixCase(OWNER) .. "/" .. mixCase(REPO) .. "/main/"
until base ~= CANON

local genv
pcall(function()
    genv = getgenv()
end)

local function fetch(url)
    local reqFn
    if type(request) == "function" then
        reqFn = request
    elseif type(genv) == "table" and type(genv.request) == "function" then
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

if type(genv) == "table" then
    genv.VANTA_HOST = base
end

return loadstring(fetch(base .. "aero_1798825620195.lua"))()
