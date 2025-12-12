// stopwatch.v
module stopwatch (
    input  wire clk,         // system clock
    input  wire rst_n,       // active LOW reset
    input  wire start_stop,  // button: toggle run/pause
    output reg  [5:0] sec,   // 0..59
    output reg  [5:0] min    // 0..59
);

    // =========================================================
    // 1) Clock divider: create a slower "tick" for the stopwatch
    // =========================================================
    // For simulation we'll keep this small so you can see it run fast
    reg [7:0] div_cnt;
    reg       tick;      // goes high for 1 clk when divider expires

    localparam DIV = 10; // number of clk cycles per tick (SIM ONLY)

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            div_cnt <= 0;
            tick    <= 0;
        end else begin
            if (div_cnt == DIV-1) begin
                div_cnt <= 0;
                tick    <= 1'b1;
            end else begin
                div_cnt <= div_cnt + 1'b1;
                tick    <= 1'b0;
            end
        end
    end

    // =========================================================
    // 2) Simple FSM: RUNNING / STOPPED based on start_stop button
    // =========================================================
    reg running;       // 1 = stopwatch runs, 0 = paused
    reg start_stop_d;  // delayed version to detect rising edge

    wire start_stop_rise = start_stop & ~start_stop_d; // one-cycle pulse

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            start_stop_d <= 1'b0;
            running      <= 1'b0;  // start in STOPPED state
        end else begin
            start_stop_d <= start_stop;

            if (start_stop_rise)
                running <= ~running;   // toggle RUNNING/STOPPED
        end
    end

    // =========================================================
    // 3) Counters: minutes and seconds, update only when running
    // =========================================================
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            sec <= 6'd0;
            min <= 6'd0;
        end else if (tick && running) begin
            // increment stopwatch
            if (sec == 6'd59) begin
                sec <= 6'd0;
                if (min == 6'd59)
                    min <= 6'd0;
                else
                    min <= min + 1'b1;
            end else begin
                sec <= sec + 1'b1;
            end
        end
    end

endmodule
