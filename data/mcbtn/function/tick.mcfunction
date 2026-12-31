# send a message trigger
# execute as @a[scores={TEST=1..}] at @s run function mcbtn:test
# scoreboard players set @a[scores={TEST=1..}] TEST 0
# scoreboard players enable @a TEST


# run is a shortcut to the main menu
execute as @a[scores={run=1..}] run scoreboard players set @s menus 1
scoreboard players set @a[scores={run=1..}] run 0
scoreboard players enable @a run


# Menus
execute as @a[scores={menus=1}] at @s run function mcbtn:main_menu
execute as @a[scores={menus=2}] at @s run function mcbtn:create_entity/entry_to_create


# #mode 0 = only check 1 = check and edit
execute as @a[scores={menus=3}] run scoreboard players set #mode entities 0
execute as @a[scores={menus=3}] at @s run function mcbtn:check_entries/entry_to_check
execute as @a[scores={menus=4}] run scoreboard players set #mode entities 1
execute as @a[scores={menus=4}] at @s run function mcbtn:check_entries/entry_to_check


execute as @a[scores={menus=5}] at @s run function mcbtn:modify_entries/change_id


execute as @a[scores={menus=6}] at @s run function mcbtn:modify_entries/delete



scoreboard players set @a[scores={menus=1..}] menus 0
scoreboard players enable @a menus


# Watch Carrot on stick https://mc-datapacks.github.io/en/tips/holding_right_click_detection.html
execute as @a[scores={add_entity=1..}] at @s if items entity @s weapon.mainhand carrot_on_a_stick[custom_data~{mcbtn_tool:1b}] run function mcbtn:create_entity/tool_used
scoreboard players set @a[scores={add_entity=1..}] add_entity 0



# Editing
execute as @a[scores={edit_entry=1..}] run function mcbtn:modify_entries/entry_to_modify
scoreboard players reset @a edit_entry
scoreboard players enable @a edit_entry



# Live watch
execute if data storage mcbtn:data entities[0] run function mcbtn:report/watch_start





# Debug
# Debug tool - entity increment
execute as @a[scores={incEntity=1..}] at @s run function mcbtn:debug/inc_entities
scoreboard players set @a[scores={incEntity=1..}] incEntity 0
scoreboard players enable @a incEntity
# Debug tool - entity reset
execute as @a[scores={resetEntity=1..}] at @s run function mcbtn:debug/reset_entities
scoreboard players set @a[scores={resetEntity=1..}] resetEntity 0
scoreboard players enable @a resetEntity

# make visible in scoreboard
scoreboard players operation Entities entities = #count entities