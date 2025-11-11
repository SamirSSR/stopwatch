`timescale 1ns / 1ps

module debounce_sw_tb;

    reg clk_sw;
    reg btn_in_sw;
    wire btn_out_sw;

    // Instantiate DUT (Device Under Test)
    debounce_sw uut (
        .clk_sw(clk_sw),
        .btn_in_sw(btn_in_sw),
        .btn_out_sw(btn_out_sw)
    );

    // Generate 100 MHz clock → 10 ns period
    initial clk_sw = 0;
    always #5 clk_sw = ~clk_sw;

    initial begin
        $dumpfile("debounce_sw_tb.vcd");
        $dumpvars(0, debounce_sw_tb);

        btn_in_sw = 0;

        // --- Case 1: Simulate noisy button press ---
        // Quick toggles that represent contact bounce
        #100;
        btn_in_sw = 1; #15; btn_in_sw = 0; #10;
        btn_in_sw = 1; #10; btn_in_sw = 0; #5;
        btn_in_sw = 1; #100; // finally stable HIGH

        // --- Case 2: Hold button pressed ---
        #200;
        btn_in_sw = 1; // held high long enough
        #200;

        // --- Case 3: Release with noise ---
        btn_in_sw = 0; #10;
        btn_in_sw = 1; #5;
        btn_in_sw = 0; #10;
        btn_in_sw = 1; #10;
        btn_in_sw = 0; #100; // stable low

        // --- Case 4: Stable press/release sequence ---
        #200;
        btn_in_sw = 1; #200;
        btn_in_sw = 0; #200;

        #200;
        $finish;
    end

endmodule
