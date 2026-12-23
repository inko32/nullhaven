# Bind storage nullhaven:temp user_arg.user to region #set_region.
# Online players resolve instantly; offline names resolve through a staged player head
# whose UUID the game fills in from the server usercache.
execute store result storage nullhaven:temp user_arg.region int 1 run scoreboard players get #set_region nullhaven.temp

# Try an online player first (exact name selector)
$data modify storage nullhaven:temp user_arg.UUID set from entity @a[name=$(user),limit=1] UUID
execute if data storage nullhaven:temp user_arg.UUID run return run function nullhaven:user/finish_bind

# Only one offline resolve can run at a time (they share a staging spot)
execute if data storage nullhaven:data user_queue[0] run return run tellraw @a {"text":"[Nullhaven] Another user resolve is already in progress","color":"red"}

data modify storage nullhaven:temp user_arg.wait set value 0
function nullhaven:user/stage_head with storage nullhaven:temp user_arg
data modify storage nullhaven:data user_queue append from storage nullhaven:temp user_arg
tellraw @a [{"text":"[Nullhaven] Resolving user '","color":"gray"},{"nbt":"user_arg.user","storage":"nullhaven:temp"},{"text":"' from the server usercache...","color":"gray"}]
