# uart-spi-verified

A register-mapped UART + SPI master in SystemVerilog, verified with a UVM-style cocotb/pyuvm testbench (constrained-random stimulus, reference model, scoreboard, functional coverage), SymbiYosys formal proofs and CI regressions, then run on a Digilent Nexys A7 (Artix-7).

> Status: work in progress. Results table below fills in as the project progresses.

## Results
| Metric | Value |
| --- | --- |
| Functional coverage | — |
| Regression | — tests × — seeds |
| RTL bugs caught by testbench | — (see docs/bugs.md) |
| Formal properties proved | — |
| Fmax / LUTs on Artix-7 | — |
| Hardware loopback | — |

## Layout
```
rtl/        SystemVerilog design
tb/         cocotb/pyuvm testbench (agents, reference model, tests)
formal/     SymbiYosys proofs
uvm_sv/     SystemVerilog UVM port (EDA Playground)
fpga/       Nexys A7 top, constraints, Vivado build, loopback script
docs/       spec, verification plan, bug log
toolcheck/  toolchain sanity check (not part of the design)
```

## Setup (WSL2 Ubuntu)
```bash
cd /mnt/c/Users/777nu/Documents/uart-spi-verified
bash setup_wsl.sh
source ~/.bashrc
source .venv/bin/activate
make toolcheck
```

## Commands
| Command | What it does |
| --- | --- |
| `make toolcheck` | Proves cocotb, Icarus, Verilator and SymbiYosys work |
| `make test` | Runs the cocotb regression (`SIM=verilator` for Verilator) |
| `make test WAVES=1` | Same, with waveform dump |
| `make formal` | Runs all proofs in `formal/` |
| `make lint` | Verilator lint on `rtl/` |
