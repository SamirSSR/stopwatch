module debounce_sw(
    input  wire clk_sw,
    input  wire btn_in_sw,
    output reg  btn_out_sw
);
    reg [3:0] shift_reg;
    always @(posedge clk_sw) begin
        shift_reg <= {shift_reg[2:0], btn_in_sw};
        if (shift_reg == 4'b1111)
            btn_out_sw <= 1;
        else if (shift_reg == 4'b0000)
            btn_out_sw <= 0;
    end
endmodule
