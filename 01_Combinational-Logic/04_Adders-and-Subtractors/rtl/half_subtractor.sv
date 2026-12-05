
module half_subtractor(
    input logic A,B,
    output logic DIFF, BORROW
);
    assign DIFF = A^B;
    assign BORROW = ~A &B;
endmodule
