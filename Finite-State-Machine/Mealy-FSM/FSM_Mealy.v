 `timescale 1ns / 1ps


module FSM( input clk,
             input reset,
             input X, Z,
             output reg Q, P,
             output reg [1:0] PQ, state, nextstate
            );

    reg [1:0] state, nextstate;

    parameter S0 = 2'b00;
    parameter S1 = 2'b01;
    parameter S2 = 2'b10;
    parameter S3 = 2'b11;
    

    
    always @(posedge clk or posedge reset)
        if (reset) state <= S0;
        else state <= nextstate;
        
        always @ (state or X or Z)
        begin
            P = 1'b0;
            Q = 1'b0;
            PQ = 2'b00;
            case (state)
                S0: if (X & Z) 
                    begin
                        nextstate = S1;
                        Q = 1'b1;
                        P = 1'b1;
                        PQ = 2'b11;
                    end
                    else 
                    begin
                        nextstate = S0;
                        Q = 1'b0;
                        P = 1'b0;
                        PQ = 2'b00;
                    end
                S1: if (X | Z)
                    begin
                        nextstate = S2;
                        Q = 1'b0;
                        P = 1'b1;
                        PQ = 2'b10;
                    end
                    else 
                    begin
                        nextstate = S0;
                        Q = 1'b0;
                        P = 1'b0;
                        PQ = 2'b00;
                    end
                S2: if (~X)
                    begin
                        nextstate = S3;
                        Q = 1'b1;
                        P = 1'b0;
                        PQ = 2'b01;
                    end
                    else
                    begin
                        nextstate = S0;
                        Q = 1'b0;
                        P = 1'b0;
                        PQ = 2'b00;
                    end
                S3: if (X)
                    begin
                        nextstate = S3;
                        Q = 1'b1;
                        P = 1'b0;
                        PQ = 2'b01;
                    end
                    else
                    begin
                        nextstate = S0;
                        Q = 1'b0;
                        P = 1'b0;
                        PQ = 2'b00;
                    end
            endcase
        end

endmodule