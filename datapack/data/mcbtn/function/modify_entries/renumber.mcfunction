# Takes rest[0], gives it the next number, puts it back in the list, repeats
scoreboard players add #count entities 1
execute store result storage mcbtn:data rest[0].index int 1 run scoreboard players get #count entities
data modify storage mcbtn:data entities append from storage mcbtn:data rest[0]
data remove storage mcbtn:data rest[0]
execute if data storage mcbtn:data rest[0] run function mcbtn:modify_entries/renumber