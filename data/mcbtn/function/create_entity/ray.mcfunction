# Copied from a Raycasting Guide
particle minecraft:end_rod ~ ~ ~ 0 0 0 0 1
scoreboard players add #steps entities 1


# no button or lever here: step forward
execute unless block ~ ~ ~ #minecraft:buttons unless block ~ ~ ~ minecraft:lever if score #steps entities matches ..50 positioned ^ ^ ^0.1 run return run function mcbtn:create_entity/ray

# still none after the last step: stop
execute unless block ~ ~ ~ #minecraft:buttons unless block ~ ~ ~ minecraft:lever run return 0

# hit: save it
scoreboard players set #found entities 1
summon marker ~ ~ ~ {Tags:["mcbtn_hit"]}
# a #x, #y, #z are not attached to entities, they are only used to pass from ray.mcfunction back to tool_used.mcfunction
execute store result score #x entities run data get entity @e[type=marker,tag=mcbtn_hit,limit=1] Pos[0]
execute store result score #y entities run data get entity @e[type=marker,tag=mcbtn_hit,limit=1] Pos[1]
execute store result score #z entities run data get entity @e[type=marker,tag=mcbtn_hit,limit=1] Pos[2]
kill @e[type=marker,tag=mcbtn_hit]