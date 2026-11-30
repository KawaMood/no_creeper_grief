# context: a piglin brute at -30000000 0 0

data modify storage pk:common temp.entry set value {type:"set_gamerule",gamerule:"mob_griefing",state:"true"}

# Check if a value to redefine is already stored for the current dimension
data modify storage pk:common temp.entry.dimension set from entity @s Brain.memories.minecraft:home.value.dimension
kill @s
execute store result score $already_defined pk.temp run function pk_no_cr:helpers/mob_griefing/already_defined with storage pk:common temp.entry
execute unless score $already_defined pk.temp matches 0 run return fail

# Set mob_griefing to false and register the previous state
execute store success score $previous_value pk.temp run gamerule mob_griefing false
execute if score $previous_value pk.temp matches 0 run data modify storage pk:common temp.entry.state set value "false"

# Append entry
data modify storage pk:common schedule_tasks append from storage pk:common temp.entry