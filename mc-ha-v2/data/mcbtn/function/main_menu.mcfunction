
# execute if <condition> run <command>
# execute unless <condition> run <command>

# Main Menu (1)
# Create Menu (2)
# Check Entries Menu (3)
# Edit Entries (4)


# No entities
execute if score #count entities matches 0 run tellraw @s {text:" No entities yet, click Add Entity to start",color:"red"}
# header
tellraw @s ["",{text:"            ",color:"gray",strikethrough:true},{text:" MC-HA-Bridge ",color:"gold",bold:true},{text:"            ",color:"gray",strikethrough:true}]
tellraw @s ["",{text:" Control Home Assistant from Minecraft ",color:"gray"},{text:"[?]",color:"aqua",hover_event:{action:"show_text",value:"Logs each entity's ID so watcher.py can send its webhook.\nNo hardcoded list or typed coordinates needed.\nAdding entities via chat is planned."}}]
tellraw @s [{text:" Saved entities: ",color:"gray"},{score:{name:"#count",objective:"entities"},color:"white"}]
tellraw @s ""

# buttons
tellraw @s ["",{text:" [Add Entity]",color:"green",click_event:{action:"run_command",command:"trigger menus set 2"},hover_event:{action:"show_text",value:"Get the Add Entity tool"}},{text:"    create a new one",color:"gray"}]
tellraw @s ["",{text:" [View Entries]",color:"aqua",click_event:{action:"run_command",command:"trigger menus set 3"},hover_event:{action:"show_text",value:"List saved entities"}},{text:"  see saved ones",color:"gray"}]
tellraw @s ["",{text:" [Edit Entries]",color:"blue",click_event:{action:"run_command",command:"trigger menus set 4"},hover_event:{action:"show_text",value:"Edit saved entities"}},{text:"  edit saved ones",color:"gray"}]

# footer
tellraw @s {text:"                                              ",color:"gray",strikethrough:true}