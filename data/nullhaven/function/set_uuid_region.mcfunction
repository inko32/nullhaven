# Usage: /function nullhaven:set_uuid_region {region: <int>}   (run as a player)
# Binds YOUR UUID to the region. To bind another player by name (works from the console),
# use /function nullhaven:set_user_region {region: <int>, user: "<name>"}
$scoreboard players set #set_region nullhaven.temp $(region)
execute if score #set_region nullhaven.temp matches ..-1 run scoreboard players set #set_region nullhaven.temp 0

function nullhaven:region/advance_counter

# The executor must be a player (command blocks and the console have no UUID)
execute unless entity @s[type=player] run return run tellraw @a {"text":"[Nullhaven] set_uuid_region must be run as a player, or use nullhaven:set_user_region","color":"red"}

data remove storage nullhaven:temp region_bind
data modify storage nullhaven:temp region_bind.UUID set from entity @s UUID
execute store result storage nullhaven:temp region_bind.region int 1 run scoreboard players get #set_region nullhaven.temp
function nullhaven:storage/write_uuid_region with storage nullhaven:temp region_bind

title @s actionbar [{"text":"Bound your UUID to Nullhaven region ","color":"gray"},{"score":{"name":"#set_region","objective":"nullhaven.temp"},"color":"gold"}]
