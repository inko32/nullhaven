$item replace entity @e[tag=nullhaven.region_edit,limit=1] container.0 from entity @s $(slot)
$data modify entity @e[tag=nullhaven.region_edit,limit=1] Item.components."minecraft:custom_data".nullhaven_region set value $(region)
$item replace entity @s $(slot) from entity @e[tag=nullhaven.region_edit,limit=1] container.0
