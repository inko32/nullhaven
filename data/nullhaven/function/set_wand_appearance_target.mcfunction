# Usage (works from the console and command blocks):
#   /data modify storage nullhaven:temp appearance_arg.item set value "minecraft:blaze_rod"
#   /data modify storage nullhaven:temp appearance_arg.target set value "@a"
#   /function nullhaven:set_wand_appearance_target
# Applies the item's model (item_model component) to the Null Wand held by every matched entity
# (mainhand preferred, else offhand).
# This entry point is NOT a macro; the selector is bound to the inner macro via
# "function ... with storage", which works regardless of how the running version
# treats macro functions called without inline arguments.
execute unless data storage nullhaven:temp appearance_arg.item run return run tellraw @a {"text":"[Nullhaven] Set an appearance first: /data modify storage nullhaven:temp appearance_arg.item set value \"<namespaced id>\"","color":"red"}
# Reject the literal placeholder left in command storage by old broken runs.
execute if data storage nullhaven:temp appearance_arg{item:"$(item)"} run return run tellraw @a {"text":"[Nullhaven] appearance_arg.item still contains the literal placeholder \"$(item)\" (leftover from an old failed run). Set it again: /data modify storage nullhaven:temp appearance_arg.item set value \"<namespaced id>\"","color":"red"}
execute unless data storage nullhaven:temp appearance_arg.target run return run tellraw @a {"text":"[Nullhaven] Set a target first: /data modify storage nullhaven:temp appearance_arg.target set value \"<selector>\"","color":"red"}

data remove storage nullhaven:temp appearance_arg.slot
scoreboard players set #wand_stamped nullhaven.temp 0
function nullhaven:set_wand_appearance_target_run with storage nullhaven:temp appearance_arg
execute if score #wand_stamped nullhaven.temp matches 0 run return run tellraw @a {"text":"[Nullhaven] No target is holding a Null Wand","color":"red"}

title @s actionbar [{"text":"Wand appearance set to ","color":"gray"},{"storage":"nullhaven:temp","nbt":"appearance_arg.item","color":"gold"}]
execute unless entity @s[type=player] run tellraw @a [{"text":"[Nullhaven] Wand appearance set to ","color":"gray"},{"storage":"nullhaven:temp","nbt":"appearance_arg.item","color":"gold"}]
