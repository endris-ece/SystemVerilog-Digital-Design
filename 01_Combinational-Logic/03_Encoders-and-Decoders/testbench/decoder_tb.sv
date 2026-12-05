`timescale 1ns/1ps

module decoder_tb;

    logic En;
    logic [2:0] A;
    logic [3:0] Y1;
    logic [3:0] expected_Y1;
    logic [7:0] Y2;
    logic [7:0] expected_Y2;
    integer i,j;
    integer error_count;
    integer test_count;

    decoder_2to4 uut1 (
        .En(En),
        .A(A[1:0]),
        .Y(Y1)
    );

    decoder_3to8 uut2 (
        .En(En),
        .A(A),
        .Y(Y2)
    );

    initial begin
        $dumpfile("simulation/decoder_out.vcd");
        $dumpvars(0, decoder_tb);

        $monitor("Time: %0t |Enable: %b | A: %b | Y1: %b | Y2: %b", $time, En, A, Y1, Y2);

        error_count = 0;
        test_count = 0;
        for (j = 0; j < 2; j = j + 1) begin
            En = j;
            for (i = 0; i < 8; i = i + 1) begin
                A = i;

                expected_Y2 = (i == 7) ? 8'b10000000 :
                            (i == 6) ? 8'b01000000 :
                            (i == 5) ? 8'b00100000 :
                            (i == 4) ? 8'b00010000 :
                            (i == 3) ? 8'b00001000 :
                            (i == 2) ? 8'b00000100 :
                            (i == 1) ? 8'b00000010 : 8'b00000001;

                expected_Y1 = 4'b0001 << A[1:0];
                #10;
                if (En == 0) begin
                    expected_Y1 = 4'b0000;
                    expected_Y2 = 8'b00000000;
                end
                if (Y2 !== expected_Y2 && En == 1) begin
                    $display("3-to-8 ERROR: Expected %b, got %b",expected_Y2, Y2);
                    error_count = error_count + 1;
                end
                if (Y1 !== expected_Y1 && En == 1) begin
                    $display("2-to-4 ERROR: Expected %b, got %b",expected_Y1, Y1);
                    error_count = error_count + 1;
                end

                test_count = test_count + 1;
            end
        end

        $display("------------------------------------");
        $display("DECODER VERIFICATION SUMMARY");
        $display("------------------------------------");
        $display("Total test cases : %0d", test_count);
        $display("Total errors     : %0d", error_count);

        if (error_count == 0)
            $display("RESULT: ALL TESTS PASSED");
        else
            $display("RESULT: TESTS FAILED");

        $display("------------------------------------");
        $finish;
    end
endmodule
