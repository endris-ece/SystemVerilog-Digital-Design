
module encoder_4to2 (
    input logic A, B, C, D,
    output logic [1:0] Y
);
    always_comb begin
        if (D) Y = 2'b11;
        else if (C) Y = 2'b10;
        else if (B) Y = 2'b01;
        else Y = 2'b00;
    end
endmodule