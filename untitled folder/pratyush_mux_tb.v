`timescale 1ns / 1ps

module pratyush_mux_tb;
    reg a, b, sel;
    wire y;

    pratyush_mux uut (
        .a(a),
        .b(b),
        .sel(sel),
        .y(y)
    );

    initial begin
        $dumpfile("pratyush_mux.vcd");
        $dumpvars(0, pratyush_mux_tb);

        a = 0; b = 1; sel = 0; #10;
        a = 0; b = 1; sel = 1; #10;
        a = 1; b = 0; sel = 0; #10;
        a = 1; b = 0; sel = 1; #10;

        $finish;
    end
endmodule