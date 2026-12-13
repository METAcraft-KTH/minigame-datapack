# Proposal: players vote on the next game

**Status:** proposal, nothing implemented yet.

## Goal

During superstate 1, players vote for the next game from the games that haven't been played yet. **The vote closes 10 seconds before the intro.** The winner is announced and then played.

## Key finding: build the game list as you go

`main:game display[N]` is only read for the **current** round N, and only from the hand-off from state 1 to state 2 until the end of state 4. Nothing reads ahead or counts the list. Intro and outro configs are keyed by namespace, and every pack is loaded the whole time.

So the vote can just **append the winner to `display`** before each intro. `display[0]` is the `{}` placeholder and rounds run in order, so the appended entry always lands at `display[?minigame_id]`. All the existing six-line dispatch blocks keep working unchanged.

## Decision: timer check, not a new superstate

We close the vote with `execute if score ?supertimer main.time matches 200 run function main:vote/close` in [superstate/1/tick](MAIN/data/main/function/superstate/1/tick.mcfunction).

A separate superstate for "vote closed" would mean:
- a new `_tick` branch,
- duplicating all the lobby behaviour (team tick, actionbar, no dying, bossbar),
- keeping the countdown going across the change of state.

All of that is to stand still for 10 seconds. A timer check is one line.

`close` is made **idempotent** with an `?vote_open main.state` flag. [go_to_state_2](MAIN/data/main/function/superstate/1/go_to_state_2.mcfunction) also calls it as a fallback. That covers `admin:start_game_N`, which jumps the timer to 100 and so skips the 200 tick.

## Data

| Where | What |
|---|---|
| `main:game all` | The full game list, written by `_load` on every reload, so edits take effect. It is today's `display` without the `{}` placeholder. |
| `main:game pool` | Games still available to vote for. Copied from `all` when the event starts. |
| `main:game display` | Games played so far, in order. Starts as `[{}]` and gets one entry appended per vote. |
| `main.vote` (trigger) | Each player's vote: the `id` of a pool entry |
| `?vote_open main.state` | 1 while voting is open |

`pool` and `display` are only reset in [superstate/0/go_to_state_1](MAIN/data/main/function/superstate/0/go_to_state_1.mcfunction) (event start), **never in `_load`**. That way a `/reload` in the middle of the event doesn't lose the played order. Today's `data merge ... display` in `_load` would lose it.

## UI: a ballot item that opens a dialog

This is the same pattern as the team selector, so players already know the gesture and it reuses the right-click detection that is already there (`main.used_cos`):

- **Opening the vote** (in both `go_to_state_1`s):
  - set `?vote_open 1`
  - build the dialog's buttons once from `pool`. Each button runs `trigger main.vote set <id>`.
  - announce in chat that voting is open.
- **While open** (from `superstate/1/tick`):
  - hand out the ballot item to anyone who doesn't have one
  - right-click opens the dialog
  - a `main.vote` trigger replies "You voted for X" (or "not an option" if the id isn't in the pool)
  - re-enable the trigger so players can change their vote
- **Closing the vote** (at 200 ticks left):
  - count the votes of **online** players for each pool entry
  - pick the winner
  - move it from `pool` to `display`
  - take the ballots away and clear the votes
  - announce "Next game: X"

The title in state 2 still types the name out as the big reveal.

### Picking the winner

Each pool entry is scored `votes × 100 + random 0..99`, and the highest score wins. This one rule covers three cases:
- the most votes wins,
- **ties are broken at random**,
- **no votes at all gives a random game**.

### Sketch of `main:vote/close`

```mcfunction
execute unless score ?vote_open main.state matches 1 run return 0
scoreboard players set ?vote_open main.state 0

scoreboard players set #best main.temp -1
scoreboard players set #i main.temp 0
execute store result score #n main.temp run data get storage main:game pool
function main:vote/tally_next

execute store result storage main:temp vote.idx int 1 run scoreboard players get #best_i main.temp
function main:vote/macro_pick with storage main:temp vote

clear @a carrot_on_a_stick[custom_data~{main_vote_item:1b}]
scoreboard players reset * main.vote
tellraw @a ["",{text:"Next game: ",color:"gray"},{storage:"main:game",nbt:"display[-1].gamename",color:"gold",bold:true}]
```

`tally_next` loops `#i` over the pool. For each entry it calls a macro that runs:

```mcfunction
$execute store result score #votes main.temp if entity @a[scores={main.vote=$(id)}]
scoreboard players operation #votes main.temp *= #100 main.const
execute store result score #rand main.temp run random value 0..99
scoreboard players operation #votes main.temp += #rand main.temp
execute if score #votes main.temp > #best main.temp run scoreboard players operation #best_i main.temp = #i main.temp
execute if score #votes main.temp > #best main.temp run scoreboard players operation #best main.temp = #votes main.temp
```

`macro_pick` runs:

```mcfunction
$data modify storage main:game display append from storage main:game pool[$(idx)]
$data remove storage main:game pool[$(idx)]
```

Votes for ids that aren't in the pool, for example from a hand-typed `/trigger`, never get counted, so there's nothing to validate there.

## Changes

| File | Change |
|---|---|
| `_load` | `display` → `all` (a plain `set`), add the `main.vote` trigger objective |
| `superstate/0/go_to_state_1` | `pool` = `all`, `display` = `[{}]`, open the vote |
| `superstate/4/go_to_state_1` | open the vote |
| `superstate/1/tick` | `vote/tick` while open, `vote/close` at 200 |
| `superstate/1/go_to_state_2` | `vote/close` as the first line (fallback) |
| new `vote/` | `open`, `tick`, `close`, `tally_next`, plus small macro helpers (add a button, show the dialog, count, pick, confirm) |

No minigame pack changes.

## Optional, recommended: `display[-1]` instead of `display[N]`

Replace each six-line dispatch block with one line that reads the most recently appended game:

```mcfunction
function main:private/call/macro/gametick with storage main:game display[-1]
```

This touches 8 files (`go_to_state_2`, `superstate/2/tick`, `superstate/4/tick`, and `private/call/{gamestart,gametick,death,rejoin,latejoin}`) and **deletes about 40 lines**. After that, `?minigame_id` is only a round counter, so `admin:start_game_N` can never point at a `display[N]` that doesn't exist.

Without this change, an admin skip to round N only works if exactly N−1 votes have already happened.

## Open questions

1. **Which games are in the pool?** If it's exactly the five current games, the vote only decides the order, and round 5 has a single option. The vote could be skipped when `pool` has one entry. Adding older packs (tnttag, mingle, …) gives a real choice, but those games only call `end_game` and never award a series point.
2. **Reveal the winner in chat at the 10-second mark,** or keep it secret until the title in state 2?
3. **Show live vote counts** in the dialog or the bossbar? Left out for now.

If `change_datapack` is ever implemented, the 10-second window is where it would enable the winner's pack. The pack's `_load` has to run before `go_to_state_2` reads `main:intro`.
