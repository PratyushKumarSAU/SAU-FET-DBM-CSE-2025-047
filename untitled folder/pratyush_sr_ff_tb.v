`timescale 1ns / 1ps

module pratyush_sr_ff_tb;
    reg s, r, clk, rst;
    wire q, qn;

    pratyush_sr_ff uut (.s(s), .r(r), .clk(clk), .rst(rst), .q(q), .qn(qn));

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("pratyush_sr_ff.vcd");
        $dumpvars(0, pratyush_sr_ff_tb);

        rst = 1; s = 0; r = 0; #10;
        rst = 0; s = 1; r = 0; #10;
        s = 0; r = 0; #10;
        s = 0; r = 1; #10;
        s = 1; r = 1; #10;

        $finish;
    end
endmodule