`include "decoder.v"
module decoder_tb;
reg [2:0] a;
wire [7:0] o;
decoder uut (
    .a(a),
    .o(o)
);
initial begin
$dumpfile("decoder_tb.vcd");
$dumpvars(0, decoder_tb);
end

initial begin
    // Test all possible input combinations
    a = 3'b000; #10;
    $display("Input: %b, Output: %b", a, o);
    
    a = 3'b001; #10;
    $display("Input: %b, Output: %b", a, o);
    
    a = 3'b010; #10;
    $display("Input: %b, Output: %b", a, o);
    
    a = 3'b011; #10;
    $display("Input: %b, Output: %b", a, o);
    
    a = 3'b100; #10;
    $display("Input: %b, Output: %b", a, o);
    
    a = 3'b101; #10;
    $display("Input: %b, Output: %b", a, o);
    
    a = 3'b110; #10;
    $display("Input: %b, Output: %b", a, o);
    
    a = 3'b111; #10;
    $display("Input: %b, Output: %b", a, o);
    
    $finish;
end
endmodule
