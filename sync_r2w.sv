// To synchronize the Read Pointer in the Write clock domain

module sync_r2w #(parameter PTR_WIDTH)
(
    input   logic                   wclk,    // Clock
    input   logic                   wrst_n,  // Asynchronous reset active low
    input   logic [PTR_WIDTH : 0]   rptr,
    output  logic [PTR_WIDTH : 0]   wq2_rptr
);
reg [PTR_WIDTH : 0] wq1_rptr ;

always_ff @(posedge wclk or negedge wrst_n) begin 
    if(~wrst_n) begin
       wq1_rptr <= 'b0;
       wq2_rptr <= 'b0;
    end else begin
       {wq2_rptr, wq1_rptr}  <= {wq1_rptr, rptr} ;
    end
end

endmodule : sync_r2w