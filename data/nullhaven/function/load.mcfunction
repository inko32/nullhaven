scoreboard objectives add nullhaven.cd dummy "Nullhaven Teleport Cooldown"
scoreboard objectives add nullhaven.temp dummy "Nullhaven Temp Variables"
scoreboard objectives add nullhaven.jump dummy "Nullhaven Jump Grace Window"
scoreboard objectives add nullhaven.death deathCount
scoreboard objectives add nullhaven.wand_restore dummy "Nullhaven Wand Death Restore"
scoreboard objectives add nullhaven.platform_wait dummy "Nullhaven Platform Load Wait"
scoreboard players set #tick nullhaven.temp 0
scoreboard players set #5120 nullhaven.temp 5120
execute unless data storage nullhaven:data players run data modify storage nullhaven:data players set value []
execute unless data storage nullhaven:data wand_backups run data modify storage nullhaven:data wand_backups set value []
execute unless data storage nullhaven:data player_regions run data modify storage nullhaven:data player_regions set value []
execute unless data storage nullhaven:data next_region run data modify storage nullhaven:data next_region set value 0
execute unless data storage nullhaven:data platform_queue run data modify storage nullhaven:data platform_queue set value []
tellraw @a [{"text":"[Nullhaven]","color":"light_purple"},{"text":" Datapack loaded. Craft a Null Wand with 2x Iron Ingots + 1x Stick + 1x Diamond.","color":"gray"}]
