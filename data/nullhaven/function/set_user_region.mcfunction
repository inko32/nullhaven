# Usage: /function nullhaven:set_user_region {region: <int>, user: "<name>"}
# Binds that player's UUID to the region (online players resolve instantly; offline names
# resolve through a staged player head filled from the server usercache).
# Works from the console and command blocks.
$scoreboard players set #set_region nullhaven.temp $(region)
execute if score #set_region nullhaven.temp matches ..-1 run scoreboard players set #set_region nullhaven.temp 0

function nullhaven:region/advance_counter

data remove storage nullhaven:temp user_arg
$data modify storage nullhaven:temp user_arg.user set value "$(user)"
execute if data storage nullhaven:temp user_arg{user: ""} run return run tellraw @a {"text":"[Nullhaven] set_user_region needs a non-empty 'user' argument","color":"red"}
function nullhaven:user/bind_user_region with storage nullhaven:temp user_arg
