# Macro: $(index) comes from mcbtn:data sel.index

# stop if no entry has this index
$execute unless data storage mcbtn:data entities[{index:$(index)}] run return run tellraw @s {text:"Entry not found",color:"red"}

# copy the selected entry so normal lines can read it
$data modify storage mcbtn:data sel.entry set from storage mcbtn:data entities[{index:$(index)}]

# header: ―― Entry 1: light.desk ――
tellraw @s ["",{text:"―― Entry ",color:"gray"},{nbt:"sel.index",storage:"mcbtn:data",color:"gold"},{text:": ",color:"gray"},{nbt:"sel.entry.entityid",storage:"mcbtn:data",color:"white"},{text:" ――",color:"gray"}]

# buttons (menus 5 and 6 still need tick lines)
tellraw @s ["",{text:" [Change ID]",color:"green",click_event:{action:"run_command",command:"trigger menus set 5"},hover_event:{action:"show_text",value:"Get the book to type a new ID"}},{text:"  gives you the book again",color:"gray"}]
tellraw @s ["",{text:" [Delete]",color:"red",click_event:{action:"run_command",command:"trigger menus set 6"},hover_event:{action:"show_text",value:"Remove this entry"}},{text:"  removes the entry",color:"gray"}]
tellraw @s ["",{text:" [Back]",color:"gray",click_event:{action:"run_command",command:"trigger menus set 4"},hover_event:{action:"show_text",value:"Back to the edit list"}},{text:"  returns to the list",color:"gray"}]