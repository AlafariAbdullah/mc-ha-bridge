data remove storage mcbtn:data entities
data remove storage mcbtn:data temp
scoreboard players set #count entities 0
tellraw @s {score:{name:"#count",objective:"entities"}}
