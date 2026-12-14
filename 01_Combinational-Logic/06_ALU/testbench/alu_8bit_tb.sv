`timescale 1ns/1ps

module alu_8bit_tb;
    logic signed[7:0] A, B;
    logic [3:0] opcode;
    logic signed[7:0] result, Expected_result;
    logic overflow, zero, negative, Expected_overflow, Expected_zero, Expected_negative;

    alu_8bit uut (
        .A(A),
        .B(B),
        .opcode(opcode),
        .result(result),
        .overflow(overflow),
        .zero(zero),
        .negative(negative)
    );

    integer i, j, total_tests = 0, error_count = 0;

    initial begin
        $dumpfile("simulation/alu.vcd");
        $dumpvars(0, alu_8bit_tb);
        $monitor("A = %d | B = %d | opcode = %b | result = %d | overflow = %b | zero = %b | negative = %b", A, B, opcode, result, overflow, zero, negative);

        Expected_overflow = 0;

        for (int k = 0; k < 8; k++) begin
            opcode = k;
            for (i = -128; i < 128; i++) begin
                A = i;
                for (j = -128; j < 128; j++) begin
                    B = j;
                    #10;
                    total_tests++;

                    case (opcode)
                        4'b0000: begin
                            Expected_result = A + B;
                            Expected_overflow = (A[7] == B[7]) && (Expected_result[7] != A[7]);
                        end
                        4'b0001: begin
                            Expected_result = A - B;
                            Expected_overflow = (A[7] != B[7]) && (Expected_result[7] != A[7]);
                        end
                        4'b0010: Expected_result = A & B;
                        4'b0011: Expected_result = A | B;
                        4'b0100: Expected_result = A ^ B;
                        4'b0101: Expected_result = ~A;
                        4'b0110: Expected_result = A << 1;
                        4'b0111: Expected_result = A >>> 1;
                        default: Expected_result = 8'b00000000;
                    endcase
                    Expected_zero = (Expected_result == 0);
                    Expected_negative = Expected_result[7];

                    if (result !== Expected_result | overflow !== Expected_overflow | zero !== Expected_zero | negative !== Expected_negative) begin
                        $display("ERROR: For A=%d, B=%d, opcode=%b, expected result=%d, expected overflow=%b, expected zero=%b, expected negative=%b but got %d, got %b, got %b, got %b", A, B, opcode, Expected_result, Expected_overflow, Expected_zero, Expected_negative, result, overflow, zero, negative);
                        error_count++;
                    end
                end
            end
        end

        $display("********************************");
        $display("ALU Verification");
        $display("*********************************");
        $display("Total test cases: %d", total_tests);
        $display("Total errors: %d", error_count);
        $finish;
    end
endmodule
