`timescale 1ns/1ps

module comparator_4bit_tb;
    logic [3:0]A,B;
    logic GREATER,LESSER,EQUAL,Expected_GREATER,Expected_LESSER,Expected_EQUAL;

    comparator_4bit uut (
        .A(A),
        .B(B),
        .GREATER(GREATER),
        .LESSER(LESSER),
        .EQUAL(EQUAL)
    );
    integer i,total_tests = 0, error_count = 0;

    initial begin
        $dumpfile("simulation/comparator.vcd");
        $dumpvars(0,comparator_4bit_tb);
        $monitor("A = %d | B = %d | GREATER = %b | LESSER = %b | EQUAL = %b", A, B, GREATER, LESSER, EQUAL);
        for(i=0;i<16;i=i+1)begin
            A = i;
            for(int j=0;j<16;j=j+1)begin
                B = j;
                #10;
                total_tests++;
                Expected_GREATER = (A > B) ? 1 : 0;
                Expected_LESSER = (A < B) ? 1 : 0;
                Expected_EQUAL = (A == B) ? 1 : 0;
                if(GREATER !== Expected_GREATER)begin
                    $display("GREATER ERROR: Expected %b, got %b",Expected_GREATER,GREATER);
                    error_count++;
                end
                if(LESSER !== Expected_LESSER)begin
                    $display("LESSER ERROR: Expected %b, got %b",Expected_LESSER,LESSER);
                    error_count++;
                end
                if(EQUAL !== Expected_EQUAL)begin
                    $display("EQUAL ERROR: Expected %b, got %b",Expected_EQUAL,EQUAL);
                    error_count++;
                end
            end
        end
        $display("********************************");
        $display("Comparator Verification");
        $display("*********************************");
        $display("Total test cases: %d",total_tests);
        $display("Total errors: %d",error_count);
        $finish;
    end
endmodule