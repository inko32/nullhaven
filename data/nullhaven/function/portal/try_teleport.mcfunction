execute if score @s nullhaven.cd matches 1.. run return 0
execute if entity @s[tag=nullhaven.portal_lock] run return 0

# Read the region bound to the portal marker under this entity (default 0 for legacy portals)
data modify storage nullhaven:temp wand_region set value {region: 0}
execute at @s as @e[type=marker,tag=nullhaven.portal,distance=..2,limit=1,sort=nearest] if data entity @s data.region run data modify storage nullhaven:temp wand_region.region set from entity @s data.region

# Lock until the entity steps away from all portals, preventing infinite portal loops
tag @s add nullhaven.portal_lock

# Players toggle between the portal's region and their memory anchor
execute if entity @s[type=player] if predicate nullhaven:in_void run return run function nullhaven:teleport/leave_void
execute if entity @s[type=player] run return run function nullhaven:teleport/enter_void

# Mobs and items: if inside void, return to their recorded origin; otherwise send to the portal's region
execute if predicate nullhaven:in_void run return run function nullhaven:teleport/send_entity_return
function nullhaven:teleport/send_entity_to_void
