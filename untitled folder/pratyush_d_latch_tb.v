`timescale 1ns / 1ps

module pratyush_d_latch_tb;
    reg d, en, rst;
    wire q, qn;

    pratyush_d_latch uut (.d(d), .en(en), .rst(rst), .q(q), .qn(qn));

    initial begin
        $dumpfile("pratyush_d_latch.vcd");
        $dumpvars(0, pratyush_d_latch_tb);

        rst = 1; d = 0; en = 0; #10;
        rst = 0; d = 1; en = 1; #10;
        d = 0; en = 1; #10;
        d = 1; en = 0; #10;
        d = 0; en = 0; #10;

        $finish;
    end
endmodule