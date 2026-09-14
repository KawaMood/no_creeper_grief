#> pk_no_cr:mode/proper/creeper_pacify

# Ignore instant-exploding creeper as they are likely to be used by another content to break blocks
execute if data entity @s {Fuse:0s} run return run tag @s add pk.no_cr.ignore

# Initialize creeper
tag @s add pk.no_cr.pacified
data modify entity @s ExplosionRadius set value 0b

# Prepare controller
tag @s add pk.current.creeper
execute summon marker run function pk_no_cr:mode/proper/controller_initialize
tag @s remove pk.current.creeper

# Check if powered
execute if data entity @s {powered:1b} run function pk_no_cr:mode/proper/creeper_powered