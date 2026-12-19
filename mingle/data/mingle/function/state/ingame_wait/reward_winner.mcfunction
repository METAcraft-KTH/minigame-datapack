# ============================================================
# mingle:state/ingame_wait/reward_winner
# Called by: mingle:state/ingame_wait/enter
# Executor:  Winner player
#
# Awards base round points and streak bonus points.
# Streak bonus starts from the second consecutive win.
# ============================================================

# Base reward for each round win.
function main:api/give_points {points:45,reason:"Mingled successfully"}

# Streak bonus (+10 per streak level after the first win).
execute if score @s mingle.streak matches 2 run function main:api/give_points {points:10,reason:"Mingle streak bonus"}
execute if score @s mingle.streak matches 3 run function main:api/give_points {points:20,reason:"Mingle streak bonus"}
execute if score @s mingle.streak matches 4 run function main:api/give_points {points:30,reason:"Mingle streak bonus"}
execute if score @s mingle.streak matches 5 run function main:api/give_points {points:40,reason:"Mingle streak bonus"}
execute if score @s mingle.streak matches 6 run function main:api/give_points {points:50,reason:"Mingle streak bonus"}
execute if score @s mingle.streak matches 7 run function main:api/give_points {points:60,reason:"Mingle streak bonus"}
execute if score @s mingle.streak matches 8 run function main:api/give_points {points:70,reason:"Mingle streak bonus"}
execute if score @s mingle.streak matches 9 run function main:api/give_points {points:80,reason:"Mingle streak bonus"}
execute if score @s mingle.streak matches 10 run function main:api/give_points {points:90,reason:"Mingle streak bonus"}
execute if score @s mingle.streak matches 11 run function main:api/give_points {points:100,reason:"Mingle streak bonus"}
execute if score @s mingle.streak matches 12 run function main:api/give_points {points:110,reason:"Mingle streak bonus"}
execute if score @s mingle.streak matches 13 run function main:api/give_points {points:120,reason:"Mingle streak bonus"}
execute if score @s mingle.streak matches 14 run function main:api/give_points {points:130,reason:"Mingle streak bonus"}
execute if score @s mingle.streak matches 15.. run function main:api/give_points {points:140,reason:"Mingle streak bonus"}
