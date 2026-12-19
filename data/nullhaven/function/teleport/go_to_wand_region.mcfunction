# Reads storage nullhaven:temp wand_region.region (default 0, clamped >= 0) and teleports @s to that region's platform
execute unless data storage nullhaven:temp wand_region.region run data modify storage nullhaven:temp wand_region set value {region: 0}
execute store result score #wand_region nullhaven.temp run data get storage nullhaven:temp wand_region.region
execute if score #wand_region nullhaven.temp matches ..-1 run scoreboard players set #wand_region nullhaven.temp 0
scoreboard players operation #region_x nullhaven.temp = #wand_region nullhaven.temp
scoreboard players operation #region_x nullhaven.temp *= #5120 nullhaven.temp
data remove storage nullhaven:temp region_pos
execute store result storage nullhaven:temp region_pos.x int 1 run scoreboard players get #region_x nullhaven.temp
function nullhaven:teleport/arrive_region with storage nullhaven:temp region_pos
