# Usage: /function nullhaven:set_uuid_region {region: <int>} (run as a player)
$scoreboard players set #set_region nullhaven.temp $(region)

function nullhaven:region/advance_counter

data remove storage nullhaven:temp region_bind
data modify storage nullhaven:temp region_bind.UUID set from entity @s UUID
execute store result storage nullhaven:temp region_bind.region int 1 run scoreboard players get #set_region nullhaven.temp
function nullhaven:storage/write_uuid_region with storage nullhaven:temp region_bind

title @s actionbar [{"text":"Bound your UUID to Nullhaven region ","color":"gray"},{"score":{"name":"#set_region","objective":"nullhaven.temp"},"color":"gold"}]
