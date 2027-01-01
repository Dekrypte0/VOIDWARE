# VOIDWARE — Blox Fruits Hub (NightZ front end + Vanta core)

VOIDWARE rebuilt with the NightZ UI library as the front end and Vanta's wiring +
backend running underneath. `ui.luau` is a compatibility shim that maps Vanta's
minimal UI API (`MakeWindow`, `MakeTab`, `AddSection`, `AddToggle`, `AddSlider`,
`AddDropdown`, `AddButton`, `AddTextBox`, `AddParagraph`, `Notify`, …) onto NightZ,
so Vanta's full control tree and feature loops render inside the NightZ window.

Fast attack was rewritten for throughput. The old loop awaited `Net.seed:InvokeServer()`
on every hit; the new loop caches the seed token, refreshes it in the background,
builds targets once per frame, and fires the frame's burst inline off a wall-clock
accumulator.

Every hosted asset is served from this repository.

## Loadstrings

Via `loader.lua` (recommended):

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/Dekrypte0/VOIDWARE/main/loader.lua", true))()
```

Direct (boot orchestrator):

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/Dekrypte0/VOIDWARE/main/aero_1798825620195.lua", true))()
```

Status: verified offline only, against a mock Roblox API in Luau 0.750. It has not
been run live in a Roblox session. See **Verification** and **Not verified** below.

## Boot chain

1. `loader.lua` (unchanged; 184 B LF as served) loads `aero_1798825620195.lua`.
2. `aero_1798825620195.lua` generates a boot nonce, sets `getgenv().VANTA_HOST` and
   `getgenv().VANTA_BOOT_NONCE`, fetches + loads `nightz_uilibrary.lua?v=<nonce>`,
   stores `getgenv().__VOIDWARE = { Host, Nonce, NightZ, Version = "v2.0.0" }`, then
   loads `vanta_wiring.lua?v=<nonce>`.
3. `vanta_wiring.lua` fetches + runs `core_clean.lua?v=<nonce>` (line 9) and
   `ui.luau?v=<nonce>` (line 11) from the same host. The shim reads
   `getgenv().__VOIDWARE.NightZ` to build the window.
4. `ui.luau` dispatches each control callback once at creation (including defaults
   and the first dropdown option) and suppresses NightZ's own creation-time callback
   firing, so Vanta's init values (`Seriality`, `FastAttackRate`, `ChooseWP`, …) are
   set exactly as the wiring expects.

Window config in wiring: `Title = "VOIDWARE"`, `SubTitle = " "`,
`SaveFolder = "voidware.json"`. NightZ branding is patched to VOIDWARE (titles,
tagline, ghost text, notify defaults); NightZ's device/settings folder is `VOIDWARE`
(`VOIDWARE/Device.json`).

## UI inventory (offline harness)

| Element | Count | Notes |
| --- | ---: | --- |
| Tabs | 14 | NightZ tabs match Vanta's 14 tabs |
| Sections | 69 | 66 `AddSection` calls + 3 lazy "General" sections |
| Toggles | 244 | |
| Buttons | 100 | |
| Dropdowns | 24 | 26 call sites; `Select Mob` exists in World1/2/3 branches and only the active world's one instantiates |
| Sliders | 14 | includes `Fast Attack Speed` and `Farm Height` |
| Textboxes | 3 | `Input Job Id`, `Webhook URL`, `Fruit Stock Filter` |
| Paragraphs | 30 | |

The harness also exercised the "Strong" device dialog, the intro (6.5 s) and a
`Game Time` paragraph render, plus toggle/slider handles for fast attack and
`Farm Height` (default 50, raised to 120, clamped to 200).

## Fast attack

Implementation: `core_clean.lua` lines ~13730–14135 (reference copy:
`fast_attack_block.lua` in the build workspace, not hosted).

**What was slow:** the previous per-hit path waited on the seed remote round trip
(~90–100 ms live) before every hit, so melee/sword throughput was capped by seed RTT.

**What it does now:**

- **Cached seed token** — a background task calls `Net.seed:InvokeServer()` when the
  value is missing or older than `0.75 s`. The last good token keeps being used while
  a refresh is in flight or after a failure. Failed seeds retry after a `0.5 s`
  backoff (a local `pcall` failure cannot spin the remote). Poll interval `0.05 s`.
- **Token formula unchanged** — `bxor(attribute + 909090, seed * 2)`, where
  `attribute` comes from the sealed `RemoteEvent` carrying an `Id` attribute in the
  `ReplicatedStorage` hit/fx folders (`InitializeHitRegistration` rescans on
  `ChildAdded`).
- **Per-frame work once** — character, `HumanoidRootPart`, tool, weapon type, origin
  and range are cached; targets are collected once per frame into a hit list.
