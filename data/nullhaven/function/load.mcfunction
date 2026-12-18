scoreboard objectives add nullhaven.cd dummy "Nullhaven Teleport Cooldown"
scoreboard objectives add nullhaven.temp dummy "Nullhaven Temp Variables"
scoreboard objectives add nullhaven.jump dummy "Nullhaven Jump Grace Window"
scoreboard players set #tick nullhaven.temp 0
execute unless data storage nullhaven:data players run data modify storage nullhaven:data players set value []
tellraw @a [{"text":"[Nullhaven]","color":"light_purple"},{"text":" Datapack loaded. Craft a Null Wand with 2x Iron Ingots + 1x Stick + 1x Diamond.","color":"gray"}]
