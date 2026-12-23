# Sneak + left-click with a Silk Touch Null Wand: make the attacked mob persistent (never despawns).
# Only fires in Silk Touch mode (the sneak_attack advancement checks the silk_touch enchantment);
# in Fortune mode left-click keeps its vanilla behavior.
advancement revoke @s only nullhaven:sneak_attack
execute unless predicate nullhaven:holding_wand run return 0

# Locate the attacked entity along the crosshair (same raycast as sneak + right-click)
function nullhaven:wand/raycast_entity_start
execute if score #entity_hit nullhaven.temp matches 0 run return 0

# PersistenceRequired exists only on mobs; skip dropped items and other non-mob targets
scoreboard players set #persistent nullhaven.temp 0
execute if data entity @e[tag=nullhaven.target,limit=1] PersistenceRequired run scoreboard players set #persistent nullhaven.temp 1

execute if score #persistent nullhaven.temp matches 1 as @e[tag=nullhaven.target,limit=1] run data merge entity @s {PersistenceRequired:1b,Invulnerable:1b}

# Freeze growth only for babies (negative Age); adults keep their Age, mobs without an Age field are untouched
scoreboard players set #mob_age nullhaven.temp 0
execute if score #persistent nullhaven.temp matches 1 as @e[tag=nullhaven.target,limit=1] if data entity @s Age store result score #mob_age nullhaven.temp run data get entity @s Age
execute if score #persistent nullhaven.temp matches 1 if score #mob_age nullhaven.temp matches ..-1 as @e[tag=nullhaven.target,limit=1] run data merge entity @s {Age:-32768}

execute if score #persistent nullhaven.temp matches 1 as @e[tag=nullhaven.target,limit=1] at @s run particle minecraft:happy_villager ~ ~1 ~ 0.3 0.5 0.3 0.05 12 force
execute if score #persistent nullhaven.temp matches 1 if score #mob_age nullhaven.temp matches ..-1 run title @s actionbar {"text":"Target protected: never despawns, unkillable, stays a baby","color":"aqua"}
execute if score #persistent nullhaven.temp matches 1 if score #mob_age nullhaven.temp matches 0.. run title @s actionbar {"text":"Target protected: never despawns & unkillable","color":"aqua"}
execute if score #persistent nullhaven.temp matches 0 run title @s actionbar {"text":"Sneak-attack only works on mobs","color":"gray"}

tag @e remove nullhaven.target
