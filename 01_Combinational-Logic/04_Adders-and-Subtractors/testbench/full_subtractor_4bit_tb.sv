`timescale 1ns/1ps

module full_subtractor_4bit_tb;

    logic [3:0] A, B, DIFF;
    logic Bin, Bout;

    logic [4:0] expected_result;

    integer i, j, k;
    integer error_count, total_tests;

    full_subtractor_4bit dut (
        .A(A),
        .B(B),
        .Bin(Bin),
        .DIFF(DIFF),
        .Bout(Bout)
    );

    initial begin
        $dumpfile("simulation/full_subtractor_4bit.vcd");
        $dumpvars(0, full_subtractor_4bit_tb);

        $monitor("A = %b | B = %b | Bin = %b | DIFF = %b | Bout = %b",
                 A, B, Bin, DIFF, Bout);
        error_count = 0;
        total_tests = 0;

        for (i = 0; i < 16; i = i + 1) begin
            A = i;
            for (j = 0; j < 16; j = j + 1) begin
                B = j;
                for (k = 0; k < 2; k = k + 1) begin
                    Bin = k;
                    #10;

                    expected_result =
                        {1'b0, A} - {1'b0, B} - Bin;
                    total_tests = total_tests + 1;

                    if (DIFF !== expected_result[3:0] || Bout !== expected_result[4]) begin
                        $display("Error: A=%b B=%b Bin=%b DIFF=%b Bout=%b Expected=%b",
                                 A, B, Bin, DIFF, Bout, expected_result);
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
