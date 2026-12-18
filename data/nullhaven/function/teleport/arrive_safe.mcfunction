tp @s ~0.5 ~ ~0.5 ~ ~
particle minecraft:reverse_portal ~ ~1 ~ 0.3 0.6 0.3 0.05 40 force
playsound minecraft:entity.enderman.teleport player @s ~ ~ ~ 0.8 1.2
title @s actionbar {"text":"Returned to memory anchor","color":"aqua"}

# Consume the anchor after returning
data remove storage nullhaven:temp entry
data modify storage nullhaven:temp entry.UUID set from entity @s UUID
function nullhaven:storage/remove_player with storage nullhaven:temp entry
scoreboard players set @s nullhaven.cd 40
tag @s add nullhaven.portal_lock
return 1
