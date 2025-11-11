module counter_4bit(
    input  wire clk,
    input  wire clk_enable,
    input  wire reset_counter,
    input  wire enable,
    output reg [3:0] count
);
    always @(posedge clk or posedge reset_counter) begin
        if (reset_counter)
            count <= 4'd0;
        else if (enable && clk_enable)
            count <= (count == 4'd15) ? 4'd0 : count + 1;
    end
endmodule