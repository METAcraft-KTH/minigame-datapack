# ============================================================
# Called by: main:team/tick
# Executor:  Player who right-clicked the group selector
# 
# Opens the group selection dialog, unless the player's
# group is already locked in.
# 
# ============================================================

execute if entity @s[tag=main.team_locked] run return run tellraw @s {text:"Your group is locked in, since you've already played a game.",color:"red"}

dialog show @s {\
    type:"minecraft:multi_action",\
    title:{text:"Pick your group",bold:true},\
    body:{\
        type:"minecraft:plain_message",\
        contents:[\
            "Everyone plays for themselves, but your points also count towards your group's leaderboard.\n\n",\
            "You can switch groups until the next game starts. After that, your group is locked in for the rest of the event.\n\n",\
            "If you don't pick one, you'll be put in ",\
            {text:"Others",color:"gray"},\
            ".",\
        ],\
    },\
    pause:false,\
    columns:1,\
    actions:[\
        {label:{text:"KTH (not Data)",color:"#1954a6"},action:{type:"run_command",command:"trigger main.team_pick set 1"}},\
        {label:{text:"KTH Data",color:"#e83d84"},action:{type:"run_command",command:"trigger main.team_pick set 2"}},\
        {label:{text:"LTU",color:"#00a9e0"},action:{type:"run_command",command:"trigger main.team_pick set 3"}},\
        {label:{text:"LTH",color:"#e57200"},action:{type:"run_command",command:"trigger main.team_pick set 4"}},\
        {label:{text:"Others",color:"gray"},action:{type:"run_command",command:"trigger main.team_pick set 5"}},\
    ],\
}
