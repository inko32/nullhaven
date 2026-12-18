execute if block ~ ~ ~ #minecraft:blocks_motion unless block ~ ~1 ~ #nullhaven:unsafe_feet unless block ~ ~2 ~ #nullhaven:unsafe_feet positioned ~ ~1 ~ run return run function nullhaven:teleport/arrive_safe
execute positioned ~ ~-1 ~ if block ~ ~ ~ bedrock run return run function nullhaven:teleport/fallback_overworld
execute if predicate nullhaven:at_min_y run return run function nullhaven:teleport/fallback_overworld
execute positioned ~ ~-1 ~ run function nullhaven:teleport/find_nether_spawn
