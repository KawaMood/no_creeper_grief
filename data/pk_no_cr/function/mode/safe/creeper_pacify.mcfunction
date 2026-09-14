#> pk_no_cr:mode/safe/creeper_pacify

# Ignore instant-exploding creeper as they are likely to be used by another content to break blocks
execute if data entity @s {Fuse:0s} run return run tag @s add pk.no_cr.ignore

# Add the luck effect and nonexplosive
data modify entity @s ExplosionRadius set value 0b
effect give @s luck infinite 17 true
tag @s add pk.no_cr.pacified

# Check if powered
execute if data entity @s {powered:1b} run function pk_no_cr:mode/safe/creeper_powered