`timescale 1ns / 1ps

module pratyush_demux8_tb;
    reg d;
    reg [2:0] sel;
    wire [7:0] y;

    pratyush_demux8 uut (
        .d(d),
        .sel(sel),
        .y(y)
    );

    initial begin
        $dumpfile("pratyush_demux8.vcd");
        $dumpvars(0, pratyush_demux8_tb);

        d = 1;

        sel = 3'b000; #10;
        sel = 3'b001; #10;
        sel = 3'b010; #10;
        sel = 3'b011; #10;
        sel = 3'b100; #10;
        sel = 3'b101; #10;
        sel = 3'b110; #10;
        sel = 3'b111; #10;

        d = 0;
        sel = 3'b000; #10;

        $finish;
    end
endmodule