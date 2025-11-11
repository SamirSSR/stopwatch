// --- FSM controller ---
module fsm_controller(
    input  wire clk,
    input  wire reset,
    input  wire btn,
    output reg  enable
);
    reg prev_btn;
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            enable <= 0;
            prev_btn <= 0;
        end else begin
            prev_btn <= btn;
            if (btn && !prev_btn)
                enable <= ~enable;
        end
    end
endmodule