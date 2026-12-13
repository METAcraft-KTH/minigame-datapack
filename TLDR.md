# TLDR: how the event runs

The short, human version of [CLAUDE.md](CLAUDE.md). Paths are relative to `MAIN/data/main/function/` unless they say otherwise.

## The big picture

- **MAIN** (`main` namespace) runs the whole event. It is the only pack with a `tick.json`.
- **Minigame packs** (the 9 games in `main:game all`: `tnttag`, `tgttos`, `spleef`, `exact`, `bingo`, `craft`, `mingle`, `qq`, `sg`) only implement the callbacks in `<ns>:on/...`, and set up their intro and outro data in `_load`.
- The event is a **6-game free-for-all**. Players earn 💎 points individually with `main:api/give_points`.
- Every player is also in a **group** for a separate group leaderboard: `group.kth.notdata`, `group.kth.data`, `group.ltu`, `group.lth` or `group.others`. Groups are tags, not vanilla teams, so minigames can use `/team` freely.
- **All packs are loaded the whole time.** [change_datapack](MAIN/data/main/function/superstate/4/change_datapack.mcfunction) is still an empty TODO.

Two scores drive everything:

| Score | Meaning |
|---|---|
| `?superstate main.state` | Which phase the event is in (0–5, see below) |
| `?minigame_id main.state` | Round number (1–6) |

**The game list** is `storage main:game all`, set in [_load.mcfunction](MAIN/data/main/function/_load.mcfunction). Each entry is `{id, slot, namespace, gamename, color, name, lore}`. Players vote on the next game in the lobby ([VOTING.md](VOTING.md)). The winner moves from `main:game pool` (not played yet) to the end of `main:game display` (played so far), so the current game is always `display[-1]`. Every call into a minigame goes through it:

```mcfunction
function main:<...>/macro_<x> with storage main:game display[-1]
```

The `macro_<x>` function then runs `function $(namespace):on/<x>`.

## Every tick ([_tick](MAIN/data/main/function/_tick.mcfunction))

1. Gives new players a unique `main.id` ([private/first_join](MAIN/data/main/function/private/first_join.mcfunction)).
2. **Only in superstate 3**, it forwards player events to the current game:
   - death → `<ns>:on/player/death`. The killer has the `on.attacker` tag while this runs.
   - reconnect → `<ns>:on/player/rejoin`
   - no `main.iwashere` score yet → `<ns>:on/player/latejoin`, which then sets `main.iwashere 1`
3. Runs the current superstate's tick function.

## The event, step by step

### 0: Kickoff ([superstate/0/tick](MAIN/data/main/function/superstate/0/tick.mcfunction))
- Lobby at `0 64 50000`. Players can't fall out or die, and they get the group selector item ([team/tick](MAIN/data/main/function/team/tick.mcfunction)).
- The actionbar shows the legacy Data–IT series score (see Gotchas).
- Once `?launch_wait_for_player_count` (15) non-admin players are online, it calls [go_to_state_1](MAIN/data/main/function/superstate/0/go_to_state_1.mcfunction). That sets round 1 and a 12-minute countdown (`?before_first_minigame_wait_time`), resets `pool` and `display`, and opens the vote.

### 1: Intermission / lobby ([superstate/1/tick](MAIN/data/main/function/superstate/1/tick.mcfunction))
- `?supertimer` counts **down**, and the bossbar shows `MM:SS until the next game`.
- Same lobby behaviour as state 0: group selector, actionbar, no dying.
- **Game vote** ([vote/](MAIN/data/main/function/vote/), see [VOTING.md](VOTING.md)): players click a game in a 3×3 grid in their inventory. At 200 ticks left, [vote/close](MAIN/data/main/function/vote/close.mcfunction) shows the vote counts and appends the winner to `display`.
- At 20 ticks left, a fullscreen title wipe starts. At 0 it calls [go_to_state_2](MAIN/data/main/function/superstate/1/go_to_state_2.mcfunction), which:
  - locks groups. Players who never picked go to Others ([team/lock](MAIN/data/main/function/team/lock.mcfunction)).
  - puts everyone in spectator and hides the bossbar.
  - closes the vote if it is still open (fallback).
  - runs [macro_get_intro](MAIN/data/main/function/superstate/1/macro_get_intro.mcfunction) with `display[-1]`. It copies `gamename`, `namespace` and the game's `main:intro <ns>.*` into `main:temp`, then summons the camera at `camera_starting_coords`.

### 2: Intro cutscene ([superstate/2/tick](MAIN/data/main/function/superstate/2/tick.mcfunction))
`?supertimer` counts **up** from 0.

| Tick | What happens |
|---|---|
| 5 | `<ns>:on/introstart` runs ([macro_intro](MAIN/data/main/function/superstate/2/macro_intro.mcfunction)) |
| every 10 | The camera moves 0.5 blocks south (1 block/s). Everyone is forced to spectate it. |
| 80 | Subtitle types out `GAME <round>` |
| 120 | Title types out the game name, 2 ticks per letter |
| 180 + 2×letters | "How to play (read chat)" message |
| +80, then every 200 | One how-to-play slide (6 lines) per 10 s ([show_next_slide](MAIN/data/main/function/superstate/2/show_next_slide.mcfunction)) |
| when out of slides | [go_to_state_3](MAIN/data/main/function/superstate/2/go_to_state_3.mcfunction) |

