# Remember origin in entity custom NBT (key 'data' in 26.x) for two-way return
data remove entity @s data.nullhaven_anchor
execute if predicate nullhaven:in_overworld run data modify entity @s data.nullhaven_anchor.Dimension set value "minecraft:overworld"
execute if predicate nullhaven:in_nether run data modify entity @s data.nullhaven_anchor.Dimension set value "minecraft:the_nether"
execute if predicate nullhaven:in_end run data modify entity @s data.nullhaven_anchor.Dimension set value "minecraft:the_end"
execute unless data entity @s data.nullhaven_anchor.Dimension run data modify entity @s data.nullhaven_anchor.Dimension set value "minecraft:overworld"
data modify entity @s data.nullhaven_anchor.Pos set from entity @s Pos

# Travel to the wand/portal region (default 0)
function nullhaven:teleport/go_to_wand_region

scoreboard players set @s nullhaven.cd 60
title @a[distance=..10] actionbar [{"text":"Sent target entity to Nullhaven (Region ","color":"light_purple"},{"score":{"name":"#wand_region","objective":"nullhaven.temp"},"color":"gold"},{"text":")","color":"light_purple"}]
return 1
