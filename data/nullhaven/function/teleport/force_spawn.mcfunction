execute in minecraft:overworld run tp @s 0.5 100 0.5 ~ ~
execute at @s run particle minecraft:reverse_portal ~ ~1 ~ 0.3 0.6 0.3 0.05 40 force
execute at @s run playsound minecraft:entity.enderman.teleport player @s ~ ~ ~ 0.8 1.2
title @s actionbar {"text":"Anchor area is unsafe; returned to Overworld spawn","color":"yellow"}
scoreboard players set @s nullhaven.cd 40
tag @s add nullhaven.portal_lock
return 1
