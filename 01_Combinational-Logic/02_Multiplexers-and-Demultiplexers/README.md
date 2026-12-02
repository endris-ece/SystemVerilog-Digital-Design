# Multiplexers and Demultiplexers

## Overview
Implementation of combinational multiplexer circuits using SystemVerilog.

## Designs Implemented
- 2-to-1 Multiplexer
- 4-to-1 Multiplexer
- 8-to-1 Multiplexer

## Verification
A self-checking testbench verifies all binary data-input and select combinations.

- Total test cycles: 16,384
- Output comparisons: 49,152
- Errors: 0

**Result:** All tests passed.

**Tools:** SystemVerilog, Icarus Verilog, GTKWave, Verilator.