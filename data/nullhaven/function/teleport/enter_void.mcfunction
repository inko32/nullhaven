# Bind the player's UUID to this wand's region on first travel if not yet bound
data remove storage nullhaven:temp region_bind
data modify storage nullhaven:temp region_bind.UUID set from entity @s UUID
data remove storage nullhaven:temp uuid_region
function nullhaven:storage/read_uuid_region with storage nullhaven:temp region_bind
execute unless data storage nullhaven:temp uuid_region.region store result storage nullhaven:temp region_bind.region int 1 run data get storage nullhaven:temp wand_region.region
execute unless data storage nullhaven:temp uuid_region.region run function nullhaven:storage/write_uuid_region with storage nullhaven:temp region_bind

# Record current location as the return anchor
function nullhaven:storage/save_anchor

# Compute platform origin X = region * 5120 and arrive at that region
execute store result score #wand_region nullhaven.temp run data get storage nullhaven:temp wand_region.region
execute if score #wand_region nullhaven.temp matches ..-1 run scoreboard players set #wand_region nullhaven.temp 0
scoreboard players operation #region_x nullhaven.temp = #wand_region nullhaven.temp
scoreboard players operation #region_x nullhaven.temp *= #5120 nullhaven.temp
data remove storage nullhaven:temp region_pos
execute store result storage nullhaven:temp region_pos.x int 1 run scoreboard players get #region_x nullhaven.temp
function nullhaven:teleport/arrive_region with storage nullhaven:temp region_pos

scoreboard players set @s nullhaven.cd 40
tag @s add nullhaven.portal_lock
title @s actionbar [{"text":"Entered Nullhaven (Region ","color":"light_purple"},{"score":{"name":"#wand_region","objective":"nullhaven.temp"},"color":"gold"},{"text":")","color":"light_purple"}]
return 1
