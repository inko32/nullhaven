# Usage: /function nullhaven:set_wand_region {region: <int>} while holding a Null Wand
execute unless predicate nullhaven:holding_wand run return run title @s actionbar {"text":"Hold a Null Wand to set its region","color":"red"}
$scoreboard players set #set_region nullhaven.temp $(region)

# Ensure next_region is at least #set_region + 1
execute store result score #next_reg nullhaven.temp run data get storage nullhaven:data next_region
scoreboard players operation #next_reg nullhaven.temp > #set_region nullhaven.temp
scoreboard players add #next_reg nullhaven.temp 1
execute store result storage nullhaven:data next_region int 1 run scoreboard players get #next_reg nullhaven.temp

# Bind the player's UUID if they do not have a region yet
data remove storage nullhaven:temp region_bind
data modify storage nullhaven:temp region_bind.UUID set from entity @s UUID
data remove storage nullhaven:temp uuid_region
function nullhaven:storage/read_uuid_region with storage nullhaven:temp region_bind
execute unless data storage nullhaven:temp uuid_region.region store result storage nullhaven:temp region_bind.region int 1 run scoreboard players get #set_region nullhaven.temp
execute unless data storage nullhaven:temp uuid_region.region run function nullhaven:storage/write_uuid_region with storage nullhaven:temp region_bind

# Apply the region tag to the held wand without changing its mode or other components
data remove storage nullhaven:temp stamp_call
execute store result storage nullhaven:temp stamp_call.region int 1 run scoreboard players get #set_region nullhaven.temp
execute if data entity @s SelectedItem.components."minecraft:custom_data".nullhaven_wand run data modify storage nullhaven:temp stamp_call.slot set value "weapon.mainhand"
execute unless data entity @s SelectedItem.components."minecraft:custom_data".nullhaven_wand run data modify storage nullhaven:temp stamp_call.slot set value "weapon.offhand"

summon minecraft:item ~ ~ ~ {Item:{id:"minecraft:stone",count:1},PickupDelay:32767s,Invulnerable:1b,NoGravity:1b,Tags:["nullhaven.region_edit"]}
function nullhaven:wand/stamp_slot with storage nullhaven:temp stamp_call
kill @e[tag=nullhaven.region_edit]
title @s actionbar [{"text":"Wand region set to ","color":"gray"},{"score":{"name":"#set_region","objective":"nullhaven.temp"},"color":"gold"}]
