# Poll the staged head until the game fills in profile.id from the usercache
execute store result score #user_wait nullhaven.temp run data get storage nullhaven:temp user_arg.wait
scoreboard players add #user_wait nullhaven.temp 1
execute store result storage nullhaven:data user_queue[0].wait int 1 run scoreboard players get #user_wait nullhaven.temp

data remove storage nullhaven:temp user_arg.UUID
execute in minecraft:overworld positioned 0 319 0 run data modify storage nullhaven:temp user_arg.UUID set from block ~ ~ ~ profile.id

# Resolved: bind the UUID and clean up the staged head
execute if data storage nullhaven:temp user_arg.UUID run return run function nullhaven:user/finish_offline_bind

# Unknown name: give up after ~4 seconds and clean up the staged head
execute if score #user_wait nullhaven.temp matches 80.. run tellraw @a [{"text":"[Nullhaven] Unknown user '","color":"red"},{"nbt":"user_arg.user","storage":"nullhaven:temp"},{"text":"' (not online and not found in the server connection history)","color":"red"}]
execute if score #user_wait nullhaven.temp matches 80.. run return run function nullhaven:user/abort_offline_bind
