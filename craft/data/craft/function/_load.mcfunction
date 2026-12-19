# ============================================================
# craft:_load
# Called by: minecraft:load
# Executor:  Server
#
# Scoreboards, the order pool, and MAIN intro/outro config.
# ============================================================

# --- DECLARE GAME VARIABLES ---
scoreboard objectives add craft.timer dummy "game internal timers"
scoreboard objectives add craft.temp dummy "scratch values"
scoreboard objectives add craft.stats.orders dummy "orders delivered"

bossbar add craft:timer ""
bossbar set craft:timer color blue
bossbar set craft:timer max 12000
bossbar set craft:timer visible false


# --- ORDER POOL ---
# Every item that can be ordered. Orders are drawn from here at random.
# atlas "items" + sprite "item/..." for flat item textures,
# atlas "blocks" + sprite "block/..." for block items (they have no item texture).
# points = 💎 for the player who delivers it.
data modify storage craft:data pool set value []

# wood
function craft:pool/add {id:"minecraft:stick",name:"Stick",points:5,atlas:"items",sprite:"item/stick"}
function craft:pool/add {id:"minecraft:bowl",name:"Bowl",points:5,atlas:"items",sprite:"item/bowl"}
function craft:pool/add {id:"minecraft:crafting_table",name:"Crafting Table",points:5,atlas:"blocks",sprite:"block/crafting_table_front"}
function craft:pool/add {id:"minecraft:torch",name:"Torch",points:5,atlas:"blocks",sprite:"block/torch"}
function craft:pool/add {id:"minecraft:ladder",name:"Ladder",points:10,atlas:"blocks",sprite:"block/ladder"}
function craft:pool/add {id:"minecraft:wooden_pickaxe",name:"Wooden Pickaxe",points:10,atlas:"items",sprite:"item/wooden_pickaxe"}
function craft:pool/add {id:"minecraft:oak_sign",name:"Oak Sign",points:10,atlas:"items",sprite:"item/oak_sign"}
function craft:pool/add {id:"minecraft:oak_boat",name:"Oak Boat",points:10,atlas:"items",sprite:"item/oak_boat"}
function craft:pool/add {id:"minecraft:oak_door",name:"Oak Door",points:10,atlas:"items",sprite:"item/oak_door"}
function craft:pool/add {id:"minecraft:barrel",name:"Barrel",points:15,atlas:"blocks",sprite:"block/barrel_top"}

# stone, coal, sand
function craft:pool/add {id:"minecraft:stone_pickaxe",name:"Stone Pickaxe",points:10,atlas:"items",sprite:"item/stone_pickaxe"}
function craft:pool/add {id:"minecraft:furnace",name:"Furnace",points:10,atlas:"blocks",sprite:"block/furnace_front"}
function craft:pool/add {id:"minecraft:campfire",name:"Campfire",points:15,atlas:"items",sprite:"item/campfire"}
function craft:pool/add {id:"minecraft:glass_pane",name:"Glass Pane",points:20,atlas:"blocks",sprite:"block/glass"}
function craft:pool/add {id:"minecraft:glass_bottle",name:"Glass Bottle",points:20,atlas:"items",sprite:"item/glass_bottle"}

# iron
function craft:pool/add {id:"minecraft:shears",name:"Shears",points:20,atlas:"items",sprite:"item/shears"}
function craft:pool/add {id:"minecraft:bucket",name:"Bucket",points:25,atlas:"items",sprite:"item/bucket"}
function craft:pool/add {id:"minecraft:iron_pickaxe",name:"Iron Pickaxe",points:25,atlas:"items",sprite:"item/iron_pickaxe"}
function craft:pool/add {id:"minecraft:iron_sword",name:"Iron Sword",points:25,atlas:"items",sprite:"item/iron_sword"}
function craft:pool/add {id:"minecraft:iron_bars",name:"Iron Bars",points:25,atlas:"blocks",sprite:"block/iron_bars"}
function craft:pool/add {id:"minecraft:rail",name:"Rail",points:30,atlas:"blocks",sprite:"block/rail"}
function craft:pool/add {id:"minecraft:minecart",name:"Minecart",points:35,atlas:"items",sprite:"item/minecart"}
function craft:pool/add {id:"minecraft:compass",name:"Compass",points:40,atlas:"items",sprite:"item/compass_16"}
function craft:pool/add {id:"minecraft:cauldron",name:"Cauldron",points:45,atlas:"items",sprite:"item/cauldron"}
function craft:pool/add {id:"minecraft:hopper",name:"Hopper",points:50,atlas:"items",sprite:"item/hopper"}

# redstone, gold, diamond
function craft:pool/add {id:"minecraft:redstone_torch",name:"Redstone Torch",points:15,atlas:"blocks",sprite:"block/redstone_torch"}
function craft:pool/add {id:"minecraft:repeater",name:"Redstone Repeater",points:30,atlas:"items",sprite:"item/repeater"}
function craft:pool/add {id:"minecraft:clock",name:"Clock",points:40,atlas:"items",sprite:"item/clock_00"}
function craft:pool/add {id:"minecraft:piston",name:"Piston",points:40,atlas:"blocks",sprite:"block/piston_side"}
function craft:pool/add {id:"minecraft:powered_rail",name:"Powered Rail",points:50,atlas:"blocks",sprite:"block/powered_rail"}
function craft:pool/add {id:"minecraft:diamond_pickaxe",name:"Diamond Pickaxe",points:50,atlas:"items",sprite:"item/diamond_pickaxe"}
function craft:pool/add {id:"minecraft:jukebox",name:"Jukebox",points:60,atlas:"blocks",sprite:"block/jukebox_top"}


# --- INTRO ANIMATION AND TEXT ---
data modify storage main:intro craft.camera_starting_coords set value "60000 110 59975 0 25"
data modify storage main:intro craft.player_starting_coords set value "60000 100 60004 180 0"

data modify storage main:intro craft.howtoplay set value []
data modify storage main:intro craft.howtoplay append value \
    [\
        "Orders are shown in the middle of your screen.",\
        "Gather resources, craft the ordered item,",\
        ["then ",{text:"right-click the villager",color:"green"}," while holding it."],\
        "",\
        "There are always at least 5 orders,",\
        "and a new one comes in every 3-5 seconds.",\
    ]
data modify storage main:intro craft.howtoplay append value \
    [\
        ["",{text:"How to earn ",color:"yellow",bold:true},"💎",{text:" in this game:",color:"yellow",bold:true}],\
        "",\
        "Each order shows how many 💎 it is worth.",\
        "Harder items are worth more.",\
        "Only the first player to deliver an order gets its 💎.",\
        ["The game ends after ",{text:"10 minutes",color:"yellow"},"."],\
    ]


# --- OUTRO LEADERBOARD SLIDES ---
data modify storage main:outro craft.stats set value []
data modify storage main:outro craft.stats append value { \
    objective: "craft.stats.orders",\
    name: "Most orders delivered:",\
    sortby: ">",\
    prefix: "",\
    suffix: " orders",\
    numberformat: 0,\
}
