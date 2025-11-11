`timescale 1ns / 1ps

module stopwatch #(
    parameter DIV_FACTOR = 100
)(
    input  wire clk,
    input  wire reset,
    input  wire btn_in,
    output wire [3:0] count,
    output reg  [6:0] ssd    // 7-segment display output
);
    wire btn_debounced, enable;
    reg [31:0] div_counter;
    reg clk_enable;

    // Clock enable generator (1 tick per DIV_FACTOR cycles)
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            div_counter <= 0;
            clk_enable <= 0;
        end else begin
            if (div_counter == DIV_FACTOR - 1) begin
                div_counter <= 0;
                clk_enable <= 1;
            end else begin
                div_counter <= div_counter + 1;
                clk_enable <= 0;
            end
        end
    end

    // Debouncer + FSM + Counter
    debounce_sw u_debounce (.clk_sw(clk), .btn_in_sw(btn_in), .btn_out_sw(btn_debounced));
    fsm_controller u_fsm (.clk(clk), .reset(reset), .btn(btn_debounced), .enable(enable));
    counter_4bit u_counter (.clk(clk), .clk_enable(clk_enable), .reset_counter(reset), .enable(enable), .count(count));

    // 7-segment display logic (active-low segments)
    always @(posedge clk) begin
        case (count)
            4'd0:  ssd <= 7'b1111110;
            4'd1:  ssd <= 7'b0110000;
            4'd2:  ssd <= 7'b1101101;
            4'd3:  ssd <= 7'b1111001;
            4'd4:  ssd <= 7'b0110011;
            4'd5:  ssd <= 7'b1011011;
            4'd6:  ssd <= 7'b1011111;
            4'd7:  ssd <= 7'b1110000;
            4'd8:  ssd <= 7'b1111111;
            4'd9:  ssd <= 7'b1110011;
            4'd10: ssd <= 7'b1110111;
            4'd11: ssd <= 7'b0011111;
            4'd12: ssd <= 7'b1001110;
            4'd13: ssd <= 7'b0111101;
            4'd14: ssd <= 7'b1001111;
            4'd15: ssd <= 7'b1000111;
            default: ssd <= 7'b0000000;
        endcase
    end

endmodule





