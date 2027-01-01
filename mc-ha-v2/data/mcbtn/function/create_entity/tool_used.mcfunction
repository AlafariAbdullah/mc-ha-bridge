# Copied from a Raycasting Guide
scoreboard players set #steps entities 0
scoreboard players set #found entities 0
execute at @s anchored eyes positioned ^ ^ ^ run function mcbtn:create_entity/ray

# the ray is done at this point
execute if score #found entities matches 0 run return run say nothing found
clear @s carrot_on_a_stick[custom_data~{mcbtn_tool:1b}]

tellraw @s ["",{text:"[",color:"dark_gray"},{text:"MC-HA-Bridge",color:"gold"},{text:"] ",color:"dark_gray"},{score:{name:"#x",objective:"entities"}}," ",{score:{name:"#y",objective:"entities"}}," ",{score:{name:"#z",objective:"entities"}}]

# count the list, then add one for the new entry
execute store result score #count entities run data get storage mcbtn:data entities
scoreboard players add #count entities 1

# Because above storage in entities is only temporary, we want to make a storage 
# Table:
# Index: from count | Entity ID: To be added book & quill | x | y | z
# Write to data to keep the list
execute store result storage mcbtn:data temp.index int 1 run scoreboard players get #count entities
data modify storage mcbtn:data temp.entityid set value "unnamed"
execute store result storage mcbtn:data temp.x int 1 run scoreboard players get #x entities
execute store result storage mcbtn:data temp.y int 1 run scoreboard players get #y entities
execute store result storage mcbtn:data temp.z int 1 run scoreboard players get #z entities
data modify storage mcbtn:data entities append from storage mcbtn:data temp

give @s writable_book[item_name="Enter Entity ID",custom_data={mcbtn_tool:1b,mcbtn_use:"create"}]
tellraw @s {text:"Enter the entityID exactly as it looks in HomeAssistant (e.g: )",color:"yellow"}
# Add a cancel button on both carrot on a stick and on this one