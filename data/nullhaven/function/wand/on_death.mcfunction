scoreboard players set @s nullhaven.death 0

# If keepInventory is enabled, the wand is still in the player's inventory
execute if data entity @s Inventory[{components:{"minecraft:consumable":{consume_seconds:65432.0f}}}] run return 0

data remove storage nullhaven:temp wand_backup
data modify storage nullhaven:temp wand_backup.UUID set from entity @s UUID
function nullhaven:storage/read_wand_backup with storage nullhaven:temp wand_backup
execute unless data storage nullhaven:temp wand_backup.Items[0] run return 0

# Remove the freshly dropped wand entities from the death spot
kill @e[type=minecraft:item,distance=..6,nbt={Age:0s,Item:{id:"minecraft:netherite_pickaxe",components:{"minecraft:consumable":{consume_seconds:65432.0f}}}}]

# Restore the backed-up wand(s) once the player respawns
scoreboard players set @s nullhaven.wand_restore 1
