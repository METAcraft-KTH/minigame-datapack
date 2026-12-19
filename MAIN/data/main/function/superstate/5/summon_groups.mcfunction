# ============================================================
# Called by: main:superstate/5/print_groups_sum, print_groups_kattis
# Executor:  Server
#
# Summons one marker per group, named after it, so groups can be
# ranked and printed by main:superstate/5/rank/start like players.
# The caller sets their main.temp.stat and kills them afterwards.
# ponytail: hardcoded groups, add a line here when adding a group to main:team/pick.
# ============================================================

execute positioned 0 64 50000 run summon marker ~ ~ ~ {Tags:["main.rank.group","main.rank.todo","main.rank.g1"],CustomName:{text:"KTH (not Data)",color:"#1954a6"}}
execute positioned 0 64 50000 run summon marker ~ ~ ~ {Tags:["main.rank.group","main.rank.todo","main.rank.g2"],CustomName:{text:"KTH Data",color:"#e83d84"}}
execute positioned 0 64 50000 run summon marker ~ ~ ~ {Tags:["main.rank.group","main.rank.todo","main.rank.g3"],CustomName:{text:"LTU",color:"#00a9e0"}}
execute positioned 0 64 50000 run summon marker ~ ~ ~ {Tags:["main.rank.group","main.rank.todo","main.rank.g4"],CustomName:{text:"LTH",color:"#e57200"}}
execute positioned 0 64 50000 run summon marker ~ ~ ~ {Tags:["main.rank.group","main.rank.todo","main.rank.g5"],CustomName:{text:"Others",color:"gray"}}
