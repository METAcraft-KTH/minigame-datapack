# ============================================================
# Called by: main:private/call/gamestart (once)
# Executor:  Server
#
# Runs ONCE: on the tick when superstate changes to 3,
# and the control is fully handed over to this
# minigame datapack.
#
# ============================================================


# Reset per-match globals
scoreboard players set ?phase tnttag.state 0
scoreboard players set ?phase_timer tnttag.timer 0

# reset per-player state (* also clears players who are offline right now)
kill @e[type=marker,tag=tnttag.pending]
scoreboard players reset * tnttag.respawn
scoreboard players reset * tnttag.fuse
scoreboard players reset * tnttag.moved
scoreboard players set @a tnttag.fuse 200
scoreboard players set @a tnttag.moved 0

# reset advancements
advancement revoke @a only tnttag:punch

# Enter 15s pre-round ready state
function tnttag:state/pregame/enter
