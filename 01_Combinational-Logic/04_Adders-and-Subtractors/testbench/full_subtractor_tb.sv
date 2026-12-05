`timescale 1ns/1ps

module full_subtractor_tb;

    logic A, B, Bin, DIFF, Bout;
    integer i,j,k,error_count, total_tests;

    full_subtractor dut (
        .A(A),
        .B(B),
        .Bin(Bin),
        .DIFF(DIFF),
        .Bout(Bout)
    );

    initial begin
        $dumpfile("simulation/full_subtractor.vcd");
        $dumpvars(0, full_subtractor_tb);

        $monitor("A = %b | B = %b | Bin = %b | DIFF = %b | Bout = %b", A, B, Bin, DIFF, Bout);
        total_tests = 0;
        error_count = 0;
        for (k = 0; k<2;k=k+1) begin
            Bin = k;
            for (i = 0; i < 2; i = i + 1) begin
                B = i;
                for(j = 0; j < 2; j = j + 1) begin
                    A = j;
                    #10;
                    total_tests = total_tests + 1;
                    if (DIFF !== (A^B^Bin) || Bout !== ((~A & B) | (B & Bin) | (~A & Bin))) begin
                        $display("Error: A = %b, B = %b, Bin = %b, DIFF = %b, Bout = %b", A, B, Bin, DIFF, Bout);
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
