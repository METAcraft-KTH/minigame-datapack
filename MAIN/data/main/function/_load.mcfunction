# ============================================================
# 
# This function always runs on /reload.
# 
# ============================================================

# --- GLOBAL VARIABLES ---
scoreboard objectives add main.const dummy "Constants, global configs"
scoreboard objectives add main.state dummy "Variables, global states"
scoreboard objectives add main.time dummy "Timer-related variables"
scoreboard objectives add main.id dummy "Unique IDs for every player"
scoreboard objectives add main.iwashere dummy "Check if player was online at game start"
scoreboard objectives add main.temp dummy "Any temporary calculations"
scoreboard objectives add main.temp.stat dummy "For holding per-player stats in outros"
scoreboard objectives add main.temp.rank dummy "For ranking players in outros"
#   💎 earned in the ongoing game (main:api/give_points), and the ⭐ they become at game end.
#   kept for good per game in main.points.<namespace> / main.stars.<namespace>.
scoreboard objectives add main.points dummy "💎 this game"
scoreboard objectives add main.stars dummy "⭐ this game"

# --- DEFAULT VARIABLE STATES ---
#
# ?superstate main.state  --- what state is the entire event in?
#   0 = KICKOFF             waiting for people to join
#   1 = INTERMISSION        hanging in the lobby while waiting for the next game
#   2 = GAME OPENING        intro sequence
#   3 = GAME INGAME         hand it off to the minigame datapack
#   4 = GAME CLOSING        outro animations if applicable) (go back to 1 if not the final game
#   5 = EVENT END
#       for the sake of giving games full control over itself, anything that happens during
#       the actual gameplay part is inside superstate 3.
# 
# ?minigame_id main.state --- which round is it? (for states 1-4 only)
#   0   = NONE          (state 0 or 5, not that it matters lol)
#   1-6 = round number. the game itself is main:game display[-1], picked by vote (see main:vote/)
#
# ?vote_open main.state --- 1 while players can vote for the next game
#
execute unless score ?superstate main.state matches -2147483648..2147483647 run scoreboard players set ?superstate main.state 0
execute unless score ?minigame_id main.state matches -2147483648..2147483647 run scoreboard players set ?minigame_id main.state 0
# if this is the first time the datapack is run, set the first ID to 1 and increment it per player
execute unless score ! main.id matches -2147483648..2147483647 run scoreboard players set ! main.id 1

# ?wins_data / ?wins_it main.state --- the best-of-5 series score.
#   Incremented by main:api/end_game_data and main:api/end_game_it, which the
#   minigames call instead of main:api/end_game when a team takes the game.
#   main:api/end_game on its own is the draw / nobody-won case.
execute unless score ?wins_data main.state matches -2147483648..2147483647 run scoreboard players set ?wins_data main.state 0
execute unless score ?wins_it main.state matches -2147483648..2147483647 run scoreboard players set ?wins_it main.state 0


# --- GAME LIST ---
#   every game players can vote for. rewritten on every reload, so edits take effect.
#   main:game pool (not played yet) and main:game display (played so far, in order)
#   are only reset at event start, in main:superstate/0/go_to_state_1, never here,
#   so a /reload in the middle of the event keeps the history.
#
#   id          what main.vote holds
#   slot        where the game sits in the vote grid (inventory.N). MUST match main:vote/check
#   namespace   the game's datapack namespace, used to call its on/ functions
#   gamename    typed out as the intro title
#   color       the dye used as the game's icon, and the vote grid's glass pane color
#   name, lore  the icon's item name and lore
#
#   grid (center 3x3 of the inventory, one row per category):
#     3 tnttag  |  4 tgttos  |  5 spleef
#    12 exact   | 13 bingo   | 14 craft
#    21 mingle  | 22 qq      | 23 sg
data modify storage main:game all set value []
data modify storage main:game all append value {id:1,slot:3,namespace:"tnttag",gamename:"TNT Tag",color:"red",\
    name:{text:"TNT Tag",color:"red"},\
    lore:[\
        [{text:"Category: ",color:"gray",italic:false},{text:"Movement",color:"white"}],\
        [{text:"Format: ",color:"gray",italic:false},{text:"Solo FFA",color:"white"}],\
        "",\
        {text:"- Super intense hot potato",color:"gray",italic:false},\
        {text:"- Arenas taken from player builds on the Season 6 SMP",color:"gray",italic:false},\
        {text:"- Survive rounds to earn 💎",color:"gray",italic:false},\
        {text:"- Steal diamond blocks from others for extra 💎",color:"gray",italic:false},\
        {text:"- 18 rounds across 3 arenas",color:"gray",italic:false},\
    ]}
