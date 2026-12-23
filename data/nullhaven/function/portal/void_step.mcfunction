# Runs as a player standing in a portal while inside the void.
# storage nullhaven:temp wand_region.region holds the portal's region (set by portal/try_teleport).
# Current region = platform column = X block / 5120 (exact integer math, no floating point)
execute store result score #pos_x nullhaven.temp run data get entity @s Pos[0]
scoreboard players operation #current_region nullhaven.temp = #pos_x nullhaven.temp
scoreboard players operation #current_region nullhaven.temp /= #5120 nullhaven.temp
execute store result score #portal_region nullhaven.temp run data get storage nullhaven:temp wand_region.region

# Portal of the current region -> exit the void back to the memory anchor
execute if score #portal_region nullhaven.temp = #current_region nullhaven.temp run return run function nullhaven:teleport/leave_void

# Portal of another region -> shift regions, preserving the original return anchor
function nullhaven:teleport/go_to_wand_region
scoreboard players set @s nullhaven.cd 40
title @s actionbar [{"text":"Shifted to Nullhaven Region ","color":"light_purple"},{"score":{"name":"#portal_region","objective":"nullhaven.temp"},"color":"gold"},{"text":" (anchor kept)","color":"gray"}]
