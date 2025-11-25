`timescale 1ns / 1ps

module top_counter(
    input clk, // the slow_clk from clkdiv
    input reset, // reset signal
    input start, // start signal
    input [3:0] d0, // preload 1 second digit
    input [3:0] d1, // preload 10 second digit
    input timer_flag, // 0 = stopwatch, 1 = timer
    output reg [3:0] x0, //10 ms place
    output reg [3:0] x1, //100 ms place
    output reg [3:0] x2, //1 second place
    output reg [3:0] x3  //10 seconds place
    );

    reg pause = 1'b1; // initialize pause to 1 to prevent stopwatch from starting right away
    reg [3:0] current_d0, current_d1; // to prevent issues when the switches change but the clock for this hasn't updated yet
    
    always @(posedge clk) begin
        if (current_d0 != d0)
            current_d0 = d0;
        if (current_d1 != d1)
            current_d1 = d1;
        if (start)
            pause = ~pause;
    end
    
    always @(posedge clk) begin
            if (reset) begin // if reset then follow behaviour for resetting values\
                x2 <= current_d0; // either a 0, 9, or preload value depending on mode
                x3 <= current_d1; // either a 0, 9, or preload value depending on mode
                if (timer_flag == 0) begin // if in ystopwatch mode reset the digits to 00
                    x0 <= 0;
                    x1 <= 0;
                end else if (timer_flag == 1) begin // if timer mode reset the digits to 99
                    x0 <= 9;
                    x1 <= 9;
                end
            end else if (pause) begin // if pause then hold the values
                x0 <= x0;
                x1 <= x1;
                x2 <= x2;
                x3 <= x3;
            end else begin // Counting logic
                if (timer_flag == 0) begin // Stopwatch Count Up
                    if (x0 != 9) begin // while not equal to 9 increment by 1
                        x0 <= x0 + 1;
                    end else begin
                        if (x1 != 9) begin // reset the smaller digit to 0 and increment current once
                            x0 <= 0;
                            x1 <= x1 + 1;
                        end else begin
                            if (x2 != 9) begin // reset the smaller 2 digits to 0 and increment current once
                                x0 <= 0;
                                x1 <= 0;
                                x2 <= x2 + 1;
                            end else begin
                                if (x3 != 9) begin // reset the smaller 3 digits to 0 and increment current once
                                    x0 <= 0;
                                    x1 <= 0;
                                    x2 <= 0;
                                    x3 <= x3 + 1;
                                end else begin // remain at 99.99
                                    x0 <= x0;
                                    x1 <= x1;
                                    x2 <= x2;
                                    x3 <= x3;
                                end
                            end
                        end
                    end
                end 
                else if (timer_flag == 1) //Timer Count Down
                    if (x0 != 0) begin // while not equal to 0 decrement by 1
                        x0 <= x0 - 1;
                    end else begin
                        if (x1 != 0) begin // reset the smaller digit to 9 and decrement current once
                            x0 <= 9;
                            x1 <= x1 - 1;
                        end else begin
                            if (x2 != 0) begin // reset the smaller 2 digits to 9 and decrement current once
                                x0 <= 9;
                                x1 <= 9;
                                x2 <= x2 - 1;
                            end else begin
                                if (x3 != 0) begin // reset the smaller 3 digits to 9 and decrement current once
                                    x0 <= 9;
                                    x1 <= 9;
                                    x2 <= 9;
                                    x3 <= x3 - 1;
                                end else begin // remain at 00.00
                                    x0 <= x0;
                                    x1 <= x1;
                                    x2 <= x2;
                                    x3 <= x3;
                                end
                            end
                        end
                    end
                end
            end
endmodule