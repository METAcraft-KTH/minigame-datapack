# ============================================================
# spleef:_load
# Called by: minecraft:load
# Executor:  Server
# ============================================================

# --- DECLARE GAME VARIABLES ---
# ?phase: 0 = grace, 1 = play, 2 = break between rounds
# ?round: 1, 2 or 3
# ?mode: 1 = spleef, 2 = bow spleef, 3 = tnt run, 4 = splegg
# ?start_count: players alive when play started
scoreboard objectives add spleef.state dummy "game-internal states"
# ?timer: grace countdown, then ticks into play
# ?mode_timer: ticks left in the current mode
scoreboard objectives add spleef.timer dummy "game-internal timers"
scoreboard objectives add spleef.temp dummy
# egg trackers: their egg's velocity x1000
scoreboard objectives add spleef.vx dummy
scoreboard objectives add spleef.vy dummy
scoreboard objectives add spleef.vz dummy


# --- INTRO ANIMATION AND TEXT ---
# arena: 5 layers of 42x42 clay at y 10/15/20/25/30, x 30000..30041, z 50000..50041
data modify storage main:intro spleef.camera_starting_coords set value "30021 40 49965 0 20"
data modify storage main:intro spleef.player_starting_coords set value "30021 31 50021"

data modify storage main:intro spleef.howtoplay set value []
data modify storage main:intro spleef.howtoplay append value \
    [\
        "Fight to be the last one standing!",\
        "",\
        "Every 10-30 seconds the game switches to another",\
        "type of spleef. You'll get a warning in chat",\
        "5 seconds before it happens, but you won't know",\
        "which one is next until it starts.",\
    ]
data modify storage main:intro spleef.howtoplay append value \
    [\
        ["",{text:"Spleef: ",color:"gold"},"mine the floor with your shovel."],\
        ["",{text:"Bow Spleef: ",color:"aqua"},"arrows break the block they land on."],\
        ["",{text:"TNT Run: ",color:"red"},"the floor crumbles behind you! Keep running!"],\
        ["",{text:"Splegg: ",color:"yellow"},"eggs break blocks where they land."],\
        "",\
        "You get 5 wind charges only at the start of a round.",\
    ]
data modify storage main:intro spleef.howtoplay append value \
    [\
        ["",{text:"How to earn ",color:"yellow",bold:1b},"💎"],\
        "+5💎 every time someone falls before you",\
        "+50💎 for being the last one standing in a round",\
        "",\
        "Three rounds are played!",\
        "",\
    ]


# --- STATS VARIABLES ---
scoreboard objectives add spleef.stats.time dummy


# --- OUTRO LEADERBOARD SLIDES ---
data modify storage main:outro spleef.stats set value []
data modify storage main:outro spleef.stats append value { \
    objective: "spleef.stats.time",\
    name: "Longest survival:",\
    sortby: ">",\
    prefix: "",\
    suffix: "",\
    numberformat: 3,\
}
