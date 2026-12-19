# Allocates the next available region and binds it to the executing player's UUID (internal, no args)
execute store result score #set_region nullhaven.temp run data get storage nullhaven:data next_region
scoreboard players operation #next_reg nullhaven.temp = #set_region nullhaven.temp
scoreboard players add #next_reg nullhaven.temp 1
execute store result storage nullhaven:data next_region int 1 run scoreboard players get #next_reg nullhaven.temp

data remove storage nullhaven:temp region_bind
data modify storage nullhaven:temp region_bind.UUID set from entity @s UUID
execute store result storage nullhaven:temp region_bind.region int 1 run scoreboard players get #set_region nullhaven.temp
function nullhaven:storage/write_uuid_region with storage nullhaven:temp region_bind
