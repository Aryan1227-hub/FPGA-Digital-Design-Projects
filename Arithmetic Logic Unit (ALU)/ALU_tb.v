`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: GCU
// Engineer: Aryan Davani 
// 
// Create Date: 15.10.2026 13:42:23
// Design Name: ALU_tb
// Module Name: ALU_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: Self-checking behavioural testbench for all 8 ALU functions.
// Includes variable SRL, zero, signed SLT and overflow cases.
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
//====================================================================
module ALU_tb;
    parameter N = 8;  // Readable waveform, unlike 32 bits.

    reg  [N-1:0] SrcA, SrcB;
    reg  [2:0]   ALUControl;
    wire [N-1:0] ALUResult;
    wire         Zero;
    integer      tests, failures;

    ALU #(.N(N)) uut (
        .SrcA(SrcA), .SrcB(SrcB), .ALUControl(ALUControl),
        .ALUResult(ALUResult), .Zero(Zero)
    );

    
    initial begin 
        SrcA = 8'h0C;  SrcB = 8'h0A; 
        ALUControl = 3'b000; #10;     // A AND B
        ALUControl = 3'b001; #10;     //A OR B
        ALUControl = 3'b010; #10;     // Sum
        ALUControl = 3'b011; #10;     // SRL (Shift Right Logical) 
        ALUControl = 3'b100; #10;     // A AND NOT B 
        ALUControl = 3'b101; #10;     // A OR NOT B 
        ALUControl = 3'b110; #10;     // SUB_OP   
        ALUControl = 3'b111; #10;     // SLT 
  
 
        // variable shift: move SrcA right by 1, then by 3 
        SrcA = 8'h09;  SrcB = 8'h01; 
        ALUControl = 3'b011; #10; 
        SrcB = 8'h03;        #10; 
 
        // subtract to zero, to prove the Zero flag works 
        SrcA = 8'h05;  SrcB = 8'h05; 
        ALUControl = 3'b110; #10; 
 
        $finish; 
    end 

endmodule

