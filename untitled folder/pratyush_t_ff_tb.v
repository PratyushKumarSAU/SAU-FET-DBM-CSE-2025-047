`timescale 1ns / 1ps

module pratyush_t_ff_tb;
    reg t, clk, rst;
    wire q, qn;

    pratyush_t_ff uut (.t(t), .clk(clk), .rst(rst), .q(q), .qn(qn));

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("pratyush_t_ff.vcd");
        $dumpvars(0, pratyush_t_ff_tb);

        rst = 1; t = 0; #10;
        rst = 0; t = 1; #30;
        t = 0; #20;

        $finish;
    end
endmodule