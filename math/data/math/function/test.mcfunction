# ============================================================
# math:test
# Self-check for math:combined_score. Run: /function math:test
# Scores [50,10,100,50] on markers, plus one marker with no score:
#   (100 + 0.8*50 + 0.64*50 + 0.512*10) / 5 = 35.424
# ============================================================

scoreboard objectives add math.test dummy
summon minecraft:marker ~ ~ ~ {Tags:["math.test","math.t1"]}
summon minecraft:marker ~ ~ ~ {Tags:["math.test","math.t2"]}
summon minecraft:marker ~ ~ ~ {Tags:["math.test","math.t3"]}
summon minecraft:marker ~ ~ ~ {Tags:["math.test","math.t4"]}
summon minecraft:marker ~ ~ ~ {Tags:["math.test"]}
scoreboard players set @e[type=minecraft:marker,tag=math.t1] math.test 50
scoreboard players set @e[type=minecraft:marker,tag=math.t2] math.test 10
scoreboard players set @e[type=minecraft:marker,tag=math.t3] math.test 100
scoreboard players set @e[type=minecraft:marker,tag=math.t4] math.test 50

execute store result score #got math.temp run function math:combined_score {selector:"@e[type=minecraft:marker,tag=math.test]",objective:"math.test"}
tellraw @s ["[50,10,100,50,unset] -> ",{storage:"math:io",nbt:"output"}," (expect ~35.424), returned ",{score:{name:"#got",objective:"math.temp"}}," (expect 35)"]

kill @e[type=minecraft:marker,tag=math.test]
scoreboard objectives remove math.test
