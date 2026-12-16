`timescale 1ns/1ps

module tb_D_Flip_Flop;
    logic data_in, data_out, expected_data_out, clk;

    D_Flip_Flop dut(
        .clk(clk),
        .data_in(data_in),
        .data_out(data_out)
    );

    integer i,j,total_tests,error_count;

    initial begin
        $dumpfile("simulation/D_Flip_Flop.vcd");
        $dumpvars(0, tb_D_Flip_Flop);

        $monitor("CLOCK : %b | Input Data : %b | Output Data : %b", clk, data_in, data_out);

        total_tests = 0;
        error_count = 0;
        for (i = 0; i < 4; i++) begin
            data_in = i % 2;
            clk = 0;
            #5;
            total_tests++;
            clk = 1;
            expected_data_out = data_in;
            #1;
            total_tests++;
            if (data_out !== expected_data_out) begin
                $display("ERROR: D = %b | Expected Q = %b | Actual Q = %b",
                        data_in, expected_data_out, data_out);
                error_count++;
            end
            clk = 0;
            #5;
            total_tests++;
        end
        $display("*********************************");
        $display("D-Flip-Flop Verification");
        $display("*********************************");
        $display("Total Tests : %d", total_tests);
        $display("Error Count : %d", error_count);
        $finish;
    end
endmodule

