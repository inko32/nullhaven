advancement revoke @s only nullhaven:interact_entity
execute unless predicate nullhaven:is_sneaking run return 0
execute if score @s nullhaven.cd matches 1.. run return 0
execute unless predicate nullhaven:holding_wand run return 0

scoreboard players set #entity_hit nullhaven.temp 0
scoreboard players set #ray nullhaven.temp 0
tag @e remove nullhaven.target
execute anchored eyes run function nullhaven:wand/raycast_entity
execute if score #entity_hit nullhaven.temp matches 0 run return run title @s actionbar {"text":"No teleportable entity found","color":"gray"}

function nullhaven:wand/teleport_targeted_entity
