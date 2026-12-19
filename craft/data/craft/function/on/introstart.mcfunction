# ============================================================
# craft:on/introstart
# Called by: main:superstate/2/macro_intro (once)
# Executor:  Server
#
# Spawns the order villager. Clicks hit the interaction entity
# on top of it (slightly bigger), not the villager itself.
# ============================================================

kill @e[tag=craft.shop]
summon minecraft:villager 60000 100 60000 {Tags:["craft.shop"],NoAI:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b,CustomName:{text:"Orders",color:"green",bold:true},CustomNameVisible:1b,VillagerData:{profession:"minecraft:toolsmith",level:5,type:"minecraft:plains"},Offers:{Recipes:[]}}
summon minecraft:interaction 60000 100 60000 {Tags:["craft.shop"],width:1.0f,height:2.2f,response:1b}
