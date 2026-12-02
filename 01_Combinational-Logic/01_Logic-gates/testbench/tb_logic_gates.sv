`timescale 1ns/1ps

module tb_logic_gates;

    logic A, B, and_out, or_out, not_A, nand_out, nor_out, xor_out, xnor_out;

    and_gate gate1 (
        .A(A),
        .B(B),
        .Y(and_out)
    );

    or_gate gate2 (
        .A(A),
        .B(B),
        .Y(or_out)
    );

    not_gate gate3 (
        .A(A),
        .Y(not_A)
    );

    nand_gate gate4 (
        .A(A),
        .B(B),
        .Y(nand_out)
    );

    nor_gate gate5(
        .A(A),
        .B(B),
        .Y(nor_out)
    );
    xor_gate gate6 (
        .A(A),
        .B(B),
        .Y(xor_out)
    );

    xnor_gate gate7 (
        .A(A),
        .B(B),
        .Y(xnor_out)
    );

    initial begin
        $dumpfile("simulation/logic_gates.vcd");
        $dumpvars(0, tb_logic_gates);

        $monitor("A = %b, B = %b, and_Y = %b, or_Y = %b, not_A = %b, nand_Y = %b, nor_out = %b, xor_Y = %b, xnor_Y = %b", A, B, and_out, or_out, not_A, nand_out, nor_out, xor_out, xnor_out);

        A = 1'b0;
        B = 1'b0;
        #10;

        A = 1'b0;
        B = 1'b1;
        #10;

        A = 1'b1;
        B = 1'b0;
        #10;

        A = 1'b1;
        B = 1'b1;
        #10;

        $finish;
    end

endmodule