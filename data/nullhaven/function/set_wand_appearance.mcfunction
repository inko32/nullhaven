# Usage (run as a player holding a Null Wand):
#   /data modify storage nullhaven:temp appearance_arg.item set value "minecraft:blaze_rod"
#   /function nullhaven:set_wand_appearance
# <namespaced id> is any item whose model the wand should adopt, e.g. "minecraft:blaze_rod".
# The look is stored in the wand's item_model component, so it survives mode toggles,
# region edits, renames, death and backup restore.
# This function is intentionally NOT a macro: it reads the argument from command storage.
# Macro functions invoked from chat without inline arguments do not receive arguments
# (26.x runs them with the literal "$(item)" text), and the bad value persists in the
# world save once written, so storage-driven arguments are the only reliable interface.
# To restyle the wand of other entities, use nullhaven:set_wand_appearance_target.
execute unless entity @s[type=player] run return run tellraw @a {"text":"[Nullhaven] set_wand_appearance must be run as a player, or use nullhaven:set_wand_appearance_target","color":"red"}
execute unless data storage nullhaven:temp appearance_arg.item run return run tellraw @s {"text":"[Nullhaven] Set an appearance first: /data modify storage nullhaven:temp appearance_arg.item set value \"<namespaced id>\"","color":"red"}
# Reject the literal placeholder left in command storage by old broken runs.
execute if data storage nullhaven:temp appearance_arg{item:"$(item)"} run return run tellraw @s {"text":"[Nullhaven] appearance_arg.item still contains the literal placeholder \"$(item)\" (leftover from an old failed run). Set it again: /data modify storage nullhaven:temp appearance_arg.item set value \"<namespaced id>\"","color":"red"}
execute unless predicate nullhaven:holding_wand run return run title @s actionbar {"text":"Hold a Null Wand to set its appearance","color":"red"}

data remove storage nullhaven:temp appearance_arg.slot
scoreboard players set #wand_stamped nullhaven.temp 0
execute at @s run function nullhaven:wand/appearance_held with storage nullhaven:temp appearance_arg
execute if score #wand_stamped nullhaven.temp matches 0 run return run title @s actionbar {"text":"Hold a Null Wand to set its appearance","color":"red"}
title @s actionbar [{"text":"Wand appearance set to ","color":"gray"},{"storage":"nullhaven:temp","nbt":"appearance_arg.item","color":"gold"}]
