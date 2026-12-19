# Allocate a fresh region for a newly crafted wand
execute store result score #set_region nullhaven.temp run data get storage nullhaven:data next_region
function nullhaven:region/advance_counter
function nullhaven:region/bind_if_unbound

data remove storage nullhaven:temp stamp_call
$data modify storage nullhaven:temp stamp_call.slot set value "$(slot)"
execute store result storage nullhaven:temp stamp_call.region int 1 run scoreboard players get #set_region nullhaven.temp
summon minecraft:item ~ ~ ~ {Item:{id:"minecraft:stone",count:1},PickupDelay:32767s,Invulnerable:1b,NoGravity:1b,Tags:["nullhaven.region_edit"]}
function nullhaven:wand/stamp_slot with storage nullhaven:temp stamp_call
kill @e[tag=nullhaven.region_edit]
title @s actionbar [{"text":"Crafted Null Wand (Region ","color":"gray"},{"score":{"name":"#set_region","objective":"nullhaven.temp"},"color":"gold"},{"text":")","color":"gray"}]
