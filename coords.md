# Map coordinates

Which parts of the world each game uses, taken from the absolute coordinates in
the packs (overworld). Maps are laid out on a 10000-block grid: X picks the
column, Z is `50000` or `60000`. Pick a free cell for a new game.

Camera and player coords come from `main:intro <namespace>` in each `_load`.
Other coords are the ones hardcoded in the game's functions (fills, clones,
teleports, respawn points). Blocks a game only builds by hand in the world
aren't listed here.

## Grid overview

| X \ Z | 50000 | 60000 |
|---|---|---|
| 0 | MAIN lobby | — |
| 10000 | *template default* | — |
| 20000 | UHC Done Quick | TNT Tag, TGTTOS ⚠️ |
| 30000 | Everything Spleef | Turf Wars, *walls (legacy)* |
| 40000 | Mandatory Mingle | — |
| 50000 | Exactly As Told | — |
| 60000 | One in the Quiver | — |

⚠️ TNT Tag and TGTTOS share the X/Z footprint around `19960..20030 / 59990..60100`.
TNT Tag stays at y ≤ 37 and TGTTOS at y ≈ 63, so they may be stacked. Check
in the world before you build there.

## MAIN (lobby)

| What | Coords |
|---|---|
| Lobby spawn / world spawn | `0 64 50000` |
| Lobby spawnpoint in superstate 1, outro end tp | `0 100 50000` |
| Return to lobby tp | `0 65 50000` |
| Lobby leash (superstates 0 and 1) | non-admins further than 5000 blocks from `0 0 50000`, or below y=0, go back to `0 64 50000` |

## Games in the vote

| Game | Namespace | Pack | Camera | Player start | Other coords used |
|---|---|---|---|---|---|
| TNT Tag | `tnttag` | [tnttag/](tnttag/) | `19958 26 60073` | `19958 26 60073` | x `19956..19986`, y `-33..37`, z `59577..60073` (several levels stacked downwards) |
| TGTTOS | `tgttos` | [.TEAM_VS_MINIGAMES/tgttos/](.TEAM_VS_MINIGAMES/tgttos/) (legacy pack, no FFA version yet) | `20000 88 59945 0 22` | `20025 64 60000 0 0` | x `19970..20030`, y `63..64`, z `59995..60100` |
| Everything Spleef | `spleef` | [spleef-tag/](spleef-tag/) | `30024 32 49960` | `30024 50 50024` | arena `30000 10 50000` → `30047 42 50047` (placed and destroyed by `utility/map/`) |
| Exactly As Told | `exact` | [exact/](exact/) | `50000 105 49960` | `50000 100 50000` | platform `49993..50007` (y 99–100), area `49981..50019` (y 98–126), `50000 -10 50050` |
| Bingo Done Quick | `bingo` | — no pack yet | | | |
| First We Mine, Then We Craft | `craft` | — no pack yet | | | |
| Mandatory Mingle | `mingle` | [mingle/](mingle/) | `40000 74 49970` | `40000 64 50000` | respawn `40000 64 50000` |
| One in the Quiver | `qq` | [one-in-the-quiver/](one-in-the-quiver/) | `59942 111 49947` | `59937 100 50024` | — |
| Campus Survival Games | `sg` | — no pack yet | | | |

## Packs not in the vote

| Game | Namespace | Pack | Camera | Player start | Other coords used |
|---|---|---|---|---|---|
| UHC Done Quick | `uhc` | [uhc_done_quick/](uhc_done_quick/) | `20000 100 50000` | `20000 64 50000` | arenas are found through `uhc.arena.battlebus` markers placed in the world, 512-block world border around each |
| Turf Wars | `tf` | [turfwars/](turfwars/) | `31000 67 59970` | `31000 65 59994` | `31000 64 59969`, team spawns `31075 72 59995` and `30924 72 59995` |
| Template | `gamename` | [minigame-template/](minigame-template/) | `10000 100 50000` | `10000 64 50000` | — |

### Legacy team-VS packs ([.TEAM_VS_MINIGAMES/](.TEAM_VS_MINIGAMES/))

| Game | Camera | Player start |
|---|---|---|
| walls | `30000 100 59850 0 25` | `29880 64 60000 -90 0` |
| fireball | `0 149 -50 0 25` | `0 129 30 180 0` |
| splat | `0 100 50000` (same as the lobby) | `-48 63 50070 0 0` |
| exact (old copy) | `50000 105 49960` | `50000 100 50000` |
