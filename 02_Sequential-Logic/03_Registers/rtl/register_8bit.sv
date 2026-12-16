
module register_8bit(
    input logic [7:0] data_in,
    input logic clk,enable,synch_reset,asynch_reset,
    output logic [7:0] data_out
);

    always_ff @(posedge clk or posedge asynch_reset) begin
        if (asynch_reset)
            data_out <= 8'b0;
        else if (synch_reset)
            data_out <= 8'b0;
        else if (enable)
            data_out <= data_in;
    end
endmodule
