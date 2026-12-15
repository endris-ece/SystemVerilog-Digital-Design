# 8-Bit Barrel Shifter — SystemVerilog

## Overview

This project implements an 8-bit barrel shifter using SystemVerilog. A barrel shifter is a combinational digital circuit that shifts or rotates binary data by a variable number of bit positions in a single operation.

The design supports four operations: logical left shift, logical right shift, arithmetic right shift, and rotate right.

## Supported Operations

| Opcode | Operation | Description |
|---|---|---|
| `00` | Logical Left Shift | Shifts bits left, filling vacant positions with zeros. |
| `01` | Logical Right Shift | Shifts bits right, filling vacant positions with zeros. |
| `10` | Arithmetic Right Shift | Shifts bits right while preserving the sign bit. |
| `11` | Rotate Right | Rotates bits right, wrapping shifted-out bits around to the MSB side. |

## Module Interface

**Inputs**
- `data_in[7:0]`: 8-bit input data.
- `shift_amount[2:0]`: Determines the number of bit positions to shift (0–7).
- `operation[1:0]`: Selects the shifting operation.

**Output**
- `data_out[7:0]`: 8-bit shifted or rotated result.

## Design Implementation

The design uses an `always_comb` block and a `case` statement to select the required operation.

The shift amount is variable, allowing the circuit to perform shifts of different sizes without requiring multiple clock cycles.

Arithmetic right shifting uses a signed interpretation of the input to preserve the most significant bit during the shift.

The implementation is behavioral and synthesizable. Synthesis tools can translate the variable-shift operations into combinational hardware.

## Verification

A SystemVerilog testbench was developed to verify all supported operations.

**Test coverage:**
- All 256 possible 8-bit input values.
- All 8 possible shift amounts.
- All 4 supported operations.

**Total test cases:** 8,192

**Simulation result:** PASS — 0 errors.

## Tools Used

- SystemVerilog — RTL design and testbench.
- Icarus Verilog — Compilation and simulation.
- GTKWave — Waveform inspection.
- Verilator — RTL linting.
- Yosys — Logic synthesis and structural checks.
- OSS CAD Suite — FPGA/ASIC design tool environment.

## Verification and Synthesis Results

- All 8,192 test cases passed.
- Verilator lint completed without diagnostics.
- Yosys successfully processed and synthesized the design.
- Yosys reported no inferred latches.
- Yosys structural check reported zero problems.

## Learning Outcomes

- Understanding variable-width bit shifting.
- Implementing logical and arithmetic shifts.
- Understanding signed data representation and sign extension.
- Implementing bit rotation.
- Writing combinational SystemVerilog RTL.
- Developing testbenches with exhaustive input testing.
- Using simulation, linting, and synthesis tools to verify RTL designs.

## Future Improvements

- Implement a structural multistage barrel shifter using multiplexers.
- Compare behavioral and structural implementations.
- Integrate the barrel shifter into the 8-bit ALU.