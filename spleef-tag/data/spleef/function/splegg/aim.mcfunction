# ============================================================
# spleef:splegg/aim
# Called by: spleef:splegg/land with {x,y,z} = velocity x1000
# Executor:  Egg tracker, at itself
#
# Faces along the velocity (only its direction matters) and
# raycasts from the egg's last position.
# ============================================================

$execute positioned ~ ~-0.25 ~ facing ~$(x) ~$(y) ~$(z) run function spleef:splegg/ray
