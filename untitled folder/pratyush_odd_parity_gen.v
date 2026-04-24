module pratyush_odd_parity_gen (
    input wire [3:0] d,
    output wire p
);

    assign p = ~^d;

endmodule