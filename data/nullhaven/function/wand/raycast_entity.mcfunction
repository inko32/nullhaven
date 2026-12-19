execute if score #entity_hit nullhaven.temp matches 1 run return 0
scoreboard players add #ray nullhaven.temp 1
execute if score #ray nullhaven.temp matches 25.. run return 0

execute as @e[type=!#nullhaven:portal_ignored,type=!player,tag=!nullhaven.target,distance=..1.5,sort=nearest,limit=1] run tag @s add nullhaven.target
execute if entity @e[tag=nullhaven.target] run return run scoreboard players set #entity_hit nullhaven.temp 1

execute positioned ^ ^ ^0.25 run function nullhaven:wand/raycast_entity
