# Usage: /function nullhaven:set_wand_region {region: <int>} while holding a Null Wand
execute unless predicate nullhaven:holding_wand run return run title @s actionbar {"text":"Hold a Null Wand to set its region","color":"red"}
$scoreboard players set #set_region nullhaven.temp $(region)
execute if score #set_region nullhaven.temp matches ..-1 run scoreboard players set #set_region nullhaven.temp 0

function nullhaven:region/advance_counter
function nullhaven:region/bind_if_unbound

# Apply the region tag to the held wand without changing its mode or other components
data remove storage nullhaven:temp stamp_call
execute store result storage nullhaven:temp stamp_call.region int 1 run scoreboard players get #set_region nullhaven.temp
execute if items entity @s weapon.mainhand minecraft:netherite_pickaxe[minecraft:consumable={consume_seconds:65432.0f,animation:"none",has_consume_particles:false}] run data modify storage nullhaven:temp stamp_call.slot set value "weapon.mainhand"
execute unless items entity @s weapon.mainhand minecraft:netherite_pickaxe[minecraft:consumable={consume_seconds:65432.0f,animation:"none",has_consume_particles:false}] run data modify storage nullhaven:temp stamp_call.slot set value "weapon.offhand"

summon minecraft:item ~ ~ ~ {Item:{id:"minecraft:stone",count:1},PickupDelay:32767s,Invulnerable:1b,NoGravity:1b,Tags:["nullhaven.region_edit"]}
function nullhaven:wand/stamp_slot with storage nullhaven:temp stamp_call
kill @e[tag=nullhaven.region_edit]
title @s actionbar [{"text":"Wand region set to ","color":"gray"},{"score":{"name":"#set_region","objective":"nullhaven.temp"},"color":"gold"}]
