# 4-Bit ALU Design Using Verilog HDL

A 4-bit Arithmetic Logic Unit (ALU) designed in Verilog HDL and
simulated using ModelSim. This project contains the RTL design and a
Verilog testbench.

## Project Overview

The ALU accepts two 4-bit inputs (`A` and `B`) and a 4-bit `opcode`. The
opcode selects which arithmetic or logical operation is performed. The
ALU produces a 4-bit result and status outputs.

### Features

-   4-bit input operands
-   10 arithmetic and logical operations
-   Combinational RTL using `always @(*)` and `case`
-   Status outputs: carry, zero, overflow, and negative
-   Testbench with expected-versus-actual result checking

## Repository Structure

``` text
4-bit-ALU-Verilog/
├── RTL/
│   └── alu_4bit.v
└── Testbench/
    └── alu_4bit_tb.v
```

## Input and Output Signals

  ------------------------------------------------------------------------
  Signal           Direction                        Width Description
  ---------------- ---------------- --------------------- ----------------
  `A`              Input                           4 bits First operand

  `B`              Input                           4 bits Second operand

  `opcode`         Input                           4 bits Selects the ALU
                                                          operation

  `result`         Output                          4 bits Operation result

  `carry`          Output                           1 bit Carry /
                                                          no-borrow
                                                          status,
                                                          depending on
                                                          operation

  `zero`           Output                           1 bit High when the
                                                          result is `0000`

  `overflow`       Output                           1 bit Signed
                                                          arithmetic
                                                          overflow status
                                                          for ADD and SUB

  `negative`       Output                           1 bit Copies the most
                                                          significant
                                                          result bit
                                                          (`result[3]`)
  ------------------------------------------------------------------------

## Opcode Mapping

  Opcode           Operation   Description
  ---------------- ----------- -------------------------
  `0000`           ADD         `A + B`
  `0001`           SUB         `A - B`
  `0010`           AND         Bitwise AND
  `0011`           OR          Bitwise OR
  `0100`           XOR         Bitwise exclusive OR
  `0101`           NAND        Bitwise NAND
  `0110`           NOR         Bitwise NOR
  `0111`           NOT A       Bitwise complement of A
  `1000`           INC         Increment A by 1
  `1001`           DEC         Decrement A by 1
  `1010`--`1111`   Reserved    Default result is zero

## RTL Design

The ALU is implemented as a combinational circuit. A `case` statement
decodes the opcode and selects the operation. A 5-bit temporary register
is used in arithmetic operations to retain the extra carry bit.

## Simulation and Verification

The testbench applies input values and opcodes, then compares the actual
result with the expected result and reports PASS or FAIL.

The initial demonstration uses:

-   `A = 1010`
-   `B = 0011`

Expected 4-bit results:

  Operation   Expected result
  ----------- -----------------
  ADD         `1101`
  SUB         `0111`
  AND         `0010`
  OR          `1011`
  XOR         `1001`
  NAND        `1101`
  NOR         `0100`
  NOT A       `0101`
  INC         `1011`
  DEC         `1001`

**Verification scope:** These cases check the listed operations for this
one input pair. They are not exhaustive verification of every possible
input combination. The current result comparison checks the result
value; status flags should have dedicated expected-value checks before
claiming full flag verification.

## Tools Used

-   Verilog HDL
-   ModelSim
-   Visual Studio Code
-   Git and GitHub

## How to Simulate

1.  Open ModelSim and create or open a project.
2.  Add `RTL/alu_4bit.v` and `Testbench/alu_4bit_tb.v`.
3.  Compile both Verilog files.
4.  Select `alu_4bit_tb` as the simulation top module.
5.  Run the simulation using `run -all`.
6.  Check the Transcript window for PASS/FAIL messages and the final
    summary.

## Future Improvements

-   Add boundary-value tests and cover all input combinations.
-   Add dedicated self-checking tests for carry, zero, overflow, and
    negative flags.
-   Add randomized testing and improve the verification summary.
-   Include waveform screenshots and an ALU block diagram.

## Author

**Ramsundar**

This project was developed to practice digital design, Verilog RTL
coding, simulation, and functional verification.
