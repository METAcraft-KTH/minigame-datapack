# ============================================================
# Called by: main:vote/render, main:superstate/4/macro_bank_points
# Executor:  Any
#
# Output: storage main:temp multiplier = {round, target}
#   target  the ⭐ the best player of round ?minigame_id gets
#   the vote tooltips show target / 1000 from item_modifier/vote_multiplier/<round>.json,
#   so change both together
#
# ============================================================

data modify storage main:temp multiplier set value {round:1,target:1000}
execute if score ?minigame_id main.state matches 2 run data modify storage main:temp multiplier set value {round:2,target:1125}
execute if score ?minigame_id main.state matches 3 run data modify storage main:temp multiplier set value {round:3,target:1250}
execute if score ?minigame_id main.state matches 4 run data modify storage main:temp multiplier set value {round:4,target:1500}
execute if score ?minigame_id main.state matches 5 run data modify storage main:temp multiplier set value {round:5,target:1750}
execute if score ?minigame_id main.state matches 6 run data modify storage main:temp multiplier set value {round:6,target:2000}
execute if score ?minigame_id main.state matches 7 run data modify storage main:temp multiplier set value {round:7,target:2000}
