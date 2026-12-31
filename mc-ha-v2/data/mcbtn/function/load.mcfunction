
# Count existing entities to watch
scoreboard objectives add entities dummy
scoreboard players add #count entities 0

# Take the real value from the stored one in mcbtn:data rather than keeping count of it individually
# The reason is that it needs to know how many are in the storage
execute store result score #count entities run data get storage mcbtn:data entities



# Prepare menu
scoreboard objectives add run trigger


# Menu Following Trigger (list in main_menu.mcfunction)
scoreboard objectives add menus trigger

# Add Entity Tool: Checks click (only click counter)
scoreboard objectives add add_entity minecraft.used:minecraft.carrot_on_a_stick



# Add editing Selection Variable

scoreboard objectives add edit_entry trigger

# Remember each entry last state
scoreboard objectives add mcha_state dummy


# Debug:
# in game /scoreboard players reset * wipes most -> remaining are objectives which are annoying to clear
# entites counter tools
scoreboard objectives add incEntity trigger
scoreboard objectives add resetEntity trigger
