`timescale 1ns/1ps

module full_adder_tb;

    logic A, B, Cin, SUM, Cout;
    integer i;

    full_adder dut (
        .A(A),
        .B(B),
        .Cin(Cin),
        .SUM(SUM),
        .Cout(Cout)
    );

    initial begin
        $dumpfile("simulation/full_adder.vcd");
        $dumpvars(0, full_adder_tb);

        $monitor("A = %b | B = %b | Cin = %b | SUM = %b | Cout = %b", A, B, Cin, SUM, Cout);

        for (i = 0; i < 8; i = i + 1) begin
            {A,B,Cin} = i;
            #10;
        end
        $finish;
    end
endmodule
