`timescale 1ns/1ps

module tb_SR_Latch;
    logic SET, RESET, Q, expected_Q;

    SR_Latch dut(
        .SET(SET),
        .RESET(RESET),
        .Q(Q)
    );

    integer i,j,total_tests,error_count;

    initial begin
        $dumpfile("simulation/SR_Latch.vcd");
        $dumpvars(0, tb_SR_Latch);

        $monitor("SET : %b | RESET : %b | Q : %b", SET, RESET, Q);

        total_tests = 0;
        error_count = 0;

        SET = 1;
        RESET = 0;
        expected_Q = 1;
        #10;

        total_tests++;
        if (expected_Q !== Q) begin
            $display("Error: SET=%b RESET=%b Expected Q=%b Actual Q=%b",SET, RESET, expected_Q, Q);
            error_count++;
        end

        SET = 0;
        RESET = 0;
        expected_Q = 1;
        #10
        total_tests++;
        if (expected_Q !== Q) begin
            $display("Error: SET=%b RESET=%b Expected Q=%b Actual Q=%b",SET, RESET, expected_Q, Q);
            error_count++;
        end

        SET = 1;
        RESET = 1;
        expected_Q = 0;
        #10
        total_tests++;
        if (expected_Q !== Q) begin
            $display("Error: SET=%b RESET=%b Expected Q=%b Actual Q=%b",SET, RESET, expected_Q, Q);
            error_count++;
        end

        SET = 0;
        RESET = 1;
        expected_Q = 0;
        #10
        total_tests++;
        if (expected_Q !== Q) begin
            $display("Error: SET=%b RESET=%b Expected Q=%b Actual Q=%b",SET, RESET, expected_Q, Q);
            error_count++;
        end

        SET = 1;
        RESET = 1;
        expected_Q = 0;
        #10
        total_tests++;
        if (expected_Q !== Q) begin
            $display("Error: SET=%b RESET=%b Expected Q=%b Actual Q=%b",SET, RESET, expected_Q, Q);
            error_count++;
        end
        SET = 0;
        RESET = 0;
        expected_Q = 0;
        #10
        total_tests++;
        if (expected_Q !== Q) begin
            $display("Error: SET=%b RESET=%b Expected Q=%b Actual Q=%b",SET, RESET, expected_Q, Q);
            error_count++;
        end

        $display("*********************************");
        $display("SR-Latch Verification");
        $display("*********************************");
        $display("Total Tests : %d", total_tests);
        $display("Error Count : %d", error_count);
        $finish;
    end
endmodule
