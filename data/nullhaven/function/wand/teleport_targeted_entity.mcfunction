# Executed as the player. If the target is inside the void, sync the player's return anchor onto it first
execute as @e[tag=nullhaven.target,limit=1] at @s if predicate nullhaven:in_void run tag @s add nullhaven.recall_target
execute if entity @e[tag=nullhaven.recall_target] run function nullhaven:wand/sync_entity_anchor_to_player

execute as @e[tag=nullhaven.recall_target,limit=1] at @s run return run function nullhaven:teleport/send_entity_return
function nullhaven:wand/read_held_region
execute as @e[tag=nullhaven.target,limit=1] at @s run function nullhaven:teleport/send_entity_to_void
tag @e remove nullhaven.target
tag @e remove nullhaven.recall_target
scoreboard players set @s nullhaven.cd 20
return 1
