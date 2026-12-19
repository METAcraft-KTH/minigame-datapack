# ============================================================
# bingo:_load
# Called by: #minecraft:load
# Executor:  Server
# ============================================================

# --- DECLARE GAME VARIABLES ---
# ?time_left bingo.timer - ticks until the game ends. Starts at 24400:
#                          20 s in the cage, then 20 min of play.
scoreboard objectives add bingo.timer dummy
scoreboard objectives add bingo.temp dummy

bossbar add bingo:timer ""
bossbar set bingo:timer visible false

# Post effect suffix for "n players have this item", indexed by n-1.
# 11+ all show "10+". The board itself lives in bingo:board/reset.
data modify storage bingo:data next set value ["1","2","3","4","5","6","7","8","9","10","10plus"]


# --- INTRO ANIMATION AND TEXT ---
# Camera drifts south over the cage.
data modify storage main:intro bingo.camera_starting_coords set value "850 125 -11965 0 25"
data modify storage main:intro bingo.player_starting_coords set value "850 107 -11930"

data modify storage main:intro bingo.howtoplay set value []
data modify storage main:intro bingo.howtoplay append value \
    [\
        ["",{text:"How to play ",color:"yellow",bold:1b}],\
        "A bingo board of 25 items is shown on your screen.",\
        "Get an item into your inventory to cross it off.",\
        "This is plain survival: easy difficulty, keep inventory on.",\
        "The numbers under an item show how many players have it.",\
        "",\
    ]
data modify storage main:intro bingo.howtoplay append value \
    [\
        ["",{text:"Scoring",color:"yellow",bold:1b}],\
        ["",{text:"+1💎",color:"aqua"}," per player who doesn't have the item yet"],\
        ["",{text:"+50💎",color:"aqua"}," for finding it first, +45 for second, and so on"],\
        ["",{text:"+125💎",color:"aqua"}," for every line (row, column or diagonal)"],\
        "",\
        ["",{text:"You have 20 minutes once the cage opens. Go!",color:"yellow",bold:1b}],\
    ]


# --- STATS VARIABLES ---
scoreboard objectives add bingo.stats.items dummy
scoreboard objectives add bingo.stats.lines dummy
scoreboard objectives add bingo.stats.first dummy


# --- OUTRO LEADERBOARD SLIDES ---
data modify storage main:outro bingo.stats set value []
data modify storage main:outro bingo.stats append value {\
    objective: "bingo.stats.items",\
    name: "Most items found:",\
    sortby: ">",\
    prefix: "",\
    suffix: " items",\
    numberformat: 0,\
}
data modify storage main:outro bingo.stats append value {\
    objective: "bingo.stats.lines",\
    name: "Most lines:",\
    sortby: ">",\
    prefix: "",\
    suffix: " lines",\
    numberformat: 0,\
}
data modify storage main:outro bingo.stats append value {\
    objective: "bingo.stats.first",\
    name: "Most items found first:",\
    sortby: ">",\
    prefix: "",\
    suffix: " firsts",\
    numberformat: 0,\
}
