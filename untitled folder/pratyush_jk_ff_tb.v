`timescale 1ns / 1ps

module pratyush_jk_ff_tb;
    reg j, k, clk, rst;
    wire q, qn;

    pratyush_jk_ff uut (.j(j), .k(k), .clk(clk), .rst(rst), .q(q), .qn(qn));

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("pratyush_jk_ff.vcd");
        $dumpvars(0, pratyush_jk_ff_tb);

        rst = 1; j = 0; k = 0; #10;
        rst = 0; j = 1; k = 0; #10;
        j = 0; k = 0; #10;
        j = 0; k = 1; #10;
        j = 1; k = 1; #20;

        $finish;
    end
endmodule