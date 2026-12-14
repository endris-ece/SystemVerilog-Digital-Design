
module comparator_4bit (
    input logic [3:0]A,B,
    output logic GREATER,LESSER,EQUAL
);

    always_comb begin
        if(A[3] == B[3]) begin
            if(A[2] == B[2]) begin
                if(A[1] == B[1]) begin
                    if(A[0] == B[0]) begin
                        GREATER = 0;
                        LESSER = 0;
                        EQUAL = 1;
                    end
                    else if(A[0] > B[0]) begin
                        GREATER = 1;
                        LESSER = 0;
                        EQUAL = 0;
                    end
                    else begin
                        GREATER = 0;
                        LESSER = 1;
                        EQUAL = 0;
                    end
                end
                else if(A[1] > B[1]) begin
                    GREATER = 1;
                    LESSER = 0;
                    EQUAL = 0;
                end
                else begin
                    GREATER = 0;
                    LESSER = 1;
                    EQUAL = 0;
                end
            end
            else if(A[2] > B[2]) begin
                GREATER = 1;
                LESSER = 0;
                EQUAL = 0;
            end
            else begin
                GREATER = 0;
                LESSER = 1;
                EQUAL = 0;
            end
        end
        else if(A[3] > B[3]) begin
            GREATER = 1;
            LESSER = 0;
            EQUAL = 0;
        end
        else begin
            GREATER = 0;
            LESSER = 1;
            EQUAL = 0;
        end

    end
endmodule