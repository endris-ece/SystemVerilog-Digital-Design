
# 4-Bit Combined Adder-Subtractor

## Overview

This project implements a 4-bit combined adder-subtractor using SystemVerilog.

The circuit performs either signed addition or signed subtraction depending on the MODE control input. It also provides a borrow output during subtraction.

## Operations

| MODE | Operation | Inputs Used | Outputs Used |
|------|-----------|-------------|--------------|
| 0 | Addition | A, B, Cin | SUM |
| 1 | Subtraction | A, B, Bin | DIFF, Bout |

- `MODE = 0`: Performs A + B + Cin.
- `MODE = 1`: Performs A - B - Bin.

## Module Interface

| Signal | Direction | Width | Description |
|--------|-----------|-------|-------------|
| A | Input | 4-bit signed | First operand |
| B | Input | 4-bit signed | Second operand |
| Cin | Input | 1-bit | Carry input |
| Bin | Input | 1-bit | Borrow input |
| MODE | Input | 1-bit | Operation selector |
| SUM | Output | 5-bit signed | Addition result |
| DIFF | Output | 4-bit signed | Subtraction result |
| Bout | Output | 1-bit | Unsigned borrow output |

## Number Representation

The operands use 4-bit two's-complement representation.

- Signed range: -8 to +7.
- Addition result: 5-bit signed output, range -16 to +15.
- Subtraction result: 4-bit signed output, range -8 to +7.

The subtraction result is limited to 4 bits. If the mathematical result is outside the signed 4-bit range, the output wraps according to two's-complement representation.

`Bout` represents unsigned borrow based on the underlying 4-bit operand patterns. It is not a signed overflow indicator.

## Project Structure

```text
04_Adders-and-Subtractors/
├── rtl/
│   └── adder_subtractor_4bit.sv
├── testbench/
│   └── adder_subtractor_tb.sv
├── simulation/
│   ├── adder_subtractor.vvp
│   └── adder_subtractor.vcd
└── README.md
```

## Verification

The testbench exhaustively tests all combinations of:

- A: 16 possible signed values (-8 to +7)
- B: 16 possible signed values (-8 to +7)
- Cin/Bin: 2 possible values
- MODE: 2 possible operations

Total test cases:

16 × 16 × 2 × 2 = 1,024

### Simulation Results

| Metric | Result |
|--------|--------|
| Total tests | 1,024 |
| Errors | 0 |
| Status | PASS |

The testbench checks:
- Signed addition results.
- Signed subtraction results.
- Unsigned borrow output during subtraction.

## Running the Simulation

From the project directory:

```powershell
iverilog -g2012 -o simulation/adder_subtractor.vvp rtl/adder_subtractor_4bit.sv testbench/adder_subtractor_tb.sv
vvp simulation/adder_subtractor.vvp
```

To inspect waveforms with GTKWave:

```powershell
gtkwave simulation/adder_subtractor.vcd
```

## Tools Used

- SystemVerilog
- Icarus Verilog
- GTKWave
- Visual Studio Code

## Learning Outcomes

- Implementing a combined arithmetic circuit.
- Using control signals to select operations.
- Working with signed two's-complement numbers.
- Understanding the difference between signed arithmetic and unsigned borrow.
- Writing exhaustive testbenches.
- Verifying RTL behavior through simulation.
