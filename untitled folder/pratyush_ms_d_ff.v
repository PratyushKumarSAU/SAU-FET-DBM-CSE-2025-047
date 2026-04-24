module pratyush_ms_d_ff (
    input wire d,
    input wire clk,
    input wire rst,
    output reg q,
    output wire qn
);

    reg master;

    always @(clk or d or rst) begin
        if (rst)
            master <= 1'b0;
        else if (!clk) 
            master <= d;
    end

    always @(clk or master or rst) begin
        if (rst)
            q <= 1'b0;
        else if (clk) 
            q <= master;
    end

    assign qn = ~q;

endmodule