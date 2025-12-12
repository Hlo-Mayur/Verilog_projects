`include "xor.v"

module xor_tb();
    reg a,b;
    wire out;

    // Instance of the XOR gate module defined in xor.v
    xor_gate G1(.A(a), .B(b), .Y(out)); // Assuming xor_gate has ports A, B, and Y

    // The keyword must be spelled 'initial'
    initial begin
        $dumpfile("xor_tb.vcd");
        $dumpvars(0, xor_tb);

        // Apply stimuli to test all four input combinations
        
        // Time 0: A=0, B=0 (Output should be 0)
        a = 0; b = 0;
        
        // Wait 10 time units
        #10; 
        
        // Time 10: A=0, B=1 (Output should be 1)
        a = 0; b = 1;
        
        // Wait 10 time units
        #10; 
        
        // Time 20: A=1, B=0 (Output should be 1)
        a = 1; b = 0;
        
        // Wait 10 time units
        #10; 
        
        // Time 30: A=1, B=1 (Output should be 0)
        a = 1; b = 1;
        
        // Wait 10 time units
        #10;
        
        // Stop the simulation
        $finish;
    end
    
    // Optional: Use $monitor to print results to the console at every change
    initial begin
        $monitor("Time=%0d, A=%b, B=%b, Output=%b", $time, a, b, out);
    end

endmodule