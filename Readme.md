# RV32I Single-Cycle Processor

A 32-bit RISC-V processor designed and implemented from RTL using **SystemVerilog**.

This project is an exploration of processor microarchitecture through hardware design. Rather than treating a CPU as a black box, I built its internal datapath and control logic as interconnected RTL modules, covering instruction decoding, register operations, arithmetic and logical execution, control flow, and memory access.

The processor follows a **single-cycle architecture**, where instruction execution is completed within one clock cycle.

The project also includes a development and verification environment that I independently developed and maintain, using open-source tools for RTL compilation, simulation, waveform analysis, synthesis, and hardware-structure visualization.

---

## Project Highlights

- **Processor architecture:** Modular 32-bit single-cycle RISC-V processor.
- **RTL implementation:** SystemVerilog modules for the datapath, control logic, ALU, register file, immediate generation, and memory-related operations.
- **Instruction decoding:** Implementation of RISC-V instruction formats and control-signal generation.
- **Control flow:** Conditional branches, jumps, and program-counter updates.
- **Simulation and debugging:** Verilator-based simulation with GTKWave waveform inspection.
- **RTL visualization:** Synthesis and structural visualization using Yosys and Graphviz.
- **Development infrastructure:** A custom Docker-based environment developed and maintained alongside the processor.

## 1. Processor Architecture

The processor implements a single-cycle datapath. Instruction fetch, decode, execution, memory access, and write-back are connected through combinational logic and sequential storage elements.

### Architecture Diagram

![RV32I Processor Architecture](Documentation/architecture/cpu_top_level.svg)
### Main Hardware Components

| Component | Responsibility |
|---|---|
| Program Counter (PC) | Maintains the address of the current instruction and determines the next instruction address. |
| Instruction Memory | Supplies instructions using the program counter. |
| Control Unit | Decodes instruction fields and generates the required control signals. |
| Immediate Generator | Extracts and constructs immediate values from different instruction formats. |
| Register File | Provides source operands and stores results in the destination register. |
| Arithmetic Logic Unit (ALU) | Performs arithmetic, logical, comparison, and shift operations. |
| Data Memory | Provides the memory interface for load and store operations. |
| Write-back Logic | Selects the result to be written into the destination register. |
| Next-PC Logic | Selects the next program counter value based on sequential execution or control-flow instructions. |

The modules are integrated through a processor-level datapath, with control signals determining the operation performed by each component.

## 2. Instruction Set Implementation

The processor targets the RISC-V RV32I base integer instruction set.

The following table lists the instructions implemented in the processor.

| Instruction group | Instructions |
| :--- | :--- |
| R-Type | ADD, SUB, SLL, SLT, SLTU, XOR, SRL, SRA, OR, AND |
| I-Type arithmetic | ADDI, SLTI, SLTIU, XORI, ORI, ANDI |
| I-Type shifts | SLLI, SRLI, SRAI |
| Branches | BEQ, BNE, BLT, BGE, BLTU, BGEU |
| Jumps | JAL, JALR |
| Upper immediate | LUI, AUIPC |
| Load instructions | LB, LH, LW, LBU, LHU |
| Store instructions | SB, SH, SW |

The implementation involves handling different instruction formats, extracting immediate fields, signed and unsigned comparisons, arithmetic shifts, memory access operations, and program-counter redirection.

## 3. Design Considerations

Some of the important implementation decisions made during the design include:

- **Single-cycle execution:** The processor uses a single-cycle datapath rather than a multi-stage pipeline.
- **32-bit datapath:** The architectural registers and main datapath operate on 32-bit values.
- **Instruction memory:** 1 KB instruction memory, providing storage for 256 32-bit instructions.
- **Data memory:** 1 KB data memory.
- **Memory organization:** Byte-addressable memory with little-endian data representation.
- **Reset:** Active-low reset interface.
- **Modular RTL:** Hardware responsibilities are separated into individual modules and integrated at the processor level.

These decisions define the scope and organization of the current implementation.

## 4. Simulation and Verification

A processor design is not complete simply because its RTL compiles. Its behavior needs to be examined through simulation and internal signal analysis.

For this project, I developed a simulation workflow using Verilator and GTKWave.

### Simulation Workflow

1. Write a RISC-V assembly test program.
2. Convert the assembly program into the hexadecimal instruction format expected by the instruction memory.
3. Compile the SystemVerilog design and testbench.
4. Execute the simulation.
5. Inspect the processor's behavior through simulation outputs and waveforms.

### Internal Observation Points

The processor also exposes two **internal tester outputs** to observe selected intermediate values during execution.

These observation points provide a convenient way to inspect processor behavior without having to navigate the complete waveform every time.

### Waveform Analysis

<!-- ========================================================= -->
<!-- WAVEFORM ANALYSIS PLACEHOLDER                              -->
<!-- ========================================================= -->
<!-- TODO:
     Add a GTKWave screenshot showing a meaningful instruction
     execution sequence.

     Recommended signals to include:
       - clk and reset
       - pc_out / program counter
       - instruction
       - decoded control signals
       - rs1 and rs2 register values
       - immediate value
       - ALU operands and ALU result
       - memory address and memory data
       - write-back data
       - destination register and register write enable

     Prefer a waveform that demonstrates multiple stages of
     an instruction's execution and makes the data flow visible.
-->
<!-- ![Processor Waveform Analysis](Documentation/images/waveform-analysis.png) -->

*Waveform analysis image will be added here.*

## 5. RTL Synthesis and Visualization

During the development of this processor, I initially explored using **Yosys and Graphviz** to generate visual representations of the hardware structure from the SystemVerilog RTL.

