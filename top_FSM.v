`timescale 1ns / 1ps

module top_FSM(
    input clk, // the an_clk from clk_div_display
    input [6:0] n0, // LED segments for 10 ms
    input [6:0] n1, // LED segments for 100 ms
    input [6:0] n2, // LED segments for 1 s
    input [6:0] n3, // LED segments for 10 s
    output reg [3:0] an, // the power for which LED digit to operate
    output reg [7:0] sseg // the segments that go into the board including the decimal point
    );
    
    reg [1:0] state;
    reg [1:0] next_state;

    always @ (*) begin
        case(state)
            2'b00: next_state = 2'b01;
            2'b01: next_state = 2'b10;
            2'b10: next_state = 2'b11;
            2'b11: next_state = 2'b00;
        endcase
    end

    always @ (*) begin
        case(state)
            2'b00: sseg = {1'b1, n0}; // LED segments for 10 ms plus an unactive decimal point
            2'b01: sseg = {1'b1, n1}; // LED segments for 100 ms plus an unactive decimal point
            2'b10: sseg = {1'b0, n2}; // LED segments for 1 s plus an active decimal point
            2'b11: sseg = {1'b1, n3}; // LED segments for 10 s plus an unactive decimal point
        endcase
        
        case(state)
            2'b00: an = 4'b1110; // enable 10 ms
            2'b01: an = 4'b1101; // enable 100 ms
            2'b10: an = 4'b1011; // enable 1 s
            2'b11: an = 4'b0111; // enable 10 s
        endcase
    end
    
    always @(posedge clk) begin
        state <= next_state;
    end 

endmodule
