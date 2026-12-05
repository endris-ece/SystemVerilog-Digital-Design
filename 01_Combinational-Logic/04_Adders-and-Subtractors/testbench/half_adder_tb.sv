`timescale 1ns/1ps

module half_adder_tb;

    logic A, B, SUM, CARRY;
    integer i;

    half_adder dut (
        .A(A),
        .B(B),
        .SUM(SUM),
        .CARRY(CARRY)
    );

    initial begin
        $dumpfile("simulation/half_adder.vcd");
        $dumpvars(0, half_adder_tb);

        $monitor("A = %b | B = %b | SUM = %b | CARRY = %b", A, B, SUM, CARRY);

        for (i = 0; i < 4; i = i + 1) begin
            {A,B} = i;
            #10;
        end
        $finish;
    end
endmodule