- **Inline bursts** — `dt = now - lastTick` (clamped to `0.25 s`), `acc` grows by
  `dt * rate` and is capped at `max(1, ceil(rate / 15))` per frame. `floor(acc)` hits
  are fired inline with no per-hit `task.spawn`, each hit sending
  `RegisterAttack:FireServer()` then `sealed:FireServer(name, token, head, hitList)`.
- **Encoded hit name** — `"RE/RegisterHit"` is XOR-encoded per server-time bucket
  (`floor(GetServerTimeNow() / 10 % 10) + 1`, buckets 1–10), precomputed at load.
- **Teleport hold** — a position jump over 60 studs suppresses firing for `0.35 s`
  and increments `teleportHolds`; the accumulator is reset while held.
- **Range tightening** — base range 60 studs plus `Farm Height`, reduced by
  `min(20, (moveSpeed - 150) * 0.05)` when move speed exceeds 150, so mobs stay
  reachable while hovering at the configured farm height.
- **Remote caching** — remotes resolve once through `ReplicatedStorage.Modules.Net`
  (fallback `v15`), and the sealed remote is `cloneref`'d only when it changes.
- **Gating** — runs only while `_G.Seriality` ("Fast Attack" toggle) is on and the
  equipped tool has `WeaponType` `"Melee"` or `"Sword"`.

**Controls:**

- `Fast Attack` toggle (`_G.Seriality`, default `true`).
- `Fast Attack Speed` slider (Settings tab): Min `5`, Max `2000`, Default `400`,
  Increment `1`. Each unit is one seed-hit pair per second (one `RegisterAttack` +
  one sealed `RegisterHit`). The loop clamps `getgenv().FastAttackRate` to `1..5000`
  so a script can push beyond the slider if desired.
- Gun fast attack tick tightened from `0.18 s` to `0.06 s` (`FastAttackGun`).

## Auto farm hover height

The old auto-farm hover offsets sat only 5–30 studs above the target NPC's root
(and as low as 1–8 studs on some paths), so the vertical gap between player and
NPC was small. Those offsets are now driven by a single helper, `VantaFarmHeight()`
in `core_clean.lua`, which reads `getgenv().FarmHeight` (default `50`, clamped
`0–500` — `nan` falls back to `50`).

- **Slider:** `Farm Height` in the Farming tab, right after `Farm Distance`:
  Min `10`, Max `200`, Default `50`, Increment `5`. Its callback sets
  `getgenv().FarmHeight`.
- **53 hover call sites** updated across `Attack.Kill`, `Attack.Kill2`,
  `Attack.KillSea`, `Attack.Sword`, `Attack.Mas`, `Attack.Masgun`, the
  `RandomCFrame` orbit offsets, Auto Farm Island, Elite Hunter, HytHallow, Tyrant
  of the Skies, boss quests, Auto Farm All Boss, Auto Magnet Token, Longma,
  Cake Queen, Auto Observation, Auto Farm Level, Auto Skypiea, Auto Get Usoap and
  Auto Player Hunter. Large intentional escape/teleport heights (400–1000 studs)
  and island-level teleports were left alone.
- **Fast attack reach** adds `VantaFarmHeight()` on top of its 60-stud base range,
  so raising Farm Height does not drop targets out of the fast-attack hit list.
- **Harness check:** init `FarmHeight=50`, helper returns `50`; slider set to `120`
  → `getgenv().FarmHeight=120`, helper returns `120`; slider set to `500` clamps to
  `200`; restored to `50`.

**Diagnostics:** `getgenv().VantaHitStats`

| Field | Meaning |
| --- | --- |
| `fires` | Hits fired (counts each hit in a burst) |
| `bursts`, `burstPeak` | Burst frames and largest burst |
| `rate` | Current clamped hits/s target |
| `frames` | Loop iterations |
| `seedCount`, `seedFail`, `seedRttMs`, `seedMs`, `maxSeedMs` | Seed refresh telemetry |
| `seedValue`, `seedAgeMs` | Last good seed and its age |
| `moveSpeed` | Smoothed measured speed (studs/s) used for range |
| `teleportHolds`, `suppressed` | Teleport holds and suppressed frames/bursts |
| `lastGapMs` | Gap between bursts |
| `started` | `os.clock()` at loop start |

**Offline measurements (2 s / 1 s / 0.8 s windows, mock 90 ms seed RTT):**

