execute store result storage nullhaven:data platform_queue[0].wait int 1 run data get storage nullhaven:temp platform_arg.wait
$execute if score #plat_wait nullhaven.temp matches 100.. in nullhaven:void positioned $(x) 64 0 run forceload remove ~ ~
execute if score #plat_wait nullhaven.temp matches 100.. run data remove storage nullhaven:data platform_queue[0]
