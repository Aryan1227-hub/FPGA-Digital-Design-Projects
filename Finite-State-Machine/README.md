# Finite-State Machine Design — Moore and Mealy

## Overview

This project explores the design and simulation of finite-state machines using Verilog HDL and AMD Vivado.

Three FSM implementations are included to demonstrate sequential logic, state transitions, and output generation.

## Project Implementations

### Basic FSM
A four-state sequential logic controller with state-dependent output Q.

### Moore FSM
A four-state Moore machine in which outputs Q and P depend exclusively on the current state.

### Mealy FSM
A four-state Mealy machine in which the outputs depend on both the current state and the input signals X and Z.

## Technical Concepts

- Binary state encoding
- Clocked state registers
- Asynchronous reset
- Combinational next-state logic
- Moore and Mealy output logic
- Verilog simulation testbenches

## Tools

- Verilog HDL
- AMD Vivado Design Suite
- RTL Simulation

## Verification

Each design has a corresponding simulation testbench. Test stimuli exercise the state transition logic.

Simulation results, observed waveforms, and any verification limitations will be documented here.

## Learning Outcomes

The project demonstrates how different FSM architectures affect output behavior and how sequential control logic can be implemented using RTL design techniques.