# Debug helper: /function nullhaven:portal/inspect
# shortcut of: /data get entity @e[type=marker,tag=nullhaven.portal,limit=1,sort=nearest]
execute at @s unless entity @e[type=marker,tag=nullhaven.portal,limit=1,sort=nearest] run return run tellraw @s {"text":"[Nullhaven] No portal marker found.","color":"red"}
tellraw @s {"text":"[Nullhaven] Nearest portal marker: ","color":"gray","extra":[{"nbt":"{}","entity":"@e[type=marker,tag=nullhaven.portal,limit=1,sort=nearest]","color":"white"}]}