| Test | Result |
| --- | --- |
| Rate 400 (default) | 396.5 hits/s, 793 hits, 793 `RegisterAttack`, 0 bad token/name/head/list |
| Slider → 1000 | 1000.0 hits/s, 1000 hits, 0 bad |
| Slider → 600 | 600.0 hits/s, 480 hits in 0.8 s, 0 bad |
| Teleport jump | 1 hold recorded, 0 hits during the 0.10 s hold, firing resumed after 0.70 s |
| `Fast Attack` off → on | 0 hits while off; 200 hits in 0.5 s after re-enable |
| Seed failing (`pcall` error) | 480 hits in 1.2 s with the cached token, 2 failed refreshes, 0 bad |
| Seed returning `nil` | 400 hits in 1.0 s, 2 failed refreshes, recovery seeds again |
| Seed refresh cadence | ~1 refresh per 0.75 s, ~90 ms RTT in the mock |

## Safety audit

### Outbound network access

| Destination | Trigger | Data | Status |
| --- | --- | --- | --- |
| `raw.githubusercontent.com/Dekrypte0/VOIDWARE/main/` | Load / reload | 4 HTTPS GETs: `nightz_uilibrary.lua`, `vanta_wiring.lua`, `core_clean.lua`, `ui.luau` (with `?v=<nonce>`); `loader.lua`/`aero` are fetched by the loadstring | Expected; only host contacted at startup |
| `games.roblox.com/v1/games/<placeId>/servers/Public` | Region hop / server browser | Roblox's own public server list API | Legitimate Roblox endpoint |
| `server.molascripts.cloud` (Server Reporter, URL obfuscated in `core_clean.lua` as `tbl18.URL`) | Background reporting + fruit dictionary GET | `GET /dictionary/fruits`; `POST /spawns/batch` with place/job/player count/region and event detections | **Gated off by default**: only runs when `getgenv().ShareServerEvents == true`. Harness recorded 1 automatic request before the gate, 0 after. |
| `server.molascripts.cloud` | Clicking **Find Full Moon Server**, **Find Mirage Island Server**, **Find Prehistoric Island Server** (Misc tab) | User-initiated `GET /spawns/<event>` via `Core.JoinEventServer` (with API id/timestamp/signature headers) | Still active on explicit click; documented here |
| User-entered Discord webhook URL | `VantaSendWebhook` when a Webhook toggle is on and a URL is entered (or **Send Test Webhook**) | Webhook JSON embed | Opt-in; webhooks default off and URL empty |

No other external hosts are contacted. In the default harness configuration
(`ShareServerEvents` unset), `REPORT.requests` was empty (0 outbound `request` calls).

To opt into background server-event sharing (and load the fruit-name dictionary):

```lua
getgenv().ShareServerEvents = true
```

Set it before loading for immediate sharing, or later — the reporter thread checks
every 15 s. Leaving it unset/false keeps reporting and the dictionary fetch disabled.

### Fixes applied for this rebuild

- **Server Reporter default flipped to opt-in** — background sharing checks
  `getgenv().ShareServerEvents == true` at both send sites; the automatic
  `/dictionary/fruits` fetch is now lazy inside the same opt-in (and retried on later
  cycles if the first fetch fails).
- **`syn.queue_on_teleport` URL replaced** — the Redz auto-hop path now queues this
  repo's `loader.lua` instead of the original third-party URL.
- **Legacy globals fixed** — `Spawn(...)` / `Wait(...)` at ~line 6475 changed to
  `task.spawn` / `task.wait` (those are not standard executor globals).
- **Old VoidWind leak build removed** — the previous repo contents
  (`VapeVoidware/WindUI/...`, the repaired shell) were deleted; nothing loads or
  contacts the old vendor hosts. `loader.lua` is unchanged and loads the new
  orchestrator.

### Executor hooks and local I/O (for transparency)

This is a game-modification script; it uses normal executor capabilities:

- One `__namecall` hook on the game metatable (`getrawmetatable`, `setreadonly`,
  `newcclosure`, `getnamecallmethod`): for `RemoteEvent:FireServer` calls only, it
  substitutes the cached `MousePos` as the second argument when aim/mastery/skill
  toggles are active (`FarmMastery_G`, `AimMethod`, `Prehis_Skills`, etc.). All other
  namecalls pass through untouched.
- `fireclickdetector` (quest/NPC dialogs), `firetouchinterest` (quest torch/pedestals),
  `firesignal` / `getconnections` (UI button interactions for quest/race flows),
  `sethiddenproperty(..., "SimulationRadius", math.huge)` (player network ownership
  reach), `cloneref`.
- Game modules loaded via `require` (e.g. `Util.CameraShaker`, `Net`,
  `MagnetEvent26`). No third-party code is required.
- **Clipboard:** `setclipboard` only in button callbacks — Discord invite copy and
  Copy Job ID.
