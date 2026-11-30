#> pk_no_cr:mode/safe/aec_create_explosion

# Summon the bomb creeper
summon creeper ~ ~ ~ {ignited:true,Fuse:0s,Tags:["pk.no_cr.ignore","pk.temp.current.creeper"],Silent:1b}

# A powered creeper is represented by luck's effect being ambient
data modify entity @e[type=creeper,tag=pk.temp.current.creeper,distance=..0.1,limit=1] powered set from entity @s potion_contents.custom_effects[{id:"minecraft:luck"}].ambient
tag @e[type=creeper,tag=pk.temp.current.creeper,distance=..0.1,limit=1] remove pk.temp.current.creeper

# Clean AEC
data remove entity @s potion_contents.custom_effects[{id:"minecraft:luck",amplifier:17b}]
execute unless data entity @s potion_contents.custom_effects[-1] run kill @s

# Store and change mob_griefing
#   As Paper has per-dimension gamerules, it requires to save the current dimension to restore the gamerule in the same one.
execute positioned -30000000 0 0 summon piglin_brute run function pk_no_cr:helpers/mob_griefing/append
schedule function pk_no_cr:helpers/mob_griefing/restore/start 2t replace