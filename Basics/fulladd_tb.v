// Include the design file (the Full Adder module)
`include "fulladd.v"

module fulladd_tb;

    // 1. Declare signals for connecting to the Full Adder inputs (Test Bench outputs are 'reg')
    reg A_in;
    reg B_in;
    reg C_in; // Carry Input

    // 2. Declare signals for connecting to the Full Adder outputs (Test Bench inputs are 'wire')
    wire Sum_out;
    wire C_out; // Carry Output

    // 3. Instantiate the Unit Under Test (UUT) - the Full Adder module
    // The name 'FA' is the module name from your fulladd.v file.
    FA UUT (
        .sum(Sum_out),
        .carry(C_out),
        .a(A_in),
        .b(B_in),
        .c(C_in)
    );

    // 4. Stimulus Generation Block
    // The 'initial' block defines the sequence of input signals (stimuli)
    initial begin
        // Setup waveform dumping for visualization in a tool like GTKWave
        $dumpfile("fulladd_tb.vcd");
        $dumpvars(0, fulladd_tb);

        // Print a header to the console
        $display("Time | A | B | Cin | Sum | Cout");
        $display("--------------------------------");

        // --- Apply all 8 input combinations ---

        // #1: A=0, B=0, Cin=0 -> Sum=0, Cout=0
        A_in = 0; B_in = 0; C_in = 0;
        #10; // Wait 10 time units for the circuit to settle

        // #2: A=0, B=0, Cin=1 -> Sum=1, Cout=0
        A_in = 0; B_in = 0; C_in = 1;
        #10;

        // #3: A=0, B=1, Cin=0 -> Sum=1, Cout=0
        A_in = 0; B_in = 1; C_in = 0;
        #10;

        // #4: A=0, B=1, Cin=1 -> Sum=0, Cout=1
        A_in = 0; B_in = 1; C_in = 1;
        #10;

        // #5: A=1, B=0, Cin=0 -> Sum=1, Cout=0
        A_in = 1; B_in = 0; C_in = 0;
        #10;

        // #6: A=1, B=0, Cin=1 -> Sum=0, Cout=1
        A_in = 1; B_in = 0; C_in = 1;
        #10;

        // #7: A=1, B=1, Cin=0 -> Sum=0, Cout=1
        A_in = 1; B_in = 1; C_in = 0;
        #10;

        // #8: A=1, B=1, Cin=1 -> Sum=1, Cout=1
        A_in = 1; B_in = 1; C_in = 1;
        #10;

        // Stop the simulation
        $finish;
    end

    // 5. Output Monitoring Block
    // The '$monitor' system task prints the values whenever any variable changes
    initial begin
        // Use $monitor to continuously display the results
        $monitor("%0d  | %b  | %b  | %b  | %b  | %b" , $time, A_in, B_in, C_in, Sum_out, C_out);
    end

endmodule