# Encoders and Decoders

## Overview
This project implements basic encoders and decoders using SystemVerilog. It covers priority encoding, binary encoding, and binary decoding with an enable signal.

## Designs

| Module | Description |
|---|---|
| `encoder_4to2` | Converts a 4-bit input into a 2-bit encoded output |
| `encoder_8to3` | 8-to-3 priority encoder |
| `decoder_2to4` | Converts a 2-bit input into a 4-bit one-hot output |
| `decoder_3to8` | Converts a 3-bit input into an 8-bit one-hot output with enable |

## Tools
- SystemVerilog
- Icarus Verilog — simulation
- GTKWave — waveform inspection
- Verilator — RTL linting
- Yosys — logic synthesis

## Verification
- Testbenches used to verify encoder and decoder functionality.
- Decoder verification covered all 8 input combinations with enable both disabled and enabled.
- Decoder verification: **16 test cases, 0 errors**.
- Encoder verification: **256 test cases, 0 errors**.
- Verilator lint completed without warnings or errors.
- Yosys synthesis completed successfully for the verified designs.

## Project Structure
```text
03_Encoders-and-Decoders/
├── rtl/
│   ├── encoder_4to2.sv
│   ├── encoder_8to3.sv
│   ├── decoder_2to4.sv
│   └── decoder_3to8.sv
├── testbench/
│   ├── encoder_tb.sv
│   └── decoder_tb.sv
└── simulation/
    ├── encoder_out.vcd
    └── decoder_out.vcd
```

## Learning Outcomes
- Implementing encoders and priority encoders.
- Implementing binary decoders with enable control.
- Writing SystemVerilog testbenches.
- Simulating and inspecting digital logic.
- Performing RTL linting and synthesis.