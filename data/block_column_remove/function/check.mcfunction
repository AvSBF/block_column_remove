execute store result score @s br.cx run data get entity @s Pos[0] 1
execute store result score @s br.cz run data get entity @s Pos[2] 1

scoreboard players set @s br.dim 0
execute if predicate block_column_remove:nether run scoreboard players set @s br.dim 1
execute if predicate block_column_remove:the_end run scoreboard players set @s br.dim 2

execute unless score @s br.init matches 1 run function block_column_remove:init
execute unless score @s br.dim = @s br.odim run function block_column_remove:rebase
execute unless score @s br.cx = @s br.ox run return run function block_column_remove:move
execute unless score @s br.cz = @s br.oz run return run function block_column_remove:move
