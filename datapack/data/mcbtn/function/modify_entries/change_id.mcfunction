# [Change ID] clicked: give the book for the selected entry
give @s writable_book[item_name="New Entity ID",custom_data={mcbtn_tool:1b,mcbtn_use:"modify"}]
tellraw @s ["",{text:"Write the new ID for entry ",color:"yellow"},{nbt:"sel.index",storage:"mcbtn:data",color:"gold"},{text:", then click Done",color:"yellow"}]