`go_to_state_3` kills the camera, sets non-admins to adventure, and teleports everyone to `player_starting_coords`, which also becomes their spawnpoint. It then calls `<ns>:on/gamestart`.

### 3: In game
- MAIN calls `<ns>:on/gametick` every tick and does nothing else. The minigame is in charge.
- The minigame gives out points with `main:api/give_points` as it goes, and ends the game with [main:api/end_game](MAIN/data/main/function/api/end_game.mcfunction).
- `end_game` resets gamerules, removes non-admins from their vanilla teams (groups are kept), clears inventories, moves spawnpoints back to the lobby, shows "GAME!", and goes to state 4.

### 4: Outro ([superstate/4/tick](MAIN/data/main/function/superstate/4/tick.mcfunction))
`?supertimer` counts **up** from 0, and everyone is forced into spectator.

| Tick | What happens |
|---|---|
| 100 | Loads `main:outro <ns>.stats` with `display[-1]` ([macro_get_outro](MAIN/data/main/function/superstate/4/macro_get_outro.mcfunction)), then jumps the timer to 401 |
| 401 | Shows one leaderboard slide (top 5 plus your own score), then sets the timer back 200 ticks. This repeats once per slide ([show_next_slide](MAIN/data/main/function/superstate/4/show_next_slide.mcfunction), [slide/](MAIN/data/main/function/superstate/4/slide/)) |
| 402 | "Well played!" and the series standings |
| 540 | Fullscreen title wipe |
| 601 | `change_datapack`, which is currently empty |
| 602 | Teleports everyone to the lobby in adventure mode. Round 6 → state 5, otherwise [go_to_state_1](MAIN/data/main/function/superstate/4/go_to_state_1.mcfunction): round +1, a 2-minute countdown (`?intermission_length`), gamerules reset, and the vote opens. |

### 5: Event end
- [go_to_state_5](MAIN/data/main/function/superstate/4/go_to_state_5.mcfunction) schedules [announce_winner](MAIN/data/main/function/superstate/5/announce_winner.mcfunction) 2 s later: "Data WINS", "IT WINS" or "DRAW".
- Nothing ticks after that.

## What a minigame pack provides

```
<ns>/data/<ns>/function/
  _load.mcfunction     objectives + main:intro <ns>.{camera_starting_coords, player_starting_coords, howtoplay}
                       + main:outro <ns>.stats (leaderboard slides)
  on/introstart        once, 5 ticks into the intro: set up the map
  on/gamestart         once, after players are teleported in
  on/gametick          every tick in state 3; ends with main:api/end_game
  on/player/death      executor = the dead player; killer = @a[tag=on.attacker]
  on/player/rejoin     executor = player who reconnected (includes first-time joiners)
  on/player/latejoin   executor = player without main.iwashere (see the gotcha below)
```

## Helpers games can use

- **Time formatting:** put ticks in `#ticks main.temp`, then run `compute default integer main:time/<min|sec|sec_tens|sec_ones|total_sec>`. These round up. For values that round down, use `main:time/exact/...`.
- **Integer constants:** `#-1 … #200 main.const`.
- `main:util/reset_gamerules` resets to the event's baseline, not vanilla. `main:util/reset_player` resets a player.
- **Points:** `function main:api/give_points {points:20,reason:"Survived round"}` as the player. It calls `score:add_points`, which is in a separate pack that is not in this repo.
- **Groups:** `@a[tag=group.<name>]`, e.g. `@a[tag=group.kth.data]`. Read them, but don't add or remove the tags.
- **Group math** ([math/](math/README.md)): `math:combined_score` combines a group's scores with the Kattis formula, and `math:normalize` scales scores so the best player gets a fixed target.

## Admin

- `admin:reset_the_entire_fucking_event_nuke_everything` does what it says.

## Gotchas

- **`main.iwashere` is never cleared.** It isn't set at game start either. `latejoin` fires the first time a player is online in state 3, which for game 1 is everyone, and then never again for the rest of the event. Games handle this themselves; see `exact`.
- **The group leaderboard isn't wired into MAIN yet.** Until it is, the lobby actionbar, the standings at outro tick 402 and `announce_winner` still show the legacy series (`?wins_data` / `?wins_it`). No FFA game moves that score, so they show 0–0 and end on "DRAW".
- **`exact` is still the team-elimination version** from the team-VS event. It treats `main.team` 1 and 2 as Data and IT, which are now KTH (not Data) and KTH Data, and it calls `end_game_data` / `end_game_it`. The last FFA version is in git at `020fba2`.
- **[private/call/rejoin](MAIN/data/main/function/private/call/rejoin.mcfunction) calls `spleefmusic:sans/stop` unless the current game is spleef.** This is on purpose.
- **`bingo`, `craft` and `sg` have no pack yet**, and `tgttos` and `exact` are still the team-VS versions in `.TEAM_VS_MINIGAMES/`. If a game without a pack wins the vote, its intro has no config and its `on/` calls fail.
