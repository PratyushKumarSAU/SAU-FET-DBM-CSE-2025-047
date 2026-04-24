`timescale 1ns / 1ps

module pratyush_comparator4_tb;
    reg [3:0] a;
    reg [3:0] b;
    wire eq, gt, lt;

    pratyush_comparator4 uut (
        .a(a),
        .b(b),
        .eq(eq),
        .gt(gt),
        .lt(lt)
    );

    initial begin
        $dumpfile("pratyush_comparator4.vcd");
        $dumpvars(0, pratyush_comparator4_tb);

        a = 4'b0000; b = 4'b0000; #10;
        a = 4'b0101; b = 4'b0011; #10;
        a = 4'b1000; b = 4'b1001; #10;
        a = 4'b1111; b = 4'b1111; #10;
        a = 4'b1110; b = 4'b0111; #10;

        $finish;
    end
endmodule