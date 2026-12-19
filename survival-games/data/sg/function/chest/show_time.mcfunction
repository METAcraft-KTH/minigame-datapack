# ============================================================
# sg:chest/show_time
# Called by: sg:chest/start_countdown, sg:chest/count
# Executor:  Counting chest marker, at itself
# ============================================================

scoreboard players operation #ticks main.temp = @s sg.timer
execute store result storage sg:tmp time.m int 1 run compute default integer main:time/min
execute store result storage sg:tmp time.t int 1 run compute default integer main:time/sec_tens
execute store result storage sg:tmp time.o int 1 run compute default integer main:time/sec_ones
# text_display doesn't resolve score components, so bake the numbers in with a macro
execute positioned ~ ~1.1 ~ as @n[type=minecraft:text_display,tag=sg.chest_timer,distance=..0.5] run function sg:chest/set_text with storage sg:tmp time
