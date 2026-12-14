
module alu_8bit(
    input logic signed [7:0] A, B,
    input logic [3:0] opcode,
    output logic signed [7:0] result,
    output logic overflow, zero, negative
);

    always_comb begin
        overflow = 1'b0;

        case(opcode)
            4'b0000: begin
                result = A + B;
                overflow = ((A[7] == B[7]) && (result[7] != A[7]));
            end

            4'b0001: begin
                result = A - B;
                overflow = ((A[7] != B[7]) && (result[7] != A[7]));
            end

            4'b0010: result = A & B;
            4'b0011: result = A | B;
            4'b0100: result = A ^ B;
            4'b0101: result = ~A;
            4'b0110: result = A << 1;
            4'b0111: result = A >>> 1;

            default: result = 8'b00000000;
        endcase

        zero = (result == 0);
        negative = result[7];
    end

endmodule
