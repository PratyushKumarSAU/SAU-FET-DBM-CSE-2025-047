`timescale 1ns / 1ps

module pratyush_mux8_struct_tb;
    reg [7:0] d;
    reg [2:0] sel;
    wire y;

    pratyush_mux8_struct uut (
        .d(d),
        .sel(sel),
        .y(y)
    );

    initial begin
        $dumpfile("pratyush_mux8_struct.vcd");
        $dumpvars(0, pratyush_mux8_struct_tb);

        d = 8'b10101100;

        sel = 3'b000; #10;
        sel = 3'b001; #10;
        sel = 3'b010; #10;
        sel = 3'b011; #10;
        sel = 3'b100; #10;
        sel = 3'b101; #10;
        sel = 3'b110; #10;
        sel = 3'b111; #10;

        $finish;
    end
endmodule