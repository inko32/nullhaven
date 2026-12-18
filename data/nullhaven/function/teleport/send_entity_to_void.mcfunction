# Remember origin in entity custom NBT (key 'data' in 26.x) for two-way return
data remove entity @s data.nullhaven_anchor
execute if predicate nullhaven:in_overworld run data modify entity @s data.nullhaven_anchor.Dimension set value "minecraft:overworld"
execute if predicate nullhaven:in_nether run data modify entity @s data.nullhaven_anchor.Dimension set value "minecraft:the_nether"
execute if predicate nullhaven:in_end run data modify entity @s data.nullhaven_anchor.Dimension set value "minecraft:the_end"
execute unless data entity @s data.nullhaven_anchor.Dimension run data modify entity @s data.nullhaven_anchor.Dimension set value "minecraft:overworld"
data modify entity @s data.nullhaven_anchor.Pos set from entity @s Pos

# Ensure spawn chunks are loading before the async cross-dimension teleport
execute in nullhaven:void unless loaded 0 64 0 run forceload add -1 -1 0 0
execute in nullhaven:void run tp @s 0.5 66 0.5

function nullhaven:teleport/ensure_platform
execute in nullhaven:void if entity @e[type=marker,tag=nullhaven.portal,distance=..1.2] run tp @s 3.5 66 3.5

scoreboard players set @s nullhaven.cd 60
particle minecraft:reverse_portal 0.5 67 0.5 0.2 0.3 0.2 0.05 20 force
playsound minecraft:entity.enderman.teleport player @a[distance=..16] ~ ~ ~ 0.8 1.2
title @a[distance=..10] actionbar {"text":"Sent target entity to Nullhaven","color":"light_purple"}
return 1
