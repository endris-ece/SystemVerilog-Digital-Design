
module JK_Flip_Flop(
    input logic J, K, clk,
    output logic Q
);
    always_ff @(posedge clk) begin
        Q <= (J & ~Q) | (~K & Q);
    end
endmodule
