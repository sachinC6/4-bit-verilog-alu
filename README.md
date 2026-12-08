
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
- Pass-through operation
- Carry output for addition
- Zero flag
- Verilog testbench for functional verification
- Waveform generation using VCD

## Operation Table

| sel | Operation |
|-----|-----------|
| 000 | Addition |
| 001 | Subtraction |
| 010 | AND |
| 011 | OR |
| 100 | XOR |
| 101 | Pass A |
| Others | Default output |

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
├── README.md
└── LICENSE
```


## Verification

The ALU design was simulated using Icarus Verilog 12.0 on EDA Playground.

### Test Cases

| Test Case | Status |
|---|---|
| Addition | PASS |
| Subtraction | PASS |
| AND | PASS |
| OR | PASS |
| XOR | PASS |
| Zero Flag | PASS |
| Addition Overflow | PASS |

**Simulation Result: ALL TESTS PASSED**

### Waveform

![4-bit ALU Simulation Waveform](alu_waveform.png)

## Learning Outcomes
- Understanding combinational logic design
- Writing Verilog modules
- Creating testbenches
- Functional simulation using Icarus Verilog
- Basic waveform analysis

## Author
Sachin Chandra

B.Tech Electronics Engineering
(VLSI Design & Technology)
