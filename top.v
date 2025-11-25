`timescale 1ns / 1ps

module top_main(
    input clk, // built in clock
    input reset, // reset button
    input start, // start/stop button
    input [9:0] sw, // the switches, [9:6] 10's digit, [5:2] 1's digit, [1:0] mode selection
    output [3:0] an, // the power for which LED place to be activated
    output [7:0] sseg // the segments and decimal to be powered on
    );
    
    // Clock Setup
    // setup the slow clock and an clock for counting and changing display number
    wire tick_clk; // clock for counter
    wire an_clk; // clock for display
    clkdiv u1 (.clk(clk), .slow_clk(tick_clk));
    clk_div_display u2 (.clk(clk), .slow_clk(an_clk));
    
    // Timer Determination
    // determine if we are in stopwatch or timer mode
    reg timer_flag; // 0 if stopwatch, 1 if timer
    always @(posedge tick_clk)  begin
            if (sw[1:0] == 0 || sw[1:0] == 1) // mode 1 and 2 are for stopwatch
                timer_flag = 0;
            else // mode 3 and 4 are for timer
                timer_flag = 1;
    end
    
    // Preload Determination
    // preload the values depending on the mode (if we accept preloads or not) and switches (for the number to preload), with d0 and d1 holding those values
    wire [3:0] d0, d1; //d0 is seconds, d1 is 10 seconds
    top_load_calc u3 (
        .clk(tick_clk),
        .sw(sw),
        .timer_flag(timer_flag),
        .d0(d0),
        .d1(d1)
    );
    
    // Counters
    // count down and put the different digits into x4 to x1
    wire [3:0] x0, x1, x2, x3;
    top_counter u4 (
        .clk(tick_clk),
        .reset(reset),
        .start(start),
        .d0(d0),
        .d1(d1),
        .timer_flag(timer_flag),
        .x0(x0),
        .x1(x1),
        .x2(x2),
        .x3(x3)
    );
    
    // Encoding the Segments
    // input x is the number we are putting, and the output n is the led segments to turn on, for each 4 digits
    wire [6:0] n0, n1, n2, n3;
    hexto7segment u5 (.x(x0), .r(n0));
    hexto7segment u6 (.x(x1), .r(n1));
    hexto7segment u7 (.x(x2), .r(n2));
    hexto7segment u8 (.x(x3), .r(n3));
    
    // Display FSM
    // change through the states of the different LED places to operate on, with the power to the digita and the segments to power as the outputs
    top_FSM u9 (
        .clk(an_clk),
        .n0(n0),
        .n1(n1),
        .n2(n2),
        .n3(n3),
        .an(an),
        .sseg(sseg)
    );
    
endmodule
