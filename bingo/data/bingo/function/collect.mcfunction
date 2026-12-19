# ============================================================
# bingo:collect
# Called by: bingo:check
# Executor:  The player who just got a board item for the first time
# Macro args: that cell's entry {id,r,c,item,name,n,label}
#             n = how many players had it before @s
# ============================================================

# --- 💎 FOR THE ITEM ---
# +1 per online player who doesn't have it yet (not counting @s)
$execute store result score #pts bingo.temp if entity @a[tag=bingo.player,tag=!bingo.got_$(id)]
scoreboard players remove #pts bingo.temp 1

# Placement bonus: 50 for 1st, 45 for 2nd, ... 10 for 9th, 0 from 10th on
$scoreboard players set #n bingo.temp $(n)
scoreboard players operation #bonus bingo.temp = #n bingo.temp
scoreboard players operation #bonus bingo.temp *= #5 main.const
execute if score #n bingo.temp matches ..8 run scoreboard players add #pts bingo.temp 50
execute if score #n bingo.temp matches ..8 run scoreboard players operation #pts bingo.temp -= #bonus bingo.temp

$tag @s add bingo.got_$(id)
scoreboard players add @s bingo.stats.items 1
execute if score #n bingo.temp matches 0 run scoreboard players add @s bingo.stats.first 1

execute store result storage bingo:tmp give.points int 1 run scoreboard players get #pts bingo.temp
$data modify storage bingo:tmp give.reason set value "Found $(name)"
$execute if score #n bingo.temp matches 0 run data modify storage bingo:tmp give.reason set value "First to find $(name)!"
function main:api/give_points with storage bingo:tmp give

# Announce: n players had it before @s, so @s is number n+1
scoreboard players operation #place bingo.temp = #n bingo.temp
scoreboard players add #place bingo.temp 1
$tellraw @a ["",{selector:"@s"}," was number ",{score:{name:"#place",objective:"bingo.temp"},color:"aqua"}," to obtain ",{text:"$(name)",color:"yellow"},"!"]

# --- LINES ---
# id is <column><row>. Diagonals only count if this cell is on them,
# so a diagonal finished earlier isn't paid out again.
$execute if entity @s[tag=bingo.got_0$(r),tag=bingo.got_1$(r),tag=bingo.got_2$(r),tag=bingo.got_3$(r),tag=bingo.got_4$(r)] run function bingo:line
$execute if entity @s[tag=bingo.got_$(c)0,tag=bingo.got_$(c)1,tag=bingo.got_$(c)2,tag=bingo.got_$(c)3,tag=bingo.got_$(c)4] run function bingo:line
$scoreboard players set #d bingo.temp $(r)
$scoreboard players remove #d bingo.temp $(c)
execute if score #d bingo.temp matches 0 if entity @s[tag=bingo.got_00,tag=bingo.got_11,tag=bingo.got_22,tag=bingo.got_33,tag=bingo.got_44] run function bingo:line
$scoreboard players set #d bingo.temp $(r)
$scoreboard players add #d bingo.temp $(c)
execute if score #d bingo.temp matches 4 if entity @s[tag=bingo.got_40,tag=bingo.got_31,tag=bingo.got_22,tag=bingo.got_13,tag=bingo.got_04] run function bingo:line

# --- BOARD ---
scoreboard players add #n bingo.temp 1
$execute store result storage bingo:data cells[{id:"$(id)"}].n int 1 run scoreboard players get #n bingo.temp
# From the 12th player on, everyone else's number stays "10+": only @s changes
$execute if score #n bingo.temp matches 12.. run posteffect remove @s hexathlon_bingo:item/10plus_$(id)
$execute if score #n bingo.temp matches 12.. run return run posteffect add @s hexathlon_bingo:item/crossed_out_$(id)
$data modify storage bingo:data cells[{id:"$(id)"}].label set from storage bingo:data next[$(n)]
$data modify storage bingo:tmp upd set value {id:"$(id)",old:"$(label)"}
$data modify storage bingo:tmp upd.new set from storage bingo:data next[$(n)]
function bingo:board/update with storage bingo:tmp upd
