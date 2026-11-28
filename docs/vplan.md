# Verification Plan

Every feature in spec.md gets a row. A feature is "verified" only when its tests pass across seeds AND its coverage bins are hit.

## Features → tests → coverage
| ID | Feature | Test(s) | Coverage bins | Assertion / proof | Status |
| --- | --- | --- | --- | --- | --- |
| F1 | TX sends 8N1 frame, LSB first | test_single_byte, test_all_bytes | all 256 byte values | tx idles high | |
| F2 | TX back-to-back frames | test_back_to_back | gap: 0, 1, many cycles | | |
| F3 | TX ready/valid handshake | | valid while busy | ready low while busy | |
| F4 | Parity none/even/odd | test_uart_random | parity × data_bits × stop_bits (24) | | |
| F5 | RX decodes frames | test_uart_random | | | |
| F6 | RX framing/parity/overrun errors | test_error_inject | error type (4) | | |
| F7 | RX baud tolerance ±2% | test_baud_tolerance | baud offset bins | | |
| F8 | FIFO full/empty/overflow | test_fifo_stress | level at write (5) | count ≤ depth; !(full && empty) | |
| F9 | Register access, W1C | test_reg_access | every register R/W | | |
| F10 | SPI modes 0–3 | test_spi_modes | mode × divider (12) | CS only changes between bytes | |
| F11 | Reset mid-transfer | test_reset_midframe | reset in each FSM state | | |
| F12 | Interrupt | test_irq | irq source | | |

## Testbench architecture
- Bus agent (driver + monitor) → week 2
- UART line agent (serial driver w/ error injection + serial monitor) → week 2
- SPI slave agent → week 4
- Python reference model + scoreboard → week 2
- Coverage collector (cocotb-coverage) → week 3

## Regression
- Fixed seed list in CI + 10 fresh seeds per run.
- A seed that found a bug is added to the fixed list after the fix.

## Results (fill in as you go)
| Date | Tests | Seeds | Transactions | Functional coverage | Bugs found |
| --- | --- | --- | --- | --- | --- |
