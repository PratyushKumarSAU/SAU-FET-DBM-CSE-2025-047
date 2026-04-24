`timescale 1ns / 1ps

module pratyush_rs_latch_nand_tb;
    reg s, r;
    wire q, qn;

    pratyush_rs_latch_nand uut (
        .s(s),
        .r(r),
        .q(q),
        .qn(qn)
    );

    initial begin
        $dumpfile("pratyush_rs_latch_nand.vcd");
        $dumpvars(0, pratyush_rs_latch_nand_tb);

        s = 0; r = 1; #10;
        s = 1; r = 1; #10;
        s = 1; r = 0; #10;
        s = 1; r = 1; #10;
        s = 0; r = 0; #10;

        $finish;
    end
endmodule