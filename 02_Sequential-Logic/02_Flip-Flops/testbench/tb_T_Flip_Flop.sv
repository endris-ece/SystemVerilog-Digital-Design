`timescale 1ns/1ps

module tb_T_Flip_Flop;
    logic T, Q, expected_Q, clk, reset;
    T_Flip_Flop dut(
        .clk(clk),
        .Q(Q),
        .T(T),
        .reset(reset)
    );
    integer i, total_tests, error_count;
    initial begin
        $dumpfile("simulation/T_Flip_Flop.vcd");
        $dumpvars(0, tb_T_Flip_Flop);
        $monitor("CLOCK : %b | RESET : %b | T : %b | Q : %b",clk, reset, T, Q);

        total_tests = 0;
        error_count = 0;
        clk = 0;
        T = 0;
        reset = 1;
        expected_Q = 0;
        #5;
        if (Q !== expected_Q)
            error_count++;
        total_tests++;
        reset = 0;
        #5;
        for (i = 0; i < 4; i++) begin
            T = i % 2;
            #5;
            clk = 1;
            expected_Q = T ? ~expected_Q : expected_Q;
            #1;
            total_tests++;

            if (Q !== expected_Q) begin
                $display("ERROR: T = %b | Expected Q = %b | Actual Q = %b", T, expected_Q, Q);
                error_count++;
            end

            clk = 0;
            #5;
        end

        $display("*********************************");
        $display("T-Flip-Flop Verification");
        $display("*********************************");
        $display("Total Tests : %d", total_tests);
        $display("Error Count : %d", error_count);
        $finish;
    end
endmodule
