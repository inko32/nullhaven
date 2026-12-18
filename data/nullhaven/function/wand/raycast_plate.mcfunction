execute if score #plate_hit nullhaven.temp matches 1 run return 0
scoreboard players add #ray nullhaven.temp 1
execute if score #ray nullhaven.temp matches 121.. run return 0

# Step 0.05 blocks so the thin (1/16 block = 0.0625) pressure plate hitbox is never skipped
execute if block ^ ^ ^0.05 #nullhaven:portal_blocks positioned ^ ^ ^0.05 align xyz run return run function nullhaven:portal/create

execute positioned ^ ^ ^0.05 run function nullhaven:wand/raycast_plate
