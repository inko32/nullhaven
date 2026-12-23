# Bind storage nullhaven:temp user_arg.UUID to region user_arg.region
data remove storage nullhaven:temp region_bind
data modify storage nullhaven:temp region_bind set from storage nullhaven:temp user_arg
data remove storage nullhaven:temp region_bind.user
data remove storage nullhaven:temp region_bind.wait
function nullhaven:storage/write_uuid_region with storage nullhaven:temp region_bind

tellraw @a [{"text":"[Nullhaven] Bound user '","color":"gray"},{"nbt":"user_arg.user","storage":"nullhaven:temp"},{"text":"' to region ","color":"gray"},{"nbt":"user_arg.region","storage":"nullhaven:temp","color":"gold"}]
