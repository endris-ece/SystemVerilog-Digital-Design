`timescale 1ns/1ps

module demux_tb;
    logic A;
    logic [2:0] SEL;
    logic Y1, Y2, Y3, Y4, Y5, Y6, Y7, Y8;
    integer i;
    demux_1to8 DUT1 (
        .A(A), .SEL(SEL), .Y1(Y1), .Y2(Y2), .Y3(Y3), .Y4(Y4), .Y5(Y5), .Y6(Y6), .Y7(Y7), .Y8(Y8)
    );


    initial begin

        $dumpfile("simulation/demux_out.vcd");
        $dumpvars(0, demux_tb);
        $monitor(
            "Time: %0t | A: %b | SEL: %b | Y1: %b | Y2: %b | Y3: %b | Y4: %b | Y5: %b | Y6: %b | Y7: %b | Y8: %b",
            $time, A, SEL, Y1, Y2, Y3, Y4, Y5, Y6, Y7, Y8
        );

        for (i = 0; i < 2; i = i+1) begin
            A = i;
            SEL = 3'b000;
            #10;
            SEL = 3'b001;
            #10;
            SEL = 3'b010;
            #10;
            SEL = 3'b011;
            #10;
            SEL = 3'b100;
            #10;
            SEL = 3'b101;
            #10;
            SEL = 3'b110;
            #10;
            SEL = 3'b111;
            #10;
        end
    end
endmodule
