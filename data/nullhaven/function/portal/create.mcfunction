scoreboard players set #plate_hit nullhaven.temp 1
execute if entity @e[type=marker,tag=nullhaven.portal,distance=..0.6] run return run title @s actionbar {"text":"This pressure plate is already a Nullhaven portal","color":"yellow"}

function nullhaven:wand/read_held_region
execute store result score #wand_region nullhaven.temp run data get storage nullhaven:temp wand_region.region
function nullhaven:portal/summon_portal with storage nullhaven:temp wand_region
particle minecraft:dust{color:[1.0,0.75,0.2],scale:1.2} ~0.5 ~0.3 ~0.5 0.4 0.2 0.4 0 30 force
particle minecraft:end_rod ~0.5 ~0.2 ~0.5 0.3 0.1 0.3 0.02 15 force
playsound minecraft:block.amethyst_cluster.place block @a[distance=..16] ~0.5 ~ ~0.5 1 0.8
playsound minecraft:entity.illusioner.cast_spell block @a[distance=..16] ~0.5 ~ ~0.5 0.5 1.5
scoreboard players set @s nullhaven.cd 10
title @s actionbar [{"text":"Nullhaven portal activated (Region ","color":"gold"},{"score":{"name":"#wand_region","objective":"nullhaven.temp"},"color":"yellow"},{"text":")","color":"gold"}]
