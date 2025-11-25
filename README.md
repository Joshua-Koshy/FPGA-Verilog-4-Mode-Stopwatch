FPGA 4-Mode Stopwatch / Timer (Basys3, Verilog)

This project implements a 4-mode stopwatch and countdown timer on the Basys3 FPGA.
The time is shown on the 4-digit 7-segment display in the format SS.ss (seconds plus two decimal digits).

FEATURES

• Four modes controlled by switches sw[1:0]:
00 – Stopwatch: count up from 00.00
01 – Stopwatch: count up from preload
10 – Timer: count down from 99.99
11 – Timer: count down from preload

• Preload seconds (for modes 01 and 11):
sw[5:2] = ones digit (0–9)
sw[9:6] = tens digit (0–9)

• Buttons:
reset – loads starting value for the mode
start – toggles between running and paused

• Decimal point automatically placed after the seconds digit.

HOW THE DESIGN WORKS (Short Overview)

clkdiv.v
Produces a slower tick clock (~10 ms) used for counting.

clk_div_display.v
Generates a fast refresh clock to cycle through the four 7-segment digits.

top_load_calc.v
Calculates the starting seconds (d1 and d0) based on mode and switch inputs.

top_counter.v
Main stopwatch/timer logic.
- Counts up in stopwatch mode
- Counts down in timer mode
Outputs the four BCD digits x3 x2 . x1 x0.

hexto7segment.v
Converts BCD digits to 7-segment display patterns.

top_FSM.v
Handles digit multiplexing for the 4-digit display.

top_main.v
Top-level module wiring all components together and mapping to Basys3 pins.

Basys3_Master.xdc
Constraint file mapping the design signals to Basys3 hardware pins.

HOW TO BUILD AND RUN (Vivado)

Create a new Vivado project for the Basys3 board.

Add all .v source files.

Add Basys3_Master.xdc as the constraints file.

Set top_main as the top module.

Run synthesis, implementation, and generate bitstream.

Program the board through Hardware Manager.

USING THE SYSTEM

Select mode using sw[1:0].

(Optional) Set preload using sw[9:6] and sw[5:2].

Press reset to load the starting value.

Press start to begin or pause the stopwatch/timer.