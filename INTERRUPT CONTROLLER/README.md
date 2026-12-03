# Interrupt Controller

This folder contains the RTL design, APB-based testbench, and simulation script for a Verilog Interrupt Controller with programmable peripheral priorities.

## Files

* `int_ctrl.v` – Main RTL design module for the interrupt controller.
* `int_ctrl_tb.v` – Self-contained testbench using `$value$plusargs` to select between different priority configurations and verify interrupt servicing.
* `run.do` – ModelSim/QuestaSim script to compile the files, run the simulation, and view waveforms.

## Overview

The interrupt controller handles incoming interrupt requests (`int_active_i`) from multiple peripherals, arbitrates them based on programmed priority registers (configured via APB signals `pclk_i`, `prst_i`, `penable_i`, `paddr_i`, `pwdata_i`), and tracks serviced interrupts (`int_serviced_i`).

## Testbench Scenarios

The testbench (`int_ctrl_tb.v`) supports selecting specific test cases at runtime using `+testname=<name>`:

* **`low_per_low_prio`** – Assigns lower priority values to lower-numbered peripherals and verifies priority ordering.
* **`low_per_high_prio`** – Assigns higher priority values to lower-numbered peripherals and checks interrupt servicing order.
* **`random`** – Assigns randomized priority values across peripherals using a fixed seed (`seed = 101`) to test arbitrary priority combinations.
  
## Simulation Waveform

The waveform below shows the **`low_per_high_prio`** test scenario (where lower-numbered peripherals are assigned higher priority), demonstrating interrupt request arbitration, priority servicing, and acknowledgement clearing:

![Interrupt Controller Waveform - low_per_high_prio](./IC%20snap.png)

## How to Simulate

1. Open **ModelSim** or **QuestaSim**.
2. Change the working directory to this folder:
   ```tcl
   cd "path/to/INTERRUPT CONTROLLER"
   ```
3. Run the default simulation script:
   ```tcl
   do run.do
   ```
4. To run a specific test case manually via `vsim`, pass the `+testname` plusarg:
   ```tcl
   vsim work.int_ctrl_tb +testname=low_per_high_prio
   run -all
   ```
