
`timescale 1ns/1ps

module adder_subtractor_tb;

    logic signed [3:0] A, B, DIFF, expected_DIFF;
    logic signed [4:0] SUM, expected_SUM;
    logic Bin, Cin, MODE, Bout;
    logic expected_Bout;
    integer i, j, k, l;
    integer error_count, total_tests;

    adder_subtractor_4bit dut (
        .A(A),
        .B(B),
        .Bin(Bin),
        .Cin(Cin),
        .MODE(MODE),
        .DIFF(DIFF),
        .SUM(SUM),
        .Bout(Bout)
    );

    initial begin
        $dumpfile("simulation/adder_subtractor.vcd");
        $dumpvars(0, adder_subtractor_tb);

        $monitor("MODE = %b | A = %d | B = %d | Bin = %b | Cin = %b | DIFF = %d | SUM = %d | Bout = %b",
                 MODE, A, B, Bin, Cin, DIFF, SUM, Bout);

        total_tests = 0;
        error_count = 0;

        for (l = 0; l < 2; l = l + 1) begin
            MODE = l;
            for (i = -8; i < 8; i = i + 1) begin
                A = i;
                for (j = -8; j < 8; j = j + 1) begin
                    B = j;
                    for (k = 0; k < 2; k = k + 1) begin
                        Bin = k;
                        Cin = k;

                        expected_SUM = A + B + Cin;
                        expected_DIFF = A - B - Bin;
                        expected_Bout = ({1'b0, $unsigned(A)} < ({1'b0, $unsigned(B)} + Bin));                        #10;
                        total_tests = total_tests + 1;

                        if (MODE == 0) begin

                            if (SUM !== expected_SUM) begin
                                $display("ADD ERROR: A = %d, B = %d, Cin = %b, SUM = %d, Expected = %d",A, B, Cin, SUM, expected_SUM);
                                error_count = error_count + 1;
                            end

                        end else begin

                            if (DIFF !== expected_DIFF ||
                                Bout !== expected_Bout) begin
                                $display("SUB ERROR: A = %d, B = %d, Bin = %b, DIFF = %d, Expected DIFF = %d, Bout = %b, Expected Bout = %b",A, B, Bin, DIFF, expected_DIFF,Bout, expected_Bout);
                                error_count = error_count + 1;
                            end
                        end
                    end
                end
            end
        end
        $display("Total tests: %d", total_tests);
        $display("Error count: %d", error_count);
        $finish;
    end

endmodule
