-- Voidware Blox Fruits loader (self-hosted from this repo)
-- request() bypasses Vanta's URL-keyed HttpGet cache so updated builds load
-- immediately; game:HttpGet is the fallback for executors without request().
local url = "https://raw.githubusercontent.com/Dekrypte0/VOIDWARE/main/aero_1798825620195.lua"
local body
local okEnv, genv = pcall(function() return getgenv() end)
local reqFn = nil
if okEnv and type(genv) == "table" and type(genv.request) == "function" then
    reqFn = genv.request
elseif type(request) == "function" then
    reqFn = request
end
if reqFn then
    local ok, resp = pcall(reqFn, {
        Url = url,
        Method = "GET",
        Headers = { ["Cache-Control"] = "no-cache" },
    })
    if ok and type(resp) == "table" then
        local got = resp.Body or resp.body
        local code = tonumber(resp.StatusCode or resp.Status or resp.status_code or resp.status or 0)
        if type(got) == "string" and #got > 0 and (code == 0 or code == 200 or resp.Success == true) then
            body = got
        end
    end
end
if type(body) ~= "string" or #body == 0 then
    body = game:HttpGet(url)
end
return loadstring(body)()
