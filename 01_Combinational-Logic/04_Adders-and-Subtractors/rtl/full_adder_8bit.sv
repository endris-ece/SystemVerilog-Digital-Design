
module full_adder_8bit (
    input logic [7:0] A, B,
    input logic Cin,
    output logic [8:0] SUM
);

    logic [8:0] carry;
    assign carry[0] = Cin;

    genvar i;
    generate
        for (i = 0; i < 8; i = i + 1) begin : gen_adders
            full_adder fa (
                .A(A[i]),
                .B(B[i]),
                .Cin(carry[i]),
                .SUM(SUM[i]),
                .Cout(carry[i+1])
            );
        end
    endgenerate
    assign SUM[8] = carry[8];

endmodule
