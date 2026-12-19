data modify storage nullhaven:temp mode_edit.enchantments set value {"minecraft:efficiency":64,"minecraft:silk_touch":1,"minecraft:looting":10}
data modify storage nullhaven:temp mode_edit.lore set value [{text:"R: Toggle ",color:"gray",italic:false,extra:[{text:"Fortune",color:"gray"},{text:"/Silk-touch",color:"aqua"}]},{text:"Jump+R: Night Vision & Health",color:"gray",italic:false},{text:"Sneak+R: Enter / Exit Nullhaven",color:"gray",italic:false},{text:"Sneak+R Entity: Teleport Entity",color:"gray",italic:false},{text:"R LW Pressure Plate: Make Portal",color:"gray",italic:false},{text:"R - Right Click",color:"dark_gray",italic:false}]
function nullhaven:wand/apply_mode with storage nullhaven:temp mode_edit

scoreboard players set @s nullhaven.cd 8
title @s actionbar {"text":"Mode: Silk Touch","color":"aqua"}
playsound minecraft:block.amethyst_block.resonate player @s ~ ~ ~ 1 1.5
particle minecraft:happy_villager ~ ~1 ~ 0.3 0.5 0.3 0.05 12 force
return 1
