# ============================================================
# spleef:map/place
# Called by: spleef:on/introstart
# Executor:  Server
#
# Wipes the area (incl. the old 48x48 arena up to y 42), then
# lays 5 floors of 42x42 clay with 4 blocks of air between.
# Each fill stays under max_block_modifications (32768).
# ============================================================

fill 30000 10 50000 30047 20 50047 air
fill 30000 21 50000 30047 31 50047 air
fill 30000 32 50000 30047 42 50047 air

fill 30000 10 50000 30041 10 50041 clay
fill 30000 15 50000 30041 15 50041 clay
fill 30000 20 50000 30041 20 50041 clay
fill 30000 25 50000 30041 25 50041 clay
fill 30000 30 50000 30041 30 50041 clay
