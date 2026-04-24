`timescale 1ns / 1ps

module pratyush_d_ff_tb;
    reg d, clk, rst;
    wire q, qn;

    pratyush_d_ff uut (.d(d), .clk(clk), .rst(rst), .q(q), .qn(qn));

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("pratyush_d_ff.vcd");
        $dumpvars(0, pratyush_d_ff_tb);

        rst = 1; d = 0; #10;
        rst = 0; d = 1; #15;
        d = 0; #15;
        d = 1; #10;

        $finish;
    end
endmodule