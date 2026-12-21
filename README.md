# 32-Bit Five-Stage Pipelined MIPS Processor

## Project Overview

Design and implementation of a 32-bit, five-stage pipelined MIPS processor using Verilog/SystemVerilog. The processor incorporates data forwarding, hazard detection, and pipeline control to manage instruction dependencies during execution.

This project was developed as part of my Computer Organization coursework at Ohio University in Fall 2026.

## Processor Architecture

```mermaid
flowchart LR
    IF["Instruction Fetch"]
    ID["Instruction Decode"]
    EX["Execute"]
    MEM["Memory Access"]
    WB["Write Back"]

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

    ID -.-> HDU
    HDU -.-> IF
    HDU -.-> ID

    EXMEM -.-> FU
    MEMWB -.-> FU
    FU -.-> EX

    WB -->|Register Writeback| ID
    ID -.->|Branch Control| IF
```

The processor consists of five pipeline stages:

| Stage | Description |
|-------|-------------|
| IF | Instruction Fetch |
| ID | Instruction Decode |
| EX | Execution |
| MEM | Memory Access |
| WB | Writeback |

## Key Features

- 32-bit pipelined processor architecture
- Modular RTL design
- Data forwarding
- Hazard detection and pipeline stalling
- Arithmetic and logic operations
- Signed set-less-than (SLT) with overflow handling
- Register file
- Instruction and data memory
- Instruction decoding and control logic

## Instruction Support

The processor was designed to support:

- R-type instructions
- I-type instructions
- Branch instructions
- Jump instructions
- Load word (LW)
- Store word (SW)

## Repository Structure

| Directory | Description |
|-----------|-------------|
| `rtl/` | Processor design modules |
| `testbench/` | Individual module and integrated processor testbenches |
| `waveforms/` | Simulation waveform screenshots |

## Simulation and Verification

Individual modules were tested using corresponding testbenches before integration into the complete processor.

A five-instruction MIPS test program was used to evaluate the integrated processor. The resulting register values were compared against their expected outputs.

| Register | Expected Value | Actual Value | Result |
|----------|---------------|--------------|--------|
| $1 | 5 | 5 | Pass |
| $2 | 3 | 3 | Pass |
| $3 | 8 | 8 | Pass |
| $4 | 2 | 2 | Pass |
| $5 | 1 | 1 | Pass |

All five register values matched their expected outputs, demonstrating successful execution of the test program.

### Integrated Processor Simulation

![Processor Simulation](waveforms/Processor_wave.png)

### Forwarding Unit

![Forwarding Unit](waveforms/ForwardingUnit_wave.png)

### Hazard Detection

![Hazard Detection](waveforms/HazardDetection_wave.png)

Additional simulation results are available in the [waveforms directory](waveforms/).

## Engineering Challenges

- Correcting signed SLT behavior during subtraction overflow
- Managing instruction dependencies through data forwarding
- Implementing pipeline stalls when forwarding alone is insufficient
- Integrating instruction decode and execution stages
- Debugging signal behavior across interconnected modules

## Technical Skills Demonstrated

- Verilog/SystemVerilog
- RTL design
- Digital logic design
- Computer architecture
- Pipelined processor design
- Hardware simulation and verification
- Testbench development
- Waveform analysis
- Hardware debugging

## Future Improvements

- FPGA implementation
- Expanded instruction set support
- Branch prediction
- Automated verification
- Performance and timing analysis

## Author

**Alexa Nackes**

Computer Engineering Student

Ohio University | Russ College of Engineering and Technology

December 2026
