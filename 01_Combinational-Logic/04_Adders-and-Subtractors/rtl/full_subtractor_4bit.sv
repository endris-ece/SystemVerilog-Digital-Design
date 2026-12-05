
module full_subtractor_4bit(
    input logic [3:0] A,B,
    input logic Bin,
    output logic [3:0] DIFF,
    output logic Bout
);
    logic [2:0] borrow;
    
    full_subtractor fs0(A[0], B[0], Bin, DIFF[0], borrow[0]);
    full_subtractor fs1(A[1], B[1], borrow[0], DIFF[1], borrow[1]);
    full_subtractor fs2(A[2], B[2], borrow[1], DIFF[2], borrow[2]);
    full_subtractor fs3(A[3], B[3], borrow[2], DIFF[3], Bout);
endmodule
