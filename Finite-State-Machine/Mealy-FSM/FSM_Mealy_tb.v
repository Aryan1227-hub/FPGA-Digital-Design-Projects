//Apply timescale
`timescale 1ns / 1ps


//////////////////////////////////////////////////////////////////////////////////
// Block comments
// Standard; authorship, details, summary, license, …
//////////////////////////////////////////////////////////////////////////////////

//Define test bench module
module FSM_tb(
    );
    

//Create IP and OP, generally IP are registers as they change.
    reg clk, X, Z, reset;
    wire Q, P;
    wire [1:0] PQ, state, nextstate;
    
//Call in module to test and connect components to drive module and record OP
    FSM DUT (.clk(clk), .reset(reset), .X(X), .Z(Z), .Q(Q), .P(P), .PQ(PQ), .state(state), .nextstate(nextstate));


//Create a clock for 20 clock cycles
    initial
    begin
        clk = 0;
        forever
        begin
          #10 clk = 1;
          #10 clk = 0;
        end
    end
    

//Now drive IP values
    initial
    begin
      reset = 0; X = 0; Z = 0;
      #40 reset = 1; X = 1; Z = 1;
      #40 reset = 0; X = 1; Z = 1;
      #40 reset = 1;
      #40 reset = 0;
      #40 X = 1; Z = 1;
      #40 X = 1; Z = 1;
      #40 X = 1; Z = 1;
      #40 X = 1; Z = 1;
      //details test IP stimuli
    end

endmodule