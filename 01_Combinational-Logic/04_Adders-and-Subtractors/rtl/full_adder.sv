
module full_adder(
    input logic A,B,Cin,
    output logic SUM, Cout
);
    assign SUM = A^B^Cin;
    assign Cout = (A&B) | (B&Cin) | (A&Cin);
endmodule
