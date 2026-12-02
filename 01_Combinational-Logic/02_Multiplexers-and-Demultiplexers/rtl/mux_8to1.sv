module mux_8to1(

    input logic A,B,C,D,E,F,G,H,
    input logic [2:0] SEL,
    output logic Y
);

    always_comb begin
        case(SEL)
            3'b000: Y = A;
            3'b001: Y = B;
            3'b010: Y = C;
            3'b011: Y = D;
            3'b100: Y = E;
            3'b101: Y = F;
            3'b110: Y = G;
            3'b111: Y = H;
            default: Y = 1'b0;
        endcase
    end

endmodule
