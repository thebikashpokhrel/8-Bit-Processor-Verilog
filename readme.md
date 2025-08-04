# 8-bit-processor-verilog

This project implements a basic 8-bit accumulator-based processor in Verilog, designed for academic learning and experimentation. It was developed as part of the lab assignments for the **Advanced FPGA and Embedded Design** course in the 4th year, 1st part of the IOE undergraduate program. The processor demonstrates core concepts of CPU architecture including instruction fetch, decode, ALU execution, register file operations, and memory interaction.

## Features

- **8-bit** datapath and instruction format
- Accumulator-based design with:
  - 3 general-purpose registers (R0–R2)
  - One accumulator (ACC)
- Custom instruction set supporting:
  - `MOV`, `MVI`, `LDA`, `STA`
  - Arithmetic & logical operations: `ADD`, `SUB`, `AND`, `OR`, `XOR`
  - `HLT` to stop execution
- Program and data memory modules
- FSM-based control unit
- Modular structure for easier testing and debugging

## Folder Structure

```
.
├── Makefile             # Build and run automation
├── README.md            
├── sim/                 # Compiled simulation files (auto-generated)
├── src/                 # All Verilog source files
│   ├── alu.v
│   ├── control_unit.v
│   ├── data_memory.v
│   ├── processor.v
│   ├── program_memory.v
│   └── register_file.v
├── testbench/           # Testbenches for simulation
│   └── processor_tb.v
```

## Requirements

To compile and simulate the project, you need:

- [Icarus Verilog](http://iverilog.icarus.com/) (`iverilog`)
- [GTKWave](http://gtkwave.sourceforge.net/) (`gtkwave`)
- `make` utility (typically pre-installed on Linux)

Install on Debian/Ubuntu:

```bash
sudo apt update
sudo apt install iverilog gtkwave make
```

## How to Run

To compile, simulate, and open the waveform viewer:

```bash
make run wave
```

This will:
1. Compile the design and testbench using `iverilog`
2. Run the simulation to produce a `processor.vcd`
3. Open the waveform in GTKWave