# Executed as the player. If the target is inside the void, sync the player's return anchor onto it and recall it;
# otherwise send it into the void. Uses a scoreboard flag so no temporary recall tag can linger on entities.
scoreboard players set #recall nullhaven.temp 0
execute as @e[tag=nullhaven.target,limit=1] at @s if predicate nullhaven:in_void run scoreboard players set #recall nullhaven.temp 1

execute if score #recall nullhaven.temp matches 1 run function nullhaven:wand/sync_entity_anchor_to_player
execute if score #recall nullhaven.temp matches 1 as @e[tag=nullhaven.target,limit=1] at @s run tag @s add nullhaven.portal_lock
execute if score #recall nullhaven.temp matches 1 as @e[tag=nullhaven.target,limit=1] at @s run function nullhaven:teleport/send_entity_return

execute if score #recall nullhaven.temp matches 0 run function nullhaven:wand/read_held_region
execute if score #recall nullhaven.temp matches 0 as @e[tag=nullhaven.target,limit=1] at @s run function nullhaven:teleport/send_entity_to_void

tag @e remove nullhaven.target
tag @e remove nullhaven.recall_target
scoreboard players set @s nullhaven.cd 3
return 1
