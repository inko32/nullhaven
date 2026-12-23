# Using a wand while inside the void: a wand of the current region returns to the memory
# anchor; a wand of another region shifts regions without touching the saved anchor
function nullhaven:wand/read_held_region

# Current region = platform column = X block / 5120 (exact integer math, no floating point)
execute store result score #pos_x nullhaven.temp run data get entity @s Pos[0]
scoreboard players operation #current_region nullhaven.temp = #pos_x nullhaven.temp
scoreboard players operation #current_region nullhaven.temp /= #5120 nullhaven.temp
execute store result score #wand_region nullhaven.temp run data get storage nullhaven:temp wand_region.region

# Same region -> exit the void back to the memory anchor
execute if score #wand_region nullhaven.temp = #current_region nullhaven.temp run return run function nullhaven:teleport/leave_void

# Cross-region shift: keep the original return anchor (no save_anchor)
function nullhaven:teleport/go_to_wand_region
scoreboard players set @s nullhaven.cd 40
tag @s add nullhaven.portal_lock
title @s actionbar [{"text":"Shifted to Nullhaven Region ","color":"light_purple"},{"score":{"name":"#wand_region","objective":"nullhaven.temp"},"color":"gold"},{"text":" (anchor kept)","color":"gray"}]