data modify storage main:game all append value {id:2,slot:4,namespace:"tgttos",gamename:"TGTTOS",color:"orange",\
    name:{text:"TGTTOS",color:"gold"},\
    lore:[\
        [{text:"Category: ",color:"gray",italic:false},{text:"Movement",color:"white"}],\
        [{text:"Format: ",color:"gray",italic:false},{text:"Solo FFA",color:"white"}],\
        "",\
        {text:"- Race across player builds on the Season 6 SMP",color:"gray",italic:false},\
        {text:"- Parkour, bridging etc",color:"gray",italic:false},\
        {text:"- Faster time = more 💎",color:"gray",italic:false},\
        {text:"- 6 rounds, different builds in each round",color:"gray",italic:false},\
    ]}
data modify storage main:game all append value {id:3,slot:5,namespace:"spleef",gamename:"Everything Spleef",color:"yellow",\
    name:{text:"Everything Spleef",color:"yellow"},\
    lore:[\
        [{text:"Category: ",color:"gray",italic:false},{text:"Movement",color:"white"}],\
        [{text:"Format: ",color:"gray",italic:false},{text:"Solo FFA",color:"white"}],\
        "",\
        {text:"- Swap between different types of spleef mid-round",color:"gray",italic:false},\
        {text:"- Also various crazy random events",color:"gray",italic:false},\
        {text:"- Round continues until 1 player remains",color:"gray",italic:false},\
        {text:"- Survive longer = more 💎",color:"gray",italic:false},\
        {text:"- 5 rounds",color:"gray",italic:false},\
    ]}
data modify storage main:game all append value {id:4,slot:12,namespace:"exact",gamename:"Exactly As Told",color:"lime",\
    name:{text:"Exactly As Told",color:"green"},\
    lore:[\
        [{text:"Category: ",color:"gray",italic:false},{text:"Game sense",color:"white"}],\
        [{text:"Format: ",color:"gray",italic:false},{text:"Solo FFA",color:"white"}],\
        "",\
        {text:"- Quickly perform a simple task in each round",color:"gray",italic:false},\
        {text:"- Tasks can be anything",color:"gray",italic:false},\
        {text:"- Faster time = more 💎",color:"gray",italic:false},\
        {text:"- 15 rounds",color:"gray",italic:false},\
    ]}
data modify storage main:game all append value {id:5,slot:13,namespace:"bingo",gamename:"Bingo Done Quick",color:"cyan",\
    name:{text:"Bingo Done Quick",color:"dark_aqua"},\
    lore:[\
        [{text:"Category: ",color:"gray",italic:false},{text:"Game sense",color:"white"}],\
        [{text:"Format: ",color:"gray",italic:false},{text:"Solo FFA",color:"white"}],\
        "",\
        {text:"- Normal survival world, race to collect 25 items",color:"gray",italic:false},\
        {text:"- Faster to obtain an item = more 💎",color:"gray",italic:false},\
        {text:"- Bonus 💎 for every row, column or diagonal completed",color:"gray",italic:false},\
    ]}
data modify storage main:game all append value {id:6,slot:14,namespace:"craft",gamename:"First We Mine, Then We Craft",color:"light_blue",\
    name:{text:"First We Mine, Then We Craft",color:"aqua"},\
    lore:[\
        [{text:"Category: ",color:"gray",italic:false},{text:"Game sense",color:"white"}],\
        [{text:"Format: ",color:"gray",italic:false},{text:"Solo FFA",color:"white"}],\
        "",\
        {text:"- Orders periodically appear on screen",color:"gray",italic:false},\
        {text:"- More difficult orders are worth more 💎",color:"gray",italic:false},\
        {text:"- First person to craft and submit the item wins the order's 💎",color:"gray",italic:false},\
        {text:"- Custom map with regenerating resources",color:"gray",italic:false},\
    ]}
data modify storage main:game all append value {id:7,slot:21,namespace:"mingle",gamename:"Mandatory Mingle",color:"blue",\
    name:{text:"Mandatory Mingle",color:"blue"},\
    lore:[\
        [{text:"Category: ",color:"gray",italic:false},{text:"PVP",color:"white"}],\
        [{text:"Format: ",color:"gray",italic:false},{text:"Solo FFA",color:"white"}],\
        "",\
        {text:"- Squid game mingle with even more PVP",color:"gray",italic:false},\
        {text:"- Every round, get a number and form groups of that size",color:"gray",italic:false},\
        {text:"- Killing people is allowed",color:"gray",italic:false},\
        {text:"- Earn 💎 if your group size is correct",color:"gray",italic:false},\
        {text:"- Bonus 💎 for win streaks",color:"gray",italic:false},\
        {text:"- 15 rounds",color:"gray",italic:false},\
    ]}
