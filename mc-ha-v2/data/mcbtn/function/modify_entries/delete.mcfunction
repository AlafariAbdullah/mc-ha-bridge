# [Delete] clicked: remove the selected entry (sel.index), renumber, show the list again

tellraw @s ["",{text:"Deleted entry ",color:"red"},{nbt:"sel.index",storage:"mcbtn:data"},{text:": ",color:"red"},{nbt:"sel.entry.entityid",storage:"mcbtn:data"}]

# remove it (macro, needs sel.index)
function mcbtn:modify_entries/delete_entry with storage mcbtn:data sel

# renumber: move everything to rest, empty the list, add them back one by one
data modify storage mcbtn:data rest set from storage mcbtn:data entities
data modify storage mcbtn:data entities set value []
scoreboard players set #count entities 0
execute if data storage mcbtn:data rest[0] run function mcbtn:modify_entries/renumber

# show the edit list again
scoreboard players set #mode entities 1
function mcbtn:check_entries/entry_to_check