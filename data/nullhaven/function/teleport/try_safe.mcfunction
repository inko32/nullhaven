execute if block ~ ~ ~ #nullhaven:unsafe_feet run return 0
execute if block ~ ~1 ~ #nullhaven:unsafe_feet run return 0
execute if block ~ ~-1 ~ #nullhaven:unsafe_ground run return 0

scoreboard players set #safe nullhaven.temp 1
function nullhaven:teleport/arrive_safe
return 1
