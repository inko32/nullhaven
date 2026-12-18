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
