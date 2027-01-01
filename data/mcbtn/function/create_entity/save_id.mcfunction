# To keep track of closing the book, using advancement
advancement revoke @s only mcbtn:book_written
data modify storage mcbtn:data input set from entity @s SelectedItem.components."minecraft:writable_book_content".pages[0].raw
# Get rid of accidental \n at the last line"
function mcbtn:create_entity/trim
scoreboard players add #count entities 1

data modify storage mcbtn:data entities[-1].entityid set from storage mcbtn:data input
clear @s writable_book[custom_data~{mcbtn_tool:1b}]
tellraw @s ["Saved ID: ",{nbt:"entities[-1].entityid",storage:"mcbtn:data"}]


