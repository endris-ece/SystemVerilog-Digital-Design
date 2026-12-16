
module D_Latch(
    input logic Enable, data_in,
    output logic data_out
);

    always_latch begin    
        if (Enable)
            data_out <= data_in;
    end

endmodule
