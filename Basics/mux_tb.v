`include "mux.v"
module mux_tb;
reg y1;
reg y2;
reg y3;
reg y4;
reg [1:0] a1;
wire y;


mux uut (
    .y1(y1),
    .y2(y2),
    .y3(y3),
    .y4(y4),
    .a1(a1),
    .y(y)
);
initial begin
        $dumpfile("mux_tb.vcd");
        $dumpvars(0, mux_tb);
end
initial begin
$display("Time | a1 | y1 y2 y3 y4 | Y");
        $display("---------------------------------");
y1=1;
y2=0;
y3=0;
y4=0;
a1=2'b00;
#100;
y1=0;
y2=1;
y3=0;
y4=0;
a1=2'b01;
#100;
y1=0;
y2=0;
y3=1;
y4=0;
a1=2'b10;
#100;
y1=0;
y2=0;
y3=0;
y4=1;
a1=2'b11;
#100;
$finish;
end
initial begin
        // Monitor prints whenever any of the listed variables change
        $monitor("%0d | %b | %b%b%b%b | %b", $time, a1, y1, y2, y3, y4, y);
    end
endmodule


