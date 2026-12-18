# Check if the crosshair is pointing at an entity/mob/item within 6 blocks
scoreboard players set #entity_hit nullhaven.temp 0
scoreboard players set #ray nullhaven.temp 0
tag @e remove nullhaven.target
execute anchored eyes run function nullhaven:wand/raycast_entity

# If an entity is targeted, teleport the entity instead of the player
execute if score #entity_hit nullhaven.temp matches 1 run return run function nullhaven:wand/teleport_targeted_entity

# Otherwise, toggle the player's own dimension
function nullhaven:teleport/toggle
return 1
