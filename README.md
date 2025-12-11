# Asynchronous-Fifo

A SystemVerilog implementation of an **Asynchronous FIFO** — a hardware buffer that safely transfers data between two independent clock domains (write and read) while preserving data order (First‑In, First‑Out).

This design supports asynchronous clock domains and includes full and empty detection logic using pointer synchronization techniques, such as Gray code counters and flip‑flop synchronizers.

## 🧠 Features

✔ Data transfer between independent `wr_clk` and `rd_clk`  
✔ FIFO depth and data width configurable via parameters  
✔ Full / Empty flag generation  
✔ Pointer synchronization across clock domains  
✔ Simple, synthesizable SystemVerilog RTL
