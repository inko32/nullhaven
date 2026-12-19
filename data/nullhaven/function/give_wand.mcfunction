# Gives a Null Wand bound to the player's UUID region (allocating a new region if they have none yet)
data remove storage nullhaven:temp region_bind
data modify storage nullhaven:temp region_bind.UUID set from entity @s UUID
data remove storage nullhaven:temp uuid_region
function nullhaven:storage/read_uuid_region with storage nullhaven:temp region_bind

execute unless data storage nullhaven:temp uuid_region.region run function nullhaven:storage/allocate_uuid_region
execute unless data storage nullhaven:temp uuid_region.region run data modify storage nullhaven:temp uuid_region set from storage nullhaven:temp region_bind
function nullhaven:wand/give_region_wand with storage nullhaven:temp uuid_region