However, visualizing the complete processor hierarchy and understanding the connections between its components was challenging with this approach. Therefore, I later used **Intel Quartus Prime Lite** and its built-in **RTL Viewer** to inspect the generated hardware structure.

The RTL Viewer provides a graphical representation of the processor, making it easier to understand how individual modules are interconnected and how the RTL design is organized.

The following views show the generated hardware structure at different levels:

### CPU Architecture
![CPU Architecture](Documentation/architecture/cpu_architecture.png)

### Processor RTL View

![Processor RTL View](Documentation/architecture/processor_architecture.png)

These visualizations help bridge the gap between the SystemVerilog source code and the resulting hardware structure.
->

## 6. Timing Analysis

Static timing analysis was performed using Intel Quartus Prime and TimeQuest on **Cyclone IV EP4CE22F17C6** target device.

The purpose of this analysis was to evaluate the timing behavior of the synthesized processor, identify register-to-register timing paths, and estimate the maximum operating frequency.

### Preliminary Timing Results

| Parameter | Result |
|---|---:|
| Target clock period | 20 ns |
| Target clock frequency | 50 MHz |
| Estimated maximum frequency (Fmax) | 43 MHz |
| Estimated minimum clock period | Approximately 23.26 ns |
| Timing status at 50 MHz | Not met |

The initial timing analysis identified a critical path between the program counter and the register file. The reported path passes through instruction-memory logic, register-read logic, ALU-related logic, and write-back logic.
The timing report identified a critical path containing 30 logic levels. The physical delay analysis showed the following distribution:

| Delay component | Delay (ns) | Contribution |
|---|---:|---:|
| Data interconnect (IC) | 17.108 | 74% |
| Data logic cells | 5.772 | 25% |
| Clock-to-output (uTco) | 0.199 | 1% |
| **Total data-path delay** | **23.079** | **100%** |

The results show that interconnect delay contributes significantly more to the critical-path delay than logic-cell delay. This indicates that signal propagation through the connections between hardware elements is a major contributor to the overall timing delay in the current implementation.

The critical path also passes through 30 logic levels, highlighting the depth of the combinational logic between the starting and ending registers.

These results provide a baseline for further timing investigation and potential optimization.

<!-- TODO: Add the TimeQuest Fmax Summary and critical-path report screenshots. -->
<!-- ![TimeQuest Fmax Summary](Documentation/images/fmax-summary.png) -->
<!-- ![Critical Path Analysis](Documentation/images/critical-path.png) -->

*Note: These are static timing estimates for the selected FPGA target, not measurements from a physical FPGA board.*

## 7. Development Environment

Instead of relying entirely on a heavyweight FPGA development suite for everyday RTL development, I developed a lightweight, Docker-based SystemVerilog environment around open-source tools.

The motivation was to reduce the iteration time required for compiling, simulating, debugging, and visualizing relatively small RTL modules.

### Tools Used

| Tool | Purpose |
|---|---|
| SystemVerilog | RTL design and hardware description |
| Verilator | RTL compilation and simulation |
| GTKWave | Waveform inspection and debugging |
| Yosys | RTL synthesis and hardware-structure processing |
| Slang | SystemVerilog frontend support in the synthesis workflow |
| Graphviz | Visualization of generated hardware structures |
| Docker | Reproducible development environment |
| GNU Make | Build and simulation workflow automation |

The Docker environment, its configuration, and the associated build workflow were also developed and maintained as part of this project.

**Explore the development environment:** [SystemVerilog Environment](https://github.com/PrasannahRam/systemverilog-environment)

## 8. Repository Structure

```text
riscv32i-processor-design/
│
├── Documentation/     # Processor documentation and diagrams
│
├── linkers/           # Source-file lists for RTL compilation
│
├── program/           # RISC-V assembly test programs
│
├── src/               # Processor SystemVerilog implementation
│
├── tb/                # Testbenches
│
├── Doc.md             # Development notes and instruction checklist
│
├── Dockerfile         # Custom development environment
│
└── Makefile           # Build, simulation and visualization commands
```

## 9. Getting Started

### Prerequisites

- Docker
- Git
- GNU Make

The development environment is configured through the included Dockerfile. GNU Make is used to manage the build, simulation, and RTL visualization workflows through the provided Makefile.
### Clone the Repository

```bash
git clone https://github.com/PrasannahRam/riscv32i-processor-design.git

cd riscv32i-processor-design
```

### Build the Development Environment

```bash
make build
```

### Enter the Environment

```bash
make enter
```

### Prepare an Assembly Program

Write your RISC-V assembly program in:

```text
program/program.s
```

Convert it into the hexadecimal instruction format:

```bash
make hex FILE=program
```

### Run Simulation

```bash
make sim FILE=cpu
```

### Inspect Waveforms

```bash
make wave FILE=cpu
```

### Generate RTL Visualization

```bash
make rtl FILE=cpu
```

### Run Compilation and Checks

```bash
make comp FILE=cpu
```

### Clean Generated Files

```bash
make clean
```

## 10. Future Work

The current implementation provides a foundation for further processor-design exploration.

Potential extensions include:

- Expanding instruction-level and regression testing.
- Improving timing performance through critical-path investigation.
- Developing a pipelined processor architecture.
- Exploring hazard detection, forwarding, and pipeline control.
- Evaluating resource utilization and implementation results on physical FPGA hardware.

---

## Project Scope

This project was developed to gain practical experience in processor architecture, RTL design, hardware integration, simulation, and timing analysis.

The work covers both the processor itself and the supporting development infrastructure used to build and investigate it.

**The goal is not just to implement instructions, but to understand how a processor is constructed from hardware components and how its behavior can be verified and analyzed at the RTL and implementation levels.**