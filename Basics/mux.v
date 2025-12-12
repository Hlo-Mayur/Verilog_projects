module mux(
    input y1,
    input y2,
    input y3,
    input y4,
    input [1:0] a1,
    output y
);

reg y;
always @(*)
begin
    case(a1)
        2'b00: y = y1;
        2'b01: y = y2;
        2'b10: y = y3;
        2'b11: y = y4;
        default: y = 1'b0;
    endcase
end

endmodule

