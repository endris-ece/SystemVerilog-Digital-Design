`timescale 1ns/1ps

module full_adder_8bit_tb;

    logic [7:0] A, B;
    logic Cin;
    logic [8:0] SUM,expected_SUM;
    integer i,j,k,error_count, total_tests;

    full_adder_8bit dut (
        .A(A),
        .B(B),
        .Cin(Cin),
        .SUM(SUM)
    );

    initial begin
        $dumpfile("simulation/full_adder_8bit.vcd");
        $dumpvars(0, full_adder_8bit_tb);

        $monitor("A = %b | B = %b | Cin = %b | SUM = %b ", A, B, Cin, SUM);
        total_tests = 0;
        error_count = 0;
        for (k = 0; k<2;k=k+1) begin
            Cin = k;
            for (i = 0; i < 256; i = i + 1) begin
                B = i;
                for(j = 0; j < 256; j = j + 1) begin
                    A = j;
                    expected_SUM = A + B + Cin;
                    #10;
                    total_tests = total_tests + 1;
                    if (SUM !== expected_SUM) begin
                        $display("Error: A = %b, B = %b, Cin = %b, SUM = %b, expected_SUM = %b", A, B, Cin, SUM, expected_SUM);
                        error_count = error_count + 1;
                    end
                end
            end
        end
        $display("Total tests: %d", total_tests);
        $display("Error count: %d", error_count);
        $finish;
    end
endmodule
