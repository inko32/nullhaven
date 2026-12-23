# Run as the wand holder, positioned at them. Sets item_model=$(item) on the held wand
# (mainhand preferred, else offhand). Args are bound from storage nullhaven:temp appearance_arg.
data remove storage nullhaven:temp appearance_arg.slot
execute if items entity @s weapon.mainhand minecraft:netherite_pickaxe[minecraft:consumable={consume_seconds:65432.0,animation:"none",has_consume_particles:false}] run data modify storage nullhaven:temp appearance_arg.slot set value "weapon.mainhand"
execute unless data storage nullhaven:temp appearance_arg.slot if items entity @s weapon.offhand minecraft:netherite_pickaxe[minecraft:consumable={consume_seconds:65432.0,animation:"none",has_consume_particles:false}] run data modify storage nullhaven:temp appearance_arg.slot set value "weapon.offhand"
execute unless data storage nullhaven:temp appearance_arg.slot run return 0
return run function nullhaven:wand/appearance_slot with storage nullhaven:temp appearance_arg
