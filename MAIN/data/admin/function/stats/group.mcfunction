# ============================================================
# admin:stats/group
# Called by: admin:stats/groups
# Macro:     {tag:"<group tag>", id:"<fake player>", name:"<display name>"}
#   id must not start with #, or the sidebar hides it.
# ============================================================

$execute store result score $(id) admin.groups run function math:combined_score {selector:"@a[tag=$(tag)]",objective:"main.stars.total"}
$scoreboard players display name $(id) admin.groups "$(name)"
