module Fifo_Empty #(parameter ADDR_SIZE)
(
    input   logic                       rd_rst_n,  // Asynchronous reset active low
    input   logic                       rd_clk,    // Clock
    input   logic                       rd_en, // Clock Enable
    output  logic                       rd_empty,
    output  logic   [ADDR_SIZE-1:0]     rd_addr,    //Binary Pointer to Fifo
    output  logic   [ADDR_SIZE : 0]     rd_ptr,     //Grey version of rd_addr pointer value    
    input   logic   [ADDR_SIZE : 0]     rq2_wr_ptr //2 stage synchronized Write pointer in Read clock domain(grey ver)
);

reg [ADDR_SIZE : 0]     rd_bin;             // rd_bin is a register To hold the Pointer value
wire[ADDR_SIZE : 0]     rd_bin_next;        // Calculates the Pointer value
wire[ADDR_SIZE : 0]     rd_grey_ptr;        // Grey Version of the Pointer value
wire                    empty_flag;     

assign rd_bin_next = rd_bin + (rd_en & (~rd_empty));        // logic to Increment the Pointer value
// Grey Version of Binary Read pointer 
assign rd_grey_ptr = rd_bin_next ^ (rd_bin_next >> 1);      

always_ff @(posedge rd_clk or negedge rd_rst_n) begin
    if(~rd_rst_n) begin
        rd_bin <= 'b0;
        rd_ptr <= 'b0;
    end else begin
        rd_bin <= rd_bin_next;
        rd_ptr <= rd_grey_ptr;
    end
end
assign rd_addr = rd_bin[ADDR_SIZE-1:0];    //// rd_addr acts as binary pointer to memory(FIFO)

assign empty_flag = (rd_grey_ptr == rq2_wr_ptr) ;

always @(posedge rd_clk or negedge rd_rst_n) begin
    if(~rd_rst_n) begin
        rd_empty <= 'b0;
    end else begin
        rd_empty <= empty_flag ;
    end
end
endmodule : Fifo_Empty