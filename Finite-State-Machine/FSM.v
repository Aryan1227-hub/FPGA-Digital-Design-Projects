 `timescale 1ns / 1ps


module FSM( input clk,
             input reset,
             input X, Z,
             output Q
            );

    reg [1:0] state, nextstate;

    parameter S0 = 2'b00;
    parameter S1 = 2'b01;
    parameter S2 = 2'b10;
    parameter S3 = 2'b11;
    
    always @(posedge clk or posedge reset)
        if (reset) state <= S0;
        else state <= nextstate;
        
        always @ (state)
        begin
            case (state)
                S0: if (X & Z) nextstate = S1;
                    else nextstate = S0;
                S1: if (X | Z) nextstate = S2;
                    else nextstate = S0;
                S2: if (~X) nextstate = S3;
                    else nextstate = S0;
                S3: if (X) nextstate = S3;
                    else nextstate = S0;
            endcase
        end
            assign Q=(state == S1) | (state == S3);
endmodule