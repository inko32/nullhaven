# Aquatic mobs can safely return to water blocks even without solid ground directly beneath them
$execute in $(Dimension) positioned $(x) $(y) $(z) if block ~ ~ ~ minecraft:water run tp @s ~0.5 ~ ~0.5
$execute in $(Dimension) positioned $(x) $(y) $(z) unless block ~ ~ ~ minecraft:water unless block ~ ~ ~ #nullhaven:unsafe_feet unless block ~ ~1 ~ #nullhaven:unsafe_feet unless block ~ ~-1 ~ #nullhaven:unsafe_ground run tp @s ~0.5 ~ ~0.5
$execute in $(Dimension) run forceload remove $(x) $(z)
execute if predicate nullhaven:in_void run return run function nullhaven:teleport/fallback_overworld
particle minecraft:reverse_portal ~ ~0.5 ~ 0.2 0.3 0.2 0.05 15 force
playsound minecraft:entity.enderman.teleport player @a[distance=..16] ~ ~ ~ 0.8 1.2
return 1
