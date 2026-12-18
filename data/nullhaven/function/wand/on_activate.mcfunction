advancement revoke @s only nullhaven:activate_portal
execute unless predicate nullhaven:holding_wand run return 0
execute if score @s nullhaven.cd matches 1.. run return 0

scoreboard players set #plate_hit nullhaven.temp 0
scoreboard players set #ray nullhaven.temp 0
execute anchored eyes run function nullhaven:wand/raycast_plate
return 1
