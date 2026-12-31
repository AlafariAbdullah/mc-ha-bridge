# The vison is: For now only delete and change ID
# ―― Entry 1: light.desk ――
#  [Change ID]   gives you the book again
#  [Reselect]    gives you the tool to pick another block
#  [Show]        particles at the saved block
#  [Delete]      removes the entry
#  [Back]        returns to the list

execute if score #count entities matches 0 run return run tellraw @s [{text:"No entities saved yet",color:"red"},{text:" [Add Entity]",color:"green",click_event:{action:"run_command",command:"trigger menus set 2"},hover_event:{action:"show_text",value:"Get the Add Entity tool"}}]

# header
execute unless data storage mcbtn:data rest[0] run tellraw @s {text:"#  |    X     Y     Z  |  Entity ID |      Action",color:"yellow"}

# row
execute unless data storage mcbtn:data rest[0] run data modify storage mcbtn:data rest set from storage mcbtn:data entities
function mcbtn:modify_entries/row with storage mcbtn:data rest[0]
data remove storage mcbtn:data rest[0]

# this is where it moves to the next one
execute if data storage mcbtn:data rest[0] run function mcbtn:check_entries/entry_to_check
tellraw @s ["",{text:" [Edit Entries]",color:"blue",click_event:{action:"run_command",command:"trigger menus set 4"},hover_event:{action:"show_text",value:"Edit saved entities"}},{text:"  edit saved ones",color:"gray"}]
