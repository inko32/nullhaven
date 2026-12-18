# Executed as the player who is recalling an entity from the void
data remove storage nullhaven:temp entry
data remove storage nullhaven:temp anchor
data modify storage nullhaven:temp entry.UUID set from entity @s UUID
function nullhaven:storage/read_player with storage nullhaven:temp entry

execute unless data storage nullhaven:temp anchor run return 0
execute as @e[tag=nullhaven.target,limit=1] run data remove entity @s data.nullhaven_anchor
execute as @e[tag=nullhaven.target,limit=1] run data modify entity @s data.nullhaven_anchor.Dimension set from storage nullhaven:temp anchor.Dimension
execute as @e[tag=nullhaven.target,limit=1] run data modify entity @s data.nullhaven_anchor.Pos set from storage nullhaven:temp anchor.Pos
return 1
