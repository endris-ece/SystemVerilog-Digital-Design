`timescale 1ns/1ps

module barrel_shifter_8bit_tb;

    logic [7:0] data_in, data_out, expected_data_out;
    logic [2:0] shift_amount;
    logic [1:0] operation;
    

    barrel_shifter_8bit uut(
        .data_in(data_in),
        .shift_amount(shift_amount),
        .operation(operation),
        .data_out(data_out)
    );

    integer i,j,k, total_tests,error_count;

    initial begin
        $dumpfile("simulation/barrel_shifter.vcd");
        $dumpvars(0, barrel_shifter_8bit_tb);
        $monitor("Operation : %b | Shift Amount : %b | Data In : %b | Data Out : %b ", operation, shift_amount, data_in, data_out);

        total_tests = 0;
        error_count = 0;
        for(i=0;i<4;i++) begin
            operation = i;
            for(j=0;j<8;j++) begin
                shift_amount = j;
                for(k=0;k<256;k++) begin
                    data_in = k;
                    #10
                    total_tests++;
                    case(operation)
                        2'b00: expected_data_out = data_in << shift_amount; 
                        2'b01: expected_data_out = data_in >> shift_amount; 
                        2'b10: expected_data_out = $signed(data_in) >>> shift_amount;
                        2'b11: expected_data_out = (data_in >> shift_amount) | (data_in << (8 - shift_amount));
                    endcase
                    if(expected_data_out !== data_out) begin
                        $display("Error: For Operation : %b | Shift Amount : %b | Data In : %b | Data Out : %b ", operation, shift_amount, data_in, data_out);
                        error_count++;
                    end 
                end
            end
        end

        $display("*****************************");
        $display("Barrel Shifter Verification");
        $display("*****************************");
        $display("Total Tests : %d", total_tests);
        $display("Error count : %d", error_count);

    end
endmodule
