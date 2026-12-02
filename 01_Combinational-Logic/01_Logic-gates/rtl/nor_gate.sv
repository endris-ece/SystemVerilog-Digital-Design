

module nor_gate(
    input logic A,B,
    output logic Y
);

    assign Y = ~(A | B);
endmodule
