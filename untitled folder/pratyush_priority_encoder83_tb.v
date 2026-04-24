`timescale 1ns / 1ps

module pratyush_priority_encoder83_tb;
    reg [7:0] i;
    wire [2:0] y;
    wire v;

    pratyush_priority_encoder83 uut (
        .i(i),
        .y(y),
        .v(v)
    );

    initial begin
        $dumpfile("pratyush_priority_encoder83.vcd");
        $dumpvars(0, pratyush_priority_encoder83_tb);

        i = 8'b00000000; #10;
        i = 8'b00000001; #10;
        i = 8'b00000101; #10;
        i = 8'b01001000; #10;
        i = 8'b10000000; #10;
        i = 8'b11111111; #10;

        $finish;
    end
endmodule