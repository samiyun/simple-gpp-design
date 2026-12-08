# simple-gpp-design
an 8-bit processor written in VHDL with an FSM-controlled ALU, input registers, and seven-segment outputs

## Design of a Simple General-Purpose Processor

Authors: Samiyun U., Rishmithan N.

Toronto Metropolitan University

## Table of Contents

- [**Introduction**](#introduction)
  - [**Disclaimers**](#disclaimers)
- [**Components – Latches, Decoder, & FSM**](#components--latches-decoder--fsm)
  - [**Component Description**](#component-description)
  - [**Truth Tables**](#truth-tables)
    - [**Truth Table for Latch 1**](#truth-table-for-latch-1)
    - [**Truth Table for Latch 2**](#truth-table-for-latch-2)
    - [**Truth Table for 4-16 Decoder**](#truth-table-for-4-16-decoder)
  - [**FSM State Assign Table**](#fsm-state-assign-table)
  - [**Component Waveforms**](#component-waveforms)
    - [**Latch 1 Waveform**](#latch-1-waveform)
    - [**Latch 2 Waveform**](#latch-2-waveform)
    - [**4-16 Decoder Waveform**](#4-16-decoder-waveform)
    - [**FSM Waveform**](#fsm-waveform)
- [**Part 1 – ALU_1**](#part-1--alu_1)
  - [**Purpose and Design**](#purpose-and-design)
  - [**Inputs and Outputs**](#inputs-and-outputs)
  - [**Block Schematic**](#block-schematic)
  - [**Microcode and Results**](#microcode-and-results)
  - [**Waveform**](#waveform)
- [**Part 2 – ALU_2**](#part-2--alu_2)
  - [**Purpose and Design**](#purpose-and-design-1)
  - [**Inputs and Outputs**](#inputs-and-outputs-1)
  - [**Block Schematic**](#block-schematic-1)
  - [**Microcode and Results**](#microcode-and-results-1)
  - [**Waveform**](#waveform-1)
- [**Part 3 – ALU_3 (part C)**](#part-3--alu_3-part-c)
  - [**Purpose and Design**](#purpose-and-design-2)
  - [**Inputs and Outputs**](#inputs-and-outputs-2)
  - [**Block Schematic**](#block-schematic-2)
  - [**Microcode and Results**](#microcode-and-results-2)
  - [**Waveform**](#waveform-2)
- [**Conclusion**](#conclusion)
- [**References**](#references)

## Introduction

In this lab, we built a simple processor in Quartus using VHDL. Two 8-bit registers load operands A and B on the rising clock edge and hold them for the ALU. The finite state machine (FSM) cycles through states 0 to 8 and outputs a student ID digit for each state.

The 4-to-16 decoder uses the state number to set one bit of the microcode, which tells the ALU which operation to perform. The ALU stores its 8-bit result on a rising clock edge, and two seven-segment decoders display it as a pair of hexadecimal digits. A third display shows the student ID digit.

Problem 1 uses the standard arithmetic and bitwise operations, and Problem 2 uses a different set of nine operations. In Problem 3, the circuit checks the current student ID digit against an assigned condition and displays the result as ‘y’ or ‘n’.

### Disclaimers

Please note for the ALU waveforms the first output values are not loaded correctly which is why we show the cycle loop for the correct value.

FPGA photos will not be shown in this published document

## Components – Latches, Decoder, & FSM

### Component Description

Latch 1 holds A, and Latch 2 holds B. Both 8-bit registers load their inputs on a rising clock edge, hold their values between edges, and clear to zero when the reset goes low. The FSM moves from state 0 to 8, then goes back to 0. It sends the current state to the 4-16 decoder and student id to the SSEG decoder, so state 0 displays the first digit; ‘5’. The 4-16 decoder uses the state number to set one bit of OP, which selects the ALU’s operation.

### Truth Tables

#### Truth Table for Latch 1

| **Reset_A** | **Clock condition** | **Next output Q_A**            |
|-------------|---------------------|--------------------------------|
| 0           | Any                 | 00000000                       |
| 1           | Rising edge (0 → 1) | Load A\[7:0\]                  |
| 1           | No rising edge      | Hold the previous value of Q_A |

Reset_A is active-low and asynchronous, so setting it to 0 clears the output immediately. With Reset_A = 1 and A = 00100101, the next rising edge loads 00100101 into Q_A.

#### Truth Table for Latch 2

| **Reset_B** | **Clock condition** | **Next output Q_B**            |
|-------------|---------------------|--------------------------------|
| 0           | Any                 | 00000000                       |
| 1           | Rising edge (0 → 1) | Load B\[7:0\]                  |
| 1           | No rising edge      | Hold the previous value of Q_B |

With reset_B = 1 and B = 00010001, the next rising edge loads 00010001 into Q_B.

#### Truth Table for 4-16 Decoder

| **Input current_state** | **Output OP (16-bit binary)** |
|-------------------------|-------------------------------|
| 0000                    | 0000 0000 0000 0001           |
| 0001                    | 0000 0000 0000 0010           |
| 0010                    | 0000 0000 0000 0100           |
| 0011                    | 0000 0000 0000 1000           |
| 0100                    | 0000 0000 0001 0000           |
| 0101                    | 0000 0000 0010 0000           |
| 0110                    | 0000 0000 0100 0000           |
| 0111                    | 0000 0000 1000 0000           |
| 1000                    | 0000 0001 0000 0000           |
| 1001 through 1111       | 0000 0000 0000 0000           |

The FSM starts at state 0000. The next state takes effect at the rising clock edge, and student_id shows the digit associated with the current state.

### FSM State Assign Table

| **Current state** | **Next state** | **student_id (4-bit binary)** | **Display** |
|-------------------|----------------|-------------------------------|-------------|
| 0000              | 0001           | 0101                          | 5           |
| 0001              | 0010           | 0000                          | 0           |
| 0010              | 0011           | 0001                          | 1           |
| 0011              | 0100           | 0011                          | 3           |
| 0100              | 0101           | 0001                          | 1           |
| 0101              | 0110           | 0010                          | 2           |
| 0110              | 0111           | 0101                          | 5           |
| 0111              | 1000           | 0001                          | 1           |
| 1000              | 0000           | 0001                          | 1           |

### Component Waveforms

#### Latch 1 Waveform

![Latch 1 waveform](images/latch-1-waveform.png)

#### Latch 2 Waveform

![Latch 2 waveform](images/latch-2-waveform.png)

#### 4-16 Decoder Waveform

![4-to-16 decoder waveform](images/decoder-waveform.png)

#### FSM Waveform

![FSM waveform](images/fsm-waveform.png)

## Part 1 – ALU_1 

### Purpose and Design

The ALU performs logical operations with the 2 8 bit inputs by receiving inputs from both registrars, the FSM data from the decoder and FSM , and outputs to the seven segment displays. The FSM is attached to the clock and determines which microcode is pushed to the ALU with a student number identifier, gets converted into microcode with the decoder, the ALU reads the microcode and performs the operation, the output gets converted into seven segment outputs with the SSEG with the negative bit assignment to a single 7 seg output if a result is negative.

### Inputs and Outputs

| Signal | Direction | Purpose |
| --- | --- | --- |
| Clock | Input | The ALU calculates and stores the result on each rising edge |
| A, B | Inputs | Supply the two 8-bit operands from the input registers (A = 0x25 and B = 0x11) |
| OP | Input | Microcode from the 4-to-16 decoder. Each supported code has one bit set to select an ALU operation. |
| R1 | Output | Lower four bits of the result. These drive the right hexadecimal digit through a seven-segment decoder. |
| R2 | Output | Upper four bits of the result. These drive the left hexadecimal digit through a seven-segment decoder. |
| Neg | Output | Goes high for subtraction when A < B. It stays low in this simulation because A = 0x25 is greater than B = 0x11. |

### Block Schematic

![Part 1 block schematic](images/part-1-block-schematic.png)

### Microcode and Results

ALU_1 microcodes and hexadecimal outputs for A = 0x25 and B = 0x11

| **Student Id FSM** | **Microcode**       | **Operation**         | **Left Hex** | **Right Hex** |
|--------------------|---------------------|-----------------------|--------------|---------------|
| 5                  | 0000 0000 0000 0001 | Sum of A and B        | 3            | 6             |
| 0                  | 0000 0000 0000 0010 | Difference of A and B | 1            | 4             |
| 1                  | 0000 0000 0000 0100 | Inverse of A          | D            | A             |
| 3                  | 0000 0000 0000 1000 | A NAND B              | F            | E             |
| 1                  | 0000 0000 0001 0000 | A NOR B               | C            | A             |
| 2                  | 0000 0000 0010 0000 | A AND B               | 0            | 1             |
| 5                  | 0000 0000 0100 0000 | A XOR B               | 3            | 4             |
| 1                  | 0000 0000 1000 0000 | A + B                 | 3            | 5             |
| 1                  | 0000 0001 0000 0000 | A NXOR B              | C            | B             |

### Waveform

![Part 1 waveform](images/part-1-waveform.png)

## Part 2 – ALU_2 

### Purpose and Design

Here the ALU was modified to perform nine operations on two 8-bit operands. The FSM iterates through the states 0 to 8, and the 4-16 decoder converts each state into microcode that selects an operation.

On each rising clock edge, the ALU stores the selected result and has it split into two 4 bit values for the SSEG, displayed in hexadecimal

### Inputs and Outputs

| Signal | Direction | Purpose |
| --- | --- | --- |
| Clock | Input | Triggers the ALU to store the result on a rising edge |
| A, B | Inputs | Supply the two 8-bit operands from the input registers (A = 0x25 and B = 0x11) |
| OP | Input | Supplies the 16-bit operation selector from the decoder |
| R2, R1 | Outputs | Carry the upper and lower four bits of the result, respectively. |
| Neg | Output | Goes high for subtraction when A < B. It stays low in this simulation because A = 0x25 is greater than B = 0x11. |

### Block Schematic

![Part 2 block schematic](images/part-2-block-schematic.png)

### Microcode and Results

Inputs: A = 0x25 (00100101) and B = 0x11 (00010001).

The 4-to-16 decoder generates one 16-bit OP value for each FSM state.

| **Function** | **FSM state before rising edge** | **OP microcode (16-bit binary)** | **Operation**                                                   | **Expected hex** | **Simulated hex** |
|--------------|----------------------------------|----------------------------------|-----------------------------------------------------------------|------------------|-------------------|
| 1            | 0                                | 0000 0000 0000 0001              | Subtract B from A                                               | 14               | 14                |
| 2            | 1                                | 0000 0000 0000 0010              | Take the two’s complement of B                                  | EF               | EF                |
| 3            | 2                                | 0000 0000 0000 0100              | Swap the lower four bits of A and B, then output the modified A | 21               | 21                |
| 4            | 3                                | 0000 0000 0000 1000              | Output zero                                                     | 00               | 00                |
| 5            | 4                                | 0000 0000 0001 0000              | Decrement B by 5                                                | 0C               | 0C                |
| 6            | 5                                | 0000 0000 0010 0000              | Reverse the bit order of A                                      | A4               | A4                |
| 7            | 6                                | 0000 0000 0100 0000              | Shift B left by 3 bits, filling the vacated bits with ones      | 8F               | 8F                |
| 8            | 7                                | 0000 0000 1000 0000              | Increment A by 3                                                | 28               | 28                |
| 9            | 8                                | 0000 0001 0000 0000              | Invert every bit of B                                           | EE               | EE                |

### Waveform

![Part 2 waveform](images/part-2-waveform.png)

## Part 3 – ALU_3 (part C)

### Purpose and Design

The objective of part 3 is to use the student number produced by the FSM to check whether the 4 bit number has an even number of ones or zeros. XOR gates are used to check, if the number of 1s are odd it produces 1 and if the number of 1s are even it produces zero. The SSEG is also modified to have ‘n’ and ‘y’ display for when the output is one or zero.

### Inputs and Outputs

| **Signal** | **Direction** | **Purpose**                                                                            |
|------------|---------------|----------------------------------------------------------------------------------------|
| Clock      | Input         | Drives the FSM and is connected to the ALU_3 block.                                    |
| A, B       | Inputs        | Two 8-bit operands from the registers. The parity check uses student_id.               |
| OP         | Input         | The 16-bit microcode from the 4-to-16 decoder. Each code corresponds to one FSM state. |
| student_id | Output        | The 4-bit value sent to the seven-segment decoder to select y or n.                    |
| YN         | Output        | The 4-bit value sent to the seven-segment decoder to select y or n.                    |

### Block Schematic

![Part 3 block schematic](images/part-3-block-schematic.png)

### Microcode and Results

| **FSM state** | **OP (16-bit binary)** | **ID digit** | **ID digit in binary** | **Number of 1 bits** | **Display** |
|---------------|------------------------|--------------|------------------------|----------------------|-------------|
| 0             | 0000 0000 0000 0001    | 5            | 0101                   | 2                    | n           |
| 1             | 0000 0000 0000 0010    | 0            | 0000                   | 0                    | n           |
| 2             | 0000 0000 0000 0100    | 1            | 0001                   | 1                    | y           |
| 3             | 0000 0000 0000 1000    | 3            | 0011                   | 2                    | n           |
| 4             | 0000 0000 0001 0000    | 1            | 0001                   | 1                    | y           |
| 5             | 0000 0000 0010 0000    | 2            | 0010                   | 1                    | y           |
| 6             | 0000 0000 0100 0000    | 5            | 0101                   | 2                    | n           |
| 7             | 0000 0000 1000 0000    | 1            | 0001                   | 1                    | y           |

### Waveform

![Part 3 waveform](images/part-3-waveform.png)

## Conclusion 

In conclusion, in this lab we designed a single general purpose processor using VHDL in Quartus. We created registers, a finite state moore machine, an ALU that reads microcode and assigns operations to it and an SSEG decoder to display the results on a seven segment display. For problem 2 we modified the ALU to have more specific personalized instructions assigned to the microcode. For problem 3 we modified the ALU again to check the parity of each FSM student number in binary to produce ‘y' or ‘n’ on the seven segment display.

## References

Toronto Metropolitan University, Department of Electrical and Computer Engineering. (n.d.). *COE328 – Digital Systems: Lab 6: Design of a Simple General-Purpose Processor* \[Laboratory manual\].
