# SystemVerilog Command Reference

A reference for compiling, simulating, linting, synthesizing, and verifying SystemVerilog designs using the installed open-source EDA tools.

## 1. Environment Setup

### Activate OSS CAD Suite

Run these commands when opening a new PowerShell session:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
. C:\tools\oss-cad-suite\environment.ps1
```

The first command temporarily allows PowerShell scripts to run in the current session. The second loads the OSS CAD Suite environment and makes its tools accessible.

### Set Verilator Root (if required)

If Verilator cannot locate its support files, run:

```powershell
$env:VERILATOR_ROOT = "C:\tools\oss-cad-suite\share\verilator"
```

---

## 2. Icarus Verilog

Used to compile and simulate Verilog/SystemVerilog designs.

### Compile RTL and Testbench

```powershell
iverilog -g2012 -o simulation/output.vvp rtl/design.sv testbench/tb_design.sv
```

**Options:**
- `-g2012` — enables SystemVerilog 2012 language support.
- `-o` — specifies the compiled simulation output file.
- `rtl/design.sv` — design module.
- `testbench/tb_design.sv` — testbench module.

### Run Simulation

```powershell
vvp simulation/output.vvp
```

Executes the compiled simulation.

### Generate Waveform Data

Include the following in the testbench:

```systemverilog
$dumpfile("simulation/output.vcd");
$dumpvars(0, tb_design);
```

The simulation generates a VCD waveform file for GTKWave.

---

## 3. GTKWave

Used to visualize simulation waveforms.

### Open Waveform

```powershell
gtkwave simulation/output.vcd
```

**What to inspect:**
- Signal values and logic transitions.
- Timing relationships between inputs and outputs.
- Clock edges and reset behavior.
- Whether outputs respond correctly to inputs.
- Unexpected `X` (unknown) and `Z` (high-impedance) values.

---

## 4. Verilator

Used for RTL linting and identifying potential coding problems.

### Lint a Design

```powershell
verilator --lint-only -Wall --timing rtl/design.sv
```

### Lint Multiple Modules

```powershell
verilator --lint-only -Wall -Wno-MULTITOP --timing rtl/design1.sv rtl/design2.sv
```

**Options:**
- `--lint-only` — analyzes the RTL without generating a simulation executable.
- `-Wall` — enables a broad set of warnings.
- `-Wno-MULTITOP` — suppresses warnings about multiple top-level modules.
- `--timing` — enables timing-related constructs used in supported testbench code.

A clean result with no output means no warnings or errors were reported under the selected options. It does not guarantee functional correctness.

---

## 5. Yosys

Used to synthesize RTL into a hardware logic representation and inspect the resulting structure.

### Synthesize a Design

```powershell
yosys -p "read_verilog -sv rtl/design.sv; hierarchy -top module_name; synth -top module_name; stat"
```

**Commands:**
- `read_verilog -sv` — reads SystemVerilog source files.
- `hierarchy -top` — identifies the top-level module.
- `synth -top` — performs synthesis for the selected top module.
- `stat` — displays statistics about the synthesized design.

### What to Inspect

- Number and types of logic cells.
- Number of wires and wire bits.
- Whether latches or other unexpected hardware structures were inferred.
- Synthesis warnings and errors.

Note: Generic synthesis statistics are not the same as final FPGA resource utilization or physical timing results.

---

## 6. Python

Used for scripting, automation, data processing, and verification support.

### Check Python Version

```powershell
python --version
```

### Check Installed cocotb Version

```powershell
python -m pip show cocotb
```

### Test cocotb Installation

```powershell
python -c "import cocotb; print(cocotb.__version__)"
```

---

## 7. Git

Used for version control and managing the project repository.

### Initialize Repository

```powershell
git init
```

### Check Repository Status

```powershell
git status
```

### Stage Files

```powershell
git add .
```

### Commit Changes

```powershell
git commit -m "Initial repository setup"
```

### Connect to GitHub

```powershell
git remote add origin https://github.com/USERNAME/SystemVerilog-Digital-Design.git
```

Replace `USERNAME` with your GitHub username.

### Set Main Branch

```powershell
git branch -M main
```

### Push to GitHub

```powershell
git push -u origin main
```

### Push Future Changes

```powershell
git add .
git commit -m "Describe your changes"
git push
```

---

## 8. Common PowerShell Commands

| Command | Purpose |
|---|---|
| `pwd` | Display current directory |
| `cd folder` | Enter a folder |
| `cd ..` | Move up one directory |
| `Get-ChildItem` | List files and folders |
| `New-Item name -ItemType Directory` | Create a directory |
| `New-Item name -ItemType File` | Create a file |
| `Clear-Host` | Clear terminal |
| `Get-Content file.sv` | Display file contents |

---

## 9. Typical RTL Development Workflow

For a project containing `rtl/`, `testbench/`, and `simulation/` directories:

**Step 1 — Activate the environment**

```powershell
. C:\tools\oss-cad-suite\environment.ps1
```

**Step 2 — Lint the design**

```powershell
verilator --lint-only -Wall --timing rtl/design.sv
```

**Step 3 — Compile the design and testbench**

```powershell
iverilog -g2012 -o simulation/output.vvp rtl/design.sv testbench/tb_design.sv
```

**Step 4 — Run the simulation**

```powershell
vvp simulation/output.vvp
```

**Step 5 — Inspect the waveform**

```powershell
gtkwave simulation/output.vcd
```

**Step 6 — Synthesize the design**

```powershell
yosys -p "read_verilog -sv rtl/design.sv; hierarchy -top module_name; synth -top module_name; stat"
```

---

*This document will be updated as new tools, workflows, and verification techniques are introduced.*