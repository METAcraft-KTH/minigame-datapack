# ============================================================
# sg:_load
# Called by: minecraft:load
# Executor:  Server
#
# Scoreboards, config, and MAIN intro/outro configuration.
# ============================================================

# --- DECLARE GAME VARIABLES ---
scoreboard objectives add sg.state dummy "game internal state"
scoreboard objectives add sg.timer dummy "game timers, chest countdowns"
scoreboard objectives add sg.temp dummy "scratch values"
# which round a player was last alive in (for rejoins)
scoreboard objectives add sg.round dummy "player round"
# which ?chest_gen a chest marker was last refilled in
scoreboard objectives add sg.gen dummy "chest generation"


# --- CONFIG ---
# Round timing, in ticks
scoreboard players set #prep_ticks sg.state 300
scoreboard players set #play_ticks sg.state 8400
# everyone alive glows from this point of the play phase (4 min)
scoreboard players set #glow_ticks sg.state 4800
scoreboard players set #break_ticks sg.state 200
scoreboard players set #rounds sg.state 3

# Where players stand inside the spawn box (the glass floor is 1 below).
# The box is 49x6x49 around this point (sg:box/*), so keep it in open air.
# player_starting_coords is built from these, so this is the only place to edit.
data modify storage sg:config box set value {x:90000,y:140,z:59900}
function sg:box/set_start_coords with storage sg:config box


# --- INTRO ANIMATION AND TEXT ---
# ponytail: placeholder camera on a free grid cell, move it when the map is placed
data modify storage main:intro sg.camera_starting_coords set value "90000 160 59840 0 20"

data modify storage main:intro sg.howtoplay set value []
data modify storage main:intro sg.howtoplay append value \
    [\
        "Survival games on campus: the last player alive wins the round.",\
        "",\
        ["Each round starts in a ",{text:"glass box",color:"aqua"}," high above campus."],\
        ["After 15 seconds the glass breaks. ",{text:"Glide down with your elytra!",color:"yellow"}],\
        "The elytra disappears when you land.",\
        "",\
    ]
data modify storage main:intro sg.howtoplay append value \
    [\
        ["",{text:"Loot chests",color:"gold"}," are spread across campus."],\
        "An opened chest refills 3 minutes later.",\
        "",\
        "You can't place or break blocks.",\
        "If you die, you spectate until the next round.",\
        "After 4 minutes, everyone glows!",\
    ]
data modify storage main:intro sg.howtoplay append value \
    [\
        ["",{text:"How to earn ",color:"yellow",bold:true},"💎",{text:" in this game:",color:"yellow",bold:true}],\
        "",\
        "+20💎 per kill",\
        "+5💎 for every player who dies before you",\
        "+40💎 for being the last one standing",\
        "+30💎 for the most kills after all 3 rounds",\
    ]


# --- STATS VARIABLES ---
scoreboard objectives add sg.stats.kills dummy
scoreboard objectives add sg.stats.wins dummy


# --- OUTRO LEADERBOARD SLIDES ---
data modify storage main:outro sg.stats set value []
data modify storage main:outro sg.stats append value { \
    objective: "sg.stats.kills",\
    name: "Most kills:",\
    sortby: ">",\
    prefix: "",\
    suffix: " kills",\
    numberformat: 0,\
}
data modify storage main:outro sg.stats append value { \
    objective: "sg.stats.wins",\
    name: "Most rounds won:",\
    sortby: ">",\
    prefix: "",\
    suffix: " wins",\
    numberformat: 0,\
}
