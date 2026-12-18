# Force-load the spawn chunk until the initial platform has been generated
execute in nullhaven:void unless block 0 64 0 barrier run forceload add 0 0

# Cross-dimension teleport loads chunks asynchronously; retry until the spawn chunk is ready
execute in nullhaven:void unless loaded 0 64 0 run return run schedule function nullhaven:teleport/ensure_platform 2t

# Generate the 16x16 barrier platform from (0, 64, 0) to (15, 64, 15) on first entry
execute in nullhaven:void unless block 0 64 0 bedrock unless block 0 64 0 barrier run fill 0 65 0 15 68 15 air
execute in nullhaven:void unless block 0 64 0 barrier run fill 0 64 0 15 64 15 barrier
return 1
