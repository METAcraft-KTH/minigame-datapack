# ============================================================
# Called by: main:private/call/death
# Executor:  Player who died
# 
# Triggers on player death.
# Attacker can be selected with "execute on attacker"
# or [tag=on.attacker]
# 
# ============================================================

# messages
execute if entity @s[team=tnttag.has_tnt] run tellraw @a [{text:"☠ ",color:"gray"},{selector:"@s",color:"red"}," blew up!"]
execute if entity @s[team=tnttag.has_diamond] run tellraw @a [{text:"☠ ",color:"gray"},{selector:"@s",color:"aqua"}," had a diamond but died anyway!"]
execute if entity @s[team=] run tellraw @a [{text:"☠ ",color:"gray"},{selector:"@s",color:"white"}," was an unfortunate collateral!"]

# whatever they held re-enters play in 10 seconds (see state/ingame_tag/give_*)
execute if entity @s[team=tnttag.has_tnt] positioned 10000 100 60000 summon marker run function tnttag:state/ingame_tag/queue {item:"tnt",delay:200}
execute if entity @s[team=tnttag.has_diamond] positioned 10000 100 60000 summon marker run function tnttag:state/ingame_tag/queue {item:"diamond",delay:200}
team leave @s

# spectate (blind) for 10 seconds, then tnttag:_tick calls tnttag:respawn
gamemode spectator @s
scoreboard players set @s tnttag.respawn 200

title @s times 0 60 20
title @s title {text:"☠",color:"red"}

execute store result score ? tnttag.temp run random value 0..10

execute if score ? tnttag.temp matches 0 run title @s subtitle "You are dead! Not big surprise."
execute if score ? tnttag.temp matches 1 run title @s subtitle "The burning you feel? It is shame."
execute if score ? tnttag.temp matches 2 run title @s subtitle "Pay $4.99 and I'll pretend it didn't happen."
execute if score ? tnttag.temp matches 3 run title @s subtitle "Pro tip: Stay away from TNT"
execute if score ? tnttag.temp matches 4 run title @s subtitle "That was real embarrassin'."
execute if score ? tnttag.temp matches 5 run title @s subtitle "Who send all these babies to fight?"
execute if score ? tnttag.temp matches 6 run title @s subtitle "Watch out for that bomb! Too late."
execute if score ? tnttag.temp matches 7 run title @s subtitle "Who do you think you are?"
execute if score ? tnttag.temp matches 8 run title @s subtitle "That was lame. Get outta there."
execute if score ? tnttag.temp matches 9 run title @s subtitle "Chat, don't clip that!"
execute if score ? tnttag.temp matches 10 run title @s subtitle "Nobody saw that, right?"
