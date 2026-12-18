# Record current location as the return anchor
function nullhaven:storage/save_anchor

# Ensure spawn chunks are loading before the async cross-dimension teleport
execute in nullhaven:void unless loaded 0 64 0 run forceload add 0 0
execute in nullhaven:void run tp @s 3.5 66 3.5

# Ensure the 16x16 barrier platform at Y=64 is generated once the async chunk load finishes
function nullhaven:teleport/ensure_platform

# Shift to the opposite corner if the landing point is occupied by a portal
execute in nullhaven:void if entity @e[type=marker,tag=nullhaven.portal,distance=..1.2] run tp @s 12.5 66 12.5

scoreboard players set @s nullhaven.cd 40
tag @s add nullhaven.portal_lock
particle minecraft:reverse_portal 3.5 67 3.5 0.3 0.6 0.3 0.05 40 force
playsound minecraft:entity.enderman.teleport player @s 3.5 66 3.5 0.8 1.2
title @s actionbar {"text":"Entered Nullhaven","color":"light_purple"}
return 1
