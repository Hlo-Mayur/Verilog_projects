`include "digital_clk_sim.v"
`timescale 1ns/1ps
module tb_clk;

    reg clk = 0;
    reg rst_n = 0;

    wire [5:0] sec;
    wire [5:0] min;
    wire [4:0] hr;

    // instantiate simulation version
    digital_clk_sim uut (
        .clk(clk),
        .rst_n(rst_n),
        .sec(sec),
        .min(min),
        .hr(hr)
    );

    always #5 clk = ~clk; // 100 MHz clock

    initial begin
        $dumpfile("clock.vcd");
        $dumpvars(1, sec, min, hr);


        rst_n = 0;
        #20 rst_n = 1;

       #2000000 $finish;


    end

endmodule
