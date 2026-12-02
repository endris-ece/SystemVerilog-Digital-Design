
module mux_2to1(
    input logic A,B,SEL,
    output logic Y
);

    always_comb begin
        if (SEL)
            Y = B;
        else
            Y = A;
    end
endmodule
