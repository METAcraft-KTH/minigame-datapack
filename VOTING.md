# Players vote on the next game

**Status:** implemented in [MAIN/data/main/function/vote/](MAIN/data/main/function/vote/). Not tested in game yet.

## Goal

During superstate 1, players vote for the next game from the games that haven't been played yet. They vote by clicking a game in their own inventory. **The vote closes 10 seconds before the intro.** The winner is announced and then played.

There are 9 games and 6 rounds, so the first vote has 9 options and the last one has 4.

## Key finding: build the game list as you go

`main:game display[N]` is only read for the **current** round N, and only from the hand-off from state 1 to state 2 until the end of state 4. Nothing reads ahead or counts the list. Intro and outro configs are keyed by namespace, and every pack is loaded the whole time.

So the vote can just **append the winner to `display`** before each intro. `display[0]` is the `{}` placeholder and rounds run in order, so the appended entry always lands at `display[?minigame_id]`. All the existing six-line dispatch blocks keep working unchanged.

`display` also becomes a real history: the games played so far, in order. Nothing reads past entries today, but keep it that way for a future "your stats from past games" feature.

## Decision: timer check, not a new superstate

We close the vote with `execute if score ?supertimer main.time matches 200 run function main:vote/close` in [superstate/1/tick](MAIN/data/main/function/superstate/1/tick.mcfunction).

A separate superstate for "vote closed" would mean:
- a new `_tick` branch,
- duplicating all the lobby behaviour (team tick, actionbar, no dying, bossbar),
- keeping the countdown going across the change of state.

All of that is to stand still for 10 seconds. A timer check is one line.

`close` is made **idempotent** with an `?vote_open main.state` flag. [go_to_state_2](MAIN/data/main/function/superstate/1/go_to_state_2.mcfunction) also calls it as a fallback. The lobby countdown always starts well above 200 (2400 or 14400), so the fallback only runs if an admin sets `?supertimer` below 200 by hand. Without it, the intro would read a `display[N]` that doesn't exist.

## Data

| Where | What |
|---|---|
| `main:game all` | The full game list, written by `_load` on every reload, so edits take effect. One entry per game (see below). |
| `main:game pool` | Games still available to vote for. Copied from `all` when the event starts. |
| `main:game display` | Games played so far, in order. Starts as `[{}]` and gets one entry appended per vote. |
| `main.vote` (dummy) | Each player's vote: the `id` of a pool entry. Set by MAIN only, so it can never hold an id outside the pool. |
| `?vote_open main.state` | 1 while voting is open |

`pool` and `display` are only reset in [superstate/0/go_to_state_1](MAIN/data/main/function/superstate/0/go_to_state_1.mcfunction) (event start), **never in `_load`**. That way a `/reload` in the middle of the event doesn't lose the played order. Today's `data merge ... display` in `_load` would lose it.

### An entry in `all`

```mcfunction
{id:1,slot:3,namespace:"tnttag",gamename:"TNT Tag",color:"red",\
 name:{text:"TNT Tag",color:"red",italic:false,bold:true},\
 lore:[\
  [{text:"Category: ",color:"gray",italic:false},{text:"Movement",color:"white"}],\
  [{text:"Format: ",color:"gray",italic:false},{text:"Solo FFA",color:"white"}],\
  "",\
  {text:"- Super intense hot potato",color:"white",italic:false},\
  ...\
 ]}
```

- `id`, `namespace` and `gamename` are what `display` entries already have, so every existing macro keeps working.
- `slot` is the game's fixed place in the grid (see below). A game keeps its slot for the whole event.
- `color` is a dye color. The game's icon is `$(color)_dye` (the dyes have new textures), and its glass pane is `$(color)_stained_glass_pane`.
- `name` and `lore` are built as the item's name and lore once, in `_load`, so rendering is a plain macro substitution.

## UI: a 3×3 grid in the player's inventory

The 27 main inventory slots (`inventory.0` to `inventory.26`, 3 rows of 9) are split into three 3×3 blocks:

```
inventory.0  1  2 |  3  4  5 |  6  7  8
          9 10 11 | 12 13 14 | 15 16 17
         18 19 20 | 21 22 23 | 24 25 26
      glass panes | games    | glass panes
```

- The **center** block holds the games, one row per category:

  | | col 1 | col 2 | col 3 |
  |---|---|---|---|
  | Movement | TNT Tag (3) | TGTTOS (4) | Everything Spleef (5) |
  | Game sense | Exactly As Told (12) | Bingo Done Quick (13) | First We Mine, Then We Craft (14) |
  | PVP | Mandatory Mingle (21) | One in the Quiver (22) | Campus Survival Games (23) |

