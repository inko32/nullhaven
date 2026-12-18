scoreboard players set #safe nullhaven.temp 0

# Search vertically and in adjacent columns near the anchor
execute if score #safe nullhaven.temp matches 0 positioned ~ ~ ~ run function nullhaven:teleport/try_safe
execute if score #safe nullhaven.temp matches 0 positioned ~ ~1 ~ run function nullhaven:teleport/try_safe
execute if score #safe nullhaven.temp matches 0 positioned ~ ~-1 ~ run function nullhaven:teleport/try_safe
execute if score #safe nullhaven.temp matches 0 positioned ~1 ~ ~ run function nullhaven:teleport/try_safe
execute if score #safe nullhaven.temp matches 0 positioned ~-1 ~ ~ run function nullhaven:teleport/try_safe
execute if score #safe nullhaven.temp matches 0 positioned ~ ~ ~1 run function nullhaven:teleport/try_safe
execute if score #safe nullhaven.temp matches 0 positioned ~ ~ ~-1 run function nullhaven:teleport/try_safe
execute if score #safe nullhaven.temp matches 0 positioned ~1 ~1 ~ run function nullhaven:teleport/try_safe
execute if score #safe nullhaven.temp matches 0 positioned ~-1 ~1 ~ run function nullhaven:teleport/try_safe
execute if score #safe nullhaven.temp matches 0 positioned ~ ~1 ~1 run function nullhaven:teleport/try_safe
execute if score #safe nullhaven.temp matches 0 positioned ~ ~1 ~-1 run function nullhaven:teleport/try_safe

execute if score #safe nullhaven.temp matches 1 run return 1

# Anchor area is unsafe (e.g. moved void folder to a new world) -> fallback to spawn
function nullhaven:teleport/fallback_spawn
