`timescale 1ns / 1ps
//==================================================================== 
// Module : ALU_top 
// Author : <Aryan Davani>, <matriculation number> 
// Purpose: Top level wrapper. Connects the ALU to the slide switches, 
//          the seven-segment display and an LED on the Nexys 4. 
//====================================================================

module ALU_top(
    input  wire        clk, 
    input  wire [14:0] sw, 
    output wire [7:0]  an, 
    output wire [7:0]  seg, 
    output wire [0:0]  led 
); 
 
    wire [5:0] SrcA       = sw[5:0]; // First Operand.
    wire [5:0] SrcB       = sw[11:6];// Second Operand, or the shift amount for SRL.
    wire [2:0] ALUControl = sw[14:12];// Select the Operation. 
 
    wire [5:0] ALUResult; // Shown as two hexodecimal digits. 
    wire       Zero; // An output, not an input. Lights when the result is zero. 
 
    // Instantiate your ALU here, with N set to 6. 
  ALU # (.N(6)) ALU_Instant (
        .SrcA(SrcA),
        .SrcB(SrcB),
        .ALUControl(ALUControl),
        .ALUResult(ALUResult),
        .Zero(Zero)
);
        
    // Refresh counter from the previous section goes here. 
    
    reg [16:0] refresh = 17'd0;

    always @(posedge clk) begin
    refresh <= refresh + 1'b1;
    end

wire digit_sel = refresh[16];
 
    // The two candidate digits, each four bits wide 
    wire [3:0] lower_digit = ALUResult[3:0]; 
    wire [3:0] upper_digit = {2'b00, ALUResult[5:4]}/* upper two bits, padded to four */ ;
    // Your own parameterised multiplexer picks one of them 
    wire [3:0] DataIn; 
    mux2 #(.WIDTH(4)) digit_mux ( 
    .A (lower_digit), 
    .B (upper_digit), 
    .sel (digit_sel), 
    .y (DataIn) 
); 
// DigitSelect needs no multiplexer. Work out why. 
wire [1:0] DigitSelect = {1'b0,digit_sel}; 

seg7Display display_inst ( 
.DataIn      (DataIn), 
.DigitSelect (DigitSelect), 
.dot         (1'b1),   // active low, so 1 keeps it off    
.an          (an),
.seg         (seg) 
); 
 

assign led[0] = Zero; 

endmodule
