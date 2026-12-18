# Force-load the 4 spawn chunks until the initial platform has been generated
execute in nullhaven:void unless block 0 64 0 barrier run forceload add -1 -1 0 0

# Cross-dimension teleport loads chunks asynchronously; retry until the spawn chunk is ready
execute in nullhaven:void unless loaded 0 64 0 run return run schedule function nullhaven:teleport/ensure_platform 2t

# Generate the 16x16 barrier platform at Y=64 on first entry (or convert legacy bedrock without clearing builds)
execute in nullhaven:void unless block 0 64 0 bedrock unless block 0 64 0 barrier run fill -8 65 -8 7 68 7 air
execute in nullhaven:void unless block 0 64 0 barrier run fill -8 64 -8 7 64 7 barrier
return 1
