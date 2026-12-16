`timescale 1ns/1ps

module tb_D_Latch;
    logic enable, data_in, data_out, expected_data_out;

    D_Latch dut(
        .Enable(enable),
        .data_in(data_in),
        .data_out(data_out)
    );

    integer i,j,total_tests,error_count;

    initial begin
        $dumpfile("simulation/D_Latch.vcd");
        $dumpvars(0, tb_D_Latch);

        $monitor("Enable : %b | Input Data : %b | Output Data : %b", enable, data_in, data_out);

        total_tests = 0;
        error_count = 0;

        for(i=2;i>0;i--) begin
            enable = i-1;
            for(j=0;j<4;j++) begin
                data_in = j%2;
                #10
                total_tests++;
                case(enable)
                    1'b0: expected_data_out = data_out;
                    1'b1: expected_data_out = data_in;
                endcase
                if(expected_data_out !== data_out) begin
                    $display("Error: For Input Data : %b and Enable : %b Expected Output Data : %b | Output Data : %b ", data_in, enable, expected_data_out, data_out);
                    error_count++;
                end
            end
        end
        $display("*********************************");
        $display("D-Latch Verification");
        $display("*********************************");
        $display("Total Tests : %d", total_tests);
        $display("Error Count : %d", error_count);
        $finish;
    end
endmodule
