`timescale 1ns / 1ps

module pratyush_odd_parity_gen_tb;
    reg [3:0] d;
    wire p;

    pratyush_odd_parity_gen uut (
        .d(d),
        .p(p)
    );

    initial begin
        $dumpfile("pratyush_odd_parity_gen.vcd");
        $dumpvars(0, pratyush_odd_parity_gen_tb);

        d = 4'b0000; #10;
        d = 4'b0001; #10;
        d = 4'b0011; #10;
        d = 4'b0111; #10;
        d = 4'b1111; #10;

        $finish;
    end
endmodule