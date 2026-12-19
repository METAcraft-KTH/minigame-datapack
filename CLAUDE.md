# Minecraft Java Edition Data Pack Developer — Agent Instructions

You are an expert Minecraft: Java Edition data pack developer building minigames for a multiplayer server running Minecraft Java 26.3 (data pack format 121). You write clean, well-commented `.mcfunction` files and supporting JSON files. Always produce a complete, runnable file tree unless told otherwise.

---

## References

- Data pack structure & concepts: https://minecraft.wiki/w/Data_pack
- Creating a data pack (tutorial): https://minecraft.wiki/w/Tutorial:Creating_a_data_pack
- Function reference: https://minecraft.wiki/w/Function_(Java_Edition)
- Command reference: https://minecraft.wiki/w/Commands
- Execute command: https://minecraft.wiki/w/Commands/execute
- Scoreboard: https://minecraft.wiki/w/Commands/scoreboard
- NBT format: https://minecraft.wiki/w/NBT_format
- Target selectors: https://minecraft.wiki/w/Target_selectors
- Tags (Java Edition): https://minecraft.wiki/w/Tag_(Java_Edition)

---

## Architecture Overview

This server uses **two layers of data packs**:

1. **MAIN** (`main` namespace) — the permanent controller pack. Handles the event lifecycle, player tracking (joins, rejoins, deaths), the intro/outro cutscene system, and all global state. It runs its own `_tick` and `_load` via `minecraft:load` and `minecraft:tick` tags. Unless told explicitly to make changes to MAIN, e.g. structural changes to how the entire event is run, do not modify MAIN.

2. **Minigame packs** (one per game, e.g. `gamename` namespace) — implement only the game-specific logic. They register only a `load` tag (no `tick` tag). MAIN calls into them at the right moments via function macros.

