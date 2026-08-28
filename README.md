# H-1 Pro Series Ace R450 - FPGA Battery Display Controller

This project provides a **SystemVerilog** prototype designed for an FPGA (such as an iCE40, Lattice, Xilinx/AMD, or Intel/Altera FPGA) embedded in your **H-1 Pro Series Ace R450** scooter dashboard. 

The module replaces or interfaces with the stock dashboard firmware to calculate and output:
1. **Exact Battery Percentage (0–100%)** using a linear mapping calibrated against the 36V/42V battery profile.
2. **Remaining Miles Estimation** derived dynamically from the current state-of-charge (assuming a 20-mile max range on a fresh charge).
3. **Hardware Debouncing Filter:** Implements an exponential moving average filter to prevent erratic battery percentage fluctuations caused by voltage sag during heavy throttle acceleration.
4. **Low Battery Warning Flag:** Triggers automatically when State of Charge drops below 15%.

---

## Files Included
- `scooter_battery_fpga.sv` — The core SystemVerilog hardware module.
- `tb_scooter_display_controller.sv` — A comprehensive testbench simulating battery drain and heavy throttle voltage sag.

---

## Technical Specifications (H-1 Pro Series Ace R450 Profile)
- **Fully Charged (100%):** `42.0V` (`4200` mV fixed-point)
- **Discharged / Cutoff (0%):** `31.5V` (`3150` mV fixed-point)
- **Max Nominal Range:** `20 Miles` at 100% charge
- **Filter Type:** 16-tap exponential moving average (`V_filt = (15 * V_filt + V_new) / 16`)

---

## Simulation & Verification
You can run this simulation using open-source tools like **Icarus Verilog (`iverilog`)** and **GTKWave**:

```bash
# Compile design and testbench
iverilog -g2012 -o scooter_sim scooter_battery_fpga.sv tb_scooter_display_controller.sv

# Run simulation
./scooter_sim
```
