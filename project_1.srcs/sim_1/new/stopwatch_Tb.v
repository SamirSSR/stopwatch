`timescale 1ns / 1ps

module stopwatch_tb;

    reg clk;
    reg reset;
    reg btn_in;
    wire [3:0] count;
    wire [6:0] ssd;

    // Use small DIV_FACTOR so count increments fast in 100 µs sim
    stopwatch #(
        .DIV_FACTOR(50)    // produces frequent increments for simulation
    ) uut (
        .clk(clk),
        .reset(reset),
        .btn_in(btn_in),
        .count(count),
        .ssd(ssd)
    );

    initial clk = 0;
    always #5 clk = ~clk;   // 100 MHz clock → 10 ns period

    initial begin
        $dumpfile("stopwatch_tb.vcd");
        $dumpvars(0, stopwatch_tb);

        reset = 1; btn_in = 0;
        #50; reset = 0;

        press_button(300);  // start
        #5000;             // run ~30 µs
        press_button(300);  // pause
        #5000;             // wait ~20 µs
        press_button(300);  // resume
        #5000;             // run ~30 µs
        reset = 1; #20; reset = 0;
        #19000;             // observe reset effect

        $finish;
    end

    task press_button(input integer t);
        begin
            btn_in = 1;
            #(t);
            btn_in = 0;
        end
    endtask

endmodule
