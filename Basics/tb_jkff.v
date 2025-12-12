`include "jkff.v"
`timescale 1ns/1ps
module tb_jkff;
    reg clk = 0;
    reg rst_n = 0;
    reg j = 0, k = 0;
    wire q, qn;

    jkff uut (.clk(clk), .rst_n(rst_n), .j(j), .k(k), .q(q), .qn(qn));

    // clock: 10 ns period
    always #5 clk = ~clk;

    initial begin
        $dumpfile("jkff.vcd");
        $dumpvars(0, tb_jkff);

        // start in reset
        rst_n = 0;
        j = 0; k = 0;
        #12 rst_n = 1;      // release reset at 12 ns

        // Test sequence: hold(00), set(10), hold, reset(01), toggle(11), toggle again, hold
        // Each change happens between clocks so you capture behavior at posedge
        #3  j = 1; k = 0;   // set request before next posedge -> Q should set
        #10 j = 0; k = 0;   // hold
        #10 j = 0; k = 1;   // reset request -> Q should clear
        #10 j = 1; k = 1;   // toggle request -> Q toggles at each posedge
        #20 j = 1; k = 1;   // keep toggling for two cycles
        #10 j = 0; k = 0;   // hold
        #10 j = 1; k = 0;   // set
        #10 j = 0; k = 1;   // reset
        #10 $finish;
    end
endmodule
