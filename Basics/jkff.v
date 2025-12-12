// jkff.v
module jkff (
    input  wire clk,
    input  wire rst_n,   // active LOW asynchronous reset
    input  wire j,
    input  wire k,
    output reg  q,
    output wire qn      // optional / complementary output
);

    assign qn = ~q;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            q <= 1'b0;           // async reset -> clear Q
        else begin
            case ({j,k})
                2'b00: q <= q;         // hold
                2'b01: q <= 1'b0;     // reset
                2'b10: q <= 1'b1;     // set
                2'b11: q <= ~q;       // toggle
            endcase
        end
    end

endmodule
