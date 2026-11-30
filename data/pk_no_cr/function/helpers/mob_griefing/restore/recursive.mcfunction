data modify storage pk:common temp.entry set from storage pk:common temp.gamerules_to_restore[-1]
function pk_no_cr:helpers/mob_griefing/restore/set with storage pk:common temp.entry
data remove storage pk:common temp.gamerules_to_restore[-1]
execute if data storage pk:common temp.gamerules_to_restore[-1] run function pk_no_cr:helpers/mob_griefing/restore/recursive