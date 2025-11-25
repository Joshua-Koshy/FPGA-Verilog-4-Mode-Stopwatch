`timescale 1ns / 1ps

module top_load_calc(
    input clk, // original clock
    input [9:0] sw, // the switches
    input timer_flag, // 0 = stopwatch, 1 = timer
    output reg [3:0] d0, //1 second digit
    output reg [3:0] d1  //10 seconds digit
    );
    
    always @(posedge clk) begin
        if (timer_flag == 0)   begin // stopwatch mode
            if (sw[1:0] == 1 && (sw[5:2] <= 4'b1001)) // if in Mode 2, then preload in d0 according to switches only if the number is 9 or smaller
                d0 = sw[5:2];
            else
                d0 = 0; // if mode 1 then preload a 0
            if (sw[1:0] == 1 && (sw[9:6] <= 4'b1001)) // if in Mode 2, then preload in d1 according to switches only if the number is 9 or smaller
                d1 = sw[9:6];
            else
                d1 = 0; // if mode 1 then preload a 0
        end
        else if (timer_flag == 1) begin // timer mode
            if (sw[1:0] == 3 && (sw[5:2] <= 4'b1001)) // if in Mode 4, then preload in d0 according to switches only if the number is 9 or smaller
                d0 = sw[5:2];
            else
                d0 = 9; // if mode 3 then preload a 9
            if (sw[1:0] == 3 && (sw[9:6] <= 4'b1001)) // if in Mode 4, then preload in d1 according to switches only if the number is 9 or smaller
                d1 = sw[9:6];
            else
                d1 = 9; // if mode 3 then preload a 9
        end
    end
endmodule