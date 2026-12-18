advancement revoke @s only nullhaven:use_air
execute unless predicate nullhaven:holding_wand run return 0
execute if score @s nullhaven.cd matches 1.. run return 0

# Priority 1: Raycast for a light weighted pressure plate within 6 blocks to activate a portal
scoreboard players set #plate_hit nullhaven.temp 0
scoreboard players set #ray nullhaven.temp 0
execute anchored eyes run function nullhaven:wand/raycast_plate
execute if score #plate_hit nullhaven.temp matches 1 run return 1

# Priority 2: Sneak + right-click (checks for targeted entity first, otherwise teleports the player)
execute if predicate nullhaven:is_sneaking run return run function nullhaven:wand/sneak_use

# Priority 3: Right-click (not sneaking) toggles Fortune / Silk Touch
function nullhaven:wand/toggle_mode
