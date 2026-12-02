# SystemVerilog Digital Design

A practical digital design portfolio focused on RTL design, simulation, verification, and synthesis using **SystemVerilog** and open-source EDA tools.

## Objectives

- Develop practical RTL design skills using SystemVerilog.
- Design and implement combinational and sequential digital circuits.
- Understand memory structures, digital interfaces, and CPU datapath fundamentals.
- Develop hardware verification and validation skills.
- Explore logic synthesis, timing analysis, and hardware optimization.
- Build integrated digital systems and reusable RTL modules.

## Tools and Technologies

| Tool | Purpose |
|---|---|
| VS Code | RTL development and editing |
| Icarus Verilog | Compilation and simulation |
| GTKWave | Waveform visualization |
| Verilator | RTL linting and analysis |
| Yosys | Logic synthesis and analysis |
| Python | Scripting and automation |
| cocotb | Python-based hardware verification |

## Repository Structure

```text
SystemVerilog-Digital-Design/
│
├── 01_Combinational-Logic/
├── 02_Sequential-Logic/
├── 03_Memory-and-Storage/
├── 04_CPU-Datapath-Foundations/
├── 05_Digital-Interfaces/
├── 06_Clock-Reset-and-CDC/
├── 07_Verification-and-Validation/
├── 08_Synthesis-and-Timing/
├── 09_DSP-Hardware-Design/
├── 10_Integrated-Digital-Systems/
├── 11_Advanced-Verification/
├── 12_Reusable-RTL-Library/
│
├── README.md
├── COMMANDS.md
└── .gitignore
```

## Development Workflow

1. **Design:** Develop RTL modules using SystemVerilog.
2. **Lint:** Check code quality and identify potential design issues using Verilator.
3. **Simulate:** Compile and run designs using Icarus Verilog.
4. **Verify:** Validate functionality using testbenches and automated checks.
5. **Analyze:** Inspect simulation waveforms using GTKWave.
6. **Synthesize:** Examine hardware logic and resource estimates using Yosys.
7. **Document:** Record design approaches, simulation results, and synthesis findings.

## Project Organization

Individual projects follow a consistent structure:

```text
project-name/
├── rtl/
├── testbench/
├── simulation/
└── synthesis/
```

- `rtl/` — SystemVerilog design modules.
- `testbench/` — Testbenches and verification code.
- `simulation/` — Simulation outputs and waveforms.
- `synthesis/` — Synthesis reports and results.

## Learning Approach

Projects are developed progressively, emphasizing practical implementation, functional verification, understanding hardware behavior, and documenting engineering results.

---

**Status:** Ongoing

This repository serves as a growing digital design portfolio, documenting the development of SystemVerilog and RTL design skills through increasingly complex hardware projects.