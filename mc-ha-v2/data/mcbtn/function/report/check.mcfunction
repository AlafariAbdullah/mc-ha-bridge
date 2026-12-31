# Macro: $(index) $(x) $(y) $(z) $(entityid) come from one entry

# skip if that block's chunk isn't loaded (it would look "off")
$execute unless loaded $(x) $(y) $(z) run return 0

# #now = 1 if the block is powered right now, else 0
scoreboard players set #now mcha_state 0
$execute if block $(x) $(y) $(z) #minecraft:buttons[powered=true] run scoreboard players set #now mcha_state 1
$execute if block $(x) $(y) $(z) minecraft:lever[powered=true] run scoreboard players set #now mcha_state 1

# first time seeing this entry: remember its state, don't report
$execute unless score #e$(index) mcha_state matches 0.. run scoreboard players operation #e$(index) mcha_state = #now mcha_state

# button: report only when it goes from off to on
$execute if block $(x) $(y) $(z) #minecraft:buttons if score #now mcha_state matches 1 unless score #e$(index) mcha_state matches 1 run tellraw @a {text:"[MCHA] [Trigger] $(entityid) [MCHA]",color:"dark_gray"}

# lever: report on any change (on or off)
$execute if block $(x) $(y) $(z) minecraft:lever unless score #now mcha_state = #e$(index) mcha_state run tellraw @a {text:"[MCHA] [Lever] $(entityid) [MCHA]",color:"dark_gray"}

# remember the state for next tick
$scoreboard players operation #e$(index) mcha_state = #now mcha_state