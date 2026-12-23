# Copies the wand from $(slot) to a temp item entity, sets item_model from
# storage nullhaven:temp appearance_arg.item, copies it back.
# Safety: if the temp entity does not hold a valid wand at any checkpoint, we abort
# WITHOUT touching the player's slot.
summon minecraft:item ~ ~ ~ {Item:{id:"minecraft:stone",count:1},PickupDelay:32767s,Invulnerable:1b,NoGravity:1b,Tags:["nullhaven.appearance_edit"]}
$item replace entity @e[tag=nullhaven.appearance_edit,limit=1] container.0 from entity @s $(slot)

execute unless items entity @e[tag=nullhaven.appearance_edit,limit=1] container.0 minecraft:netherite_pickaxe[minecraft:consumable={consume_seconds:65432.0,animation:"none",has_consume_particles:false}] run kill @e[tag=nullhaven.appearance_edit]
execute unless items entity @e[tag=nullhaven.appearance_edit,limit=1] container.0 minecraft:netherite_pickaxe[minecraft:consumable={consume_seconds:65432.0,animation:"none",has_consume_particles:false}] run return run tellraw @a {"text":"[Nullhaven] set_wand_appearance failed: wand was not copied to the temp entity; your wand was not modified","color":"red"}

# Read the id straight from storage (no macro binding) — the entry function validated it
data modify entity @e[tag=nullhaven.appearance_edit,limit=1] Item.components."minecraft:item_model" set from storage nullhaven:temp appearance_arg.item

execute unless data entity @e[tag=nullhaven.appearance_edit,limit=1] Item.components."minecraft:item_model" run kill @e[tag=nullhaven.appearance_edit]
execute unless data entity @e[tag=nullhaven.appearance_edit,limit=1] Item.components."minecraft:item_model" run return run tellraw @a {"text":"[Nullhaven] set_wand_appearance failed: invalid item id (item_model was rejected); your wand was not modified","color":"red"}

$item replace entity @s $(slot) from entity @e[tag=nullhaven.appearance_edit,limit=1] container.0
kill @e[tag=nullhaven.appearance_edit]
scoreboard players set #wand_stamped nullhaven.temp 1
