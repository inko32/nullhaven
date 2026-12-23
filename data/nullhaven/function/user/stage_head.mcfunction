# $(user): stage a name-only player head at the top of the world spawn column.
# The game resolves its profile UUID (usercache / session history) within a few ticks.
execute in minecraft:overworld positioned 0 319 0 unless block ~ ~ ~ minecraft:air run return run tellraw @a [{"text":"[Nullhaven] Cannot resolve user '","color":"red"},{"nbt":"user_arg.user","storage":"nullhaven:temp"},{"text":"': staging spot (overworld 0 319 0) is occupied","color":"red"}]
execute in minecraft:overworld positioned 0 319 0 run setblock ~ ~ ~ minecraft:player_head
$execute in minecraft:overworld run data merge block 0 319 0 {profile: {name: "$(user)"}}
