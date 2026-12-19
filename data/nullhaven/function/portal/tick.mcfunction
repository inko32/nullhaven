# Unregister if the pressure plate was broken or replaced
execute unless block ~ ~ ~ #nullhaven:portal_blocks run return run function nullhaven:portal/destroy

# Read this portal's region (default 0 for legacy markers) to pass directly to stepping entities
data modify storage nullhaven:temp portal_data set value {region: 0}
data modify storage nullhaven:temp portal_data.region set from entity @s data.region

# Check the exact block at each nearby entity's feet position; avoids bounding-box edge false positives
execute as @e[dx=1,dy=1.5,dz=1,type=!#nullhaven:portal_ignored] at @s if block ~ ~ ~ #nullhaven:portal_blocks run function nullhaven:portal/try_teleport with storage nullhaven:temp portal_data

# Ambient portal particles
execute if predicate nullhaven:every_4_ticks run function nullhaven:portal/particles
