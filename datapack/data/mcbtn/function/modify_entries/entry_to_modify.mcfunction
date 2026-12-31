# The vison is: For now only delete and change ID
# ―― Entry 1: light.desk ――
#  [Change ID]   gives you the book again
#  [Reselect]    gives you the tool to pick another block
#  [Show]        particles at the saved block
#  [Delete]      removes the entry
#  [Back]        returns to the list

# Runs when [Edit] is clicked in the list (edit_entry = that row's index)

# 1. Remember which entry was clicked
# copy to #selected now, because tick resets edit_entry right after
scoreboard players operation #selected entities = @s edit_entry
# macros read storage, not scores, so copy it there too
execute store result storage mcbtn:data sel.index int 1 run scoreboard players get #selected entities

# 2. Look up that entry and show the options
function mcbtn:modify_entries/show_entry with storage mcbtn:data sel