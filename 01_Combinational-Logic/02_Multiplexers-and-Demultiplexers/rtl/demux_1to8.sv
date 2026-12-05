
module demux_1to8(
    input logic A,
    input logic [2:0] SEL,
    output logic Y1,Y2, Y3, Y4, Y5, Y6, Y7, Y8
);


    always_comb begin
        Y1 = 1'b0;
        Y2 = 1'b0;
        Y3 = 1'b0;
        Y4 = 1'b0;
        Y5 = 1'b0;
        Y6 = 1'b0;
        Y7 = 1'b0;
        Y8 = 1'b0;
        case(SEL)
            3'b000: Y1 = A;
            3'b001: Y2 = A;
            3'b010: Y3 = A;
            3'b011: Y4 = A;
            3'b100: Y5 = A;
            3'b101: Y6 = A;
            3'b110: Y7 = A;
            3'b111: Y8 = A;
        endcase
    end

endmodule
