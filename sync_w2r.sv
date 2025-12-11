// To synchronize the write Pointer in the Read clock domain

module sync_w2r #(parameter PTR_WIDTH)
(
    input   logic                    rclk,    // Clock
    input   logic                    rrst_n,  // Asynchronous reset active low
    input   logic   [PTR_WIDTH : 0]  wptr,
    output  logic   [PTR_WIDTH : 0]  rq2_wptr
);
reg [PTR_WIDTH : 0] rq1_wptr;

always_ff @(posedge rclk or negedge rrst_n) begin
    if(~rrst_n) begin
        rq1_wptr <= 'b0;
        rq2_wptr <= 'b0;
    end else begin
        {rq2_wptr, rq1_wptr} <= {rq1_wptr, wptr};
    end
end
endmodule : sync_w2r