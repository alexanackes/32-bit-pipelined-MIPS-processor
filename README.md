# 32-Bit Five-Stage Pipelined MIPS Processor

## Project Overview

Design and implementation of a 32-bit, five-stage pipelined MIPS processor using SystemVerilog. The processor incorporates data forwarding, hazard detection, pipeline stalling, and branch control to manage instruction dependencies during execution.

This project was developed as part of my Computer Organization coursework at Ohio University in Fall 2026.

## Design Specifications

| Specification | Description |
|---|---|
| Architecture | MIPS |
| Data Width | 32 bits |
| Instruction Width | 32 bits |
| Pipeline Depth | 5 stages |
| Register File | 32 general-purpose registers |
| Instruction Memory | 256 x 32-bit words |
| Design Language | SystemVerilog |
| Hazard Management | Data forwarding and pipeline stalling |
| Branch Resolution | Instruction Decode stage |
| Verification | RTL simulation and waveform analysis |

## Processor Architecture

```mermaid
flowchart LR
    IF["Instruction Fetch"]
    ID["Instruction Decode"]
    EX["Execute"]
    MEM["Memory Access"]
    WB["Writeback"]

    IF --> IFID["IF/ID"]
    IFID --> ID
    ID --> IDEX["ID/EX"]
    IDEX --> EX
    EX --> EXMEM["EX/MEM"]
    EXMEM --> MEM
    MEM --> MEMWB["MEM/WB"]
    MEMWB --> WB

    HDU["Hazard Detection Unit"]
    FU["Forwarding Unit"]

    IFID -.-> HDU
    IDEX -.-> HDU
    EXMEM -.-> HDU

    HDU -.->|Stall| IF
    HDU -.->|Insert Bubble| ID

    IFID -.-> FU
    IDEX -.-> FU
    EXMEM -.-> FU
    MEMWB -.-> FU

    FU -.->|Forwarding Control| EX
    FU -.->|Branch Forwarding Control| ID

    EXMEM -->|Forwarded ALU Result| EX
    EXMEM -->|Branch Operand| ID
    WB -->|Forwarded Result| EX
    WB -->|Register Writeback| ID
    ID -.->|Branch and Jump Control| IF
```

The diagram illustrates the logical pipeline stages, pipeline registers, and major data and control paths.

### Pipeline Stages

| Stage | Function |
|---|---|
| IF - Instruction Fetch | Retrieves instructions and updates the program counter. |
| ID - Instruction Decode | Decodes instructions, reads registers, generates control signals, and resolves branches and jumps. |
| EX - Execute | Performs arithmetic and logical operations, calculates memory addresses, and selects forwarded operands. |
| MEM - Memory Access | Performs data memory read and write operations. |
| WB - Writeback | Selects the result to write back to the register file. |

## Key Features

- 32-bit, five-stage pipelined architecture
- Modular RTL implementation
- Hierarchical arithmetic logic unit design
- Carry-lookahead logic
- Signed set-less-than (SLT) with overflow handling
- EX/MEM and MEM/WB data forwarding
- Branch operand forwarding
- Load-use hazard detection
- Branch dependency hazard detection
- Pipeline stalling and bubble insertion
- Branch and jump control
- Instruction flushing during control transfers
- Instruction and data memory
- Register file and writeback logic

## Instruction Set

The control and datapath logic are designed to support the following subset of the MIPS instruction set.

| Instruction | Format | Description |
|---|---|---|
| ADD | R-type | Addition |
| SUB | R-type | Subtraction |
| AND | R-type | Bitwise AND |
| OR | R-type | Bitwise OR |
| SLT | R-type | Signed set less than |
| ADDI | I-type | Addition with immediate |
| LW | I-type | Load word |
| SW | I-type | Store word |
| BEQ | I-type | Branch if equal |
| J | J-type | Unconditional jump |

Integrated processor verification currently focuses on ADDI, ADD, SUB, and AND. Additional instruction-level verification is planned.

## Hardware Modules

### Core Processor Modules

| Module | Function |
|---|---|
| Processor | Integrates the complete pipelined processor |
| IF | Instruction fetch and program counter control |
| ID | Instruction decoding and branch resolution |
| EX | Arithmetic execution and operand selection |
| MEM | Data memory access |
| WB | Register writeback selection |
| Control | Instruction decoding and control signal generation |
| ALUControl | ALU operation selection |
| ForwardingUnit | Data and branch operand forwarding control |
| HazardDetection | Dependency detection and pipeline stall control |
| RegisterFile | General-purpose register storage |
| InstructionMemory | Program instruction storage |
| DataMemory | Data storage and retrieval |

### Supporting Hardware Modules

- 1-bit Arithmetic Logic Unit
- 4-bit Arithmetic Logic Unit
- 16-bit Arithmetic Logic Unit
- 32-bit Arithmetic Logic Unit
- Carry-lookahead logic
- Overflow detection circuits
- Multiplexers
- Sign extension

## Hazard Management

### Data Forwarding

The forwarding unit compares source and destination register addresses to identify instruction dependencies.

Forwarding paths are designed to supply results from later pipeline stages to the execution stage without waiting for normal register writeback.

The forwarding unit also generates control signals for branch operand forwarding in the instruction decode stage.

### Hazard Detection

The hazard detection unit identifies dependencies that cannot be resolved through forwarding alone.

