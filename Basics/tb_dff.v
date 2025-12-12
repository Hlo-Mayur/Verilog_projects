`include "dff.v"
`timescale 1ns/1ps
module tb_dff;

    reg clk = 0;
    reg rst_n = 0;
    reg d;
    wire q;

    dff uut (.clk(clk), .rst_n(rst_n), .d(d), .q(q));

    // Clock generator: 10 ns period
    always #5 clk = ~clk;

    initial begin
        $dumpfile("dff.vcd");
        $dumpvars(0, tb_dff);

        // Initial states
        d = 0;

        // Release reset after 12 ns
        #12 rst_n = 1;

        // Apply test patterns
        #8  d = 1;
        #10 d = 0;
        #10 d = 1;
        #15 d = 0;

        #20 $finish;
    end

endmodule
