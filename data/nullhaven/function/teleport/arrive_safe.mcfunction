tp @s ~0.5 ~ ~0.5 ~ ~
particle minecraft:reverse_portal ~ ~1 ~ 0.3 0.6 0.3 0.05 40 force
playsound minecraft:entity.enderman.teleport player @s ~ ~ ~ 0.8 1.2
title @s actionbar {"text":"Returned to memory anchor","color":"aqua"}

# The memory anchor persists across returns (never consumed here); it is refreshed
# whenever the player enters Nullhaven from a vanilla dimension (see teleport/enter_void)
scoreboard players set @s nullhaven.cd 40
tag @s add nullhaven.portal_lock
return 1
