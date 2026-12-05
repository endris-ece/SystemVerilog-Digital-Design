
module half_adder (
    input logic A, B,
    output logic SUM, CARRY
);
    assign SUM = A^B;
    assign CARRY = A&B;
endmodule