- **Filesystem:** NightZ creates `VOIDWARE/` and reads/writes `VOIDWARE/Device.json`
  plus NightZ config JSON under `VOIDWARE/`; the macro recorder uses `Vanta/configs/macro.json`
  (or `Vanta_macro.json` fallback). In the default harness run the only file written
  was `VOIDWARE/Device.json`.
- **RemoteEvent/RemoteFunction traffic** goes to the game's own remotes through
  `ReplicatedStorage.Remotes` / `Modules.Net` (combat, quests, shops, teleports,
  fast attack). No HTTP is tunneled through remotes.

Original leak files (`AeSCX_Blox.lua.txt`, leak folder files,
`bloxfruits_deobfuscated.lua_1.txt`) were not modified by this rebuild.

## Verification

Offline harness: `luau.exe` 0.750 running the real `aero` orchestrator bytes against a
mock Roblox API with a virtual clock, real wiring/core/NightZ/shim bytes embedded and
served from their VOIDWARE URLs.

- `luau_syntax` compiles all files cleanly:

  | File | Source bytes | Bytecode | SHA-256 |
  | --- | ---: | ---: | --- |
  | `loader.lua` | 184 | 212 | `bd065fea110106c967e59b499b6b7a1789ed67dac61b3b618f3fb640bc13b9d2` |
  | `aero_1798825620195.lua` | 1,164 | 1,033 | `ee7882f51d59b005097a18eee5ef8ff41d674391b7f32de44c45ac81855b8902` |
  | `nightz_uilibrary.lua` | 98,091 | 88,521 | `1828d26dd32554e2275f19e202dc439a7d0e6555036e0ad527d15767c92618ab` |
  | `vanta_wiring.lua` | 170,690 | 129,418 | `ce296d2edded2a1cdfcbf6411593eaf7c29367fb6afef1698cadc7dac66fd089` |
  | `core_clean.lua` | 705,323 | 492,383 | `03ee9354070684beb675644215fef2aaf0e1142f947c6bb9ce0bac1a167f04e4` |
  | `ui.luau` | 24,689 | 17,133 | `6efcff0ffebce4ab89eecfcf0f61f59a2783b70e62e14ac486dfbff73a38c4f9` |

- Harness run: `BOOT_DONE=true`, `UI_PRESENT=true`, `NIGHTZ_WINDOW=true`,
  `THREAD_ERRORS=0`, `WARNINGS=0`, `SIGNAL_ERRORS=0`.
- HTTP audit: 4 GETs, all to `raw.githubusercontent.com/Dekrypte0/VOIDWARE/main/`
  (`HTTP_BAD_HOSTS=0`); `OUTBOUND_REQUEST_COUNT=0`; `FILES_WRITTEN=VOIDWARE/Device.json`.
- Init callbacks: `Seriality=true`, `FastAttackRate=400`, `ChooseWP=Melee`,
  `BringMobs=false`, `BringMobsRadius=3000`, `TweenSpeedNear=180`,
  `SelectMob=Pirate Millionaire`, `SelectedMasterySkills=Z,X,C,V,F`, `UIScale=1`,
  `FarmHeight=50`.
- Fast-attack checks all passed (see measurements above); `VantaHitStats` has all 17
  expected fields; token/bucket-name/head/hit-list validation reported 0 bad across
  every measured window.

### Not verified

- No live Roblox session was run (deliberately; previews/injections were not done).
- Server-side tolerance for the cached seed token and burst rates (400–2000 hits/s)
  cannot be observed offline; the 0.75 s refresh, failure fallback and slider range are
  implemented so the rate can be tuned live if the server throttles or rejects hits.
- Game updates can change remote names, the sealed `Id` attribute, or fruit mesh IDs.
- Behavior in executors without `gethui`, `writefile`, `setclipboard`, `syn`, etc. is
  guarded with `pcall`/feature checks where the original code used them, but only
  offline Luau was tested.
- The optional Server Reporter opt-in path (`ShareServerEvents = true`) was not
  exercised against the live API (auth headers/secret depend on the upstream service).

## Files

| File | Role |
| --- | --- |
| `loader.lua` | 184 B (LF) entry loader; loads `aero_1798825620195.lua` |
| `aero_1798825620195.lua` | Boot orchestrator: nonce, NightZ load, `__VOIDWARE`, wiring load |
| `nightz_uilibrary.lua` | NightZ UI library (VOIDWARE branding, folder `VOIDWARE`) |
| `ui.luau` | Vanta → NightZ UI shim (returns library table with `MakeWindow`) |
| `vanta_wiring.lua` | Vanta wiring / control tree (5,957 lines) |
| `core_clean.lua` | Vanta backend + VOIDWARE fast attack, farm-height and safety patches |
| `README.md` | This file |
