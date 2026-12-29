# Synchronous FIFO in SystemVerilog

An 8-bit wide, 16-deep synchronous FIFO, designed and verified in SystemVerilog.

## How it works
- Reads and writes share one clock and happen on its rising edge.
- An active-low asynchronous reset (`rst_n`) clears the pointers.
- A write happens when `wr_en` is high and the FIFO is not full.
- A read happens when `rd_en` is high and the FIFO is not empty.
- 5-bit pointers: 4 bits for the address and 1 extra bit
  to tell full from empty.

## Planned verification
- Directed tests
- Random testbench with a scoreboard
- Assertions and functional coverage

## Status
In progress: RTL written; directed tests next.
