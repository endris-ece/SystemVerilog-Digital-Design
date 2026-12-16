# Latches

## Overview

This folder contains behavioral SystemVerilog implementations and testbenches for two basic level-sensitive storage elements: the **D latch** and the **SR latch**.

Unlike combinational circuits, latches can store one bit of information. Their outputs depend on both their current inputs and their previous state.

## Project Structure

```text
01_Latches/
├── rtl/
│   ├── D_Latch.sv
│   └── SR_Latch.sv
├── testbench/
│   ├── tb_D_Latch.sv
│   └── tb_SR_Latch.sv
├── simulation/
└── README.md
```

## 1. D Latch

The D (Data) latch is a level-sensitive storage element controlled by an Enable signal.

### Inputs and Output

| Signal | Description |
|---|---|
| Enable | Controls whether the latch is transparent or holds its state |
| data_in | Data input |
| data_out | Stored output |

### Operation

| Enable | data_in | data_out |
|---|---|---|
| 0 | X | Holds previous value |
| 1 | 0 | 0 |
| 1 | 1 | 1 |

When Enable is HIGH, the output follows the input. When Enable is LOW, the latch retains its previous value.

### Verification Results

- Testbench: `tb_D_Latch.sv`
- Total test cases: 8
- Errors: 0
- Verified transparent operation and data retention.

## 2. SR Latch

The SR (Set-Reset) latch is a basic storage element controlled by two inputs: Set and Reset.

### Inputs and Output

| Signal | Description |
|---|---|
| SET | Sets the output HIGH |
| RESET | Resets the output LOW |
| Q | Stored output |

### Operation

| SET | RESET | Q |
|---|---|---|
| 0 | 0 | Holds previous value |
| 0 | 1 | 0 |
| 1 | 0 | 1 |
| 1 | 1 | 0 |

This implementation models the Q output behavior of a NOR-based SR latch. The `SET = 1, RESET = 1` condition is an invalid input combination for the physical NOR latch; the behavioral model assigns Q = 0 for this condition and does not model the physical circuit's possible metastability when the inputs are released.

### Verification Results

- Testbench: `tb_SR_Latch.sv`
- Total test cases: 6
- Errors: 0
- Verified set, reset, hold, and simultaneous-input behavior.

## SystemVerilog Concepts Practiced

- `logic` data type.
- `always_latch` procedural block.
- Level-sensitive sequential logic.
- Nonblocking assignments (`<=`).
- State retention and latch behavior.
- Testbench-based functional verification.

## Simulation and Verification

The designs were compiled and simulated using Icarus Verilog.

Example commands for the D latch:

```powershell
iverilog -g2012 -o simulation/D_Latch.vvp rtl/D_Latch.sv testbench/tb_D_Latch.sv
vvp simulation/D_Latch.vvp
```

Example commands for the SR latch:

```powershell
iverilog -g2012 -o simulation/SR_Latch.vvp rtl/SR_Latch.sv testbench/tb_SR_Latch.sv
vvp simulation/SR_Latch.vvp
```

## Conclusion

Both latch designs were implemented and functionally verified using SystemVerilog.

This project establishes the foundation for understanding sequential logic and prepares for the implementation of edge-triggered flip-flops, registers, counters, and finite state machines.