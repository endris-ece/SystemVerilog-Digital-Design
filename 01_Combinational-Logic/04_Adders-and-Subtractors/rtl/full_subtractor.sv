
module full_subtractor(
    input logic A,B,Bin,
    output logic DIFF, Bout
);
    assign DIFF = A^B^Bin;
    assign Bout = (~A & B) | (B & Bin) | (~A & Bin);
endmodule
