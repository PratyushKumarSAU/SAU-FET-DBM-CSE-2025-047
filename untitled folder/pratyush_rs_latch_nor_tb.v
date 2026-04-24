`timescale 1ns / 1ps

module pratyush_rs_latch_nor_tb;
    reg r, s;
    wire q, qn;

    pratyush_rs_latch_nor uut (
        .r(r),
        .s(s),
        .q(q),
        .qn(qn)
    );

    initial begin
        $dumpfile("pratyush_rs_latch_nor.vcd");
        $dumpvars(0, pratyush_rs_latch_nor_tb);

        r = 0; s = 1; #10;
        r = 0; s = 0; #10;
        r = 1; s = 0; #10;
        r = 0; s = 0; #10;
        r = 1; s = 1; #10;

        $finish;
    end
endmodule