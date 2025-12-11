module Fifo_Full #(parameter ADDR_SIZE)
(
    input   logic                       wr_rst_n,  // Asynchronous reset active low
    input   logic                       wr_clk,    // Clock
    input   logic                       wr_en,    // Write Enable
    output  logic                       wr_full,
    output  logic   [ADDR_SIZE-1:0]     wr_addr,     //Actual Write Pointer on FIFO
    output  logic   [ADDR_SIZE : 0]     wr_ptr,      //grey version of binary write Pointer
    input   logic   [ADDR_SIZE : 0]     wq2_rd_ptr   //2 stage synchronized Read pointer in write clock domain(grey ver)
);
reg  [ADDR_SIZE : 0]    wr_bin;                       // A register to hold the Pointer value
wire [ADDR_SIZE : 0]    wr_bin_next;                  // A wire to pass the Pointer value to wr_bin register
wire [ADDR_SIZE : 0]    wr_grey_ptr;                  // A wire to pass the grey version of pointer value
wire                    full_flag;                    // to calculte Fifo Full condition based on pointer values

assign wr_bin_next = wr_bin + (wr_en & (~wr_full)); 

//Binary to gray Conversion of the updated Binary Pointer value
assign wr_grey_ptr = wr_bin_next ^ (wr_bin_next >>1);   

always_ff @(posedge wr_clk or negedge wr_rst_n) begin
    if(~wr_rst_n) begin
        wr_ptr <= 'b0;
        wr_bin <= 'b0;
    end else begin
        wr_bin  <= wr_bin_next; 
        wr_ptr  <= wr_grey_ptr;
    end
end

assign wr_addr = wr_bin[ADDR_SIZE-1:0]; //waddr acts as binary pointer2memory(FIFO) will take only 3 bits for ex:8 depth

// For Full cond_n wr are comparing grey Pointers (Inversion of MSB and MSB-1) and remaining bits
assign full_flag = (wr_grey_ptr == {~wq2_rd_ptr[ADDR_SIZE : ADDR_SIZE-1], wq2_rd_ptr[ADDR_SIZE-2:0]});

always@(posedge wr_clk or negedge wr_rst_n) begin
    if(~wr_rst_n) begin
        wr_full <= 'b0;
    end else begin
        wr_full <= full_flag ;
    end
end

endmodule : Fifo_Full