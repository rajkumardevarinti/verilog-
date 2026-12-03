# Asynchronous FIFO

This folder contains the RTL design, multi-scenario testbench, and simulation script for a dual-clock Asynchronous FIFO implemented in Verilog HDL.

## Files

* `async_fifo.v` – Main RTL design module for the Asynchronous FIFO *(update filename if different)*.
* `async_fifo_tb.v` – Testbench verifying boundary flags, error conditions, and concurrent read/write behavior *(update filename if different)*.
* `run.do` – ModelSim/QuestaSim script to compile, simulate, and load waveforms.

## Design Overview

The Asynchronous FIFO safely transfers data between independent write (`wr_clk`) and read (`rd_clk`) clock domains without data corruption:

* **Independent Clock Domains:** Separate read and write clocks with dedicated read/write pointers (`rd_ptr`, `wr_ptr`).
* **Clock Domain Crossing (CDC) Synchronization:** Synchronizes write pointers and toggle flags into the read clock domain (`wr_ptr_rd_clk`, `wr_toggle_rd_clk`) and read pointers/toggle flags into the write clock domain (`rd_ptr_wr_clk`, `rd_toggle_wr_clk`).
* **Status & Error Flags:** Generates accurate `full`, `empty`, `overflow`, and `underflow` flags using pointer comparison and toggle-flag logic.

## Testbench Scenarios

The testbench covers the following verification scenarios:

* **Full & Overflow:** Writes data until the FIFO reaches full capacity and verifies `full` assertion followed by `overflow` detection on additional write attempts.
* **Empty & Underflow:** Reads all stored entries until empty and verifies `empty` assertion followed by `underflow` detection on additional read attempts.
* **Concurrent Read & Write:** Executes simultaneous read and write operations across asynchronous `wr_clk` and `rd_clk` frequencies to verify data integrity and pointer synchronization.

## Simulation Waveform

The waveform below shows **concurrent read and write** operations across asynchronous `wr_clk` and `rd_clk` domains, verifying pointer synchronization, toggle flags, and data integrity:

![Concurrent Read/Write Waveform](./async_fifo.png)

## How to Simulate

1. Open **ModelSim** or **QuestaSim**.
2. Change the working directory to this folder:
   ```tcl
   cd "path/to/FIFO"
   ```
3. Run the simulation script:
   ```tcl
   do run.do
   ```
