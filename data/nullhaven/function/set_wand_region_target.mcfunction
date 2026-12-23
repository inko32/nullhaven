# Usage: /function nullhaven:set_wand_region_target {region: <int>, target: "<selector>"}
# Stamps the region onto the Null Wand held by every matched entity (mainhand preferred, else offhand)
# and binds each wand-holding target's UUID to the region if they have no binding yet.
# Works from the console and command blocks.
# Example: /function nullhaven:set_wand_region_target {region: 5, target: "@a"}
$scoreboard players set #set_region nullhaven.temp $(region)
execute if score #set_region nullhaven.temp matches ..-1 run scoreboard players set #set_region nullhaven.temp 0

function nullhaven:region/advance_counter

data remove storage nullhaven:temp region_call
execute store result storage nullhaven:temp region_call.region int 1 run scoreboard players get #set_region nullhaven.temp

# Bind each wand-holding target's UUID to the region if they have no binding yet
$execute as $(target) if predicate nullhaven:holding_wand run function nullhaven:region/bind_if_unbound

# Stamp the region onto the wand each target is holding
scoreboard players set #wand_stamped nullhaven.temp 0
$execute as $(target) at @s run function nullhaven:wand/stamp_region_held
execute if score #wand_stamped nullhaven.temp matches 0 run return run tellraw @a {"text":"[Nullhaven] No target is holding a Null Wand","color":"red"}

title @s actionbar [{"text":"Wand region set to ","color":"gray"},{"score":{"name":"#set_region","objective":"nullhaven.temp"},"color":"gold"}]
execute unless entity @s[type=player] run tellraw @a [{"text":"[Nullhaven] Wand region set to ","color":"gray"},{"score":{"name":"#set_region","objective":"nullhaven.temp"},"color":"gold"}]
