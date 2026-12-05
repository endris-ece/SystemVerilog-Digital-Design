
module encoder_8to3 (
    input logic A, B, C, D, E, F, G, H,
    output logic [2:0] Y
);
    always_comb begin
        if (H) Y = 3'b111;
        else if (G) Y = 3'b110;
        else if (F) Y = 3'b101;
        else if (E) Y = 3'b100;
        else if (D) Y = 3'b011;
        else if (C) Y = 3'b010;
        else if (B) Y = 3'b001;
        else Y = 3'b000;
    end
endmodule