Detected conditions include:

- Load-use data hazards
- Branch dependencies on instructions in the execution stage
- Branch dependencies on load instructions in the memory stage

When a stall is required, the hazard detection unit generates control signals to:

- Prevent the program counter from advancing
- Prevent the IF/ID pipeline register from updating
- Insert a bubble into the pipeline

### Control Hazards

Branch and jump decisions are generated in the instruction decode stage. Control signals redirect instruction fetching and flush the incorrectly fetched instruction when required.

## Repository Structure

```text
32-bit-pipelined-MIPS-processor/
|
|-- rtl/
|   |-- Processor.sv
|   |-- IF.sv
|   |-- ID.sv
|   |-- EX.sv
|   |-- MEM.sv
|   |-- WB.sv
|   |-- Control.sv
|   |-- ALUControl.sv
|   |-- ForwardingUnit.sv
|   |-- HazardDetection.sv
|   |-- RegisterFile.sv
|   |-- ALU32Bit.sv
|   |-- DataMemory.sv
|   |-- Additional supporting modules
|
|-- testbench/
|   |-- Processor_tb.sv
|   |-- Individual module testbenches
|
|-- waveforms/
|   |-- Processor_wave.png
|   |-- Individual module waveforms
|
|-- README.md
```

| Directory | Description |
|---|---|
| [rtl/](rtl/) | SystemVerilog hardware design modules |
| [testbench/](testbench/) | Individual module and integrated processor testbenches |
| [waveforms/](waveforms/) | Simulation waveform screenshots |

## Simulation and Verification

The processor was developed using a modular verification approach. Individual hardware modules were tested using corresponding testbenches before integration into the complete processor.

The repository contains:

- 24 SystemVerilog design files
- 14 testbenches
- 14 simulation waveform screenshots

### Integrated Processor Test Program

The instruction memory contains the following five-instruction MIPS program.

```asm
ADDI $1, $0, 5
ADDI $2, $0, 3
ADD  $3, $1, $2
SUB  $4, $1, $2
AND  $5, $1, $2
```

This program evaluates arithmetic operations, logical operations, register writeback, and data dependencies between consecutive instructions.

### Simulation Results

| Register | Expected Value | Observed Value | Result |
|---|---:|---:|---|
| $1 | 5 | 5 | Pass |
| $2 | 3 | 3 | Pass |
| $3 | 8 | 8 | Pass |
| $4 | 2 | 2 | Pass |
| $5 | 1 | 1 | Pass |

All five observed register values matched their expected values in the original simulation.

The current verification approach uses manual waveform inspection rather than automated assertions. These results demonstrate execution of the included test program, but do not establish exhaustive instruction or hazard coverage.

### Integrated Processor Waveform

![Integrated Processor Simulation](waveforms/Processor_wave.png)

### 32-Bit Arithmetic Logic Unit

![32-Bit ALU Simulation](waveforms/32bitALU_wave.png)

### Forwarding Unit

![Forwarding Unit Simulation](waveforms/ForwardingUnit_wave.png)

### Hazard Detection Unit

![Hazard Detection Simulation](waveforms/HazardDetection_wave.png)

Additional module-level simulation results are available in the [waveforms directory](waveforms/).

## Running the Simulation

### Requirements

- A SystemVerilog-compatible simulator
- A waveform viewer

### Simulation Procedure

1. Import all SystemVerilog source files from the `rtl/` directory.
2. Import `testbench/Processor_tb.sv`.
3. Set `Processor_tb` as the simulation top-level module.
4. Compile the design and testbench.
5. Run the simulation for 150 ns.
6. Inspect the output register values and internal pipeline signals.

The integrated processor testbench generates a clock with a period of 10 ns and produces a VCD waveform file named `Processor.vcd`.

Individual hardware modules can also be simulated using their corresponding testbenches.

## Engineering Challenges

Throughout the development of this processor, several engineering challenges were addressed:

- Designing a hierarchical 32-bit arithmetic logic unit
- Correcting signed SLT behavior during subtraction overflow
- Managing read-after-write data dependencies
- Implementing forwarding control across pipeline stages
- Detecting hazards that require pipeline stalls
- Integrating branch control into the instruction decode stage
- Coordinating data and control signals between pipeline stages
- Debugging interconnected hardware modules using simulation waveforms

## Technical Skills Demonstrated

- Verilog and SystemVerilog
- Register-transfer level (RTL) design
- Digital logic design
- Computer architecture
- Pipelined processor design
- Arithmetic circuit design
- Combinational and sequential logic
- Hardware simulation
- Testbench development
- Waveform analysis
- Hardware debugging
- Modular hardware design

## Future Improvements

- Implement self-checking testbenches and automated assertions
- Expand integrated instruction verification
- Verify load-use and branch hazards at the processor level
- Implement an external reset input
- Support external instruction memory initialization
- Expand the supported instruction set
- Implement branch prediction
- Perform FPGA synthesis and hardware implementation
- Analyze resource utilization and timing performance

## Project Status

The current implementation is an RTL simulation-based academic processor design.

FPGA implementation, synthesis, timing analysis, and comprehensive automated verification are planned as future development opportunities.

## Author

**Alexa Nackes**

Computer Engineering Student

Ohio University | Russ College of Engineering and Technology

Expected Graduation: May 2028

Project Completed: December 2026
