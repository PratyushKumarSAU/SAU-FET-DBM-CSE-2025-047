module pratyush_mux8_struct (
    input wire [7:0] d,
    input wire [2:0] sel,
    output wire y
);
    wire w1, w2, w3, w4, w5, w6;

    pratyush_mux2 m1 (.a(d[0]), .b(d[1]), .sel(sel[0]), .y(w1));
    pratyush_mux2 m2 (.a(d[2]), .b(d[3]), .sel(sel[0]), .y(w2));
    pratyush_mux2 m3 (.a(d[4]), .b(d[5]), .sel(sel[0]), .y(w3));
    pratyush_mux2 m4 (.a(d[6]), .b(d[7]), .sel(sel[0]), .y(w4));

    pratyush_mux2 m5 (.a(w1), .b(w2), .sel(sel[1]), .y(w5));
    pratyush_mux2 m6 (.a(w3), .b(w4), .sel(sel[1]), .y(w6));

    pratyush_mux2 m7 (.a(w5), .b(w6), .sel(sel[2]), .y(y));

endmodule