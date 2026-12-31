# Book with mcbtn_use:"modify" was closed: save its text to the selected entry

# read page one and remove trailing newlines (same as save_id)
data modify storage mcbtn:data input set from entity @s SelectedItem.components."minecraft:writable_book_content".pages[0].raw
function mcbtn:create_entity/trim

# write it into the entry chosen in entry_to_modify (sel.index)
function mcbtn:modify_entries/write_id with storage mcbtn:data sel

clear @s writable_book[custom_data~{mcbtn_tool:1b}]
tellraw @s ["",{text:"Entry ",color:"green"},{nbt:"sel.index",storage:"mcbtn:data"},{text:" is now: ",color:"green"},{nbt:"input",storage:"mcbtn:data"}]