data modify storage nullhaven:temp mode_edit.enchantments set value {"minecraft:efficiency":64,"minecraft:silk_touch":1,"minecraft:looting":10}
# Silk Touch is the capture mode: 1 attack damage total (base 1 + 0) so sneak+left-click persists mobs instead of killing them
data modify storage nullhaven:temp mode_edit.attribute_modifiers set value [{type:"minecraft:attack_damage",id:"nullhaven:wand_attack_damage",amount:0.0,operation:"add_value",slot:"mainhand"},{type:"minecraft:attack_speed",id:"nullhaven:wand_attack_speed",amount:-1.5,operation:"add_value",slot:"mainhand"}]
data modify storage nullhaven:temp mode_edit.lore set value [{text:"R: Toggle ",color:"gray",italic:false,extra:[{text:"Fortune",color:"gray"},{text:"/Silk-touch",color:"aqua"}]},{text:"Jump+R: Night Vision & Health",color:"gray",italic:false},{text:"Sneak+R: Enter / Exit Nullhaven",color:"gray",italic:false},{text:"Sneak+R Entity: Teleport Entity",color:"gray",italic:false},{text:"R LW Pressure Plate: Make Portal",color:"gray",italic:false},{text:"Sneak+L: Persist Mob (1 dmg)",color:"aqua",italic:false},{text:"R - Right Click",color:"dark_gray",italic:false}]
function nullhaven:wand/apply_mode with storage nullhaven:temp mode_edit

scoreboard players set @s nullhaven.cd 8
title @s actionbar {"text":"Mode: Silk Touch","color":"aqua"}
playsound minecraft:block.amethyst_block.resonate player @s ~ ~ ~ 1 1.5
particle minecraft:happy_villager ~ ~1 ~ 0.3 0.5 0.3 0.05 12 force
return 1
