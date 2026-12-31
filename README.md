# 4-Bit Verilog ALU

A 4-bit Arithmetic Logic Unit in Verilog, verified with an exhaustive
self-checking testbench.

## Operation Table

| `sel` | Operation | Result |
|---|---|---|
| `000` | Addition | `A + B` |
| `001` | Subtraction | `A - B` (wraps around if B > A) |
| `010` | AND | `A & B` |
| `011` | OR | `A \| B` |
| `100` | XOR | `A ^ B` |
| `101` | Pass A | `A` |
| `110`, `111` | Unused | `0` |

## Ports

| Port | Direction | Width | Description |
|---|---|---|---|
| `A`, `B` | input | 4 | Operands |
| `sel` | input | 3 | Operation select |
| `result` | output | 4 | Result |
| `carry` | output | 1 | Carry out, addition only |
| `zero` | output | 1 | High when the result is 0 |

## Project Structure

```text
rtl/alu.v              design
testbench/alu_tb.v     self-checking testbench
alu_waveform.png       waveform
```

## Quick start

```bash
git clone https://github.com/sachinC6/4-bit-verilog-alu.git
cd 4-bit-verilog-alu
iverilog -g2012 -o alu.vvp rtl/alu.v testbench/alu_tb.v
vvp alu.vvp
```

## Verification

The testbench applies all 2,048 combinations of `sel`, `A` and `B`, and
checks `result`, `carry` and `zero` for each one.

Simulator: Icarus Verilog.

## Waveform

![4-bit ALU waveform](alu_waveform.png)

## Limitations

- No borrow or signed overflow flag
- Not yet synthesised or tested on an FPGA

## Related project

[rtl-to-gdsii-flow](https://github.com/sachinC6/rtl-to-gdsii-flow) takes a
4-bit ALU from Verilog to GDSII on SKY130. It is a separate, registered design
with a different operation set (it adds NOT and shifts, and a borrow flag).

## Author

Sachin Chandra, EC (VLSI Design & Technology)
[github.com/sachinC6](https://github.com/sachinC6)
