module pratyush_even_parity_check (
    input wire [4:0] d,
    output wire err
);

    assign err = ^d;

endmodule