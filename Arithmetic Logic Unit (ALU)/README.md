# Arithmetic Logic Unit (ALU)

## Overview
This project implements an Arithmetic Logic Unit
using Verilog HDL as part of digital hardware design
studies at Glasgow Caledonian University.

## Development Tools
- Verilog HDL
- AMD Vivado
- RTL simulation

## Project Files
- ALU_top.v — Main ALU design
- ALU_tb.v — Self-checking simulation testbench

## Functionality
The ALU supports eight operations, selected using
a control input.

The project includes testing of arithmetic and
logical operations, including:
- Logical right shift (SRL)
- Zero-result conditions
- Signed set-less-than (SLT)
- Arithmetic overflow cases

## Verification
A self-checking Verilog testbench is used to
compare actual ALU outputs against expected results.

## Results
Add simulation waveforms and verified test results
here once confirmed.

## Simulation Results
The following screenshot illustrates the ALU simulation
performed in AMD Vivado.
![ALU Simulation](alu-simulation.png)