- The **left and right** blocks are glass panes in the color of the game the player voted for. They're black until the player votes.
- A game that has been **played** is replaced with the same pane as the sides.
- Panes hide their tooltip (`tooltip_display={hide_tooltip:true}`). Games show their name, category, format and in-game description as name and lore.

Item name color and `color` (Minecraft's dye colors don't match the text color names exactly):

| Game | Name color | `color` (dye and pane) |
|---|---|---|
| TNT Tag | `red` | `red` |
| TGTTOS | `gold` | `orange` |
| Everything Spleef | `yellow` | `yellow` |
| Exactly As Told | `green` | `lime` |
| Bingo Done Quick | `dark_aqua` | `cyan` |
| First We Mine, Then We Craft | `aqua` | `light_blue` |
| Mandatory Mingle | `blue` | `blue` |
| One in the Quiver | `dark_purple` | `purple` |
| Campus Survival Games | `light_purple` | `pink` |

Every grid item, pane or game, has `custom_data={main_vote_item:1b}`.

### Detecting a click

There is no "clicked a slot" event, but clicking an item takes it out of its slot. So a game slot that no longer holds a grid item means that game was clicked. This covers a click (item goes to the cursor), shift-click or a number key (hotbar), F (offhand) and Q (drop). All of them count as a vote.

The check is "no grid item" rather than "no item", so a number-key swap with the group selector, which puts the selector in the slot, also counts.

Creative and spectator players are skipped. The creative inventory is handled on the client, so the server can't see clicks there, and admins don't vote.

```mcfunction
# main:vote/tick (as server, while ?vote_open is 1)
#   an intact grid has 27 grid items. Fewer means something moved, or there's no grid yet.
execute as @a[gamemode=!creative,gamemode=!spectator] store result score @s main.temp if items entity @s inventory.* *[custom_data~{main_vote_item:1b}]
execute as @a[gamemode=!creative,gamemode=!spectator,scores={main.temp=..26}] run function main:vote/check
#   dropped grid items would pile up
execute as @e[type=item] if items entity @s contents *[custom_data~{main_vote_item:1b}] run kill @s
```

`check` runs as the player and hardcodes the 9 game slots (they must match `slot` in `all`):

```mcfunction
# main:vote/check
#   1..: only if a grid is there at all. An empty grid (a new player, a rejoin after clear,
#   or the vote just opening) is only drawn, it isn't a vote for all 9 games.
execute if score @s main.temp matches 1.. unless items entity @s inventory.3 *[custom_data~{main_vote_item:1b}] run function main:vote/macro_cast with storage main:game pool[{id:1}]
execute if score @s main.temp matches 1.. unless items entity @s inventory.4 *[custom_data~{main_vote_item:1b}] run function main:vote/macro_cast with storage main:game pool[{id:2}]
execute if score @s main.temp matches 1.. unless items entity @s inventory.5 *[custom_data~{main_vote_item:1b}] run function main:vote/macro_cast with storage main:game pool[{id:3}]
execute if score @s main.temp matches 1.. unless items entity @s inventory.12 *[custom_data~{main_vote_item:1b}] run function main:vote/macro_cast with storage main:game pool[{id:4}]
execute if score @s main.temp matches 1.. unless items entity @s inventory.13 *[custom_data~{main_vote_item:1b}] run function main:vote/macro_cast with storage main:game pool[{id:5}]
execute if score @s main.temp matches 1.. unless items entity @s inventory.14 *[custom_data~{main_vote_item:1b}] run function main:vote/macro_cast with storage main:game pool[{id:6}]
execute if score @s main.temp matches 1.. unless items entity @s inventory.21 *[custom_data~{main_vote_item:1b}] run function main:vote/macro_cast with storage main:game pool[{id:7}]
execute if score @s main.temp matches 1.. unless items entity @s inventory.22 *[custom_data~{main_vote_item:1b}] run function main:vote/macro_cast with storage main:game pool[{id:8}]
execute if score @s main.temp matches 1.. unless items entity @s inventory.23 *[custom_data~{main_vote_item:1b}] run function main:vote/macro_cast with storage main:game pool[{id:9}]

function main:vote/render
```

`macro_cast` runs:

```mcfunction
$scoreboard players set @s main.vote $(id)
$tellraw @s ["",{text:"You voted for ",color:"gray"},$(name)]
```

A played game isn't in `pool`, so `with storage main:game pool[{id:N}]` finds nothing and the call fails. Clicking the pane in its slot is no vote. Neither is clicking a side pane: no game slot is empty, so `check` only redraws.

### Drawing the grid: `main:vote/render`

