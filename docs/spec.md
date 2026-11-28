# periph_top — Design Spec

Fill this in during week 1, before writing RTL. Interviewers ask *why*; record your decisions here.

## Parameters
| Name | Default | Meaning |
| --- | --- | --- |
| CLK_HZ | 100_000_000 | Nexys A7 system clock |
| FIFO_DEPTH | 16 | TX and RX FIFO depth |

## baud_gen
- Input: `BAUD_DIV` (16 bits). Output: `tick_16x`, one-cycle pulse at 16 × baud.
- Formula: `BAUD_DIV = CLK_HZ / (16 × baud) − 1` → 115200 baud = ? (compute and check the error %)
- Decision: TX uses every 16th tick. Why?

## uart_tx
Suggested ports (change if you have a reason, and write the reason here):

| Port | Dir | Width | Meaning |
| --- | --- | --- | --- |
| clk, rst | in | 1 | sync active-high reset |
| tick_16x | in | 1 | from baud_gen |
| data | in | 8 | byte to send |
| valid | in | 1 | start a frame when ready is high |
| ready | out | 1 | high when idle |
| tx | out | 1 | serial line, idles high |

Week 1 scope: 8 data bits, no parity, 1 stop bit. Parity, data-bit and stop-bit config come in week 2.

FSM states: IDLE → START → DATA → STOP → IDLE. Draw the state diagram here.

## uart_rx
TODO (week 2): synchronizer, start-bit validation at tick 8, sampling, error flags.

## sync_fifo
TODO (week 2): full/empty/count, overflow/underflow behavior (drop or ignore?).

## spi_master
TODO (week 4): CPOL/CPHA table, when MOSI changes, when MISO is sampled.

## reg_if — register map
| Offset | Name | Access | Fields |
| --- | --- | --- | --- |
| 0x00 | CTRL | RW | uart_en, spi_en, parity[1:0], stop_bits, data_bits[1:0], cpol, cpha, irq_en |
| 0x04 | STATUS | RO / W1C | tx_full, tx_empty, rx_full, rx_empty, frame_err, parity_err, overrun, spi_busy |
| 0x08 | BAUD_DIV | RW | divider[15:0] |
| 0x0C | TX_DATA | WO | byte pushed to TX FIFO |
| 0x10 | RX_DATA | RO | byte popped from RX FIFO |
| 0x14 | SPI_DIV | RW | sclk divider[7:0] |
| 0x18 | SPI_DATA | RW | write starts a transfer; read returns received byte |
| 0x1C | SPI_CS | RW | chip-select bits |

TODO: assign exact bit positions and reset values.

## Design rules
- Synchronous active-high reset on every flop.
- No latches: `make lint` must be clean.
- FSMs use `typedef enum` with a `default` branch.
- Only the RX pin crosses clock domains, through a two-flop synchronizer.
