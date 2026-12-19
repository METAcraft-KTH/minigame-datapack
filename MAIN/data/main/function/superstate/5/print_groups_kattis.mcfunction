# ============================================================
# Called by: main:superstate/5/print_groups_sum (scheduled, 10s later)
# Executor:  Server
#
# Prints every group ranked by math:combined_score (Kattis's
# formula) of its members' total ⭐, rounded down (online members only).
# ============================================================

function main:superstate/5/summon_groups
execute store result score @e[type=marker,tag=main.rank.g1,limit=1] main.temp.stat run function math:combined_score {selector:"@a[tag=group.kth.notdata]",objective:"main.stars.total"}
execute store result score @e[type=marker,tag=main.rank.g2,limit=1] main.temp.stat run function math:combined_score {selector:"@a[tag=group.kth.data]",objective:"main.stars.total"}
execute store result score @e[type=marker,tag=main.rank.g3,limit=1] main.temp.stat run function math:combined_score {selector:"@a[tag=group.ltu]",objective:"main.stars.total"}
execute store result score @e[type=marker,tag=main.rank.g4,limit=1] main.temp.stat run function math:combined_score {selector:"@a[tag=group.lth]",objective:"main.stars.total"}
execute store result score @e[type=marker,tag=main.rank.g5,limit=1] main.temp.stat run function math:combined_score {selector:"@a[tag=group.others]",objective:"main.stars.total"}

execute as @a at @s run playsound entity.item.pickup master @s ~ ~ ~ .6 1 1
tellraw @a {text:"——————————————————————————————",color:"#E83D84",strikethrough:true}
tellraw @a {text:"Final standings: groups (Kattis score)",color:"yellow",bold:true}
tellraw @a ""
function main:superstate/5/rank/start
tellraw @a {text:"——————————————————————————————",color:"#E83D84",strikethrough:true}
kill @e[type=marker,tag=main.rank.group]
