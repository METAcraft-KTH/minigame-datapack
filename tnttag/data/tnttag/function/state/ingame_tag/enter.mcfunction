# ============================================================
# tnttag:state/ingame_tag/enter
# Called by: state/pregame/exit (once)
#
# Starts the 7-minute free-for-all: queues the starting
# TNTs (1 per 4 players) and diamond blocks (1 per 2 TNTs),
# rounded up. tick hands them out on the next tick.
# ============================================================

title @a clear

execute store result score #n tnttag.temp if entity @a[tag=!admin]
scoreboard players add #n tnttag.temp 3
scoreboard players operation #n tnttag.temp /= #4 main.const
scoreboard players operation #diamonds tnttag.temp = #n tnttag.temp
execute if score #n tnttag.temp matches 1.. run function tnttag:state/ingame_tag/queue_many {item:"tnt"}

scoreboard players operation #n tnttag.temp = #diamonds tnttag.temp
scoreboard players add #n tnttag.temp 1
scoreboard players operation #n tnttag.temp /= #2 main.const
execute if score #n tnttag.temp matches 1.. run function tnttag:state/ingame_tag/queue_many {item:"diamond"}

tellraw @a ["",{text:"\nGO!",color:"gold",bold:true}," The TNT is lit. Don't hold it for too long!"]

bossbar set tnttag:white visible true
bossbar set tnttag:white max 8400

scoreboard players set ?phase_timer tnttag.timer 0
