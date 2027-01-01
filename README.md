# VOIDWARE — Blox Fruits script dump

Aero v2 runtime-trace output for the Voidware Blox Fruits script.

## Files

| File | Size | What it is |
| --- | --- | --- |
| `aero_1798825620195.lua` | 96,723 B | Main script (UI, tabs, runtime lib, 4 remote `loadstring` calls) |
| `aero_1798825805871.lua` | 7,935 B | Reporter / support module (`VW-18C13175`, analytics routes, session context) |
| `aero_1798825778593.lua` | 1,112 B | State module (link / cloud-sync / match state table) |

## Remote loadstrings left in the main script

- `https://files.vapevoidware.xyz/VapeVoidware/VWExtra/main/VWUpdateLog.lua`
- `https://files.vapevoidware.xyz/VapeVoidware/VWExtra/main/Helper.lua`
- `https://files.vapevoidware.xyz/VapeVoidware/VWRewrite/main/libraries/reporter.lua`
- `https://files.vapevoidware.xyz/VapeVoidware/VWRewrite/main/libraries/account.lua`

These are the original `loadstring(game:HttpGet(...))()` URLs from the script; they are not fetched or executed here.
