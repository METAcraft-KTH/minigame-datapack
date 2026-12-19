# ============================================================
# craft:hud
# Called by: craft:second, and whenever the order list changes
# Executor:  Server
#
# Shows the active orders in the subtitle. A subtitle only shows
# with a title, so an empty title is (re)sent too. Stay is longer
# than the 1 second refresh, so it never fades.
# ============================================================

title @a times 0 40 0
title @a subtitle {nbt:"orders[].icon",storage:"craft:data",interpret:true,separator:{text:" | ",color:"dark_gray"}}
title @a title ""
