execute store result score #plat_wait nullhaven.temp run data get storage nullhaven:temp platform_arg.wait
scoreboard players add #plat_wait nullhaven.temp 1
execute store result storage nullhaven:temp platform_arg.wait int 1 run scoreboard players get #plat_wait nullhaven.temp

# Retry on subsequent ticks if the cross-dimension chunk has not finished loading yet
$execute in nullhaven:void positioned $(x) 64 0 unless loaded ~ ~ ~ run return run function nullhaven:teleport/retry_platform with storage nullhaven:temp platform_arg

# Clear headroom only when creating a brand-new platform so builds above Y=64 stay intact
$execute in nullhaven:void positioned $(x) 64 0 unless block ~ ~ ~ barrier unless block ~ ~ ~ bedrock run fill ~ ~1 ~ ~15 ~4 ~15 air

# Regenerate the 16x16 barrier platform from (x, 64, 0) to (x+15, 64, 15)
$execute in nullhaven:void positioned $(x) 64 0 run fill ~ ~ ~ ~15 ~ ~15 barrier

# Release the temporary chunk ticket (nearby players keep the chunk active)
$execute in nullhaven:void positioned $(x) 64 0 run forceload remove ~ ~

data remove storage nullhaven:data platform_queue[0]
return 1