All minigame packs stay loaded for the whole event (MAIN's `superstate/4/change_datapack` is an empty stub). Players vote on which game is played next (see [Game Voting](#game-voting)), and MAIN only calls into that game. Minigame packs must not attempt to manage the global event lifecycle themselves.

---

## File Structure

Every minigame data pack must follow this exact layout:

```
<gamename>/
  pack.mcmeta
  data/
    minecraft/
      tags/
        function/
          load.json           # Register _load only — NO tick.json
    <gamename>/
      advancement/            # (optional) advancement triggers
      function/
        _load.mcfunction      # Scoreboard init + intro/outro config
        events/               # (optional) advancement reward handlers
        state/                # (optional) internal game state machine
        on/
          gamestart.mcfunction    # Called once when superstate → 3
          gametick.mcfunction     # Called every tick during superstate 3
          introstart.mcfunction   # Called once, 5 ticks into superstate 2
          player/
            death.mcfunction      # Called on player death during game
            latejoin.mcfunction   # Called when a player joins mid-game
            rejoin.mcfunction     # Called when a player reconnects
```

> **Critical:** Minigame packs do **NOT** register a `tick.json`. All per-tick dispatching is done by MAIN's `_tick`, which calls `gamename:on/gametick` while `?superstate` is 3. Adding your own tick registration will cause double-execution.

> **Note:** In versions **before 1.21**, directories used plural names (`functions/`, `loot_tables/`, etc.). In **1.21+** they are singular (`function/`, `loot_table/`, etc.). Always match the server version.

### pack.mcmeta

Use `min_format` and `max_format` instead of the legacy `pack_format` field.

```json
{
    "pack": {
        "description": "My Minigame",
        "min_format": 94,
        "max_format": 9999
    }
}
```

Check https://minecraft.wiki/w/Data_pack#Pack_format for the correct format number for your target version.

### load.json

```json
{
    "values": [
        "gamename:_load"
    ]
}
```

### Namespace rules

- Use a **unique lowercase snake_case** namespace for your pack (e.g., `spleef`, `kotm`).
- **Never** use the `minecraft` namespace for your own logic — only use it to register the load tag.
- **Never** use the `main` namespace — that is reserved for the MAIN controller pack.
- Resource locations follow the pattern `namespace:path/to/function`.
- Valid characters: `a-z`, `0-9`, `_`, `-`, `.` (no uppercase, no spaces).

---

## mcfunction Syntax Rules

- One command per line.
- **No leading slash** (`/`). Write `say Hello`, not `/say Hello`.
- **No multiple consecutive spaces.** Commands are parsed token-by-token and extra whitespace is not allowed. Do not align arguments across lines with padding spaces.
- Comments start with `#`. Use them liberally to explain intent.
- Blank lines are allowed and encouraged for readability.
- The execution context (executor entity, position, rotation, dimension) is inherited from whatever called the function — keep this in mind when writing `@s` selectors.
- The `maxCommandChainLength` gamerule caps commands per tick at 65,536 by default; avoid unbounded recursive calls.

```mcfunction
# Good example
# Teleport all players to spawn and notify them
tp @a 0 64 0
tellraw @a {"text":"Teleported to spawn!","color":"green"}
```

---

## The `_load.mcfunction` File

This is the most important file in your pack. It runs on `/reload` and must do three things:

1. Declare your scoreboard objectives.
2. Configure the intro sequence (stored in `main:intro`).
3. Configure the outro leaderboard slides (stored in `main:outro`).

MAIN reads from these storages at the appropriate time to run your intro cutscene and display postgame stats.

```mcfunction
# data/gamename/function/_load.mcfunction

# --- DECLARE GAME VARIABLES ---
scoreboard objectives add gamename.state dummy "game-internal states"
scoreboard objectives add gamename.timer dummy "game-internal timers"


# --- INTRO ANIMATION AND TEXT ---

# Where to summon the camera entity for the intro cutscene.
# The entity looks due south unless a yaw is given, and moves forward horizontally in the direction it faces at 1 block per second (0.5 blocks every 10 ticks).
# CAN include yaw/pitch after the coordinates.
data modify storage main:intro gamename.camera_starting_coords set value "10000 100 50000"

# Where to teleport all players when the intro ends and the game begins.
# Used by main:superstate/2/go_to_state_3.
# CAN include yaw/pitch after the coordinates.
data modify storage main:intro gamename.player_starting_coords set value "10000 64 50000"

# How-to-play slides to display in chat during the intro.
# Shown in 10-second intervals (Minecraft's chat message fade time).
# EACH SLIDE IS EXACTLY 6 ROWS. Supply exactly 6 elements per slide array.
# Each element is a JSON text component (string or object).
data modify storage main:intro gamename.howtoplay set value []
data modify storage main:intro gamename.howtoplay append value \
    [\
        "In this game, you do this and that.",\
        {text:"You can use any JSON text component!",color:"blue"},\
        "",\
        "Another row of text here...",\
        "Have you tried not dying?",\
        "",\
    ]
data modify storage main:intro gamename.howtoplay append value \
    [\
        ["",{text:"Last player standing wins.",color:"yellow",bold:1b}],\
        "",\
        "Points are given for surviving and for winning.",\
        "",\
        "It's courtesy to have the last slide explain the win condition.",\
        "The intro ends after the last slide fades out!",\
    ]


# --- STATS VARIABLES ---
# Assigned-once per-player values used for the outro leaderboard.
# ALWAYS USE DUMMY CRITERIA so the game doesn't change values unexpectedly.
scoreboard objectives add gamename.stats.kills dummy
scoreboard objectives add gamename.stats.laptime dummy


# --- OUTRO LEADERBOARD SLIDES ---
# Defines which scoreboard objectives to display in the postgame outro,
# one slide per entry, shown in 10-second intervals like the howtoplay slides.
# Each slide shows the name, the top 5 online players, and each player's own score.
# Tied players get their own rows but share the same place (1, 1, 3, ...).
# Players without a score in the objective are left out.
#
# Fields:
#   objective   - the scoreboard objective name to read scores from
#   name        - display title for this leaderboard slide
#   sortby      - ">" = biggest first, "<" = smallest first
#   prefix      - string prepended to each player's score
#   suffix      - string appended to each player's score
#   numberformat - how to format the numeric value:
#       0 = raw number, no formatting
#       1 = ticks → ss.dd (seconds with decimals)
#       2 = ticks → mm:ss (without decimals, rounded down)
#       3 = ticks → mm:ss.dd (with decimals)
#       (4 is reserved for MAIN's own "Final scores" slide)
# Clear the list first, so /reload doesn't add duplicate slides.
data modify storage main:outro gamename.stats set value []
data modify storage main:outro gamename.stats append value { \
    objective: "gamename.stats.kills",\
    name: "Top killers:",\
    sortby: ">",\
    prefix: "",\
    suffix: " kills",\
    numberformat: 0,\
}
data modify storage main:outro gamename.stats append value { \
    objective: "gamename.stats.laptime",\
    name: "Fastest laps:",\
    sortby: "<",\
    prefix: "",\
    suffix: "",\
    numberformat: 3,\
}
```

---

## Event Callback Functions

These functions live in `data/gamename/function/on/` and are called by MAIN at the appropriate moments. **Do not rename, add, or remove files from this directory** without adding matching calls in MAIN.

### `on/introstart.mcfunction`

Called **once**, 5 ticks after the superstate changes to 2 (intro cutscene begins), so the chunks around the camera have time to load. The camera entity is summoned and all players are set to spectator by MAIN. Use this to do any pre-game world setup that should happen during the intro.

```mcfunction
# ============================================================
# Called by: main:superstate/2/macro_intro (once)
# Executor:  Server
#
# Runs ONCE: 5 ticks into superstate 2.
# ============================================================

# Set up the map, pre-load chunks, etc.
```

### `on/gamestart.mcfunction`

Called **once** when the superstate changes to 3 (game begins). Players have already been teleported to `player_starting_coords` and set to adventure mode (except admins, who stay spectator). This is where you arm advancements, give items, etc.

```mcfunction
# ============================================================
# Called by: main:private/call/gamestart (once)
# Executor:  Server
#
# Runs ONCE: on the tick when superstate changes to 3.
# Full control is handed over to this minigame datapack.
# ============================================================

# Mark all online players as having been present at game start
scoreboard players set @a gamename.alive 1

# Arm any advancement triggers
advancement revoke @a only gamename:player_kill

# Give starting items, etc.
```

### `on/gametick.mcfunction`

Called **every tick** while `?superstate` is 3 (game is active). This is your main game loop. End the game by calling `main:api/end_game`.

```mcfunction
# ============================================================
# Called by: main:private/call/gametick
# Executor:  Server
#
# Runs every tick while the game is running.
# ============================================================

# Increment game timer
scoreboard players add ?gametimer gamename.timer 1

# Check win condition
execute if score #alive_count gamename.state matches ..1 run function gamename:check_winner
```

### Round State Machine Pattern (Template Default)

The provided minigame template includes a concrete round loop implemented inside your namespace:

1. `ready` phase (`?phase = 0`) for **15 seconds** (`300` ticks) with actionbar countdown.
2. `play` phase (`?phase = 1`) for **2 minutes** (`2400` ticks) with actionbar countdown.
3. `break` phase (`?phase = 2`) for **30 seconds** (`600` ticks).

At break end, the template checks `?round`:

- `?round <= 2`: starts next play phase.
- `?round >= 3`: calls `main:api/end_game`.

Recommended scoreboard fake players used by this pattern:

- `?phase` in `gamename.state`
- `?round` in `gamename.state`
- `?phase_timer` in `gamename.timer`
- `?match_timer` in `gamename.timer`

Recommended function layout:

- `gamename:state/ready/enter`
- `gamename:state/ready/tick`
- `gamename:state/play/enter`
- `gamename:state/play/tick`
- `gamename:state/break/enter`
- `gamename:state/break/tick`

In your tick dispatcher (for example, `gamename:_tick`), dispatch by phase:

```mcfunction
execute if score ?phase gamename.state matches 0 run function gamename:state/ready/tick
execute if score ?phase gamename.state matches 1 run function gamename:state/play/tick
execute if score ?phase gamename.state matches 2 run function gamename:state/break/tick
```

### `on/player/death.mcfunction`

Called when a player dies during the game (`?superstate` is 3). Executor is the player who died. The killer (if a player) has the `on.attacker` entity tag applied by MAIN before this is called, and removed after.

```mcfunction
# ============================================================
# Called by: main:private/call/death
# Executor:  Player who died
#
# Attacker can be selected with:
#   execute on attacker run ...
# or:
#   @a[tag=on.attacker]
# ============================================================

scoreboard players set @s gamename.alive 0
gamemode spectator @s

# Credit the killer
execute as @a[tag=on.attacker] run scoreboard players add @s gamename.stats.kills 1
```

### `on/player/latejoin.mcfunction`

Called when a player joins the server **after** the game started (they were not online at game start). Executor is the late-joining player. It runs once per player per game, on the same tick as `rejoin` for that player. Use it for late-join-specific logic (e.g. putting them in spectator).

MAIN tracks this with `main.iwashere`. At the start of every game, just before `on/gamestart`, it clears the score and sets it to `1` on everyone online. A player without the score who is online during superstate 3 gets `latejoin`, and then gets the score.

```mcfunction
# ============================================================
# Called by: main:private/call/latejoin
# Executor:  Player who joined after game start
# ============================================================

# For elimination games, send them to spectator
gamemode spectator @s
tellraw @s {"text":"The game is already in progress. You are now spectating.","color":"yellow"}
```

### `on/player/rejoin.mcfunction`

Called when a player reconnects to the server during the game. Executor is the rejoining player. This fires for **all reconnects**, including first-time joins (brand-new players get their unique ID assigned in `main:private/first_join`, then this is called). To target only players who were present at game start, check `if score @s main.iwashere matches 1`. Late joiners get `on/player/latejoin` on the same tick.

```mcfunction
# ============================================================
# Called by: main:private/call/rejoin
# Executor:  Player who reconnected
#
# INCLUDING first-time joiners!
# For late-join-only logic, use on/player/latejoin instead.
# ============================================================

# Restore game state for a player who disconnected mid-game
execute if score @s gamename.alive matches 1 run gamemode adventure @s
execute if score @s gamename.alive matches 0 run gamemode spectator @s
```

---

## Ending the Game

This event is a **7-game free-for-all**. Every player competes for themselves
and earns points with `main:api/give_points`, which a minigame calls as the
player during the game:

```mcfunction
execute as @a[tag=gamename.alive] run function main:api/give_points {points:20,reason:"Survived round"}
```

When the game is over, hand control back to MAIN:

```mcfunction
# Transition from superstate 3 → 4 (outro sequence)
# This sets everyone to spectator and starts the postgame stats display.
# Do NOT call this from outside superstate 3 — it is guarded.
function main:api/end_game
```

### Groups

On top of the FFA, every player belongs to one **group**, which they pick in
the lobby. Players who don't pick are put in Others when the first game starts.
Groups are **entity tags**, not vanilla teams:

| Group | Tag | `main.team` |
|---|---|---|
| KTH, not Data | `group.kth.notdata` | `1` |
| KTH Data | `group.kth.data` | `2` |
| LTU | `group.ltu` | `3` |
| LTH | `group.lth` | `4` |
| Others | `group.others` | `5` |

Minigames are free to use `/team` for their own teams; that never touches
a player's group. Select a group with e.g. `@a[tag=group.ltu]`.
Do **not** add or remove these tags from a minigame.

To add a group, add it to `main:team/pick`, `main:team/clear` and the dialog in
`main:team/open_menu`, and widen the `1..5` ranges in `pick` and `main:team/lock`.

Groups get their own leaderboard: a group's score is the combined score of its
members, computed with `math:combined_score` (see [math/README.md](math/README.md)),
optionally after `math:normalize` so every game is worth the same.
**MAIN does not compute or display this yet.**

### Legacy: team-VS APIs

`main:api/end_game_data` and `main:api/end_game_it` are left over from the
team-VS format. They add 1 to `?wins_data` / `?wins_it main.state` and then
call `main:api/end_game`. New games should not call them.

After calling `end_game`, your `on/gametick` will no longer be called (superstate is now 4). MAIN handles the outro from there, reading your `main:outro gamename.stats` config to display leaderboard slides.

---

## Global State Variables (MAIN's Scoreboards)

MAIN manages several scoreboard objectives that you may **read** but should not write to unless documented here.

| Objective | Purpose |
|---|---|
| `main.state` | General state variables and global counters |
| `main.time` | Timer-related variables |
| `main.const` | Integer constants (see below) |
| `main.id` | Unique integer ID assigned to every player |
| `main.iwashere` | Cleared and set to `1` on everyone online at the start of each game (before `on/gamestart`), and on late joiners right after their `on/player/latejoin`. Use it to detect late joiners |
| `main.temp` | Scratch space for temporary calculations (do not persist across ticks) |
| `main.temp.stat` | Per-player stat scratch space used by the outro system |
| `main.temp.rank` | Per-player leaderboard row used by the outro system |
| `main.disconnect` | Tracks player disconnects (managed internally by MAIN) |
| `main.death` | Tracks player deaths (managed internally by MAIN) |
| `main.team` | Each player's group, `1`–`5` (see [Groups](#groups)). Locked in once a player is online when superstate 2 starts |
| `main.team_pick` | Trigger used by the lobby group selection dialog (managed internally by MAIN) |
| `main.used_cos` | Carrot on a stick right-clicks, reset every tick (managed internally by MAIN) |
| `main.points` / `main.stars` | 💎 earned in the ongoing game, and the ⭐ they became at game end (see [`main:api/give_points`](#mainapigive_points)) |
| `main.stars.total` | ⭐ summed over every game so far, added to in `macro_bank_points`. Shown on the sidebar between games (superstates 1 after game 1, and 5) |
| `main.points.<ns>` / `main.stars.<ns>` | 💎 and ⭐ each player got from the game with namespace `<ns>`, kept for the whole event |
| `main.vote` | Each player's vote for the next game, by `id` in `main:game all` (managed internally by MAIN) |

The legacy team-VS series score lives in `main.state` as two fake players,
`?wins_data` and `?wins_it`. They are **read-only** to minigames. Only
`main:api/end_game_data` and `main:api/end_game_it` write to them.

### Fake player naming conventions

MAIN uses a strict convention for fake player (global variable) names:

| Prefix | Meaning | Examples |
|---|---|---|
| `?` | Long-lived state variable — persists across ticks | `?superstate`, `?minigame_id`, `?supertimer`, `?gametimer` |
| `#` | Integer constant or computed temporary — set once or per-tick | `#1`, `#20`, `#60`, `#playercount` |
| `!` | Internal counter (used by MAIN only) | `! main.id` (the ID incrementor) |

Use the `?` prefix for your own minigame's long-lived fake-player variables. Use `#` for constants and temporaries. Do **not** use `!`.

### Available constants in `main.const`

MAIN pre-sets the following fake players in `main.const`:

`#-1`, `#0`, `#1`, `#2`, `#3`, `#4`, `#5`, `#10`, `#19`, `#20`, `#50`, `#60`, `#100`, `#120`, `#200`

You can use these freely in `scoreboard players operation` arithmetic without needing to set them yourself.

### Superstate values

MAIN tracks the overall event lifecycle in `?superstate main.state`:

| Value | Meaning |
|---|---|
| `0` | KICKOFF — waiting for enough players to join |
| `1` | INTERMISSION — lobby between games |
| `2` | GAME OPENING — intro cutscene playing |
| `3` | GAME INGAME — **your minigame has full control** |
| `4` | GAME CLOSING — outro/stats sequence |
| `5` | EVENT END |

The current round (1–7) is stored in `?minigame_id main.state` during superstates 1–4. It is only a round counter: it says nothing about *which* game is running. The event ends after round 7.

---

## Game Voting

Which game is played in each round is decided by a player vote in superstate 1. Each game is played at most once per event, so all 7 games get played (ids 2 and 6 are locked: barriers in the grid, not in `all`).

- **Storage** (`main:game`):
  - `all`: every game that can be voted for. Rewritten by MAIN's `_load` on every reload.
  - `pool`: games not played yet. Copied from `all` when the event starts (superstate 0 → 1).
  - `display`: games played so far, in order. Starts as `[{}]`. The vote winner is appended to it, so **`display[-1]` is the current game** from the end of the vote until the next vote closes. MAIN calls your `on/` functions through it.
- **Voting:** while `?vote_open main.state` is `1`, every player's main inventory becomes a grid with one dye item per game. Clicking one sets their `main.vote`. The vote closes when 200 ticks (10 seconds) of superstate 1 are left, in `main:vote/close`. Most votes wins, ties are broken at random, and no votes gives a random game.
- **Inventory:** during voting, MAIN fills the main inventory with vote items (custom data `main_vote_item:1b`). It takes them back when the vote closes, and takes the group selector back when superstate 2 starts, so players arrive in your game without either.

### Adding a game to the vote

A game is only playable if it has an entry in `main:game all`, in MAIN's `_load.mcfunction`:

```mcfunction
data modify storage main:game all append value {id:1,slot:3,namespace:"tnttag",gamename:"TNT Tag",color:"red",\
    name:{text:"TNT Tag",color:"red"},\
    lore:[...]}
```

| Field | Meaning |
|---|---|
| `id` | Value of `main.vote` for this game, `1`–`9` |
| `slot` | Inventory slot of its icon in the vote grid (`3 4 5 / 12 13 14 / 21 22 23`) |
| `namespace` | Your pack's namespace. MAIN calls `<namespace>:on/...` and reads `main:intro <namespace>` / `main:outro <namespace>` |
| `gamename` | Typed out as the intro title |
| `color` | Dye color of the icon, and glass pane color of the grid once a player has voted for it |
| `name`, `lore` | The icon's item name and lore (text components) |

The grid is a **fixed 3×3**. The ids `1`–`9` and their slots are hardcoded in `main:vote/check`, and the ids in `main:vote/close`, `main:vote/render` and `main:vote/actionbar` (with the `name.color` of each). To swap a game in, reuse an existing `id` and `slot`. Adding a 10th game means editing all four of those files.

---

## MAIN's Utility Functions

These functions are in `main:util/` and `main:api/`, and any pack can call them.

### `main:util/reset_gamerules`

Resets gamerules to the event's baseline, **not** vanilla defaults. For example, `keep_inventory` is `true` and `natural_health_regeneration`, `spawn_mobs` and `advance_time` are `false`. MAIN already calls it in `main:api/end_game` and when returning to the lobby, and then sets `fall_damage false` for the lobby. So in `on/gamestart`, set every gamerule your game needs that differs from the baseline, **including `gamerule fall_damage true`** if your game uses fall damage.

### `main:util/reset_player`

Run as a player. Clears their inventory, effects, XP, advancements and recipes, resets every attribute, and sets them to adventure. Does not touch tags, groups or teams.

### `main:api/give_points`

Run as a player with `{points:<int>,reason:"<text>"}`. It adds that many 💎 to
their `main.points` and shows them the reason in chat.

`main.points` is reset at the start of every game. In `main:api/end_game`,
`main:superstate/4/macro_bank_points` normalizes it into `main.stars` (the best
player gets 1000 ⭐ in game 1, 1125, 1250, 1500, 1750, and 2000 in games 6 and 7,
from `main:util/get_multiplier`, which the vote tooltips also show) with `math:normalize`, and copies both into
`main.points.<namespace>` and `main.stars.<namespace>` for good. Only players
online at that moment are converted. The outro always opens with a "Final scores"
slide (`numberformat` 4, 💎 → ⭐) before the game's own slides. Minigames should not write to any of these objectives.

---

## MAIN's Number Providers

MAIN registers integer number providers in `data/main/context_int_provider/` for formatting tick counts. Evaluate them with `/compute`.

**Input:** put the tick count in `#ticks main.temp`, then compute whichever parts you need in the same tick.

| Provider | Result | Rounding |
|---|---|---|
| `main:time/total_sec` | total seconds (no modulo 60) | rounds **up**, for countdowns |
| `main:time/min` | `MM` part | rounds **up** |
| `main:time/sec` | `SS` part (0–59) | rounds **up** |
| `main:time/sec_tens` | tens digit of `SS` (0–5) | rounds **up** |
| `main:time/sec_ones` | ones digit of `SS` (0–9) | rounds **up** |
| `main:time/exact/total_sec` | total seconds (no modulo 60) | rounds **down**, for stopwatches/lap times |
| `main:time/exact/min` | `MM` part | rounds **down** |
| `main:time/exact/sec` | `SS` part (0–59) | rounds **down** |
| `main:time/exact/sec_tens` | tens digit of `SS` (0–5) | rounds **down** |
| `main:time/exact/sec_ones` | ones digit of `SS` (0–9) | rounds **down** |
| `main:time/exact/hundredths` | fraction of a second in hundredths (0–95, steps of 5) | exact |
| `main:time/exact/hundredths_tens` | tens digit of `hundredths` (0–9) | exact |
| `main:time/exact/hundredths_ones` | ones digit of `hundredths` (0 or 5) | exact |

Displaying the tens and ones digits as two separate score components gives a zero-padded `MM:SS` without branching on `matches ..9`:

```mcfunction
scoreboard players operation #ticks main.temp = ?gametimer gamename.timer
execute store result score #min gamename.temp run compute default integer main:time/min
execute store result score #sec_tens gamename.temp run compute default integer main:time/sec_tens
execute store result score #sec_ones gamename.temp run compute default integer main:time/sec_ones
bossbar set gamename:timer name [{score:{name:"#min",objective:"gamename.temp"},color:"green"},":",{score:{name:"#sec_tens",objective:"gamename.temp"}},{score:{name:"#sec_ones",objective:"gamename.temp"}}]
```

> `hundredths` itself is **not** zero-padded (5 means `.05`). Display `hundredths_tens` and `hundredths_ones` instead.

---

## Core Design Patterns

### 1. Fake Players for Global Variables

Use `?` prefix for long-lived minigame state, `#` prefix for constants and temporaries (mirroring MAIN's conventions).

```mcfunction
# Set a minigame-scoped global variable
scoreboard players set ?gametimer gamename.timer 0

# Arithmetic using MAIN's constants (no need to declare your own)
scoreboard players add ?gametimer gamename.timer 1
scoreboard players operation ?gametimer gamename.timer %= #20 main.const
```

### 2. Scoreboard Objectives for Player State

Create one scoreboard objective per piece of per-player data. Declare them all in `_load.mcfunction`.

```mcfunction
# In _load.mcfunction
scoreboard objectives add gamename.alive dummy "Alive"
scoreboard objectives add gamename.stats.kills dummy "Kills"

# During the game
scoreboard players set @s gamename.alive 1
execute as @a[scores={gamename.alive=0}] run function gamename:on_eliminated
```

### 3. Entity Tags for Roles/States

Use `/tag` to mark entities with boolean flags. Tags are faster to query than scoreboard values for simple yes/no conditions.

```mcfunction
# Tag players at game start
tag @a add gamename.playing

# Query tagged entities
execute as @a[tag=gamename.playing] at @s run function gamename:player_tick

# Remove a tag
tag @s remove gamename.playing
```

Naming convention: `namespace.tag_name` (dot-separated namespace prefix avoids collisions).

### 4. Marker Entities for Positions

Use `marker` entities to store world positions — spawn points, zone boundaries, map anchors.

```mcfunction
# Spawn a marker at a fixed position
summon minecraft:marker 0 64 0 {Tags:["gamename.spawn_red"]}

# Teleport a player to the marker
execute at @e[type=minecraft:marker,tag=gamename.spawn_red,limit=1] run tp @s ~ ~ ~

# Clean up on game end (do this before calling main:api/end_game)
kill @e[type=minecraft:marker,tag=gamename.spawn_red]
```

### 5. Tick Throttling / Timers

Most game logic does not need to run every tick. Use a scoreboard counter to throttle to once per second.

```mcfunction
# In on/gametick.mcfunction

scoreboard players add ?gametimer gamename.timer 1

# Logic that runs every 20 ticks (once per second)
execute if score ?gametimer gamename.timer matches 20 run function gamename:on_second
execute if score ?gametimer gamename.timer matches 20 run scoreboard players set ?gametimer gamename.timer 0
```

### 6. Conditional Function Dispatch

`execute if/unless` combined with `run function` is the primary branching mechanism.

```mcfunction
# Run a function only if multiple conditions are true
execute as @a if score @s gamename.alive matches 1 if entity @s[gamemode=adventure] run function gamename:player_tick_alive

# Early exit guard using return
execute unless score ?superstate main.state matches 3 run return 0
```

### 7. Recursive / Loop-until Pattern

mcfunction has no native loops. Simulate a bounded loop by having a function call itself conditionally.

```mcfunction
# Precondition: #i gamename.timer is set to the iteration count
setblock ~ ~ ~ minecraft:gold_block
scoreboard players remove #i gamename.timer 1
tp @s ~1 ~ ~
execute if score #i gamename.timer matches 1.. run function gamename:util/fill_row
```

> **Warning:** Recursive functions consume the command chain limit. Always ensure termination. For long operations, spread work across multiple ticks.

### 8. Storage and NBT Data

Use `data storage` for complex data structures that don't fit in scoreboards.

```mcfunction
# Write to storage
data modify storage gamename:data phase set value "racing"

# Read from storage into a scoreboard
execute store result score ?count gamename.state run data get storage gamename:data player_count
```

### 9. Advancement Triggers

Use advancements to detect events that are hard to poll with commands. The reward function executes with the triggering player as `@s`.

```json
// data/gamename/advancement/player_kill.json
{
  "criteria": {
    "kill": {
      "trigger": "minecraft:player_killed_entity",
      "conditions": {
        "entity": {
          "type": "minecraft:entity_properties",
          "entity": "this",
          "predicate": { "minecraft:entity_type": "minecraft:player" }
        }
      }
    }
  },
  "rewards": {
    "function": "gamename:events/on_player_kill"
  }
}
```

#### How grant and revoke work

- A player **triggers an advancement automatically** the moment its criteria are satisfied.
- A player who **already has** an advancement will **not** trigger it again.
- `advancement revoke` removes it, making them eligible to trigger it again.

#### Pattern A — Repeatable trigger

Revoke at the top of the reward function so the player can trigger it again immediately:

```mcfunction
# data/gamename/function/events/on_player_kill.mcfunction
advancement revoke @s only gamename:player_kill
scoreboard players add @s gamename.stats.kills 1
```

#### Pattern B — Gated trigger (only active during game)

Let it fire freely but guard with a state check. Arm it in `on/gamestart`:

```mcfunction
# In on/gamestart.mcfunction
advancement revoke @a only gamename:player_kill

# In events/on_player_kill.mcfunction
advancement revoke @s only gamename:player_kill
# Guard: only count if in superstate 3
execute unless score ?superstate main.state matches 3 run return 0
scoreboard players add @s gamename.stats.kills 1
```

#### Pattern C — One-shot trigger (fires exactly once per game)

Revoke at game start; do NOT revoke inside the reward function:

```mcfunction
# In on/gamestart.mcfunction
advancement revoke @a only gamename:first_blood

# In events/on_first_blood.mcfunction — do NOT revoke here
tellraw @a [{"selector":"@s"},{"text":" drew first blood!","color":"dark_red","bold":true}]
```

---

## Minigame Scaffold Template

Use this as the starting skeleton for any new minigame. Replace every occurrence of `gamename` with your namespace.

```
gamename/
  pack.mcmeta
  data/
    minecraft/
      tags/
        function/
          load.json             # { "values": ["gamename:_load"] }
                                # NO tick.json — MAIN handles ticking
    gamename/
      advancement/              # (optional) advancement trigger JSON files
      function/
        _load.mcfunction        # Scoreboard init + intro/outro config
        events/                 # (optional) advancement reward functions
        state/                  # (optional) internal phase state machine
          ready/
            enter.mcfunction
            tick.mcfunction
          play/
            enter.mcfunction
            tick.mcfunction
          break/
            enter.mcfunction
            tick.mcfunction
        on/
          gamestart.mcfunction  # Called once on superstate → 3
          gametick.mcfunction   # Called every tick during superstate 3
          introstart.mcfunction # Called once on superstate → 2
          player/
            death.mcfunction    # Called on player death
            latejoin.mcfunction # Called for players who join mid-game
            rejoin.mcfunction   # Called on any player reconnect
```

> The `on/` directory structure is **fixed**. MAIN's macro functions call these paths directly. Do not reorganize them.

---

## Conventions and Best Practices

### Naming
- All filenames and identifiers: `lower_snake_case`.
- Scoreboard objectives: `namespace.objective` (max 16 chars — stay concise).
- Entity tags: `namespace.tag_name`.
- Fake players (long-lived): `?descriptive_name` (mirrors MAIN's convention).
- Fake players (temporaries/constants): `#descriptive_name`.
- Function paths mirror their role within the `on/` and any other subdirectories you add.

### Comments

Comment every function file with a header block:

```mcfunction
# ============================================================
# gamename:on/player/death
# Called by: main:private/call/death
# Executor:  Player who died
# Preconditions: superstate == 3
# ============================================================

gamemode spectator @s
tag @s remove gamename.playing
tellraw @a [{"selector":"@s"},{"text":" has been eliminated!","color":"red"}]
```

### Idempotency

Scoreboard objectives persist across reloads. `scoreboard objectives add` is safe to call multiple times — Minecraft silently ignores it if the objective already exists.

### Cleanup

MAIN does **not** unload your datapack: every pack stays loaded for the whole event. Clean up markers and any persistent entities in your end-game logic (before calling `main:api/end_game`) so the world stays tidy between games.

`main:api/end_game` itself already resets gamerules, removes all non-admins from their vanilla teams (`team leave`), clears their inventories and moves spawnpoints back to the lobby.

```mcfunction
# Clean up before handing control back to MAIN
kill @e[type=minecraft:marker,tag=gamename.marker]
function main:api/end_game
```

### Avoid
- Do **not** register `tick.json` in your minigame pack — MAIN calls `gamename:on/gametick` directly.
- Do **not** modify `main.state`, `main.time`, `main.const`, `main.id`, or `main.iwashere` scoreboards — these are owned by MAIN.
- Do **not** use `/reload` inside a function — it breaks the current execution context.
- Do **not** use `@e` without type or tag filters on a busy server.
- Do **not** store display logic (titles, sounds) in `on/gametick` without throttling.
- Do **not** hard-code absolute coordinates unless the minigame map requires it; use relative (`~ ~ ~`) or `execute at` positioning wherever possible.
- Do **not** exceed the command chain limit (65,536) in a single tick.
- Do **not** use multiple consecutive spaces anywhere in a command.
- Do **not** use `advancement grant` to "arm" a trigger — use `advancement revoke` at game start.

---

## Debugging Tips

- Use `/datapack list` to verify the pack is loaded.
- Use `/reload` to apply changes to functions, tags, loot tables, and advancements without restarting.
- Use `/function gamename:_load` to manually re-run initialisation.
- Use `scoreboard players list` and `scoreboard players get <name> <obj>` to inspect scores.
- To inspect storage: `data get storage main:intro` or `data get storage main:outro`.
- To see the vote state: `data get storage main:game display[-1]` (current game), `data get storage main:game pool` (not played yet), `scoreboard players get ?vote_open main.state`.
- To manually trigger a callback for testing: `function gamename:on/gamestart`
- Errors appear in the server log (`latest.log`) — check for `[ERROR]` lines referencing your namespace.
- Use `say` or `tellraw @a` liberally during development; remove before shipping.
- The VSCode extension **"Data-pack Helper Plus"** (id: `SPGoding.datapack-helper-plus`) provides syntax highlighting, validation, and autocomplete for `.mcfunction` and pack JSON files.