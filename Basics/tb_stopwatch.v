// tb_stopwatch.v
`include "stopwatch.v"
`timescale 1ns/1ps
module tb_stopwatch;

    reg clk = 0;
    reg rst_n = 0;
    reg start_stop = 0;

    wire [5:0] sec;
    wire [5:0] min;

    // Instantiate stopwatch
    stopwatch uut (
        .clk(clk),
        .rst_n(rst_n),
        .start_stop(start_stop),
        .sec(sec),
        .min(min)
    );

    // 100 MHz clock (10 ns period)
    always #5 clk = ~clk;

    initial begin
        $dumpfile("stopwatch.vcd");
        $dumpvars(0, tb_stopwatch);

        // Initial reset
        rst_n = 0;
        #30 rst_n = 1;   // release reset at 30 ns

        // Start the stopwatch
        #20 start_pulse();

        // Let it run for some time
        #2000;

        // Pause the stopwatch
        start_pulse();

        // Wait while paused (no change expected)
        #1000;

        // Start again
        start_pulse();

        // Run a bit more
        #2000;

        // Stop simulation
        #50000 $finish;   // 10x longer

    end

    // Task to generate a 1-clock pulse on start_stop
    task start_pulse;
    begin
        start_stop = 1;
        #10;           // keep high for one clock edge
        start_stop = 0;
    end
    endtask

endmodule
