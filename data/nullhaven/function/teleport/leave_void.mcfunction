scoreboard players set @s nullhaven.cd 40
data remove storage nullhaven:temp entry
data remove storage nullhaven:temp anchor
data modify storage nullhaven:temp entry.UUID set from entity @s UUID
function nullhaven:storage/read_player with storage nullhaven:temp entry

# No saved anchor -> fallback to overworld spawn
execute unless data storage nullhaven:temp anchor run return run function nullhaven:teleport/fallback_overworld

# Convert NBT doubles to block integers (avoids 'd' suffix in macro strings)
execute store result storage nullhaven:temp anchor.x int 1 run data get storage nullhaven:temp anchor.Pos[0]
execute store result storage nullhaven:temp anchor.y int 1 run data get storage nullhaven:temp anchor.Pos[1]
execute store result storage nullhaven:temp anchor.z int 1 run data get storage nullhaven:temp anchor.Pos[2]

# Whitelist valid dimensions so missing custom dimensions never crash the macro
execute if data storage nullhaven:temp anchor{Dimension:"minecraft:overworld"} run return run function nullhaven:teleport/return_to_anchor with storage nullhaven:temp anchor
execute if data storage nullhaven:temp anchor{Dimension:"minecraft:the_nether"} run return run function nullhaven:teleport/return_to_anchor with storage nullhaven:temp anchor
execute if data storage nullhaven:temp anchor{Dimension:"minecraft:the_end"} run return run function nullhaven:teleport/return_to_anchor with storage nullhaven:temp anchor

# Unknown/missing dimension (e.g. migrated world) -> fallback to overworld spawn
function nullhaven:teleport/fallback_overworld
