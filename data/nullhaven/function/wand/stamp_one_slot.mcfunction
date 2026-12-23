# Stamp a newly crafted wand with the player's region, allocating a fresh one only if unbound
data remove storage nullhaven:temp region_bind
data modify storage nullhaven:temp region_bind.UUID set from entity @s UUID
data remove storage nullhaven:temp uuid_region
function nullhaven:storage/read_uuid_region with storage nullhaven:temp region_bind
execute unless data storage nullhaven:temp uuid_region.region run function nullhaven:storage/allocate_uuid_region
execute unless data storage nullhaven:temp uuid_region.region run data modify storage nullhaven:temp uuid_region set from storage nullhaven:temp region_bind
execute store result score #set_region nullhaven.temp run data get storage nullhaven:temp uuid_region.region

data remove storage nullhaven:temp stamp_call
$data modify storage nullhaven:temp stamp_call.slot set value "$(slot)"
execute store result storage nullhaven:temp stamp_call.region int 1 run scoreboard players get #set_region nullhaven.temp
summon minecraft:item ~ ~ ~ {Item:{id:"minecraft:stone",count:1},PickupDelay:32767s,Invulnerable:1b,NoGravity:1b,Tags:["nullhaven.region_edit"]}
function nullhaven:wand/stamp_slot with storage nullhaven:temp stamp_call
kill @e[tag=nullhaven.region_edit]
title @s actionbar [{"text":"Crafted Null Wand (Region ","color":"gray"},{"score":{"name":"#set_region","objective":"nullhaven.temp"},"color":"gold"},{"text":")","color":"gray"}]
