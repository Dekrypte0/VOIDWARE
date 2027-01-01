# VOIDWARE — Blox Fruits (self-hosted, repaired, telemetry stripped)

Repaired self-host of the Voidware Blox Fruits script recovered from an Aero v2
runtime trace (the retail script is open-source and was never published; the
public "leak" is a trace reconstruction, not the full source).

Everything the script loads now comes from this repository. No vendor hosts, no
telemetry, no obfuscated blobs.

## Loadstrings

Direct (recommended):

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/Dekrypte0/VOIDWARE/main/aero_1798825620195.lua", true))()
```

Via the small loader:

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/Dekrypte0/VOIDWARE/main/loader.lua", true))()
```

Tested offline (Luau CLI + mock Roblox API), not yet in a live Roblox session.

## What was wrong with the leaked script

| Problem | Detail | Fix |
| --- | --- | --- |
| Would not compile | 244 top-level locals, Luau caps chunks at 200 locals (`exceeded limit 200`) | All 273 top-level locals moved into a single `__VW` table; 0 undeclared identifiers left; compiles to ~93 KB bytecode |
| Wrong UI library | Main calls `AddSettingsTab`, `AddStatusCard`, `AddStat`, `AddHero`, `AddBanner`, `AddTiles`, `Notify(str, time)`, `Unload` — none of which the wired `Helper.lua` (WindUI adapter) has; it aborted at the first `AddSettingsTab` | Loads `VapeVoidware/WindUI/main/voidwind/VoidWind.lua` from this repo instead |
| Missing UI objects | Aero collapsed objects that were created and destroyed during the traced session (`rightGroupbox16` etc.) | Missing instances synthesized with the properties the original builder used |
| Crash on join/load | Unguarded `WaitForChild` on `Remotes`, `Quests`, `GuideModule`, `Modules/WeaponData`, `NPCs`, `Data.Level`, `Humanoid`, missing `VW_BF_*` CoreGui objects, missing `settings.json` | Nil-guarded / `pcall`-wrapped; script loads even when those are absent |
| Telemetry / obfuscated code | See next section | Autoloads removed and the files deleted from the repo |

## Audit of the original leak

### Telemetry and obfuscated dependencies (all removed from this repo)

- `VWRewrite/main/libraries/reporter.lua` — 435,563 B, Luraph v15.2 obfuscated. POSTs to
  `https://analytics.vapevoidware.xyz/internal/v1/errors` and `/internal/v1/executions`
  with a session UUID, executor name/version (`Wave 2.0.0` in the trace), game id
  (`994732206`), place id (`7449423635`), commit (`main`), error logs, and headers
  `X-VW-Key: k1`, `X-VW-Sig`, `X-VW-Ts`. Also writes `vape/logs/errors.json` and
  `vape/errors/latest.txt` via `writefile`.
- `VWRewrite/main/libraries/account.lua` — 503,814 B, Luraph v15.2 obfuscated. Not used
  by any UI in the trace; autoloaded beside the reporter.
- `VWExtra/main/VWUpdateLog.lua` (plain, 15,780 B) — reads `UpdateMeta.json`, then after
  5 seconds `loadstring`s `VWExtra/main/libraries/library.lua` (214,851 B, Luraph v14.8
  obfuscated) from the vendor host.
- `VWExtra/main/Helper.lua` + `UpdateMeta.json` + `WindUI/<hash>/dist/main.lua` —
  mirrored vendor files, unused after the library switch.

All of the above were deleted. The repaired main no longer imports them.

### What the repaired main still does (reviewed)

