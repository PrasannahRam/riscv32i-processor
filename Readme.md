# RV32I Single-Cycle Processor

A 32-bit RISC-V processor implemented in SystemVerilog, following the RV32I base integer instruction-set architecture.

The project focuses on understanding and implementing the internal organization of a processor, including instruction decoding, register operations, arithmetic and logical execution, control-flow changes, and memory access.

The processor is designed as a modular RTL implementation, with individual hardware components integrated to form the complete processor datapath and control logic.

The project also includes a simulation and RTL visualization environment built around Verilator, GTKWave, Yosys, and Graphviz.

## Features

- 32-bit RISC-V RV32I architecture.
- 32-bit fixed-width instructions.
- Modular SystemVerilog RTL implementation.
- Arithmetic and logical operations.
- Branch and jump operations.
- Load and store operations.
- Immediate generation and instruction decoding.
- Simulation using Verilator.
- Waveform analysis using GTKWave.
- RTL visualization using Yosys and Graphviz.
- Docker-based development environment.

## Architecture Overview

The processor follows a single-cycle execution model, where an instruction completes its execution within one clock cycle.

The logical instruction execution sequence consists of the following operations:

1. **Instruction Fetch** – Retrieves the instruction from instruction memory using the program counter (PC).
2. **Instruction Decode** – Decodes the instruction and identifies the required operation and operands.
3. **Execute** – Performs arithmetic, logical, address calculation, or control-flow operations.
4. **Memory Access** – Performs data-memory operations for load and store instructions.
5. **Write Back** – Writes the execution result or memory data into the destination register.

These operations are integrated into a single-cycle datapath rather than being implemented as separate pipeline stages.

### Diagram
---
CPU:
![CPU Architecture](Documentation/architecture/cpu_architecture.png)

Processor:
![Processor Architecture](Documentation/architecture/processor_architecture.png)

*Generated with Quartus Prime RTL Viewer*

## Instruction Set Support

The processor targets the RV32I base integer instruction set.

### R-Type Instructions

| Instruction | Description |
|---|---|
| ADD | Addition |
| SUB | Subtraction |
| SLL | Shift Left Logical |
| SLT | Set Less Than (Signed) |
| SLTU | Set Less Than (Unsigned) |
| XOR | Bitwise XOR |
| SRL | Shift Right Logical |
| SRA | Shift Right Arithmetic |
| OR | Bitwise OR |
| AND | Bitwise AND |

### I-Type Instructions

| Instruction | Description |
|---|---|
| ADDI | Add Immediate |
| SLTI | Set Less Than Immediate (Signed) |
| SLTIU | Set Less Than Immediate (Unsigned) |
| XORI | XOR Immediate |
| ORI | OR Immediate |
| ANDI | AND Immediate |
| SLLI | Shift Left Logical Immediate |
| SRLI | Shift Right Logical Immediate |
| SRAI | Shift Right Arithmetic Immediate |

### Load Instructions

| Instruction | Description |
|---|---|
| LB | Load Byte (Sign-Extended) |
| LH | Load Halfword (Sign-Extended) |
| LW | Load Word |
| LBU | Load Byte (Zero-Extended) |
| LHU | Load Halfword (Zero-Extended) |

### Store Instructions

| Instruction | Description |
|---|---|
| SB | Store Byte |
| SH | Store Halfword |
| SW | Store Word |

### Branch Instructions

| Instruction | Description |
|---|---|
| BEQ | Branch if Equal |
| BNE | Branch if Not Equal |
| BLT | Branch if Less Than (Signed) |
| BGE | Branch if Greater Than or Equal (Signed) |
| BLTU | Branch if Less Than (Unsigned) |
| BGEU | Branch if Greater Than or Equal (Unsigned) |

### Jump Instructions

| Instruction | Description |
|---|---|
| JAL | Jump and Link |
| JALR | Jump and Link Register |

### Upper Immediate Instructions

| Instruction | Description |
|---|---|
| LUI | Load Upper Immediate |
| AUIPC | Add Upper Immediate to PC |



## Repository Structure

```text
riscv32i-processor/
│
├── Documentation/   # Documentation files
├── linkers/       # Source file lists for compilation
├── program/       # Processor test programs
├── src/           # SystemVerilog RTL implementation
├── tb/            # Testbenches
│
├── Doc.md         # Development notes and instruction checklist
├── Dockerfile     # Development environment configuration
└── Makefile       # Build and simulation commands
```

## Development Environment

The project uses a Docker-based development environment to provide a consistent setup for RTL development, simulation, debugging, and visualization.

### Tools Used

| Tool | Purpose |
|---|---|
| SystemVerilog | Hardware description language |
| Verilator | RTL compilation and simulation |
| GTKWave | Waveform visualization |
| Yosys | RTL synthesis and processing |
| Graphviz | RTL diagram generation |
| Docker | Reproducible development environment |

## Running the Project

### 1. Build the Docker Image

```bash
make build
```

### 2. Enter the Development Environment

```bash
make enter
```

### 3. Add Your Assembly Program

Write your RISC-V assembly program in:

```bash
program/program.s
```

Convert the assembly program into the HEX format expected by the processor:

```bash
make hex FILE=program
```

This generates program/program.hex, which is loaded into the processor's instruction memory during simulation.

### 4. Run Simulation
```bash
make sim FILE=cpu
```

### 5. View Waveforms

```bash
make wave FILE=cpu
```
This opens GTKWave to visualize the simulation waveforms, allowing you to inspect signal transitions and verify processor behavior for the assembly program.
### 6. Generate RTL Visualization

```bash
make rtl FILE=cpu
```

### 7. Run Compilation and Checks

```bash
make comp FILE=cpu
```

### 8. Clean Generated Files

```bash
make clean
```

## Debugging and Verification Support

The processor includes two internal testers that provide direct visibility into selected intermediate values during instruction execution.

These testers simplify debugging by allowing intermediate results to be inspected without relying entirely on waveform analysis.

They complement GTKWave, which is used for detailed signal and timing analysis.

## Design Considerations

The implementation emphasizes modularity and clear separation of hardware responsibilities.

Individual components handle specific operations, while the processor integrates them into a complete datapath and control architecture.

The design also considers:

- Instruction decoding and control-signal generation.
- Signed and unsigned arithmetic operations.
- Immediate extraction and sign extension.
- Sequential and control-flow PC updates.
- Register-file behavior.
- Memory access and data selection through the load-store unit.

## Future Improvements

Potential extensions to the project include:

- Expanded instruction-level verification.
- Automated regression testing.
- Pipelined processor implementation.
- Hazard detection and forwarding mechanisms.
- Performance analysis and synthesis-based evaluation.


# Development Environment

Instead of using heavyweight FPGA development suites such as Intel Quartus, I chose a lightweight, open-source toolchain consisting of Verilator, GTKWave, Yosys, and Graphviz.

Since the modules developed in this project are relatively small, this environment provides a faster iteration cycle for compilation, simulation, debugging, and RTL visualization.

The Docker-based SystemVerilog development environment was also independently developed and maintained as part of this project, making the workflow reproducible and easy to set up.


## Development Environment: 
#### Check My [SV Toolkit](https://github.com/PrasannahRam/systemverilog-environment)

## License

See the repository for licensing information.

---

