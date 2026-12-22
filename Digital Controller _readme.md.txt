# Digital Controller – VLSI Design Internship

## 1. Project Overview
This project is part of the Swynex Technologies VLSI Design Internship (Curriculum V2 – Task 01).

The objective is to specify the logic of a simulated Digital Controller using Verilog HDL and verify its behavior through a testbench in Xilinx Vivado.

## 2. Objective
- Understand digital controller logic.
- Identify input and output signals.
- Prepare a truth table.
- Define clock and reset assumptions.
- Verify functionality using simulation.
- Perform validation using supplied practice data.

## 3. Tools Used
- **HDL:** Verilog
- **Software:** Xilinx Vivado
- **Simulation:** Vivado Behavioral Simulation
- **Documentation:** MS Excel 
- **Version Control:** GitHub

## 4. Input and Output Signals

| Signal | Description |
|---|---|
| reset | Controller reset |
| enable | Enables controller operation |
| input_a | First input |
| input_b | Second input |
| output | Controller output |

## 5. Design Logic
The controller uses reset, enable, input_a and input_b to determine its output.

The exact Boolean expression and truth table should match the implemented RTL design.

**Boolean expression:** [Insert verified logic expression here]

## 6. Clock and Reset Assumptions
- Clock behavior: [Specify whether the design is combinational or sequential.]
- Reset polarity: [Active-high or active-low.]
- Reset timing: [Synchronous or asynchronous, if applicable.]
- Enable behavior: [Describe what happens when enable is 0.]

## 7. Testbench and Simulation
A Verilog testbench is used to apply different input combinations and verify the controller output.

Simulation is performed using Vivado Behavioral Simulation.

## 8. Validation Cases

| Test | Description | Expected Result |
|---|---|---|
| T01 | Normal input | Match the specified logic |
| T02 | Missing input | Detect or flag missing data |
| T03 | Constraint violation | Detect invalid input |

Observed results and PASS/FAIL status must be recorded after testing.

## 9. Simulation Evidence
Add screenshots of:
- Vivado behavioral simulation waveform.
- Input and output signal values.
- Validation results.

## 10. Conclusion
The project demonstrates the specification and verification of a digital controller using Verilog HDL and Xilinx Vivado.

The truth table, simulation results and validation evidence are used to demonstrate the correctness of the design.

## 11. Author
**Name:** Pushkar Kumar

**Project:** Digital Controller

**Internship:** VLSI Design Internship – Swynex Technologies