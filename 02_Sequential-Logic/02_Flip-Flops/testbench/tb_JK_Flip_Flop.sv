`timescale 1ns/1ps

module tb_JK_Flip_Flop;
    logic J,K, Q, expected_Q, clk;

    JK_Flip_Flop dut(
        .clk(clk),
        .J(J),
        .K(K),
        .Q(Q)
    );

    integer l,m,n,total_tests,error_count;

    initial begin
        $dumpfile("simulation/JK_Flip_Flop.vcd");
        $dumpvars(0, tb_JK_Flip_Flop);

        $monitor("CLOCK : %b | J : %b | K : %b | Q : %b", clk, J, K, Q);

        total_tests = 0;
        error_count = 0;
        for (l = 0; l < 4; l++) begin
            J = l % 2;
            for (m=0;m<4;m++) begin
                K = m % 2;
                clk = 0;
                #5;
                total_tests++;
                clk = 1;
                expected_Q = (J & ~Q) | (~K & Q);
                #1;
                total_tests++;
                if (Q !== expected_Q) begin
                    $display("ERROR: J = %b | K = %b | Expected Q = %b | Actual Q = %b",J, K, Q, expected_Q);
                    error_count++;
                end
                clk = 0;
                #5;
                total_tests++;
            end
        end
        $display("*********************************");
        $display("JK-Flip-Flop Verification");
        $display("*********************************");
        $display("Total Tests : %d", total_tests);
        $display("Error Count : %d", error_count);
        $finish;
    end
endmodule
