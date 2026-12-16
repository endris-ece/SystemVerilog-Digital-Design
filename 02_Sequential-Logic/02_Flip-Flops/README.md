# Flip-Flops

## Overview

This folder contains behavioral SystemVerilog implementations and testbenches for three fundamental edge-triggered storage elements:

- D Flip-Flop
- JK Flip-Flop
- T Flip-Flop

Unlike latches, which are level-sensitive, flip-flops are edge-triggered sequential circuits. They update their stored state at a specified clock edge and retain that state between active clock edges.

All three designs use positive-edge-triggered sequential logic through the SystemVerilog `always_ff` procedural block.

## Project Structure

```text
02_Flip-Flops/
├── rtl/
│   ├── D_Flip_Flop.sv
│   ├── JK_Flip_Flop.sv
│   └── T_Flip_Flop.sv
├── testbench/
│   ├── tb_D_Flip_Flop.sv
│   ├── tb_JK_Flip_Flop.sv
│   └── tb_T_Flip_Flop.sv
├── simulation/
└── README.md
```

## 1. D Flip-Flop

The D (Data) flip-flop stores one bit of data. On the rising edge of the clock, the output captures the value present at the data input.

### Inputs and Output

| Signal | Description |
|---|---|
| `data_in` | Data input |
| `clk` | Clock input |
| `data_out` | Stored output |

### Operation

| Clock Event | data_in | data_out |
|---|---|---|
| Rising edge | 0 | 0 |
| Rising edge | 1 | 1 |
| No rising edge | X | Holds previous value |

### Verification Results

- Testbench: `tb_D_Flip_Flop.sv`
- Total checks: 12
- Errors: 0
- Verified data capture on the rising edge and state retention between clock edges.

## 2. JK Flip-Flop

The JK flip-flop is an improved version of the SR storage element. It supports four operations: hold, reset, set, and toggle.

### Inputs and Output

| Signal | Description |
|---|---|
| `J` | Set control input |
| `K` | Reset control input |
| `clk` | Clock input |
| `Q` | Stored output |

### Operation

| J | K | Next State | Operation |
|---|---|---|---|
| 0 | 0 | Q | Hold |
| 0 | 1 | 0 | Reset |
| 1 | 0 | 1 | Set |
| 1 | 1 | Q̅ | Toggle |

The next-state equation is:

\[
Q_{next}=J\overline{Q}+\overline{K}Q
\]

The toggle operation allows the flip-flop to change its stored state whenever both J and K are HIGH at the active clock edge.

### Verification Results

- Testbench: `tb_JK_Flip_Flop.sv`
- Total checks: 48
- Errors: 0
- Verified all four JK operations and state retention.

## 3. T Flip-Flop

The T (Toggle) flip-flop changes its stored state when the T input is HIGH at the active clock edge. When T is LOW, it retains its previous state.

### Inputs and Output

| Signal | Description |
|---|---|
| `T` | Toggle control input |
| `clk` | Clock input |
| `reset` | Asynchronous active-high reset |
| `Q` | Stored output |

### Operation

| Reset | T | Next State | Operation |
|---|---|---|---|
| 1 | X | 0 | Reset |
| 0 | 0 | Q | Hold |
| 0 | 1 | Q̅ | Toggle |

The next-state equation during normal operation is:

\[
Q_{next}=T\oplus Q
\]

An asynchronous active-high reset was included to establish a known initial state before testing the toggle operation.

### Verification Results

- Testbench: `tb_T_Flip_Flop.sv`
- Total checks: 5
- Errors: 0
- Verified reset, hold, and toggle operations across multiple clock cycles.

## SystemVerilog Concepts Practiced

- `logic` data type.
- `always_ff` procedural block.
- Positive-edge-triggered sequential logic using `posedge`.
- Asynchronous reset using `posedge reset`.
- Nonblocking assignments (`<=`).
- State retention and next-state logic.
- Self-checking testbenches.
- Clock and reset synchronization.
- Functional verification using expected outputs and error counters.

## Simulation and Verification

The designs were compiled and simulated using Icarus Verilog.

### D Flip-Flop

```powershell
iverilog -g2012 -o simulation/D_Flip_Flop.vvp rtl/D_Flip_Flop.sv testbench/tb_D_Flip_Flop.sv
vvp simulation/D_Flip_Flop.vvp
```

### JK Flip-Flop

```powershell
iverilog -g2012 -o simulation/JK_Flip_Flop.vvp rtl/JK_Flip_Flop.sv testbench/tb_JK_Flip_Flop.sv
vvp simulation/JK_Flip_Flop.vvp
```

### T Flip-Flop

```powershell
iverilog -g2012 -o simulation/T_Flip_Flop.vvp rtl/T_Flip_Flop.sv testbench/tb_T_Flip_Flop.sv
vvp simulation/T_Flip_Flop.vvp
```

## Conclusion

The D, JK, and T flip-flops were implemented and functionally verified using SystemVerilog.

This project demonstrates how different flip-flop architectures store and update binary state based on clock events and control inputs.

These designs provide the foundation for building larger sequential circuits, including registers, counters, shift registers, and finite state machines.