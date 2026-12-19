# Remember origin in entity custom NBT (key 'data' in 26.x) for two-way return
data remove entity @s data.nullhaven_anchor
execute if predicate nullhaven:in_overworld run data modify entity @s data.nullhaven_anchor.Dimension set value "minecraft:overworld"
execute if predicate nullhaven:in_nether run data modify entity @s data.nullhaven_anchor.Dimension set value "minecraft:the_nether"
execute if predicate nullhaven:in_end run data modify entity @s data.nullhaven_anchor.Dimension set value "minecraft:the_end"
execute unless data entity @s data.nullhaven_anchor.Dimension run data modify entity @s data.nullhaven_anchor.Dimension set value "minecraft:overworld"
data modify entity @s data.nullhaven_anchor.Pos set from entity @s Pos

# Travel to the wand/portal region (default 0)
execute unless data storage nullhaven:temp wand_region.region run data modify storage nullhaven:temp wand_region set value {region: 0}
execute store result score #wand_region nullhaven.temp run data get storage nullhaven:temp wand_region.region
execute if score #wand_region nullhaven.temp matches ..-1 run scoreboard players set #wand_region nullhaven.temp 0
scoreboard players operation #region_x nullhaven.temp = #wand_region nullhaven.temp
scoreboard players operation #region_x nullhaven.temp *= #5120 nullhaven.temp
data remove storage nullhaven:temp region_pos
execute store result storage nullhaven:temp region_pos.x int 1 run scoreboard players get #region_x nullhaven.temp
function nullhaven:teleport/arrive_region with storage nullhaven:temp region_pos

scoreboard players set @s nullhaven.cd 60
title @a[distance=..10] actionbar [{"text":"Sent target entity to Nullhaven (Region ","color":"light_purple"},{"score":{"name":"#wand_region","objective":"nullhaven.temp"},"color":"gold"},{"text":")","color":"light_purple"}]
return 1
