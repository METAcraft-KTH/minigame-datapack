# Mingle Minigame Datapack

This minigame follows the MAIN callback architecture and registers only a load tag.

## Round Flow

1. `pregame` for 20 seconds.
2. `ingame_run` for 30 seconds.
3. `ingame_wait` for 10 seconds.

The game loops `ingame_run -> ingame_wait` until round 15 resolves, then calls `main:api/end_game`.

## Core Mechanic

At the start of each `ingame_run` round, the game rolls a target group size and
enables 8 to 15 random control points. Players must stand in an enabled control
point with exactly the target group size when the round ends.

Control points are `marker` entities tagged `mingle.cp`. A disabled one is also
tagged `mingle.cp.disabled`.

- **Enabled:** the block under the marker is a beacon.
- **Disabled:** the block under the marker is bedrock (no beam).
- Every control point is disabled at intro start and at round end
  (`mingle:cp/disable_all`). Round start enables a random subset
  (`mingle:cp/enable_random`).

The capture area is the 7x5x7 box (5 tall) whose bottom center is the marker, outlined
with particles while it's enabled. A player counts as inside if their hitbox
overlaps the box. Wool is removed from the 1-block column above each marker, up
to build limit, so the beacon beam stays visible.

Players get wool, shears and a wooden sword each round. A player who dies is a
spectator until the next round starts, and gets +5💎. Round start revives
everyone at the map center with full health.

## Required Map Setup

Put a beacon pyramid under each control point. Stand on top of the block that
should become the beacon/bedrock and run:

```mcfunction
execute align xyz positioned ~0.5 ~ ~0.5 run summon minecraft:marker ~ ~ ~ {Tags:["mingle.cp","mingle.cp.disabled"]}
```

The beacon needs open sky above it, so don't put the marker under a roof.
