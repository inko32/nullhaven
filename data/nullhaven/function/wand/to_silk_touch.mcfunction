# Edit the held wand via a temporary item entity so custom_data.region and any renames are preserved
summon minecraft:item ~ ~ ~ {Item:{id:"minecraft:stone",count:1},PickupDelay:32767s,Invulnerable:1b,NoGravity:1b,Tags:["nullhaven.mode_edit"]}
execute if data entity @s SelectedItem.components."minecraft:custom_data".nullhaven_wand run item replace entity @e[tag=nullhaven.mode_edit,limit=1] container.0 from entity @s weapon.mainhand
execute unless data entity @s SelectedItem.components."minecraft:custom_data".nullhaven_wand run item replace entity @e[tag=nullhaven.mode_edit,limit=1] container.0 from entity @s weapon.offhand

data modify entity @e[tag=nullhaven.mode_edit,limit=1] Item.components."minecraft:enchantments" set value {"minecraft:efficiency":64,"minecraft:silk_touch":1}
data modify entity @e[tag=nullhaven.mode_edit,limit=1] Item.components."minecraft:lore"[0] set value {text:"Mode: Silk Touch",color:"aqua",italic:false}
execute unless data entity @e[tag=nullhaven.mode_edit,limit=1] Item.components."minecraft:custom_data".region run data modify entity @e[tag=nullhaven.mode_edit,limit=1] Item.components."minecraft:custom_data".region set value 0

execute if data entity @s SelectedItem.components."minecraft:custom_data".nullhaven_wand run item replace entity @s weapon.mainhand from entity @e[tag=nullhaven.mode_edit,limit=1] container.0
execute unless data entity @s SelectedItem.components."minecraft:custom_data".nullhaven_wand run item replace entity @s weapon.offhand from entity @e[tag=nullhaven.mode_edit,limit=1] container.0
kill @e[tag=nullhaven.mode_edit]

scoreboard players set @s nullhaven.cd 8
title @s actionbar {"text":"Mode: Silk Touch","color":"aqua"}
playsound minecraft:block.amethyst_block.resonate player @s ~ ~ ~ 1 1.5
particle minecraft:happy_villager ~ ~1 ~ 0.3 0.5 0.3 0.05 12 force
return 1