data modify storage main:game all append value {id:8,slot:22,namespace:"qq",gamename:"One in the Quiver",color:"purple",\
    name:{text:"One in the Quiver",color:"dark_purple"},\
    lore:[\
        [{text:"Category: ",color:"gray",italic:false},{text:"PVP",color:"white"}],\
        [{text:"Format: ",color:"gray",italic:false},{text:"Solo FFA",color:"white"}],\
        "",\
        {text:"- Arrows are one-hit kills, get 1 per kill or on respawn",color:"gray",italic:false},\
        {text:"- 3 rounds with different types of projectiles",color:"gray",italic:false},\
        {text:"- Earn 💎 per kill",color:"gray",italic:false},\
        {text:"- Bonus 💎 on reaching 20 kills before round ends",color:"gray",italic:false},\
    ]}
data modify storage main:game all append value {id:9,slot:23,namespace:"sg",gamename:"Campus Survival Games",color:"pink",\
    name:{text:"Campus Survival Games",color:"light_purple"},\
    lore:[\
        [{text:"Category: ",color:"gray",italic:false},{text:"PVP",color:"white"}],\
        [{text:"Format: ",color:"gray",italic:false},{text:"Solo FFA",color:"white"}],\
        "",\
        {text:"- Fight for your life on KTH Campus",color:"gray",italic:false},\
        {text:"- Last player alive wins the round",color:"gray",italic:false},\
        {text:"- Building is allowed",color:"gray",italic:false},\
        {text:"- Earn 💎 per kill and per death before you",color:"gray",italic:false},\
        {text:"- Bonus 💎 for top survivors and killers",color:"gray",italic:false},\
        {text:"- 3 rounds",color:"gray",italic:false},\
    ]}


# --- BOSSBARS ---
bossbar add main:timer ""


# --- CONFIGS ---
#   how many players to wait for, before we start counting down towards the first minigame
scoreboard players set ?launch_wait_for_player_count main.const 15
#   how long we should wait before the first minigame, in ticks, after the minimum player count is met
scoreboard players set ?before_first_minigame_wait_time main.const 14400
#   how long lobby intermissions between minigames should last, in ticks
scoreboard players set ?intermission_length main.const 2400

# --- CONSTS ---
#   for all kinds of scoreboard players operations you might need
scoreboard players set #-1 main.const -1
scoreboard players set #0 main.const 0
scoreboard players set #1 main.const 1
scoreboard players set #2 main.const 2
scoreboard players set #3 main.const 3
scoreboard players set #4 main.const 4
scoreboard players set #5 main.const 5
scoreboard players set #10 main.const 10
scoreboard players set #19 main.const 19
scoreboard players set #20 main.const 20
scoreboard players set #50 main.const 50
scoreboard players set #60 main.const 60
scoreboard players set #100 main.const 100
scoreboard players set #120 main.const 120
scoreboard players set #200 main.const 200

# --- SCHEDULE _tick_per_second ---
#schedule function main:_tick_per_second 20t replace


# --- EVENT DETECTION ---
#   player disconnect
scoreboard objectives add main.disconnect minecraft.custom:leave_game
#   player death
scoreboard objectives add main.death deathCount
#   right-clicking the group selector
scoreboard objectives add main.used_cos minecraft.used:minecraft.carrot_on_a_stick


# --- GROUPS ---
#   every player competes FFA, but also belongs to a group for the group leaderboard.
#   groups are entity tags, NOT vanilla teams, so minigames are free to use /team however they like.
#   main.team is each player's saved group (see main:team/pick to add one)
#     1 = KTH, not Data (tag group.kth.notdata)
#     2 = KTH Data      (tag group.kth.data)
#     3 = LTU           (tag group.ltu)
#     4 = LTH           (tag group.lth)
#     5 = Others        (tag group.others), also where players who never pick end up
#   main.team_pick is the trigger that the group selection dialog uses
#   players tagged main.team_locked can no longer change groups
scoreboard objectives add main.team dummy "Saved group"
scoreboard objectives add main.team_pick trigger "Group selection"


# --- GAME VOTE ---
#   the id (in main:game all) of the game each player voted for. set by main:vote/macro_cast only.
scoreboard objectives add main.vote dummy "Game vote"