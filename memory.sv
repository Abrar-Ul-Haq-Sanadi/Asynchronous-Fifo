// Memory of 8 bits wide and Depth=8 (Parameterized from DUT)
module memory #(parameter DATA_SIZE,          //Data width of the Memory
                parameter ADDR_SIZE          // Number of Address bits
            )
(
    input   logic                   wr_clk,    // write Clock
    input   logic                   wr_en,
    input   logic                   full,
    input   logic [DATA_SIZE-1:0]   wdata,
    input   logic [ADDR_SIZE-1:0]   waddr, raddr,
    output  logic [DATA_SIZE-1:0]   rdata
);
localparam DEPTH = 1 << ADDR_SIZE;
reg [DATA_SIZE-1:0] mem [0:DEPTH-1];

//Write Into Memory
always_ff @(posedge wr_clk) begin 
    if(wr_en & !full) begin
        mem[waddr[ADDR_SIZE-1:0]] <= wdata;
    end
end
//Read From Memory
assign rdata = mem[raddr];
endmodule : memory