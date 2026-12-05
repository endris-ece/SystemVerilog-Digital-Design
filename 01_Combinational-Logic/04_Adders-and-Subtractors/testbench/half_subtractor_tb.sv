`timescale 1ns/1ps

module half_subtractor_tb;

    logic A, B, DIFF, BORROW;
    integer i;

    half_subtractor dut (
        .A(A),
        .B(B),
        .DIFF(DIFF),
        .BORROW(BORROW)
    );

    initial begin
        $dumpfile("simulation/half_subtractor.vcd");
        $dumpvars(0, half_subtractor_tb);

        $monitor("A = %b | B = %b | DIFF = %b | BORROW = %b", A, B, DIFF, BORROW);

        for (i = 0; i < 4; i = i + 1) begin
            {A,B} = i;
            #10;
        end
        $finish;
    end
endmodule
