
# Verilog HDL Projects

This repository contains my RTL designs, testbenches, and simulation scripts written in Verilog. Each project is organized into its own folder with the design file, testbench, and a `run.do` script for simulation.

## Projects Included

* **[Interrupt Controller](./INTERRUPT%20CONTROLLER)** – RTL design and testbench for handling hardware interrupts (`int_ctrl.v`, `int_ctrl_tb.v`, `run.do`).


## Tools

* **HDL:** Verilog
* **Simulation:** ModelSim / QuestaSim

## How to Run

1. Download or clone this repository to your local machine.
2. Open **ModelSim** (or QuestaSim) and navigate to the project folder you want to test:
   ```tcl
   cd "path/to/INTERRUPT CONTROLLER"
   ```
3. Execute the simulation script from the transcript window:
   ```tcl
   do run.do
   ```
