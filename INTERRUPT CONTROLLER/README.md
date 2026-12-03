# Interrupt Controller

This folder contains the RTL design, testbench, and simulation script for a Verilog-based Interrupt Controller.

## Files

* `int_ctrl.v` – Main RTL design module for the interrupt controller.
* `int_ctrl_tb.v` – Testbench used to verify interrupt requests, priority handling, and acknowledgement signals.
* `run.do` – ModelSim/QuestaSim script to compile the files, run the simulation, and load waveforms.

## Overview

The interrupt controller manages multiple incoming interrupt requests from peripheral devices and forwards them to the processor based on priority. It ensures higher-priority interrupts are serviced first and clears active requests once acknowledged.

## How to Simulate

1. Open **ModelSim** or **QuestaSim**.
2. Change the working directory to this folder:
   ```tcl
   cd "path/to/INTERRUPT CONTROLLER"
   ```
3. Run the simulation script:
   ```tcl
   do run.do
   ```
