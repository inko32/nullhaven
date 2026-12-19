# Wait until the player has actually respawned (dead players have Health: 0.0f)
execute if data entity @s {Health: 0.0f} run return 0

scoreboard players set @s nullhaven.wand_restore 0
data remove storage nullhaven:temp wand_backup
data modify storage nullhaven:temp wand_backup.UUID set from entity @s UUID
function nullhaven:storage/read_wand_backup with storage nullhaven:temp wand_backup
execute unless data storage nullhaven:temp wand_backup.Items[0] run return 0

data remove storage nullhaven:temp restore_entry
data modify storage nullhaven:temp restore_entry set from storage nullhaven:temp wand_backup
function nullhaven:wand/restore_loop
title @s actionbar {"text":"Null Wand restored","color":"gold"}
