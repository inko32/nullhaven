# Bind the player's UUID to this wand's region on first travel if not yet bound
execute store result score #set_region nullhaven.temp run data get storage nullhaven:temp wand_region.region
function nullhaven:region/bind_if_unbound

# Record current location as the return anchor. When already inside the void this is a
# cross-region shift, so skip saving to keep the original overworld/nether/end anchor.
execute unless predicate nullhaven:in_void run function nullhaven:storage/save_anchor

# Compute platform origin X = region * 5120 and arrive at that region
function nullhaven:teleport/go_to_wand_region

scoreboard players set @s nullhaven.cd 40
tag @s add nullhaven.portal_lock
title @s actionbar [{"text":"Entered Nullhaven (Region ","color":"light_purple"},{"score":{"name":"#wand_region","objective":"nullhaven.temp"},"color":"gold"},{"text":")","color":"light_purple"}]
return 1
