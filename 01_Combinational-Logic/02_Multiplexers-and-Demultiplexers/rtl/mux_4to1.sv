
module mux_4to1(
    input logic A,B,C,D,
    input logic [1:0] SEL,
    output logic Y
);

    always_comb begin
        case(SEL)
            2'b00: Y = D;
            2'b01: Y = C;
            2'b10: Y = B;
            2'b11: Y = A;
        endcase
    end
endmodule
