`timescale 1ns / 1ps

module counter_4bit_tb;

    reg clk;
    reg clk_enable;
    reg reset_counter;
    reg enable;
    wire [3:0] count;

    // Instantiate DUT
    counter_4bit uut (
        .clk(clk),
        .clk_enable(clk_enable),
        .reset_counter(reset_counter),
        .enable(enable),
        .count(count)
    );

    // Generate 100 MHz clock (10 ns period)
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("counter_4bit_tb.vcd");
        $dumpvars(0, counter_4bit_tb);

        // --- Initialize ---
        clk_enable = 0;
        enable = 0;
        reset_counter = 1;
        #20; 
        reset_counter = 0;

        // --- Enable counting ---
        enable = 1;
        #10;

        // Generate clk_enable pulses periodically
        repeat (20) begin
            clk_enable = 1; #10;  // 1 clock where enable is high
            clk_enable = 0; #30;  // 3 clocks idle
        end

        // --- Pause counting ---
        enable = 0;
        #200;

        // --- Resume counting ---
        enable = 1;
        repeat (5) begin
            clk_enable = 1; #10;
            clk_enable = 0; #30;
        end

        // --- Reset again ---
        reset_counter = 1; #10; reset_counter = 0;
        #50;

        $finish;
    end

    // Optional monitor
    always @(posedge clk)
        $display("Time=%0t | enable=%b | clk_enable=%b | count=%d", $time, enable, clk_enable, count);

endmodule
