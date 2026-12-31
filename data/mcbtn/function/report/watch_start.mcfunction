# Copy the list so the loop can eat it without touching entities
data modify storage mcbtn:data watch set from storage mcbtn:data entities
function mcbtn:report/watch_loop