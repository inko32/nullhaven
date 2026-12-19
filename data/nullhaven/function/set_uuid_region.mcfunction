# Usage: /function nullhaven:set_uuid_region {region: <int>} (run as a player)
$scoreboard players set #set_region nullhaven.temp $(region)

data remove storage nullhaven:temp region_bind
data modify storage nullhaven:temp region_bind.UUID set from entity @s UUID

# Ensure next_region is at least #set_region + 1
execute store result score #next_reg nullhaven.temp run data get storage nullhaven:data next_region
scoreboard players operation #next_reg nullhaven.temp > #set_region nullhaven.temp
scoreboard players add #next_reg nullhaven.temp 1
execute store result storage nullhaven:data next_region int 1 run scoreboard players get #next_reg nullhaven.temp

execute store result storage nullhaven:temp region_bind.region int 1 run scoreboard players get #set_region nullhaven.temp
function nullhaven:storage/write_uuid_region with storage nullhaven:temp region_bind
title @s actionbar [{"text":"Bound your UUID to Nullhaven region ","color":"gray"},{"score":{"name":"#set_region","objective":"nullhaven.temp"},"color":"gold"}]
