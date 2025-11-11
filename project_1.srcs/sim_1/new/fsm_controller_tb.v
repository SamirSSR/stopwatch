`timescale 1ns / 1ps

module fsm_controller_tb;

    reg clk;
    reg reset;
    reg btn;
    wire enable;

    // Instantiate DUT
    fsm_controller uut (
        .clk(clk),
        .reset(reset),
        .btn(btn),
        .enable(enable)
    );

    // 100 MHz clock -> 10 ns period
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("fsm_controller_tb.vcd");
        $dumpvars(0, fsm_controller_tb);

        // Initialize
        reset = 1; btn = 0;
        #50; 
        reset = 0;

        // --- First button press ---
        #100;
        btn = 1; #40; btn = 0;   // rising edge -> enable = 1 expected

        // --- Second button press ---
        #200;
        btn = 1; #40; btn = 0;   // rising edge -> enable = 0 expected

        // --- Third button press ---
        #200;
        btn = 1; #40; btn = 0;   // rising edge -> enable = 1 expected

        // --- Reset in middle ---
        #150;
        reset = 1; #20; reset = 0; // enable should return to 0

        // --- One more press after reset ---
        #150;
        btn = 1; #40; btn = 0;   // rising edge -> enable = 1 again

        #200;
        $finish;
    end

endmodule
