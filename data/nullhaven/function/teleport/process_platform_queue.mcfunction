execute unless data storage nullhaven:data platform_queue[0] run return 0
data remove storage nullhaven:temp platform_arg
data modify storage nullhaven:temp platform_arg set from storage nullhaven:data platform_queue[0]
function nullhaven:teleport/process_one_platform with storage nullhaven:temp platform_arg
