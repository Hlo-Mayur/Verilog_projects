// digital_clk_sim.v
module digital_clk_sim(
    input  wire clk,
    input  wire rst_n,
    output reg [5:0] sec,
    output reg [5:0] min,
    output reg [4:0] hr
);

    reg [7:0] count;   // small counter for simulation
    reg clk_1;

    // generate slow clock for simulation
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            count <= 0;
            clk_1 <= 0;
        end
        else if (count == 9) begin   // toggle every 10 cycles
   // toggle every 100 cycles
            count <= 0;
            clk_1 <= ~clk_1;
        end
        else begin
            count <= count + 1;
        end
    end

    // actual clock logic
    always @(posedge clk_1 or negedge rst_n) begin
        if (!rst_n) begin
            sec <= 0;
            min <= 0;
            hr  <= 0;
        end else begin
            if (sec == 59) begin
                sec <= 0;

                if (min == 59) begin
                    min <= 0;

                    if (hr == 23)
                        hr <= 0;
                    else
                        hr <= hr + 1;
                end else begin
                    min <= min + 1;
                end

            end else begin
                sec <= sec + 1;
            end
        end
    end

endmodule
