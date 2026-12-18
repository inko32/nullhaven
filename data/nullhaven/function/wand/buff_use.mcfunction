# Grant 8 minutes (9600 ticks) of Night Vision and Regeneration V (amplifier 4), hiding particles
effect give @s minecraft:night_vision 9600 0 true
effect give @s minecraft:regeneration 9600 4 true

scoreboard players set @s nullhaven.cd 20
title @s actionbar {"text":"Void Blessing: Night Vision & Regeneration (8m)","color":"light_purple"}
playsound minecraft:block.beacon.activate player @s ~ ~ ~ 0.7 1.6
particle minecraft:end_rod ~ ~1 ~ 0.3 0.5 0.3 0.05 15 force
return 1
