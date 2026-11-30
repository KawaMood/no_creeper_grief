#> pk_no_cr:mode/proper/controller_create_explosion

# Summon the bomb creeper
summon creeper ~ ~-1.5 ~ {ignited:true,Fuse:0s,Tags:["pk.no_cr.ignore","pk.current.creeper"],Silent:1b}

# A powered creeper is represented by luck's effect being ambient
execute if entity @s[tag=pk.no_cr.powered] run data modify entity @e[type=creeper,tag=pk.current.creeper,distance=..2,limit=1] powered set value 1b
tag @e[type=creeper,tag=pk.current.creeper,distance=..2,limit=1] remove pk.current.creeper

# Store and change mob_griefing
#   As Paper has per-dimension gamerules, it requires to save the current dimension to restore the gamerule in the same one.
execute positioned -30000000 0 0 summon piglin_brute run function pk_no_cr:helpers/mob_griefing/append
schedule function pk_no_cr:helpers/mob_griefing/restore/start 2t replace