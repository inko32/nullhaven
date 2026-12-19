# Never overwrite the backup while the player is dead (waiting to respawn)
execute if data entity @s {Health: 0.0f} run return 0

data remove storage nullhaven:temp wand_entry
data modify storage nullhaven:temp wand_entry.UUID set from entity @s UUID
function nullhaven:storage/remove_wand_backup with storage nullhaven:temp wand_entry

# Only scan all slots if the player actually carries a Null Wand
execute unless data entity @s Inventory[{components:{"minecraft:consumable":{consume_seconds:65432.0f}}}] run return 0
data modify storage nullhaven:temp wand_entry.Items set value []
execute if data entity @s Inventory[{Slot:0b,components:{"minecraft:consumable":{consume_seconds:65432.0f}}}] run data modify storage nullhaven:temp wand_entry.Items append from entity @s Inventory[{Slot:0b}]
execute if data entity @s Inventory[{Slot:1b,components:{"minecraft:consumable":{consume_seconds:65432.0f}}}] run data modify storage nullhaven:temp wand_entry.Items append from entity @s Inventory[{Slot:1b}]
execute if data entity @s Inventory[{Slot:2b,components:{"minecraft:consumable":{consume_seconds:65432.0f}}}] run data modify storage nullhaven:temp wand_entry.Items append from entity @s Inventory[{Slot:2b}]
execute if data entity @s Inventory[{Slot:3b,components:{"minecraft:consumable":{consume_seconds:65432.0f}}}] run data modify storage nullhaven:temp wand_entry.Items append from entity @s Inventory[{Slot:3b}]
execute if data entity @s Inventory[{Slot:4b,components:{"minecraft:consumable":{consume_seconds:65432.0f}}}] run data modify storage nullhaven:temp wand_entry.Items append from entity @s Inventory[{Slot:4b}]
execute if data entity @s Inventory[{Slot:5b,components:{"minecraft:consumable":{consume_seconds:65432.0f}}}] run data modify storage nullhaven:temp wand_entry.Items append from entity @s Inventory[{Slot:5b}]
execute if data entity @s Inventory[{Slot:6b,components:{"minecraft:consumable":{consume_seconds:65432.0f}}}] run data modify storage nullhaven:temp wand_entry.Items append from entity @s Inventory[{Slot:6b}]
execute if data entity @s Inventory[{Slot:7b,components:{"minecraft:consumable":{consume_seconds:65432.0f}}}] run data modify storage nullhaven:temp wand_entry.Items append from entity @s Inventory[{Slot:7b}]
execute if data entity @s Inventory[{Slot:8b,components:{"minecraft:consumable":{consume_seconds:65432.0f}}}] run data modify storage nullhaven:temp wand_entry.Items append from entity @s Inventory[{Slot:8b}]
execute if data entity @s Inventory[{Slot:9b,components:{"minecraft:consumable":{consume_seconds:65432.0f}}}] run data modify storage nullhaven:temp wand_entry.Items append from entity @s Inventory[{Slot:9b}]
execute if data entity @s Inventory[{Slot:10b,components:{"minecraft:consumable":{consume_seconds:65432.0f}}}] run data modify storage nullhaven:temp wand_entry.Items append from entity @s Inventory[{Slot:10b}]
execute if data entity @s Inventory[{Slot:11b,components:{"minecraft:consumable":{consume_seconds:65432.0f}}}] run data modify storage nullhaven:temp wand_entry.Items append from entity @s Inventory[{Slot:11b}]
execute if data entity @s Inventory[{Slot:12b,components:{"minecraft:consumable":{consume_seconds:65432.0f}}}] run data modify storage nullhaven:temp wand_entry.Items append from entity @s Inventory[{Slot:12b}]
execute if data entity @s Inventory[{Slot:13b,components:{"minecraft:consumable":{consume_seconds:65432.0f}}}] run data modify storage nullhaven:temp wand_entry.Items append from entity @s Inventory[{Slot:13b}]
execute if data entity @s Inventory[{Slot:14b,components:{"minecraft:consumable":{consume_seconds:65432.0f}}}] run data modify storage nullhaven:temp wand_entry.Items append from entity @s Inventory[{Slot:14b}]
execute if data entity @s Inventory[{Slot:15b,components:{"minecraft:consumable":{consume_seconds:65432.0f}}}] run data modify storage nullhaven:temp wand_entry.Items append from entity @s Inventory[{Slot:15b}]
execute if data entity @s Inventory[{Slot:16b,components:{"minecraft:consumable":{consume_seconds:65432.0f}}}] run data modify storage nullhaven:temp wand_entry.Items append from entity @s Inventory[{Slot:16b}]
execute if data entity @s Inventory[{Slot:17b,components:{"minecraft:consumable":{consume_seconds:65432.0f}}}] run data modify storage nullhaven:temp wand_entry.Items append from entity @s Inventory[{Slot:17b}]
execute if data entity @s Inventory[{Slot:18b,components:{"minecraft:consumable":{consume_seconds:65432.0f}}}] run data modify storage nullhaven:temp wand_entry.Items append from entity @s Inventory[{Slot:18b}]
execute if data entity @s Inventory[{Slot:19b,components:{"minecraft:consumable":{consume_seconds:65432.0f}}}] run data modify storage nullhaven:temp wand_entry.Items append from entity @s Inventory[{Slot:19b}]
execute if data entity @s Inventory[{Slot:20b,components:{"minecraft:consumable":{consume_seconds:65432.0f}}}] run data modify storage nullhaven:temp wand_entry.Items append from entity @s Inventory[{Slot:20b}]
execute if data entity @s Inventory[{Slot:21b,components:{"minecraft:consumable":{consume_seconds:65432.0f}}}] run data modify storage nullhaven:temp wand_entry.Items append from entity @s Inventory[{Slot:21b}]
execute if data entity @s Inventory[{Slot:22b,components:{"minecraft:consumable":{consume_seconds:65432.0f}}}] run data modify storage nullhaven:temp wand_entry.Items append from entity @s Inventory[{Slot:22b}]
execute if data entity @s Inventory[{Slot:23b,components:{"minecraft:consumable":{consume_seconds:65432.0f}}}] run data modify storage nullhaven:temp wand_entry.Items append from entity @s Inventory[{Slot:23b}]
execute if data entity @s Inventory[{Slot:24b,components:{"minecraft:consumable":{consume_seconds:65432.0f}}}] run data modify storage nullhaven:temp wand_entry.Items append from entity @s Inventory[{Slot:24b}]
execute if data entity @s Inventory[{Slot:25b,components:{"minecraft:consumable":{consume_seconds:65432.0f}}}] run data modify storage nullhaven:temp wand_entry.Items append from entity @s Inventory[{Slot:25b}]
execute if data entity @s Inventory[{Slot:26b,components:{"minecraft:consumable":{consume_seconds:65432.0f}}}] run data modify storage nullhaven:temp wand_entry.Items append from entity @s Inventory[{Slot:26b}]
execute if data entity @s Inventory[{Slot:27b,components:{"minecraft:consumable":{consume_seconds:65432.0f}}}] run data modify storage nullhaven:temp wand_entry.Items append from entity @s Inventory[{Slot:27b}]
execute if data entity @s Inventory[{Slot:28b,components:{"minecraft:consumable":{consume_seconds:65432.0f}}}] run data modify storage nullhaven:temp wand_entry.Items append from entity @s Inventory[{Slot:28b}]
execute if data entity @s Inventory[{Slot:29b,components:{"minecraft:consumable":{consume_seconds:65432.0f}}}] run data modify storage nullhaven:temp wand_entry.Items append from entity @s Inventory[{Slot:29b}]
execute if data entity @s Inventory[{Slot:30b,components:{"minecraft:consumable":{consume_seconds:65432.0f}}}] run data modify storage nullhaven:temp wand_entry.Items append from entity @s Inventory[{Slot:30b}]
execute if data entity @s Inventory[{Slot:31b,components:{"minecraft:consumable":{consume_seconds:65432.0f}}}] run data modify storage nullhaven:temp wand_entry.Items append from entity @s Inventory[{Slot:31b}]
execute if data entity @s Inventory[{Slot:32b,components:{"minecraft:consumable":{consume_seconds:65432.0f}}}] run data modify storage nullhaven:temp wand_entry.Items append from entity @s Inventory[{Slot:32b}]
execute if data entity @s Inventory[{Slot:33b,components:{"minecraft:consumable":{consume_seconds:65432.0f}}}] run data modify storage nullhaven:temp wand_entry.Items append from entity @s Inventory[{Slot:33b}]
execute if data entity @s Inventory[{Slot:34b,components:{"minecraft:consumable":{consume_seconds:65432.0f}}}] run data modify storage nullhaven:temp wand_entry.Items append from entity @s Inventory[{Slot:34b}]
execute if data entity @s Inventory[{Slot:35b,components:{"minecraft:consumable":{consume_seconds:65432.0f}}}] run data modify storage nullhaven:temp wand_entry.Items append from entity @s Inventory[{Slot:35b}]
execute if data entity @s Inventory[{Slot:36b,components:{"minecraft:consumable":{consume_seconds:65432.0f}}}] run data modify storage nullhaven:temp wand_entry.Items append from entity @s Inventory[{Slot:36b}]
execute if data entity @s Inventory[{Slot:37b,components:{"minecraft:consumable":{consume_seconds:65432.0f}}}] run data modify storage nullhaven:temp wand_entry.Items append from entity @s Inventory[{Slot:37b}]
execute if data entity @s Inventory[{Slot:38b,components:{"minecraft:consumable":{consume_seconds:65432.0f}}}] run data modify storage nullhaven:temp wand_entry.Items append from entity @s Inventory[{Slot:38b}]
execute if data entity @s Inventory[{Slot:39b,components:{"minecraft:consumable":{consume_seconds:65432.0f}}}] run data modify storage nullhaven:temp wand_entry.Items append from entity @s Inventory[{Slot:39b}]
execute if data entity @s Inventory[{Slot:40b,components:{"minecraft:consumable":{consume_seconds:65432.0f}}}] run data modify storage nullhaven:temp wand_entry.Items append from entity @s Inventory[{Slot:40b}]
execute unless data storage nullhaven:temp wand_entry.Items[0] run return 0
data modify storage nullhaven:data wand_backups append from storage nullhaven:temp wand_entry
data remove storage nullhaven:temp wand_entry
