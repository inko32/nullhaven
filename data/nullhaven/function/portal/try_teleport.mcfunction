execute if score @s nullhaven.cd matches 1.. run return 0
execute if entity @s[tag=nullhaven.portal_lock] run return 0

# Lock until the entity steps away from all portals, preventing infinite portal loops
tag @s add nullhaven.portal_lock

# Players toggle their anchor destination
execute if entity @s[type=player] run return run function nullhaven:teleport/toggle

# Mobs and items: if inside void, return to their recorded origin; otherwise send to void
execute if predicate nullhaven:in_void run return run function nullhaven:teleport/send_entity_return
function nullhaven:teleport/send_entity_to_void
