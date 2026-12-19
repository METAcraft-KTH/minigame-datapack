# 4 = ★ (the score) with the player's 💎 (#points main.temp) in front: "2903💎 → 1000★"
#   only used by the hardcoded "Final scores" slide, see main:superstate/4/macro_get_outro
$data modify storage main:temp formatted set value "$(points)💎 → $(raw)★"
