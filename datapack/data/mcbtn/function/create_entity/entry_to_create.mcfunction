give @s carrot_on_a_stick[item_name="Add Entity Tool",custom_data={mcbtn_tool:1b}]
tellraw @s {text:"Shift + Right-click with the tool at an entity (button or lever) to choose it",color:"yellow"}
# A current issue with create is entites count gets updated too early compared to where it's supposed to be -> Right after the book