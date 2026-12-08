
# 4-Bit ALU Design Using Verilog

## Project Overview

This project implements a 4-bit Arithmetic Logic Unit (ALU) using Verilog HDL.

The ALU performs basic arithmetic and logical operations based on a 3-bit select input.

## Features

- 4-bit Addition
- 4-bit Subtraction
- Bitwise AND
- Bitwise OR
- Bitwise XOR
- Pass-through operation (A)
- Carry output for addition
- Zero flag
- Verilog testbench for functional verification
- Waveform generation using VCD

## Operation Table

| Select (`sel`) | Operation |
|:---:|---|
| 000 | Addition (A + B) |
| 001 | Subtraction (A - B) |
| 010 | Bitwise AND |
| 011 | Bitwise OR |
| 100 | Bitwise XOR |
| 101 | Pass A |
| Others | Default output (0000) |

## Design Details

### Inputs

- `A`: 4-bit input operand
- `B`: 4-bit input operand
- `sel`: 3-bit operation selector

### Outputs

- `result`: 4-bit ALU output
- `carry`: Carry output for addition
- `zero`: Indicates whether the result is zero

## Tools Used

- Verilog HDL
- EDA Playground
- Icarus Verilog 12.0
- EPWave (waveform viewer)

## Project Structure

```text
4-bit-verilog-alu/
├── rtl/
│   └── alu.v
├── testbench/
│   └── alu_tb.v
├── simulation/
├── alu_waveform.png
├── README.md
└── LICENSE
```

## Verification

The ALU design was simulated using Icarus Verilog 12.0 on EDA Playground.

### Test Cases

| Test Case | Description | Status |
|---|---|:---:|
| Addition | 5 + 3 = 8 | PASS |
| Subtraction | 9 - 4 = 5 | PASS |
| AND | 1100 AND 1010 = 1000 | PASS |
| OR | 1100 OR 1010 = 1110 | PASS |
| XOR | 1100 XOR 1010 = 0110 | PASS |
| Zero Flag | Checks zero result | PASS |
| Addition Overflow | 15 + 1 = 16 | PASS |

**Simulation Result: ALL TESTS PASSED**

### Simulation Waveform

The following waveform shows the ALU input and output signals during simulation.

![4-bit ALU Simulation Waveform](alu_waveform.png)

## Learning Outcomes

- Understanding combinational logic design
- Writing Verilog modules
- Creating Verilog testbenches
- Functional simulation using Icarus Verilog
- Basic waveform analysis
- Understanding arithmetic and logical operations in digital circuits

## Author

**Sachin Chandra**

B.Tech Electronics Engineering  
VLSI Design & Technology

---

*This project was developed as a beginner-level digital design and Verilog HDL learning project.*
