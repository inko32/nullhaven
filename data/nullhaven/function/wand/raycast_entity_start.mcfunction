scoreboard players set #entity_hit nullhaven.temp 0
scoreboard players set #ray nullhaven.temp 0
tag @e remove nullhaven.target
execute anchored eyes run function nullhaven:wand/raycast_entity
