# /trigger sets 1 or 0; 0 is also what "enable" writes for a new player,
# so commands are read before enabling and then reset to -1.
execute as @a[scores={block_column_remove=0}] run scoreboard players set #state br.on 0
execute as @a[scores={block_column_remove=1}] run scoreboard players set #state br.on 1

scoreboard players enable @a block_column_remove
execute as @a[scores={block_column_remove=0..1}] run scoreboard players set @s block_column_remove -1

execute as @a at @s run function block_column_remove:check