Run as the player:
1. Remove stray grid items from the hotbar, offhand and cursor (`clear @s *[custom_data~{main_vote_item:1b}]`, plus `item replace entity @s player.cursor with air` if the cursor holds one).
2. Look up the pane color: `black`, or `all[{id:<main.vote>}].color` if they voted.
3. Fill all 27 slots with that pane (27 `item replace` lines in one macro).
4. For each of the 9 ids, put the game's dye in its `slot` (`function main:vote/macro_draw_game with storage main:game pool[{id:N}]`):

```mcfunction
$item replace entity @s inventory.$(slot) with $(color)_dye[item_name=$(name),lore=$(lore),custom_data={main_vote_item:1b}]
```

Played games aren't in `pool`, so their slot keeps the pane from step 3.

`render` only runs when something changed (a click, or an empty grid), not every tick.

### Flow

- **Opening the vote** (in both `go_to_state_1`s): set `?vote_open 1` and announce in chat "Open your inventory (E) to vote". The next `tick` draws everyone's grid.
- **While open** (from `superstate/1/tick`): `vote/tick` as above. Players can change their vote any number of times. The panes change color to show the current vote.
- **Closing the vote** (at 200 ticks left):
  - count the votes of **online** players for each pool entry
  - pick the winner
  - move it from `pool` to `display`
  - announce in chat how many votes each remaining game got, then "Next game: X"
  - remove the grid from everyone and clear the votes

The title in state 2 still types the name out as the big reveal.

The group selector lives in the hotbar and isn't affected. If a player swaps it into the grid, the redraw overwrites it and `team/tick` hands out a new one.

### Picking the winner

Each pool entry is scored `votes × 100 + random 0..99`, and the highest score wins. This one rule covers three cases:
- the most votes wins,
- **ties are broken at random**,
- **no votes at all gives a random game**.

### `main:vote/close`

Returns at once unless `?vote_open` is 1, then sets it to 0. For each of the 9 ids it calls [macro_tally](MAIN/data/main/function/vote/macro_tally.mcfunction) `with storage main:game pool[{id:N}]`, which prints that game's vote count and keeps the best score in `#best_id main.temp`. Played games aren't in the pool, so their call fails and they're skipped. [macro_pick](MAIN/data/main/function/vote/macro_pick.mcfunction) then moves `pool[{id:<best>}]` to the end of `display`. Finally it takes everyone's grid away, resets `main.vote` and announces "Next game: X".

### Players who are offline at close

`close` can only clear the grid from players who are online. Someone who logs off during the vote keeps the grid items and would still have them when they rejoin mid-game. One line in [_tick](MAIN/data/main/function/_tick.mcfunction), next to the existing rejoin detection, clears grid items from every rejoining player. Rejoin detection there only runs in superstate 3 today, so this line has to go outside that check. If the vote is still open, the next `vote/tick` draws the grid again.

## Changes

| File | Change |
|---|---|
| `_load` | `display` → `all` (a plain `set`) with the 9 games and their grid fields, add the `main.vote` dummy objective |
| `superstate/0/go_to_state_1` | `pool` = `all`, `display` = `[{}]`, open the vote |
| `superstate/4/go_to_state_1` | open the vote |
| `superstate/1/tick` | `vote/tick` while open, `vote/close` at 200 |
| `superstate/1/go_to_state_2` | `vote/close` as the first line (fallback) |
| `_tick` | clear grid items from rejoining players, in every superstate |
| new `vote/` | `open`, `tick`, `check`, `render`, `close`, plus macro helpers (`cast`, `get_pane`, `fill_panes`, `draw_game`, `tally`, `pick`) |
| `private/call/rejoin` | the spleef music check reads `main:temp namespace` instead of assuming round 3 |
| `admin:reset_the_entire_fucking_event_nuke_everything` | removes `main.vote` too |

No minigame pack changes.

## `display[-1]` instead of `display[N]`

Each six-line dispatch block is replaced with one line that reads the most recently appended game:

```mcfunction
function main:private/call/macro/gametick with storage main:game display[-1]
```

This touched 8 files (`go_to_state_2`, `superstate/2/tick`, `superstate/4/tick`, and `private/call/{gamestart,gametick,death,rejoin,latejoin}`) and deleted about 40 lines. It behaves the same as today's `display[?minigame_id]`, since each round has exactly one vote before it. `?minigame_id` stays as the round counter (bossbar text for game 1, ending the event after game 6).

## Later

If `change_datapack` is ever implemented, the winner's pack should be enabled in `go_to_state_2`, just before `main:intro` is read. This is because enabling/disabling a datapack will cause a lag spike, which is masked by the full-screen fade-out effect, and we'll let the lag spike take however long it needs.