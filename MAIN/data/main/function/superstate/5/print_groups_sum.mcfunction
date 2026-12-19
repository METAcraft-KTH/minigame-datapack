# ============================================================
# Called by: main:superstate/5/announce_winner (scheduled, 10s later)
# Executor:  Server
#
# Prints every group ranked by the plain sum of its members'
# total ⭐ (online members only).
# ============================================================

function main:superstate/5/summon_groups
scoreboard players set @e[type=marker,tag=main.rank.group] main.temp.stat 0
execute as @a[tag=group.kth.notdata] run scoreboard players operation @e[type=marker,tag=main.rank.g1,limit=1] main.temp.stat += @s main.stars.total
execute as @a[tag=group.kth.data] run scoreboard players operation @e[type=marker,tag=main.rank.g2,limit=1] main.temp.stat += @s main.stars.total
execute as @a[tag=group.ltu] run scoreboard players operation @e[type=marker,tag=main.rank.g3,limit=1] main.temp.stat += @s main.stars.total
execute as @a[tag=group.lth] run scoreboard players operation @e[type=marker,tag=main.rank.g4,limit=1] main.temp.stat += @s main.stars.total
execute as @a[tag=group.others] run scoreboard players operation @e[type=marker,tag=main.rank.g5,limit=1] main.temp.stat += @s main.stars.total

execute as @a at @s run playsound entity.item.pickup master @s ~ ~ ~ .6 1 1
tellraw @a {text:"——————————————————————————————",color:"#E83D84",strikethrough:true}
tellraw @a {text:"Final standings: groups (sum)",color:"yellow",bold:true}
tellraw @a ""
function main:superstate/5/rank/start
tellraw @a {text:"——————————————————————————————",color:"#E83D84",strikethrough:true}
kill @e[type=marker,tag=main.rank.group]

schedule function main:superstate/5/print_groups_kattis 10s replace
