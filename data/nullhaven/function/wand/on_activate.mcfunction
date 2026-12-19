advancement revoke @s only nullhaven:activate_portal
execute unless predicate nullhaven:holding_wand run return 0
execute if score @s nullhaven.cd matches 1.. run return 0

function nullhaven:wand/raycast_plate_start
return 1
