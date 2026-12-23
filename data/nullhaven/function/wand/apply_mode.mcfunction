# Applies mode_edit {enchantments, lore, attribute_modifiers} from storage nullhaven:temp to the held wand via a temp item entity
# Preserves custom_data.nullhaven_region, item_model (appearance) and any renames
summon minecraft:item ~ ~ ~ {Item:{id:"minecraft:stone",count:1},PickupDelay:32767s,Invulnerable:1b,NoGravity:1b,Tags:["nullhaven.mode_edit"]}
execute if items entity @s weapon.mainhand minecraft:netherite_pickaxe[minecraft:consumable={consume_seconds:65432.0f,animation:"none",has_consume_particles:false}] run item replace entity @e[tag=nullhaven.mode_edit,limit=1] container.0 from entity @s weapon.mainhand
execute unless items entity @s weapon.mainhand minecraft:netherite_pickaxe[minecraft:consumable={consume_seconds:65432.0f,animation:"none",has_consume_particles:false}] run item replace entity @e[tag=nullhaven.mode_edit,limit=1] container.0 from entity @s weapon.offhand

$data modify entity @e[tag=nullhaven.mode_edit,limit=1] Item.components."minecraft:enchantments" set value $(enchantments)
$data modify entity @e[tag=nullhaven.mode_edit,limit=1] Item.components."minecraft:lore" set value $(lore)
$data modify entity @e[tag=nullhaven.mode_edit,limit=1] Item.components."minecraft:attribute_modifiers" set value $(attribute_modifiers)
execute unless data entity @e[tag=nullhaven.mode_edit,limit=1] Item.components."minecraft:custom_data".nullhaven_region run data modify entity @e[tag=nullhaven.mode_edit,limit=1] Item.components."minecraft:custom_data".nullhaven_region set value 0

# Rebuild the trailing tool line ("R - Right Click <green>Pickaxe</green> <dark_blue>#<n></dark_blue>") from the wand's own region
data modify entity @e[tag=nullhaven.mode_edit,limit=1] Item.components."minecraft:lore" append value {text:"R - Right Click ",color:"dark_gray",italic:0b,extra:[{text:"Pickaxe",color:"green",italic:0b},{text:" #",color:"dark_blue",italic:0b},{text:"",color:"dark_blue",italic:0b}]}
data modify entity @e[tag=nullhaven.mode_edit,limit=1] Item.components."minecraft:lore"[-1].extra[2].text set string from entity @e[tag=nullhaven.mode_edit,limit=1] Item.components."minecraft:custom_data".nullhaven_region

execute if items entity @s weapon.mainhand minecraft:netherite_pickaxe[minecraft:consumable={consume_seconds:65432.0f,animation:"none",has_consume_particles:false}] run item replace entity @s weapon.mainhand from entity @e[tag=nullhaven.mode_edit,limit=1] container.0
execute unless items entity @s weapon.mainhand minecraft:netherite_pickaxe[minecraft:consumable={consume_seconds:65432.0f,animation:"none",has_consume_particles:false}] run item replace entity @s weapon.offhand from entity @e[tag=nullhaven.mode_edit,limit=1] container.0
kill @e[tag=nullhaven.mode_edit]
return 1
