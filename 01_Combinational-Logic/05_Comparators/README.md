# 05 - Comparators

## Overview

This project implements and verifies a **4-bit magnitude comparator** using SystemVerilog.

A magnitude comparator compares two binary numbers and determines whether the first number is greater than, less than, or equal to the second number.

## 1. 4-Bit Comparator

### Inputs

| Signal | Width | Description |
|---|---:|---|
| `A` | 4 bits | First unsigned binary input |
| `B` | 4 bits | Second unsigned binary input |

### Outputs

| Signal | Description |
|---|---|
| `GREATER` | High when A > B |
| `LESSER` | High when A < B |
| `EQUAL` | High when A = B |

Only one output is HIGH for any valid comparison.

### Design Approach

The comparator uses nested conditional statements to compare the inputs, starting from the most significant bit (MSB).

- If the corresponding bits differ, the input with the higher bit is greater.
- If the bits are equal, comparison continues with the next bit.
- If all bits are equal, the `EQUAL` output is asserted.

The inputs are treated as **unsigned 4-bit numbers**, giving a comparison range of 0 to 15.

## 2. Verification

A SystemVerilog testbench was developed to verify the comparator.

### Test Method

Exhaustive testing was performed using nested loops to generate every possible combination of the two 4-bit inputs.

- Input A: 16 possible values
- Input B: 16 possible values
- Total test cases: 256

The testbench calculates the expected outputs using relational operators and compares them against the outputs of the design.

### Simulation Results

| Metric | Result |
|---|---:|
| Total test cases | 256 |
| Errors | 0 |
| Simulation status | PASS |

### Additional Verification

- **GTKWave:** Used to inspect simulation waveforms.
- **Verilator:** Linting completed without diagnostics.
- **Yosys:** Synthesis completed successfully.

## 3. Project Structure

```text
05_Comparators/
├── rtl/
│   └── comparator_4bit.sv
│
├── testbench/
│   └── comparator_4bit_tb.sv
│
├── simulation/
│   └── comparator_4bit_tb.vcd
│
└── README.md
```

## 4. Tools Used

- SystemVerilog
- Icarus Verilog - Compilation and simulation
- GTKWave - Waveform inspection
- Verilator - RTL linting
- Yosys - Logic synthesis

## 5. Learning Outcomes

Through this project, I practiced:

- Designing combinational circuits using SystemVerilog.
- Understanding magnitude comparison.
- Implementing MSB-to-LSB comparison logic.
- Writing exhaustive testbenches.
- Inspecting simulation waveforms.
- Performing RTL linting and logic synthesis.