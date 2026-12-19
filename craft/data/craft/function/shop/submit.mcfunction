# ============================================================
# craft:shop/submit
# Called by: craft:shop/clicked
# Executor:  Player who right-clicked the villager
# ============================================================

data modify storage craft:data tmp.check set from storage craft:data orders
execute if function craft:shop/find run return run function craft:shop/deliver

title @s actionbar {text:"Nobody ordered that!",color:"red"}
execute at @s run playsound entity.villager.no master @s ~ ~ ~
