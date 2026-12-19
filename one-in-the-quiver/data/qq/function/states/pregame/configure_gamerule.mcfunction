# ============================================================
# qq:states/pregame/configure_gamerule
# Called by: qq:states/pregame/start, qq:states/ingame/start
#
# Event baseline, plus what this game changes.
# ============================================================

function main:util/reset_gamerules
gamerule fall_damage false
gamerule entity_drops true
