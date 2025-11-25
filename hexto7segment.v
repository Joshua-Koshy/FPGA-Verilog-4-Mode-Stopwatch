`timescale 1ns / 1ps

module hexto7segment(
    input [3:0] x, // the number we want to convert to LED segments
    output reg [6:0] r // the respective led segments to turn on {abcdefg}
    );
    
    always @(*) begin
        case (x)
            4'b0000 : r = 7'b0000001;
            4'b0001 : r = 7'b1001111;
            4'b0010 : r = 7'b0010010;
            4'b0011 : r = 7'b0000110;
            4'b0100 : r = 7'b1001100;
            4'b0101 : r = 7'b0100100;
            4'b0110 : r = 7'b0100000;
            4'b0111 : r = 7'b0001111;
            4'b1000 : r = 7'b0000000;
            4'b1001 : r = 7'b0000100;
            4'b1010 : r = 7'b0001000; // not really needed
            4'b1011 : r = 7'b1100000; // not really needed
            4'b1100 : r = 7'b0110001; // not really needed
            4'b1101 : r = 7'b1000010; // not really needed
            4'b1110 : r = 7'b0110000; // not really needed
            4'b1111 : r = 7'b0111000; // not really needed
        endcase
    end
endmodule
