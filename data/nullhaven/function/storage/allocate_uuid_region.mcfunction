# Allocates the next available region and binds it to the executing player's UUID (internal, no args)
execute store result score #set_region nullhaven.temp run data get storage nullhaven:data next_region
function nullhaven:region/advance_counter
function nullhaven:region/bind_if_unbound
data modify storage nullhaven:temp uuid_region set from storage nullhaven:temp region_bind
