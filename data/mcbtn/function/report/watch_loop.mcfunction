# Same loop as the list: check watch[0], remove it, repeat
function mcbtn:report/check with storage mcbtn:data watch[0]
data remove storage mcbtn:data watch[0]
execute if data storage mcbtn:data watch[0] run function mcbtn:report/watch_loop