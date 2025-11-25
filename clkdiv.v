`timescale 1ns / 1ps

module clkdiv(
    input clk, // 100 MHz original clock
    output slow_clk 
);

    reg [19:0] COUNT = 2'b00;
    assign slow_clk = COUNT[19];
    
    always @ (posedge clk) begin
        COUNT = COUNT + 1;
    end
endmodule

