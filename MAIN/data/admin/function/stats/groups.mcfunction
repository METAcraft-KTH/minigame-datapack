# ============================================================
# admin:stats/groups
# Called by: an admin, by hand
#
# Shows each group's ⭐ on the sidebar: math:combined_score of
# its members' main.stars.total, the official group score.
# ponytail: online members only, offline players can't be selected.
#   It's a snapshot, run it again to update.
# Back to the cumulative ⭐: scoreboard objectives setdisplay sidebar main.stars.total
# ============================================================

scoreboard objectives add admin.groups dummy {text:"⭐ Groups",color:"gold",bold:true}
function admin:stats/group {tag:"group.kth.notdata",id:"kth_notdata",name:"KTH, not Data"}
function admin:stats/group {tag:"group.kth.data",id:"kth_data",name:"KTH Data"}
function admin:stats/group {tag:"group.ltu",id:"ltu",name:"LTU"}
function admin:stats/group {tag:"group.lth",id:"lth",name:"LTH"}
function admin:stats/group {tag:"group.others",id:"others",name:"Others"}
scoreboard objectives setdisplay sidebar admin.groups
