module pratyush_comparator4 (
    input wire [3:0] a,
    input wire [3:0] b,
    output reg eq,
    output reg gt,
    output reg lt
);

    always @(*) begin
        gt = 1'b0;
        lt = 1'b0;
        eq = 1'b0;

        if (a > b)
            gt = 1'b1;
        else if (a < b)
            lt = 1'b1;
        else
            eq = 1'b1;
    end

endmodule