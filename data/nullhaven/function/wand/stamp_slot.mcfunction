$item replace entity @e[tag=nullhaven.region_edit,limit=1] container.0 from entity @s $(slot)
$data modify entity @e[tag=nullhaven.region_edit,limit=1] Item.components."minecraft:custom_data".nullhaven_region set value $(region)
# Refresh the trailing tool line so it shows the newly stamped region number
$data modify entity @e[tag=nullhaven.region_edit,limit=1] Item.components."minecraft:lore"[-1] set value {text:"R - Right Click ",color:"dark_gray",italic:0b,extra:[{text:"Pickaxe",color:"green",italic:0b},{text:" #$(region)",color:"dark_blue",italic:0b}]}
$item replace entity @s $(slot) from entity @e[tag=nullhaven.region_edit,limit=1] container.0
