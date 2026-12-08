# 4-bit-verilog-alu

A beginner-friendly, combinational 4-bit ALU written in Verilog. The ALU
accepts two 4-bit inputs (`a` and `b`) and a 3-bit operation code (`opcode`),
and produces a 4-bit `result`.

| Opcode | Operation | Result |
| --- | --- | --- |
| `000` | Addition | `a + b` (the carry beyond 4 bits is discarded) |
| `001` | Subtraction | `a - b` (wraps modulo 16) |
| `010` | Bitwise AND | `a & b` |
| `011` | Bitwise OR | `a \| b` |
| `100` | Bitwise XOR | `a ^ b` |
| `101` | Bitwise NOT | `~a` (`b` is ignored) |
| `110`, `111` | Unsupported | `0` |

## Run the testbench

With [Icarus Verilog](https://iverilog.icarus.com/) installed, compile and run
the self-checking testbench from the repository directory:

```sh
iverilog -g2012 -o alu_test alu_4bit.v tb_alu_4bit.v
vvp alu_test
```

The testbench checks all 16 × 16 input pairs for addition, subtraction, AND,
OR, and XOR, all 16 inputs for NOT, and both unsupported opcodes. It prints a
`PASS` message when all checks succeed.
