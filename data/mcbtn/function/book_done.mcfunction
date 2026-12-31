# mcbtn:create_entity/save_id
# above is the one for creation's destination
advancement revoke @s only mcbtn:book_written

# Should (before the call) ----------
# advancement revoke @s only mcbtn:book_written
# give @s writable_book[item_name="Enter Entity ID",custom_data={mcbtn_tool:1b}]


# Should have somewhere after (separate files sometimes) --------------------------


# After add this to take the raw input of page one
# data modify storage mcbtn:data input set from entity @s SelectedItem.components."minecraft:writable_book_content".pages[0].raw

# Get rid of accidental \n at the last line"
# function mcbtn:create_entity/trim

# data modify storage mcbtn:data entities[-1].entityid set from storage mcbtn:data input

# clear @s writable_book[custom_data~{mcbtn_tool:1b}]


# ENDofAfter -------------------------

# Creation
execute if items entity @s weapon.mainhand writable_book[custom_data~{mcbtn_use:"create"}] run function mcbtn:create_entity/save_id


execute if items entity @s weapon.mainhand writable_book[custom_data~{mcbtn_use:"modify"}] run function mcbtn:modify_entries/entry_to_modify

