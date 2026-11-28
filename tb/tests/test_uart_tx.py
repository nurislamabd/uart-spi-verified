"""Week 1 directed tests for uart_tx. You write these.

Goal: send bytes through uart_tx and decode the serial line in Python.
Keep the decoder in its own function: in week 2 it becomes the UART
monitor in tb/agents/uart_agent.py.

Suggested steps (delete this docstring when done):
  1. Start a clock and reset the DUT (see toolcheck/test_counter.py).
  2. Write `async def decode_frame(dut, bit_cycles)`:
       - wait for the start bit (tx goes 1 -> 0)
       - wait half a bit period, check tx is still 0
       - sample 8 data bits, one bit period apart, LSB first
       - check the stop bit is 1
       - return the byte
  3. test_single_byte: send 0x55, decode, assert equal.
  4. test_all_bytes: send 0x00..0xFF, decode each, assert equal.
  5. test_back_to_back: send bytes with no idle gap between them.
  6. Log every bug you find in docs/bugs.md (symptom, cause, fix).
"""
import cocotb


@cocotb.test(skip=True)  # remove skip=True once rtl/uart_tx.sv exists
async def test_single_byte(dut):
    raise NotImplementedError
