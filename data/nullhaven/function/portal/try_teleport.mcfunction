execute if score @s nullhaven.cd matches 1.. run return 0
execute if entity @s[tag=nullhaven.portal_lock] run return 0

# Receive the region directly from the portal marker being ticked
$data modify storage nullhaven:temp wand_region set value {region: $(region)}

# Lock until the entity steps away from all portals, preventing infinite portal loops
tag @s add nullhaven.portal_lock

# Players toggle between the portal's region and their memory anchor;
# while inside the void, a different-region portal shifts regions instead of ejecting.
# Every entry into Nullhaven (wand or portal) saves the player's exact position as the
# memory anchor, so a return always lands where the player last entered from.
execute if entity @s[type=player] if predicate nullhaven:in_void run return run function nullhaven:portal/void_step
execute if entity @s[type=player] run return run function nullhaven:teleport/enter_void

# Mobs and items: if inside void, return to their recorded origin; otherwise send to the portal's region
execute if predicate nullhaven:in_void run return run function nullhaven:teleport/send_entity_return
function nullhaven:teleport/send_entity_to_void
