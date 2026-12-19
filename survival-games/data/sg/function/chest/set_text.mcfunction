# ============================================================
# sg:chest/set_text
# Called by: sg:chest/show_time
# Executor:  The chest's text_display
# Macro args: {m, t, o} minutes, tens and ones of seconds
# ============================================================

$data modify entity @s text set value {text:"$(m):$(t)$(o)",color:"gold"}
