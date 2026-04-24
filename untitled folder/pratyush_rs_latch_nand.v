module pratyush_rs_latch_nand (
    input wire s,
    input wire r,
    output wire q,
    output wire qn
);

    nand (q, s, qn);
    nand (qn, r, q);

endmodule