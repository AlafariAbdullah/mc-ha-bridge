
# Copy last 2 chars of input into last
data modify storage mcbtn:data last set string storage mcbtn:data input -1
# Put \n in a variable called n1
data modify storage mcbtn:data nl set value "\n"
# Binary, basically asks if the last 2 chars are the same as n1 or not. out 1, 0 stored in a fake player '#diff' as a variable
execute store success score #diff entities run data modify storage mcbtn:data nl set from storage mcbtn:data last

# No \n
execute unless score #diff entities matches 0 run return 0

# An \n exists
data modify storage mcbtn:data input set string storage mcbtn:data input 0 -1

# Recursive to check the 2 characters before. In case '\n' exists more than once
function mcbtn:create_entity/trim