# Run as the wand holder, positioned at them. Stamps custom_data.nullhaven_region on the held wand.
# Reads the region value from storage nullhaven:temp region_call (set by set_wand_region).
data remove storage nullhaven:temp stamp_call
data modify storage nullhaven:temp stamp_call set from storage nullhaven:temp region_call
execute if items entity @s weapon.mainhand minecraft:netherite_pickaxe[minecraft:consumable={consume_seconds:65432.0,animation:"none",has_consume_particles:false}] run data modify storage nullhaven:temp stamp_call.slot set value "weapon.mainhand"
execute unless data storage nullhaven:temp stamp_call.slot if items entity @s weapon.offhand minecraft:netherite_pickaxe[minecraft:consumable={consume_seconds:65432.0,animation:"none",has_consume_particles:false}] run data modify storage nullhaven:temp stamp_call.slot set value "weapon.offhand"
execute unless data storage nullhaven:temp stamp_call.slot run return 0

summon minecraft:item ~ ~ ~ {Item:{id:"minecraft:stone",count:1},PickupDelay:32767s,Invulnerable:1b,NoGravity:1b,Tags:["nullhaven.region_edit"]}
function nullhaven:wand/stamp_slot with storage nullhaven:temp stamp_call
kill @e[tag=nullhaven.region_edit]
scoreboard players set #wand_stamped nullhaven.temp 1
