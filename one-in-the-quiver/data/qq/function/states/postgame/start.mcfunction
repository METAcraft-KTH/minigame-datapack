# This function is called when the playable part of the minigame ends.
scoreboard players set ?state qq.game 3

# new state, reset per-player in-state marker
scoreboard players reset * qq.in_state
scoreboard players set @a[tag=!admin] qq.in_state 1

# initialize timer
execute store result bossbar qq:timer max run scoreboard players get time.postgame qq.config
scoreboard players set ?timer qq.game 0

# pvp off
team modify qq.players friendlyFire false

# clear effects
effect clear @a[tag=!admin] speed
effect clear @a[tag=!admin] weakness
effect clear @a[tag=!admin] invisibility

# everyone spectates until the next mode starts (pregame/start sets adventure again)
gamemode spectator @a[tag=!admin]