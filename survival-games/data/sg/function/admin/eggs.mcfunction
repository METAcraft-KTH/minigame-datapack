# ============================================================
# sg:admin/eggs
# Called by: an admin, by hand: /function sg:admin/eggs
# Executor:  Admin player (op, so the eggs may spawn markers)
#
# Gives one spawn egg per loot table. Use one on a block to place a
# chest marker there: it puts down a chest facing you (see
# sg:events/place_chest_marker). Chests are refilled by their
# marker, so never place loot chests by hand.
# To remove one: stand next to it and run /function sg:admin/remove_chest
# ============================================================

give @s minecraft:bat_spawn_egg[item_model="minecraft:chest",item_name={text:"Loot chest (sg:chest)",color:"gold"},lore=[{text:"Iron and chain armor, bows, diamonds",color:"gray",italic:false}],custom_data={sg_chest_egg:1b},entity_data={id:"minecraft:marker",Tags:["sg.chest","sg.chest.new"],data:{block:"minecraft:chest",loot:"sg:chest"}}]
give @s minecraft:bat_spawn_egg[item_model="minecraft:trapped_chest",item_name={text:"Bonus chest (sg:chest_bonus)",color:"red"},lore=[{text:"More, weaker items: wood/gold gear, food",color:"gray",italic:false}],custom_data={sg_chest_egg:1b},entity_data={id:"minecraft:marker",Tags:["sg.chest","sg.chest.new"],data:{block:"minecraft:trapped_chest",loot:"sg:chest_bonus"}}]
