scoreboard players set @s nullhaven.cd 60
execute unless data entity @s data.nullhaven_anchor.Dimension run return run function nullhaven:teleport/fallback_overworld

# Temporarily force-load the origin chunk so safety checks succeed even when unloaded
data remove storage nullhaven:temp entity_anchor
data modify storage nullhaven:temp entity_anchor.Dimension set from entity @s data.nullhaven_anchor.Dimension
execute store result storage nullhaven:temp entity_anchor.x int 1 run data get entity @s data.nullhaven_anchor.Pos[0]
execute store result storage nullhaven:temp entity_anchor.z int 1 run data get entity @s data.nullhaven_anchor.Pos[2]
tag @s add nullhaven.recalling
function nullhaven:teleport/entity_recall_forceload with storage nullhaven:temp entity_anchor
schedule function nullhaven:teleport/entity_return_delayed 3t
return 1
