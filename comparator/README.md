# 4-Bit Comparator Using Verilog

## Overview

This project implements a **4-bit digital comparator** using Verilog HDL.

A comparator is a combinational circuit that compares two binary numbers and determines whether:

* A is greater than B
* A is equal to B
* A is less than B

## Inputs and Outputs

### Inputs

* `A [3:0]` — 4-bit input A
* `B [3:0]` — 4-bit input B

### Outputs

* `A_greater` — HIGH when A > B
* `A_equal` — HIGH when A = B
* `A_less` — HIGH when A < B

## Block Diagram

```text
        A[3:0] --------+
                       |
                       v
                  +---------+
                  |         |
                  |  4-Bit  |
                  |Comparator|
                  |         |
                  +---------+
                       |
             +---------+---------+
             |         |         |
             v         v         v
          A > B      A = B     A < B
```

## Truth Table

| Condition | A_greater | A_equal | A_less |
| --------- | --------: | ------: | -----: |
| A > B     |         1 |       0 |      0 |
| A = B     |         0 |       1 |      0 |
| A < B     |         0 |       0 |      1 |

## Project Structure

```text
comparator-project/
├── README.md
├── comparator.v
└── comparator_tb.v
```

## Simulation

The design can be simulated using Icarus Verilog, ModelSim, QuestaSim, or Vivado.

### Compile

```bash
iverilog -o comparator_sim comparator.v comparator_tb.v
```

### Run

```bash
vvp comparator_sim
```

## Expected Simulation Output

```text
Time = 0  | A = 0000 | B = 0000 | A>B = 0 | A=B = 1 | A<B = 0
Time = 10 | A = 0101 | B = 0011 | A>B = 1 | A=B = 0 | A<B = 0
Time = 20 | A = 0010 | B = 0110 | A>B = 0 | A=B = 0 | A<B = 1
Time = 30 | A = 1001 | B = 1001 | A>B = 0 | A=B = 1 | A<B = 0
Time = 40 | A = 1111 | B = 0001 | A>B = 1 | A=B = 0 | A<B = 0
```

## Result

The 4-bit comparator was successfully designed and simulated using Verilog HDL.

The simulation confirms that the circuit correctly identifies whether input A is greater than, equal to, or less than input B.

## Applications

Digital comparators are commonly used in:

* Arithmetic Logic Units (ALUs)
* Digital processors
* Address comparison
* Control systems
* FPGA and ASIC designs
* Digital measurement systems

## Conclusion

This project demonstrates the design and verification of a 4-bit comparator using Verilog HDL. The testbench checks all three comparison conditions and confirms the correct output for each case.
