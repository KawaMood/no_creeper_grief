data modify storage pk:common temp.gamerules_to_restore set value []
data modify storage pk:common temp.gamerules_to_restore append from storage pk:common schedule_tasks[{type:"set_gamerule",gamerule:"mob_griefing"}]
data remove storage pk:common schedule_tasks[{type:"set_gamerule",gamerule:"mob_griefing"}]
execute if data storage pk:common temp.gamerules_to_restore[-1] run function pk_no_cr:helpers/mob_griefing/restore/recursive