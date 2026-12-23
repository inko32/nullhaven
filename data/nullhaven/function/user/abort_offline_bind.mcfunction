# Give up on an unresolvable username: clean up the staged head and drop the queue entry
execute in minecraft:overworld run setblock 0 319 0 minecraft:air
data remove storage nullhaven:data user_queue[0]
