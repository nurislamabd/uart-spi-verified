"""Toolchain check: one cocotb test against counter.sv."""
import random

import cocotb
from cocotb.clock import Clock
from cocotb.triggers import FallingEdge


@cocotb.test()
async def test_counter_random_enable(dut):
    """Drive a random enable pattern and compare with a Python model."""
    cocotb.start_soon(Clock(dut.clk, 10, unit="ns").start())

    # Drive inputs on the falling edge so they are stable at the rising edge.
    dut.rst.value = 1
    dut.en.value = 0
    await FallingEdge(dut.clk)
    await FallingEdge(dut.clk)
    dut.rst.value = 0

    model = 0
    for _ in range(200):
        en = random.randint(0, 1)
        dut.en.value = en
        await FallingEdge(dut.clk)  # rising edge has happened in between
        if en:
            model = (model + 1) % 16
        assert int(dut.count.value) == model, (
            f"count={int(dut.count.value)} expected={model}"
        )

    dut._log.info("Toolchain check passed: cocotb + simulator work.")
