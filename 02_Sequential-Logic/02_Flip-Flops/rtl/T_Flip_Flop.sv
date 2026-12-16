
module T_Flip_Flop(
    input logic T, clk, reset,
    output logic Q
);

    always_ff @(posedge clk or posedge reset) begin
        if (reset)
            Q <= 1'b0;
        else if (T)
            Q <= ~Q;
    end
endmodule
