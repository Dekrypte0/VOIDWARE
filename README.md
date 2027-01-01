# VOIDWARE — Voidware Blox Fruits dump (self-hosted)

Aero v2 runtime-trace output for the Voidware Blox Fruits script, with all remote
dependency URLs repointed from `files.vapevoidware.xyz` to this repo.

## Loadstring

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/Dekrypte0/VOIDWARE/main/aero_1798825620195.lua", true))()
```

Or via the loader:

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/Dekrypte0/VOIDWARE/main/loader.lua", true))()
```

## Top-level files

| File | Size | What it is |
| --- | --- | --- |
| `aero_1798825620195.lua` | 96,723 B | Main script (UI, tabs, runtime lib, dependencies patched to this repo) |
| `aero_1798825805871.lua` | 7,935 B | Reporter / support module trace (`VW-18C13175`) |
| `aero_1798825778593.lua` | 1,112 B | State module trace (link / cloud-sync / match state) |
| `loader.lua` | 202 B | One-line loader for the main script |

## Mirrored dependencies (`VapeVoidware/...`)

| Path | Size | Notes |
| --- | --- | --- |
| `VWExtra/main/VWUpdateLog.lua` | 15,007 B | URL base patched to this repo |
| `VWExtra/main/UpdateMeta.json` | 143,904 B | Update log data |
| `VWExtra/main/Helper.lua` | 82,299 B | WindUI URLs patched to this repo |
| `VWExtra/main/libraries/library.lua` | 214,851 B | Original (obfuscated) |
| `VWRewrite/main/libraries/reporter.lua` | 435,563 B | Original (obfuscated) |
| `VWRewrite/main/libraries/account.lua` | 503,814 B | Original (obfuscated) |
| `WindUI/7e8d7651387e4b9fb8c77162df0f983de27e9c27/dist/main.lua` | 213,593 B | WindUI build |
| `WindUI/main/voidwind/VoidWind.lua` | 218,598 B | VoidWind opt-in UI |

Only the `files.vapevoidware.xyz` base URLs inside `aero_1798825620195.lua`,
`VWUpdateLog.lua`, and `Helper.lua` were changed. The obfuscated libraries were
left byte-for-byte as served by upstream. `analytics.vapevoidware.xyz`
telemetry calls inside the reporter trace and the `vapevoidware.xyz` copy-link
strings were not touched.

Note: the top-level `.lua` files are Aero runtime-trace reconstructions and
contain partial stubs / recorded errors; they are not guaranteed to be a
complete runnable build.
