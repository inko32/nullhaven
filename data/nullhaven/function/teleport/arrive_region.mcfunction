# Temporarily force-load the destination chunk for the async cross-dimension teleport
$execute in nullhaven:void positioned $(x) 64 0 run forceload add ~ ~

# Queue the 16x16 barrier platform for generation (deduplicated by region origin X)
$execute unless data storage nullhaven:data platform_queue[{x: $(x)}] run data modify storage nullhaven:data platform_queue append value {x: $(x), wait: 0}

# Teleport to the region's arrival point (x + 3.5, 66, 3.5)
$execute in nullhaven:void positioned $(x) 64 0 run tp @s ~3.5 ~2 ~3.5

# Shift along the platform (staying within x+0..15, z+0..15) if the landing point is occupied by a portal
$execute in nullhaven:void positioned $(x) 66 3.5 if entity @e[type=marker,tag=nullhaven.portal,distance=..1.2] run tp @s ~12.5 ~ ~3.5

execute at @s run particle minecraft:reverse_portal ~ ~0.5 ~ 0.2 0.4 0.2 0.05 30 force
execute at @s run playsound minecraft:entity.enderman.teleport player @s ~ ~ ~ 0.8 1.2
