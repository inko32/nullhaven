tag @s remove nullhaven.recalling
data remove storage nullhaven:temp entity_anchor
data modify storage nullhaven:temp entity_anchor.Dimension set from entity @s data.nullhaven_anchor.Dimension
execute store result storage nullhaven:temp entity_anchor.x int 1 run data get entity @s data.nullhaven_anchor.Pos[0]
execute store result storage nullhaven:temp entity_anchor.y int 1 run data get entity @s data.nullhaven_anchor.Pos[1]
execute store result storage nullhaven:temp entity_anchor.z int 1 run data get entity @s data.nullhaven_anchor.Pos[2]

data remove entity @s data.nullhaven_anchor
execute if data storage nullhaven:temp entity_anchor{Dimension:"minecraft:overworld"} run return run function nullhaven:teleport/entity_return_macro with storage nullhaven:temp entity_anchor
execute if data storage nullhaven:temp entity_anchor{Dimension:"minecraft:the_nether"} run return run function nullhaven:teleport/entity_return_macro with storage nullhaven:temp entity_anchor
execute if data storage nullhaven:temp entity_anchor{Dimension:"minecraft:the_end"} run return run function nullhaven:teleport/entity_return_macro with storage nullhaven:temp entity_anchor
function nullhaven:teleport/fallback_overworld
