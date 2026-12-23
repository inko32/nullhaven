# UUID resolved from the staged head: clean up and bind
execute in minecraft:overworld run setblock 0 319 0 minecraft:air
data remove storage nullhaven:data user_queue[0]
function nullhaven:user/finish_bind
