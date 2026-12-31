# check_entries/entry_to_check.mcfunction
# Copied from a tutorial

execute if score #count entities matches 0 run return run tellraw @s ["",{text:"No entities saved yet",color:"red"},{text:" [Add Entity]",color:"green",click_event:{action:"run_command",command:"trigger menus set 2"},hover_event:{action:"show_text",value:"Get the Add Entity tool"}}]
# first pass only: mark first row, copy the list
execute unless data storage mcbtn:data rest[0] run scoreboard players set #first entities 1
execute unless data storage mcbtn:data rest[0] run data modify storage mcbtn:data rest set from storage mcbtn:data entities

# table
function mcbtn:show_rows with storage mcbtn:data rest[0]
data remove storage mcbtn:data rest[0]

# next entry
execute if data storage mcbtn:data rest[0] run function mcbtn:check_entries/entry_to_check