- `makefolder("voidware_bloxfruits")` / `makefolder("voidware_bloxfruits/configs")` at load.
- One `loadstring(game:HttpGet(...))` for the repo's own `VoidWind.lua`.
- `pcall(readfile, "voidware_bloxfruits/settings.json")` at the end of load (no-op if absent).
- `writefile("voidware_bloxfruits/webhook.txt", "https://discord.com/api/webhooks/1/example")`
  only inside the `WebhookUrl` input callback, as recorded in the trace (the real code
  would have saved the user's typed URL there; no webhook-sending code exists in the script).
- `setclipboard` on button clicks only: a hardcoded UUID literal
  (`7b1f2c5e-3d84-4a6b-9f0e-52c8d1a7e3b9`, captured as-is by Aero in the trace where
  the real script would have copied the live server id), `https://discord.gg/voidware`,
  and `https://vapevoidware.xyz`.
- Globals under `getgenv().VW_BF_*` (`Loaded`, `Perf`, `Gen`, `Session`, `Debug`, `HopMiss`, `TaskWin`).
- No `request`, `http_request`, `HttpGetAsync`, webhook POST, or other outbound calls.
- No other `loadstring`, no `require` of game modules unchecked (`Quests`, `GuideData`,
  `WeaponData` are `pcall`ed when present).

The only remaining third-party URL strings in the script are UI copy-links
(`discord.gg/voidware`, `vapevoidware.xyz`) — plain text, nothing executes them.

### Hosted UI library (`VoidWind.lua`)

Plain Luau (not obfuscated), patched for this repo:

- Icons load from this repo (`Icons.lua`, a static 1,715-entry Lucide icon table).
- Vendor asset URL (`files.vapevoidware.xyz`, returned 404 anyway) removed; built-in
  fallbacks (glow `rbxassetid://1316045217`, BuilderSans font) are used.
- Discord public-invite API request in `AddBanner` removed; counts show `-`.
- Still local-only / expectable: reads and writes `voidwind/prefs.json` via
  `readfile`/`writefile` when present, `setclipboard` for invite/pin buttons,
  `makefolder`/`getcustomasset` for generated glow/grain PNGs.
- `AddAccountTab` / `FetchImage` remain in the library but are never called by main
  and have no endpoints baked in (they only call a `prov` table supplied by a caller).

### Live vendor host

`files.vapevoidware.xyz` was still serving the original obfuscated dependencies when
audited; `vapevoidware.xyz` and the analytics host are controlled by the script author.
Nothing in this repo contacts them.

## Runtime status — read this

The Aero trace does **not** contain the cheat's feature logic. The traced session kept
UI construction and fragmentary callbacks; loops and toggle bodies were either
collapsed by Aero (`endless loop: stopped after N waits`) or failed in the traced
session and were recorded as `-- [aero] script error: ...` comments. There are no
`Toggles`/`Options` feature tables in the trace and many buttons are stubs.

Result: this is a **working UI shell** — 12 tabs and 202 controls (1 hero card,
1 status card, 1 banner, 17 stat tiles, 80 toggles, 25 sliders, 47 buttons, 21 dropdowns,
5 inputs, 2 color pickers, 1 keybind, 1 multi-dropdown) render and respond, and the
script loads with zero runtime errors in the mock harness. It is **not** a functional
Blox Fruits cheat; the actual farming/combat logic is absent from the leak.

## Files

| Path | Size | Notes |
| --- | ---: | --- |
| `aero_1798825620195.lua` | 106,178 B | Repaired main script |
| `loader.lua` | 186 B | One-line loader for the main script |
| `VapeVoidware/WindUI/main/voidwind/VoidWind.lua` | 217,859 B | Plain UI library (vendor hosts + Discord call removed) |
| `VapeVoidware/WindUI/main/voidwind/Icons.lua` | 86,987 B | Lucide icon table (`return { name = "rbxassetid://..." }`) |

## Verification performed

- `luau_syntax` bytecode compile of main: OK (106,178 chars -> 93,347 B bytecode).
- `luau_syntax` bytecode compile of `VoidWind.lua`: OK (217,859 chars -> 235,283 B bytecode).
- Offline Luau 0.750 run of VoidWind + main against a mock Roblox API:
  `MAIN_OK=true`, `Window=true`, 12 tabs, 202 controls, 0 thread errors,
  0 warnings in full-world mock (1 graceful `Net setup skipped` warning with all
  optional game services removed), only 2 HTTP requests — both to this repo's
  `raw.githubusercontent.com/Dekrypte0/VOIDWARE/main/...` URLs.
- Original leak files in `C:\Users\Cagdas\Downloads\BLOX FRUITS BIG SCRIPT LEAK` left untouched.
