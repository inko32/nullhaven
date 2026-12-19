# Binds the executing entity's UUID to #set_region nullhaven.temp if not yet bound; leaves region_bind populated
data remove storage nullhaven:temp region_bind
data modify storage nullhaven:temp region_bind.UUID set from entity @s UUID
data remove storage nullhaven:temp uuid_region
function nullhaven:storage/read_uuid_region with storage nullhaven:temp region_bind
execute unless data storage nullhaven:temp uuid_region.region store result storage nullhaven:temp region_bind.region int 1 run scoreboard players get #set_region nullhaven.temp
execute unless data storage nullhaven:temp uuid_region.region run function nullhaven:storage/write_uuid_region with storage nullhaven:temp region_bind
