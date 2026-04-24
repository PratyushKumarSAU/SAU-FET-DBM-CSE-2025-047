module pratyush_d_latch (
    input wire d,
    input wire en,
    input wire rst,
    output reg q,
    output wire qn
);

    always @(d or en or rst) begin
        if (rst)
            q <= 1'b0;
        else if (en)
            q <= d;
    end

    assign qn = ~q;

endmodule