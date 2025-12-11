//Top Level Module
/*
`include "memory.sv"
`include "Fifo_Full.sv"
`include "sync_w2r.sv"
`include "Fifo_Empty.sv"
`include "sync_r2w.sv"
*/

module Async_Fifo #(parameter DATA_SIZE= 8,          //Data width of the Memory
                    parameter ADDR_SIZE= 3           // Number of Address bits
            )(
    input wr_clk, rd_clk,    // Clock
    input wr_rst_n, rd_rst_n,
    input wr_en, rd_en,
    input   logic [DATA_SIZE-1:0]   wdata,
    output  logic [DATA_SIZE-1:0]   rdata,
    output  logic                   wr_full,
    output  logic                   rd_empty
);

wire [ADDR_SIZE-1:0] waddr, raddr;
wire [ADDR_SIZE : 0] wr_ptr, rd_ptr, rq2_wptr, wq2_rd_ptr;

memory #(DATA_SIZE, ADDR_SIZE) mem (.rdata(rdata), .wdata(wdata), .wr_clk(wr_clk), .wr_en(wr_en), .waddr(waddr),                                .raddr(raddr), .full(wr_full)); 

Fifo_Full #(ADDR_SIZE) Fifo_Full (.wr_clk(wr_clk), .wr_en(wr_en), .wr_full(wr_full), .wr_rst_n(wr_rst_n),                              .wr_addr(waddr), .wr_ptr(wr_ptr), .wq2_rd_ptr(wq2_rd_ptr));

sync_w2r #(ADDR_SIZE) sync_w2r(.rclk(rd_clk), .rrst_n(rd_rst_n), .wptr(wr_ptr), .rq2_wptr(rq2_wptr));

Fifo_Empty #(ADDR_SIZE) Fifo_Empty (.rd_clk(rd_clk), .rd_rst_n(rd_rst_n), .rd_en(rd_en), .rd_empty(rd_empty), .rd_addr(raddr), .rd_ptr(rd_ptr), .rq2_wr_ptr(rq2_wptr));

sync_r2w #(ADDR_SIZE) sync_r2w (.wclk(wr_clk), .wrst_n(wr_rst_n), .rptr(rd_ptr), .wq2_rptr(wq2_rd_ptr));

endmodule : Async_Fifo