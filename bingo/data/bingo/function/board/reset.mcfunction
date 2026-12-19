# ============================================================
# bingo:board/reset
# Called by: bingo:on/gamestart
# Executor:  Server
#
# The board, and how many players have each item (n).
# id is <column><row>, matching the resource pack's post effect
# names (item/<label>_<id>): 10_00 is the top left cell, 10_10
# the cell right of it, 10_01 the cell below it.
# label is the number shown under the item ("0" = none yet).
# ============================================================

data modify storage bingo:data cells set value []

# Row 0
data modify storage bingo:data cells append value {id:"00",r:0,c:0,item:"minecraft:brick",name:"Brick",n:0,label:"0"}
data modify storage bingo:data cells append value {id:"10",r:0,c:1,item:"minecraft:enchanting_table",name:"Enchanting Table",n:0,label:"0"}
data modify storage bingo:data cells append value {id:"20",r:0,c:2,item:"minecraft:blue_cushion",name:"Blue Cushion",n:0,label:"0"}
data modify storage bingo:data cells append value {id:"30",r:0,c:3,item:"minecraft:target",name:"Target",n:0,label:"0"}
data modify storage bingo:data cells append value {id:"40",r:0,c:4,item:"minecraft:filled_map",name:"Filled Map",n:0,label:"0"}

# Row 1
data modify storage bingo:data cells append value {id:"01",r:1,c:0,item:"minecraft:glowstone",name:"Glowstone",n:0,label:"0"}
data modify storage bingo:data cells append value {id:"11",r:1,c:1,item:"minecraft:clock",name:"Clock",n:0,label:"0"}
data modify storage bingo:data cells append value {id:"21",r:1,c:2,item:"minecraft:firework_rocket",name:"Firework Rocket",n:0,label:"0"}
data modify storage bingo:data cells append value {id:"31",r:1,c:3,item:"minecraft:saddle",name:"Saddle",n:0,label:"0"}
data modify storage bingo:data cells append value {id:"41",r:1,c:4,item:"minecraft:ender_pearl",name:"Ender Pearl",n:0,label:"0"}

# Row 2
data modify storage bingo:data cells append value {id:"02",r:2,c:0,item:"minecraft:lightning_rod",name:"Lightning Rod",n:0,label:"0"}
data modify storage bingo:data cells append value {id:"12",r:2,c:1,item:"minecraft:cooked_cod",name:"Cooked Cod",n:0,label:"0"}
data modify storage bingo:data cells append value {id:"22",r:2,c:2,item:"minecraft:piston",name:"Piston",n:0,label:"0"}
data modify storage bingo:data cells append value {id:"32",r:2,c:3,item:"minecraft:cake",name:"Cake",n:0,label:"0"}
data modify storage bingo:data cells append value {id:"42",r:2,c:4,item:"minecraft:armor_stand",name:"Armor Stand",n:0,label:"0"}

# Row 3
data modify storage bingo:data cells append value {id:"03",r:3,c:0,item:"minecraft:smooth_red_sandstone",name:"Smooth Red Sandstone",n:0,label:"0"}
data modify storage bingo:data cells append value {id:"13",r:3,c:1,item:"minecraft:tnt",name:"TNT",n:0,label:"0"}
data modify storage bingo:data cells append value {id:"23",r:3,c:2,item:"minecraft:crossbow",name:"Crossbow",n:0,label:"0"}
data modify storage bingo:data cells append value {id:"33",r:3,c:3,item:"minecraft:suspicious_stew",name:"Suspicious Stew",n:0,label:"0"}
data modify storage bingo:data cells append value {id:"43",r:3,c:4,item:"minecraft:crafter",name:"Crafter",n:0,label:"0"}

# Row 4
data modify storage bingo:data cells append value {id:"04",r:4,c:0,item:"minecraft:gold_block",name:"Gold Block",n:0,label:"0"}
data modify storage bingo:data cells append value {id:"14",r:4,c:1,item:"minecraft:fermented_spider_eye",name:"Fermented Spider Eye",n:0,label:"0"}
data modify storage bingo:data cells append value {id:"24",r:4,c:2,item:"minecraft:carved_pumpkin",name:"Carved Pumpkin",n:0,label:"0"}
data modify storage bingo:data cells append value {id:"34",r:4,c:3,item:"minecraft:quartz",name:"Nether Quartz",n:0,label:"0"}
data modify storage bingo:data cells append value {id:"44",r:4,c:4,item:"minecraft:brush",name:"Brush",n:0,label:"0"}
