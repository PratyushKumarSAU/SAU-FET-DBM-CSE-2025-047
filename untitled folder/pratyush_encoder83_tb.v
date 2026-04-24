`timescale 1ns / 1ps

module pratyush_encoder83_tb;
    reg [7:0] i;
    wire [2:0] y;

    pratyush_encoder83 uut (
        .i(i),
        .y(y)
    );

    initial begin
        $dumpfile("pratyush_encoder83.vcd");
        $dumpvars(0, pratyush_encoder83_tb);

        i = 8'b00000001; #10;
        i = 8'b00000100; #10;
        i = 8'b00010000; #10;
        i = 8'b10000000; #10;
        i = 8'b00000000; #10;

        $finish;
    end
endmodule