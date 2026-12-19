# ============================================================
# admin:stats/game
# Called by: an admin, by hand
# Macro:     {namespace:"<game namespace>"}, e.g. {namespace:"tnttag"}
#
# Shows every player's ⭐ from that game on the sidebar.
# Back to the cumulative ⭐: scoreboard objectives setdisplay sidebar main.stars.total
# ============================================================

$scoreboard objectives setdisplay sidebar main.stars.$(namespace)
