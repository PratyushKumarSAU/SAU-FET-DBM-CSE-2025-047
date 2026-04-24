module pratyush_rs_latch_nor (
    input wire r,
    input wire s,
    output wire q,
    output wire qn
);

    nor (q, r, qn);
    nor (qn, s, q);

endmodule