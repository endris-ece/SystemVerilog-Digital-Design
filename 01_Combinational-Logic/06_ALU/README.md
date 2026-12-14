# 8-Bit Arithmetic Logic Unit (ALU)

## Overview

This project implements an 8-bit Arithmetic Logic Unit (ALU) using SystemVerilog.

The ALU performs arithmetic, logical, and shift operations on two signed 8-bit inputs. An operation is selected using a 4-bit opcode. The design also generates three status flags: Overflow, Zero, and Negative.

The project includes a self-checking testbench that exhaustively verifies all supported operations across the complete signed 8-bit input range.

## Project Structure

```text
06_ALU/
├── rtl/
│   └── alu_8bit.sv
├── testbench/
│   └── alu_8bit_tb.sv
├── simulation/
└── README.md
```

## Supported Operations

| Opcode | Operation | Description |
|:---:|---|---|
| `0000` | ADD | A + B |
| `0001` | SUB | A - B |
| `0010` | AND | Bitwise AND |
| `0011` | OR | Bitwise OR |
| `0100` | XOR | Bitwise XOR |
| `0101` | NOT | Bitwise NOT of A |
| `0110` | LEFT SHIFT | Logical left shift of A by 1 |
| `0111` | RIGHT SHIFT | Arithmetic right shift of A by 1 |

Opcodes from `1000` to `1111` produce a zero result.

## Inputs and Outputs

### Inputs

| Signal | Width | Description |
|---|---:|---|
| `A` | 8 bits | First signed operand |
| `B` | 8 bits | Second signed operand |
| `opcode` | 4 bits | Selects the ALU operation |

### Outputs

| Signal | Width | Description |
|---|---:|---|
| `result` | 8 bits | Result of the selected operation |
| `overflow` | 1 bit | Indicates signed arithmetic overflow |
| `zero` | 1 bit | High when the result is zero |
| `negative` | 1 bit | Indicates a negative signed result |

## Status Flags

The ALU generates three status flags:

- **Overflow:** For addition, it is asserted when two operands with the same sign produce a result with a different sign. For subtraction, it is asserted when operands with different signs produce a result whose sign differs from A. It is zero for non-arithmetic operations.
- **Zero:** Asserted when the result equals zero.
- **Negative:** Reflects the most significant bit of the result (`result[7]`).

## Design Approach

The ALU is implemented using combinational logic with an `always_comb` block and a `case` statement.

The opcode determines which operation is performed. All outputs are assigned during each evaluation, and the design does not require a clock signal or storage elements.

The arithmetic operations use signed 8-bit operands, with overflow detection based on two's-complement signed arithmetic.

## Verification

The design was verified using a self-checking SystemVerilog testbench.

### Test Method

- Tested all eight supported operations.
- Tested every possible signed 8-bit value of A and B, from -128 to +127.
- Compared the DUT outputs against independently calculated expected results.
- Checked the result and all three status flags.

### Simulation Results

| Metric | Result |
|---|---:|
| Operations tested | 8 |
| Input combinations per operation | 65,536 |
| Total test cases | 524,288 |
| Errors | 0 |

<details>
<summary>Verification status</summary>

- Icarus Verilog simulation: PASS
- GTKWave waveform inspection: Completed
- Verilator lint: No diagnostics
- Yosys synthesis: Successful
- Yosys structural checks: 0 problems
- Latch inference: None
- Flip-flops inferred: None

</details>

## Tools Used

- SystemVerilog
- Icarus Verilog
- GTKWave
- Verilator
- Yosys
- VS Code

## Learning Objectives

- Implement arithmetic and logical operations using SystemVerilog.
- Understand signed 8-bit two's-complement arithmetic.
- Detect signed overflow in addition and subtraction.
- Generate and interpret