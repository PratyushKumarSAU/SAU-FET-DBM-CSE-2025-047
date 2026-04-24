module pratyush_t_ff (
    input wire t,
    input wire clk,
    input wire rst,
    output reg q,
    output wire qn
);

    always @(posedge clk or posedge rst) begin
        if (rst)
            q <= 1'b0;
        else if (t)
            q <= ~q;
    end

    assign qn = ~q;

endmodule