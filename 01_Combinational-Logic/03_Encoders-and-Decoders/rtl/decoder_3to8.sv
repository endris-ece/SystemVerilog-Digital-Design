
module decoder_3to8(
    input logic En,
    input logic [2:0] A,
    output logic [7:0] Y
);

    always_comb begin
        Y = 8'b00000000;
        if (En) begin
            case(A)
                3'b000: Y[0] = 1'b1;
                3'b001: Y[1] = 1'b1;
                3'b010: Y[2] = 1'b1;
                3'b011: Y[3] = 1'b1;
                3'b100: Y[4] = 1'b1;
                3'b101: Y[5] = 1'b1;
                3'b110: Y[6] = 1'b1;
                3'b111: Y[7] = 1'b1;
            endcase
        end
    end
endmodule
