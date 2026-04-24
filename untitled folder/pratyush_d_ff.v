module pratyush_d_ff (
    input wire d,
    input wire clk,
    input wire rst,
    output reg q,
    output wire qn
);

    always @(posedge clk or posedge rst) begin
        if (rst)
            q <= 1'b0;
        else
            q <= d;
    end

    assign qn = ~q;

endmodule