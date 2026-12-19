# Descends from the current position to find safe ground; calls $(fallback) if bedrock or min_y is reached
execute if block ~ ~ ~ #minecraft:blocks_motion unless block ~ ~1 ~ #nullhaven:unsafe_feet unless block ~ ~2 ~ #nullhaven:unsafe_feet positioned ~ ~1 ~ run return run function nullhaven:teleport/arrive_safe

$execute positioned ~ ~-1 ~ if block ~ ~ ~ bedrock run return run function $(fallback)
$execute if predicate nullhaven:at_min_y run return run function $(fallback)

$execute positioned ~ ~-1 ~ run function nullhaven:teleport/find_dim_spawn {fallback: "$(fallback)"}
