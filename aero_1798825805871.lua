-- output by aero v2 : ) alexyearnsforu..

-- [aero] left out: 14 objects and connections that were made and removed at once, without effect
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
readfile("vape/profiles/commit.txt")
print("Voidware support ID: VW-18C13175")
return {
    context = {
        ceMode = false,
        commit = "main",
        executor = "Wave",
        executorVersion = "2.0.0",
        game = 994732206,
        place = 7449423635,
        platform = "desktop",
        session = "18c13175-a9c4-45d3-93f5-02048315ed65"
    },
    deadRoutes = {},
    distinct = 0,
    entries = {},
    events = {},
    eventsTotal = 0,
    executionSent = false,
    flushDelay = 15,
    knownShown = {},
    order = {},
    sending = false,
    started = false,
    stats = { bytes = 0, requests = 0, routes = {} },
    stopped = false,
    supportId = "VW-18C13175",
    baseUrl = function(...) end,
    buildEventsPayload = function(...)
        -- [aero] stopped here when tried without arguments: LPH:370: [string "script"]:3: attempt to index nil with 'session'
    end,
    buildExecutionPayload = function(...)
        -- [aero] stopped here when tried without arguments: LPH:352: [string "script"]:3: attempt to index nil with 'session'
    end,
    buildPayload = function(...)
        -- [aero] stopped here when tried without arguments: LPH:325: [string "script"]:3: [string "script"]:3: attempt to iterate over a nil value
    end,
    buildUsagePayload = function(...)
        -- [aero] stopped here when tried without arguments: LPH:1537: [string "script"]:3: attempt to index nil with 'session'
    end,
    capture = function(...)
        local Players = game:GetService("Players")
        readfile("vape/logs/errors.json")
        writefile("vape/logs/errors.json", "[{\"message\":\"Unknown Error\",\"trace\":\"\",\"source\":\"Boot: nil (nil)\",\"time\":1798826287},{\"message\":\"Unknown Error\",\"trace\":\"\",\"source\":\"Voidware\",\"time\":1798826287}]")
        appendfile("vape/errors/latest.txt", "[1798826287] [Voidware] Unknown Error\n\n---\n")
    end,
    checkRelease = function(...) end,
    deriveDrmKey = function(...) end,
    errorId = function(...) end,
    fingerprint = function(...) end,
    flush = function(...)
        local response2 = request({
            Url = "https://analytics.vapevoidware.xyz/internal/v1/errors",
            Method = "POST",
            Body = "{\"commit\":\"main\",\"executor\":\"Wave\",\"errors\":[{\"message\":\"Unknown Error\",\"source\":\"Voidware\",\"fingerprint\":\"Voidware|Unknown Error\",\"trace\":\"\",\"first_seen\":1798826287,\"count\":1}],\"place\":7449423635,\"game\":994732206,\"session\":\"18c13175-a9c4-45d3-93f5-02048315ed65\",\"v\":1}",
            Headers = {
                ["Content-Type"] = "application/json",
                ["X-VW-Key"] = "k1",
                ["X-VW-Sig"] = "3679472fea577fff91a65e27df6fd16760250d459a17531ed4b013af3ea77e23",
                ["X-VW-Ts"] = "1798826287"
            }
        })
        local v02 = HttpService:JSONDecode(response2.Body).known_by_index["0"]
    end,
    hmacSha256Hex = function(...)
        -- [aero] stopped here when tried without arguments: LPH:512: LPH:498: [string "script"]:3: attempt to get length of a nil value
    end,
    hmacSha256Raw = function(...)
        -- [aero] stopped here when tried without arguments: LPH:498: [string "script"]:3: attempt to get length of a nil value
    end,
    httpRequest = function(...)
        -- [aero] stopped here when tried without arguments: missing argument #1 to 'request' (table expected)
    end,
    notify = function(...)
        local StarterGui = game:GetService("StarterGui")
        StarterGui:SetCore("SendNotification", { Duration = 10 })
    end,
    offReason = function(...) end,
    perfSnapshot = function(...)
        -- [aero] stopped here when tried without arguments: LPH:1391: [string "script"]:3: attempt to get length of a nil value
    end,
    pollUsage = function(...) end,
    reportBootFailure = function(...)
        local Players = game:GetService("Players")
        local LogService = game:GetService("LogService")
        LogService:GetLogHistory()
        makefolder("vape")
        makefolder("vape/logs")
        writefile("vape/logs/errors.json", "[{\"message\":\"Unknown Error\",\"trace\":\"\",\"source\":\"Boot: nil (nil)\",\"time\":1798826287}]")
        makefolder("vape/errors")
        appendfile("vape/errors/latest.txt", "[1798826287] [Boot: nil (nil)] Unknown Error\n\n---\n")
        task.spawn(function()
            local response = request({
                Url = "https://analytics.vapevoidware.xyz/internal/v1/errors",
                Method = "POST",
                Body = "{\"commit\":\"main\",\"executor\":\"Wave\",\"errors\":[{\"message\":\"Unknown Error\",\"source\":\"Boot: nil (nil)\",\"category\":\"boot\",\"fingerprint\":\"Boot: nil (nil)|Unknown Error\",\"trace\":\"\",\"first_seen\":1798826287,\"count\":1}],\"place\":7449423635,\"game\":994732206,\"session\":\"18c13175-a9c4-45d3-93f5-02048315ed65\",\"v\":1}",
                Headers = {
                    ["Content-Type"] = "application/json",
                    ["X-VW-Key"] = "k1",
                    ["X-VW-Sig"] = "45a9c54e5d3e7d0682ebdb4009770243059338191257522136c0f139d39456e2",
                    ["X-VW-Ts"] = "1798826287"
                }
            })
            local v0 = HttpService:JSONDecode(response.Body).known_by_index["0"]
        end)
    end,
    sanitize = function(...)
        local Players = game:GetService("Players")
    end,
    send = function(...) end,
    sendKickReport = function(...) end,
    sendUsage = function(...) end,
    sha256Hex = function(...)
        -- [aero] stopped here when tried without arguments: LPH:594: [string "script"]:3: attempt to get length of a nil value
    end,
    sha256Raw = function(...)
        -- [aero] stopped here when tried without arguments: line 3: attempt to get length of a nil value
    end,
    showUpdateNotice = function(...)
        local StarterGui = game:GetService("StarterGui")
        StarterGui:SetCore("SendNotification", {
            Title = "Voidware",
            Text = "Voidware has been updated. Rejoin the game to load the newest version.",
            Duration = 20
        })
        print("[Voidware]: Voidware has been updated. Rejoin the game to load the newest version.")
    end,
    signRequest = function(...) end,
    startPerf = function(...)
        local connection = RunService.Heartbeat:Connect(function(deltaTime) end)
        task.spawn(function()
            connection:Disconnect()
        end)
    end,
    startUsage = function(...) end,
    status = function(...) end,
    stop = function(...) end,
    submitBugReport = function(...) end,
    supportIdFor = function(...) end,
    supportInfo = function(...) end,
    trackEvent = function(...) end,
    trackExecution = function(...)
        task.spawn(function()
            local response3 = request({
                Url = "https://analytics.vapevoidware.xyz/internal/v1/executions",
                Method = "POST",
                Body = "{\"platform\":\"desktop\",\"place\":7449423635,\"ts\":1798826287,\"v\":1,\"ce_mode\":false,\"commit\":\"main\",\"executor_version\":\"2.0.0\",\"game\":994732206,\"session\":\"18c13175-a9c4-45d3-93f5-02048315ed65\",\"executor\":\"Wave\"}",
                Headers = {
                    ["Content-Type"] = "application/json",
                    ["X-VW-Key"] = "k1",
                    ["X-VW-Sig"] = "c0f2c679756b9ad028403a806ae014726cc4305d63f8d0e35e8c5d76cbd56e25",
                    ["X-VW-Ts"] = "1798826287"
                }
            })
        end)
    end,
    vouch = function(...)
        -- [aero] stopped here when tried without arguments: LPH:632: [string "script"]:3: attempt to index nil with number
    end
}
