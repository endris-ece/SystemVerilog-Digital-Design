
`timescale 1ps/1ps

module tb_register_8bit;

    logic [7:0] data_in, data_out;
    logic clk, enable, synch_reset, asynch_reset;

    register_8bit dut(
        .data_in(data_in),
        .data_out(data_out),
        .clk(clk),
        .enable(enable),
        .asynch_reset(asynch_reset),
        .synch_reset(synch_reset)
    );

    integer total_tests, error_count;
    logic [7:0] expected_data;

    initial begin
        $dumpfile("simulation/register.vcd");
        $dumpvars(0, tb_register_8bit);

        $monitor("CLOCK : %b | Sync Reset : %b | Async Reset : %b | Enable : %b | Data in : %h | Data out : %h",
                 clk, synch_reset, asynch_reset, enable, data_in, data_out);

        total_tests = 0;
        error_count = 0;

        clk = 0;
        data_in = 8'h00;
        enable = 0;
        synch_reset = 0;
        asynch_reset = 0;
        expected_data = 8'hxx;

        #2;
        asynch_reset = 1;
        #1;
        expected_data = 8'h00;
        total_tests++;
        if (data_out !== expected_data) error_count++;
        asynch_reset = 0;

        #2;
        data_in = 8'hA5;
        enable = 1;
        #2;
        clk = 1;
        expected_data = data_in;
        #1;
        total_tests++;
        if (data_out !== expected_data) error_count++;
        clk = 0;

        #2;
        enable = 0;
        data_in = 8'h3C;
        #2;
        clk = 1;
        #1;
        total_tests++;
        if (data_out !== expected_data) error_count++;
        clk = 0;

        #2;
        enable = 1;
        data_in = 8'h7E;
        #2;
        clk = 1;
        expected_data = data_in;
        #1;
        total_tests++;
        if (data_out !== expected_data) error_count++;
        clk = 0;

        #2;
        synch_reset = 1;
        enable = 0;
        #2;
        clk = 1;
        expected_data = 8'h00;
        #1;
        total_tests++;
        if (data_out !== expected_data) error_count++;
        clk = 0;
        synch_reset = 0;

        #2;
        data_in = 8'hF0;
        enable = 1;
        #2;
        clk = 1;
        expected_data = data_in;
        #1;
        total_tests++;
        if (data_out !== expected_data) error_count++;
        clk = 0;

        #2;
        $display("\nTotal Tests: %0d", total_tests);
        $display("Errors: %0d", error_count);

        if (error_count == 0)
            $display("REGISTER VERIFICATION PASSED");
        else
            $display("REGISTER VERIFICATION FAILED");

        $finish;
    end

endmodule
