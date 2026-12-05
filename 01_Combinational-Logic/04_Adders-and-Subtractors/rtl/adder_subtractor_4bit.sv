
module adder_subtractor_4bit(
    input logic signed [3:0] A, B,
    input logic Bin,Cin,MODE,
    output logic signed [3:0] DIFF,
    output logic signed [4:0] SUM,
    output logic Bout
);

    always_comb begin
        if (MODE == 1'b0) begin
            SUM = A + B + Cin;
            DIFF = 4'b0000;
            Bout = 1'b0;
        end else begin
            DIFF = A - B - Bin;
            SUM = 5'b00000;
            Bout = ({1'b0, $unsigned(A)} < ({1'b0, $unsigned(B)} + Bin));        end
    end

endmodule
