data remove storage nullhaven:temp entry
data modify storage nullhaven:temp entry.UUID set from entity @s UUID
execute if predicate nullhaven:in_overworld run data modify storage nullhaven:temp entry.Dimension set value "minecraft:overworld"
execute if predicate nullhaven:in_nether run data modify storage nullhaven:temp entry.Dimension set value "minecraft:the_nether"
execute if predicate nullhaven:in_end run data modify storage nullhaven:temp entry.Dimension set value "minecraft:the_end"
execute unless data storage nullhaven:temp entry.Dimension run data modify storage nullhaven:temp entry.Dimension set value "minecraft:overworld"
data modify storage nullhaven:temp entry.Pos set from entity @s Pos
data modify storage nullhaven:temp entry.Rotation set from entity @s Rotation

function nullhaven:storage/remove_player with storage nullhaven:temp entry
data modify storage nullhaven:data players append from storage nullhaven:temp entry
