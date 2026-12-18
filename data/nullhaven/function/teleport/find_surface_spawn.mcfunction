# Find the first safe ground column near (0, y, 0) and land on top of it
execute if block ~ ~ ~ #minecraft:blocks_motion unless block ~ ~1 ~ #nullhaven:unsafe_feet unless block ~ ~2 ~ #nullhaven:unsafe_feet positioned ~ ~1 ~ run return run function nullhaven:teleport/arrive_safe

# If we hit bedrock or reached min_y without finding open ground, place at a safe default
execute positioned ~ ~-1 ~ if block ~ ~ ~ bedrock run return run function nullhaven:teleport/force_spawn
execute if predicate nullhaven:at_min_y run return run function nullhaven:teleport/force_spawn

execute positioned ~ ~-1 ~ run function nullhaven:teleport/find_surface_spawn
