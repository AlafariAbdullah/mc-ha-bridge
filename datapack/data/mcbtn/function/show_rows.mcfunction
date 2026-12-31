# header (first row only)
execute if score #first entities matches 1 if score #mode entities matches 0 run tellraw @s {text:"#  |    X     Y     Z  |  Entity ID",color:"yellow"}
execute if score #first entities matches 1 if score #mode entities matches 1 run tellraw @s {text:"#  |    X     Y     Z  |  Entity ID  |  Action",color:"yellow"}
scoreboard players set #first entities 0

# row
$execute if score #mode entities matches 0 run tellraw @s ["$(index)  |  $(x)  $(y)  $(z)  |  $(entityid)"]
$execute if score #mode entities matches 1 run tellraw @s ["$(index)  |  $(x)  $(y)  $(z)  |  $(entityid)  ",{text:"[Edit]",color:"blue",click_event:{action:"run_command",command:"trigger edit_entry set $(index)"},hover_event:{action:"show_text",value:"Edit entry $(index)"}}]

# footer (last row only)
execute unless data storage mcbtn:data rest[1] if score #mode entities matches 0 run tellraw @s ["",{text:" [Edit Entries]",color:"blue",click_event:{action:"run_command",command:"trigger menus set 4"},hover_event:{action:"show_text",value:"Edit saved entities"}}]
execute unless data storage mcbtn:data rest[1] if score #mode entities matches 1 run tellraw @s {text:" [Back]",color:"gray",click_event:{action:"run_command",command:"trigger menus set 1"}}