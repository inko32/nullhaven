execute unless data storage nullhaven:data user_queue[0] run return 0
data remove storage nullhaven:temp user_arg
data modify storage nullhaven:temp user_arg set from storage nullhaven:data user_queue[0]
function nullhaven:user/process_one
