`timescale 1ns/1ps

module encoder_tb;

    logic A, B, C, D, E, F, G, H;
    logic [1:0] Y1;
    logic [1:0] expected_Y1;
    logic [2:0] Y2;
    logic [2:0] expected_Y2;
    integer i;
    integer error_count = 0;
    integer test_count = 0;

    encoder_4to2 uut1 (
        .A(A),
        .B(B),
        .C(C),
        .D(D),
        .Y(Y1)
    );

    encoder_8to3 uut2 (
        .A(A),
        .B(B),
        .C(C),
        .D(D),
        .E(E),
        .F(F),
        .G(G),
        .H(H),
        .Y(Y2)
    );

    initial begin
        $dumpfile("simulation/encoder_out.vcd");
        $dumpvars(0, encoder_tb);

        $monitor(
            "Time: %0t | A B C D: %b%b%b%b | E F G H: %b%b%b%b | Y1: %b | Y2: %b",
            $time, A, B, C, D, E, F, G, H, Y1, Y2
        );

        for (i = 0; i < 256; i = i + 1) begin
            {A, B, C, D, E, F, G, H} = i;

            expected_Y2 = (H) ? 3'b111 :
                        (G) ? 3'b110 :
                        (F) ? 3'b101 :
                        (E) ? 3'b100 :
                        (D) ? 3'b011 :
                        (C) ? 3'b010 :
                        (B) ? 3'b001 : 3'b000;
            expected_Y1 = (D) ? 2'b11 :
                        (C) ? 2'b10 :
                        (B) ? 2'b01 : 2'b00;
            #10;
            if (Y1 !== expected_Y1) begin
                $display("4-to-2 ERROR: Expected %b, got %b",expected_Y1, Y1);
                error_count = error_count + 1;
            end
            if (Y2 !== expected_Y2) begin
                $display("8-to-3 ERROR: Expected %b, got %b",expected_Y2, Y2);
                error_count = error_count + 1;
            end

            test_count = test_count + 1;
        end

        $display("------------------------------------");
        $display("ENCODER VERIFICATION SUMMARY");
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