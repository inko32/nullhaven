# Ensures storage nullhaven:data next_region is at least #set_region nullhaven.temp + 1
execute store result score #next_reg nullhaven.temp run data get storage nullhaven:data next_region
scoreboard players operation #next_reg nullhaven.temp > #set_region nullhaven.temp
scoreboard players add #next_reg nullhaven.temp 1
execute store result storage nullhaven:data next_region int 1 run scoreboard players get #next_reg nullhaven.temp
