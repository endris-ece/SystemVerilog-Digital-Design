# 8-Bit Register with Enable and Reset

## Overview

This project implements an 8-bit register using SystemVerilog. The register stores 8-bit data on the rising edge of the clock and supports an enable signal, synchronous reset, and asynchronous reset.

The design demonstrates fundamental sequential logic concepts, including data storage, controlled loading, and reset behavior.

## Features

- **8-bit data storage:** Stores an 8-bit value.
- **Clocked operation:** Normal data loading occurs on the rising edge of the clock.
- **Enable control:** Loads new data only when `enable` is HIGH. Otherwise, the previous value is retained.
- **Synchronous reset:** Clears the register on the next rising clock edge when `synch_reset` is HIGH.
- **Asynchronous reset:** Clears the register immediately when `asynch_reset` is asserted, without waiting for a clock edge.

## Module Interface

| Signal | Direction | Width | Description |
|---|---|---:|---|
| `data_in` | Input | 8 bits | Data to be stored |
| `clk` | Input | 1 bit | Clock signal |
| `enable` | Input | 1 bit | Enables data loading |
| `synch_reset` | Input | 1 bit | Synchronous active-high reset |
| `asynch_reset` | Input | 1 bit | Asynchronous active-high reset |
| `data_out` | Output | 8 bits | Stored register value |

## Operation

The register follows this priority:

1. **Asynchronous reset:** Immediately clears `data_out` when asserted.
2. **Synchronous reset:** Clears `data_out` at the rising clock edge.
3. **Enable:** Loads `data_in` at the rising clock edge when enabled.
4. **Hold:** Retains the previous value when neither reset nor enable is active.

### Behavioral Summary

| Asynchronous Reset | Synchronous Reset | Enable | Operation |
|---|---|---|---|
| 1 | X | X | Clear immediately |
| 0 | 1 | X | Clear at rising edge |
| 0 | 0 | 1 | Load input at rising edge |
| 0 | 0 | 0 | Hold previous value |

## Project Structure

```text
03_Registers/
├── rtl/
│   └── register_8bit.sv
├── testbench/
│   └── tb_register_8bit.sv
├── simulation/
└── README.md
```

## Verification

The design was verified using a SystemVerilog testbench and Icarus Verilog.

The testbench checks:

1. Asynchronous reset operation.
2. Loading data when enable is HIGH.
3. Holding data when enable is LOW.
4. Loading a new value.
5. Synchronous reset operation.
6. Normal operation after reset.

### Simulation Results

| Metric | Result |
|---|---:|
| Total tests | 6 |
| Errors | 0 |
| Verification status | PASS |

**Simulation result:** `REGISTER VERIFICATION PASSED`

## Tools Used

- SystemVerilog — RTL design and testbench.
- Icarus Verilog — Compilation and simulation.
- GTKWave — Waveform inspection.
- Verilator — RTL linting.
- Yosys — Logic synthesis.

## Learning Outcomes

- Understanding how registers store binary data.
- Implementing clocked sequential logic with `always_ff`.
- Understanding the difference between synchronous and asynchronous resets.
- Implementing enable-controlled data loading.
- Verifying sequential circuits using testbenches and waveforms.

## Future Improvements

- Implement a 4-bit register.
- Implement a register with synchronous reset only.
- Implement a register with asynchronous reset only.
- Build a register bank using multiple 8-bit registers.
