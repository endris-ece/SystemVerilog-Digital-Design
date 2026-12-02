`timescale 1ns/1ps

module mux_tb;

    logic A, B, C, D, E, F, G, H;
    logic SEL1;
    logic [1:0] SEL2;
    logic [2:0] SEL3;

    logic mux1_out, mux2_out, mux3_out;
    logic expected_mux1, expected_mux2, expected_mux3;

    integer i, j, k, l;
    integer test_count = 0;
    integer error_count = 0;

    mux_2to1 DUT1 (.A(A), .B(B), .SEL(SEL1), .Y(mux1_out));

    mux_4to1 DUT2 (
        .A(A), .B(B), .C(C), .D(D),
        .SEL(SEL2), .Y(mux2_out)
    );

    mux_8to1 DUT3 (
        .A(A), .B(B), .C(C), .D(D),
        .E(E), .F(F), .G(G), .H(H),
        .SEL(SEL3), .Y(mux3_out)
    );

    initial begin
        $dumpfile("simulation/mux_out.vcd");
        $dumpvars(0, mux_tb);

        for (i = 0; i < 256; i = i + 1) begin
            {A, B, C, D, E, F, G, H} = i;

            for (j = 0; j < 2; j = j + 1) begin
                SEL1 = j;

                for (k = 0; k < 4; k = k + 1) begin
                    SEL2 = k;

                    for (l = 0; l < 8; l = l + 1) begin
                        SEL3 = l;

                        expected_mux1 = SEL1 ? B : A;

                        case (SEL2)
                            2'b00: expected_mux2 = D;
                            2'b01: expected_mux2 = C;
                            2'b10: expected_mux2 = B;
                            2'b11: expected_mux2 = A;
                        endcase

                        case (SEL3)
                            3'b000: expected_mux3 = A;
                            3'b001: expected_mux3 = B;
                            3'b010: expected_mux3 = C;
                            3'b011: expected_mux3 = D;
                            3'b100: expected_mux3 = E;
                            3'b101: expected_mux3 = F;
                            3'b110: expected_mux3 = G;
                            3'b111: expected_mux3 = H;
                        endcase

                        #10;
                        test_count = test_count + 1;

                        if (mux1_out !== expected_mux1) begin
                            $display("ERROR: 2:1 MUX mismatch");
                            error_count = error_count + 1;
                        end

                        if (mux2_out !== expected_mux2) begin
                            $display("ERROR: 4:1 MUX mismatch");
                            error_count = error_count + 1;
                        end

                        if (mux3_out !== expected_mux3) begin
                            $display("ERROR: 8:1 MUX mismatch");
                            error_count = error_count + 1;
                        end
                    end
                end
            end
        end

        $display("------------------------------------");
        $display("MUX VERIFICATION SUMMARY");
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
