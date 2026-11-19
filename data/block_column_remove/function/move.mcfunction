execute store result storage block_column_remove:pos x int 1 run scoreboard players get @s br.ox
execute store result storage block_column_remove:pos z int 1 run scoreboard players get @s br.oz
execute if score #state br.on matches 1 if entity @s[gamemode=!spectator] run function block_column_remove:remove with storage block_column_remove:pos

scoreboard players operation @s br.ox = @s br.cx
scoreboard players operation @s br.oz = @s br.cz
