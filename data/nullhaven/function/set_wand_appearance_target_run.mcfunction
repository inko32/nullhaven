# Inner macro worker for nullhaven:set_wand_appearance_target — never call directly from chat.
# Exists so the target selector string can be bound from command storage via "with".
# Args: $(target) = selector; item/slot live in storage nullhaven:temp appearance_arg.
$execute as $(target) at @s run function nullhaven:wand/appearance_held with storage nullhaven:temp appearance_arg
