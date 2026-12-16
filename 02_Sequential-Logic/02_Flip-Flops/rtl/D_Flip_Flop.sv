
module D_Flip_Flop(
    input logic data_in,clk,
    output logic data_out
);

    always_ff @( posedge clk ) begin
        data_out <= data_in;
    end
endmodule
