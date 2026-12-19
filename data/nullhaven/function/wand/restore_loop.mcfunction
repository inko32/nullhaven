execute unless data storage nullhaven:temp restore_entry.Items[0] run return 0

data remove storage nullhaven:temp restore_arg
data modify storage nullhaven:temp restore_arg.UUID set from storage nullhaven:temp restore_entry.UUID
data modify storage nullhaven:temp restore_arg.Item set from storage nullhaven:temp restore_entry.Items[0]
data remove storage nullhaven:temp restore_arg.Item.Slot
data remove storage nullhaven:temp restore_entry.Items[0]

execute at @s run function nullhaven:wand/summon_restore with storage nullhaven:temp restore_arg
function nullhaven:wand/restore_loop
