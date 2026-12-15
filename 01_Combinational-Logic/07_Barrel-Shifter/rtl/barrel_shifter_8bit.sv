
module barrel_shifter_8bit(
    input logic [7:0] data_in,
    input logic [2:0] shift_amount,
    input logic [1:0] operation, // 00: logical left, 01: logical right, 10: arithmetic right, 11: rotate right
    output logic [7:0] data_out
);

    always_comb begin
        case(operation)
            2'b00: data_out = data_in << shift_amount; 
            2'b01: data_out = data_in >> shift_amount; 
            2'b10: data_out = $signed(data_in) >>> shift_amount;
            2'b11: data_out = (data_in >> shift_amount) | (data_in << (8 - shift_amount)); 
            default: data_out = data_in; 
        endcase
    end
endmodule
