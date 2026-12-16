module SR_Latch (
    input logic SET, RESET,
    output logic Q
);

    always_latch begin
        if (SET && !RESET)
            Q <= 1'b1;
        else if (RESET)
            Q <= 1'b0;
    end

endmodule
