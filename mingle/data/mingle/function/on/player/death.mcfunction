# ============================================================
# mingle:on/player/death
# Called by: main:private/call/death
# Executor:  Player who died
#
# Dead players spectate until the next round starts
# (mingle:state/ingame_run/enter revives them).
# ============================================================

tag @s add mingle.dead
gamemode spectator @s
tp @s 70000 100 60000
function main:api/give_points {points:5,reason:"Consolation prize"}
