`timescale 1ns / 1ps

module clk_div_display(
    input clk, // 100 MHz original clock
    output slow_clk
);

    reg [13:0] COUNT = 2'b00;
    assign slow_clk = COUNT[13];

    always @ (posedge clk) begin
        COUNT = COUNT + 1;
    end
endmodule

