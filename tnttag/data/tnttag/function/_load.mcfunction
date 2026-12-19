# --- DECLARE GAME VARIABLES ---
scoreboard objectives add tnttag.state dummy "game-internal states"
scoreboard objectives add tnttag.timer dummy "game-internal timer"
scoreboard objectives add tnttag.temp dummy
# personal fuse, in ticks (200 = 10.00 s)
scoreboard objectives add tnttag.fuse dummy
# ticks left until a dead player respawns / a lost TNT or diamond block re-enters play (on its marker)
scoreboard objectives add tnttag.respawn dummy
# how much each player has moved lately (cm, decays by 1/5 every second)
scoreboard objectives add tnttag.moved dummy
scoreboard objectives add tnttag.walk minecraft.custom:minecraft.walk_one_cm
scoreboard objectives add tnttag.sprint minecraft.custom:minecraft.sprint_one_cm
scoreboard objectives add tnttag.jump minecraft.custom:minecraft.jump


# --- Bossbar ---
bossbar add tnttag:white ""
bossbar set tnttag:white visible false

# --- Teams ---
team add tnttag.has_tnt
team modify tnttag.has_tnt color red
team modify tnttag.has_tnt prefix [{text:"[TNT] ",color:"white"}]
team add tnttag.has_diamond
team modify tnttag.has_diamond color aqua
team modify tnttag.has_diamond prefix [{text:"[$] ",color:"white"}]

# --- STATS VARIABLES ---
#   these are (typically) assigned-once variables used to
#   display personal/leaderboard stats to the players
#   after the game is over.



# --- INTRO ANIMATION AND TEXT ---

#   this dictates where to summon the camera entity that all players will spectate from.
#       the entity moves forward horizontally in the direction of its yaw
#       (yaw -90 = east) at 1 block per second.
data modify storage main:intro tnttag.camera_starting_coords set value "9912 86 60023 -90 0"

#   this dictates where to teleport all players after the intro ends.
#   this is used by main:superstate/2/go_to_state_3.
#   THIS CAN HAVE YAW/PITCH!
data modify storage main:intro tnttag.player_starting_coords set value "10000 100 60000"

#   this sets the how-to-play messages to display in chat.
#       these are displayed in 10 second intervals, because that's how long
#       it takes for minecraft to fade out a message.
#   EACH SLIDE IS 6 ROWS LONG, SO YOU NEED TO SUPPLY 6 ROWS OF JSON TEXT!
data modify storage main:intro tnttag.howtoplay set value []
data modify storage main:intro tnttag.howtoplay append value \
    [\
        "Everyone has their own 10-second fuse,",\
        "shown under your crosshair.",\
        "",\
        {text:"Holding TNT burns your fuse. Punch someone to pass it on!",color:"red"},\
        "If your fuse hits 0, you explode,",\
        "taking anyone close by with you.",\
    ]
data modify storage main:intro tnttag.howtoplay append value \
    [\
        {text:"Holding a diamond block refills your fuse.",color:"aqua"},\
        "Punch its holder to steal it!",\
        "",\
        "Blown up? You respawn after 10 seconds.",\
        "Lost TNT comes back to someone standing still,",\
        "lost diamond blocks to someone on the move.",\
    ]
data modify storage main:intro tnttag.howtoplay append value \
    [\
        ["",{text:"How to earn ",color:"yellow",bold:1b},"💎"],\
        "+20💎 for every explosion you survive",\
        "+30💎 more if you're holding a diamond block",\
        "",\
        "The game ends after 7 minutes.",\
        "",\
    ]
