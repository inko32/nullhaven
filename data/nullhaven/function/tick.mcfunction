# Decrement teleport cooldowns
scoreboard players remove @a[scores={nullhaven.cd=1..}] nullhaven.cd 1
scoreboard players remove @e[type=!player,scores={nullhaven.cd=1..}] nullhaven.cd 1

# Track ground-initiated jumps (excludes creative flight, elytra gliding, swimming, and falling off ledges)
execute as @a[predicate=nullhaven:is_ground_jump] run scoreboard players set @s nullhaven.jump 20
scoreboard players remove @a[scores={nullhaven.jump=1..}] nullhaven.jump 1

# Re-arm portal travel only after the entity has stepped away from all portals
execute as @a[tag=nullhaven.portal_lock] at @s unless entity @e[type=marker,tag=nullhaven.portal,distance=..2] run tag @s remove nullhaven.portal_lock
execute as @e[type=!player,tag=nullhaven.portal_lock] at @s unless entity @e[type=marker,tag=nullhaven.portal,distance=..2] run tag @s remove nullhaven.portal_lock

# Run portal checks (block integrity, entity stepping, particles)
execute as @e[type=marker,tag=nullhaven.portal] at @s run function nullhaven:portal/tick

# Keep Null Wands across death even when keepInventory is false
execute as @a[scores={nullhaven.death=1..}] at @s run function nullhaven:wand/on_death
execute as @a[scores={nullhaven.wand_restore=1..}] at @s run function nullhaven:wand/try_restore
execute as @a[predicate=nullhaven:every_4_ticks] run function nullhaven:wand/backup

# Generate/repair the 16x16 barrier platform for each visited region once its chunk loads
function nullhaven:teleport/process_platform_queue

# Delayed player returns to their memory anchor (chunk force-load + safe-spot check)

# Delayed entity recalls from the void (chunk force-load + return teleport)

# Offline username resolution for /function nullhaven:set_user_region {user: ...}
function nullhaven:user/process_queue
