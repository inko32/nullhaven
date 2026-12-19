# Allocate a fresh region for a newly crafted wand
execute store result score #set_region nullhaven.temp run data get storage nullhaven:data next_region
scoreboard players operation #next_reg nullhaven.temp = #set_region nullhaven.temp
scoreboard players add #next_reg nullhaven.temp 1
execute store result storage nullhaven:data next_region int 1 run scoreboard players get #next_reg nullhaven.temp

# Bind the player's UUID on their first wand
data remove storage nullhaven:temp region_bind
data modify storage nullhaven:temp region_bind.UUID set from entity @s UUID
data remove storage nullhaven:temp uuid_region
function nullhaven:storage/read_uuid_region with storage nullhaven:temp region_bind
execute unless data storage nullhaven:temp uuid_region.region store result storage nullhaven:temp region_bind.region int 1 run scoreboard players get #set_region nullhaven.temp
execute unless data storage nullhaven:temp uuid_region.region run function nullhaven:storage/write_uuid_region with storage nullhaven:temp region_bind

data remove storage nullhaven:temp stamp_call
$data modify storage nullhaven:temp stamp_call.slot set value "$(slot)"
execute store result storage nullhaven:temp stamp_call.region int 1 run scoreboard players get #set_region nullhaven.temp
summon minecraft:item ~ ~ ~ {Item:{id:"minecraft:stone",count:1},PickupDelay:32767s,Invulnerable:1b,NoGravity:1b,Tags:["nullhaven.region_edit"]}
function nullhaven:wand/stamp_slot with storage nullhaven:temp stamp_call
kill @e[tag=nullhaven.region_edit]
title @s actionbar [{"text":"Crafted Null Wand (Region ","color":"gray"},{"score":{"name":"#set_region","objective":"nullhaven.temp"},"color":"gold"},{"text":")","color":"gray"}]
