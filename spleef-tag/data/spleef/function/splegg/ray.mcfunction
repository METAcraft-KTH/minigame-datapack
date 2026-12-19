# ============================================================
# spleef:splegg/ray
# Called by: spleef:splegg/aim, itself
# Executor:  Egg tracker, stepping forward 0.1 blocks at a time
#            (at most #ray steps = 2.5 blocks, more than an egg
#            flies in one tick)
#
# Clears the 3x3x3 around the first breakable block it reaches
# (floors are 5 apart, so that's a 3x3 hole in one floor).
# ============================================================

execute if block ~ ~ ~ #spleef:breakable align xyz run return run fill ~-.5 ~-.5 ~-.5 ~.5 ~.5 ~.5 air replace #spleef:breakable
scoreboard players remove #ray spleef.temp 1
execute if score #ray spleef.temp matches 1.. positioned ^ ^ ^0.1 run function spleef:splegg/ray
