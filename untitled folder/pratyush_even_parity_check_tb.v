`timescale 1ns / 1ps

module pratyush_even_parity_check_tb;
    reg [4:0] d;
    wire err;

    pratyush_even_parity_check uut (
        .d(d),
        .err(err)
    );

    initial begin
        $dumpfile("pratyush_even_parity_check.vcd");
        $dumpvars(0, pratyush_even_parity_check_tb);

        d = 5'b00000; #10;
        d = 5'b00001; #10;
        d = 5'b00011; #10;
        d = 5'b00111; #10;
        d = 5'b01111; #10;

        $finish;
    end
endmodule