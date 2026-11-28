module FIFO_WR(
    input             w_clk,
    input             w_rst,
    input             w_inc,
    input       [3:0] wq2_rptr,
    output reg  [2:0] w_addr,
    output reg  [3:0] w_ptr,
    output reg        full
);

wire        w_clk_en;
wire [3:0]  w_ptr_next;
wire [3:0]  gray_wr_ptr;
wire        full_next;

reg  [3:0] w_bin_ptr;

assign w_clk_en    = w_inc && !full;              
assign w_ptr_next  = w_bin_ptr + w_clk_en;
assign gray_wr_ptr = w_ptr_next ^ (w_ptr_next >> 1);

assign full_next =
       (gray_wr_ptr[1:0] == wq2_rptr[1:0]) &&
       (gray_wr_ptr[3]   != wq2_rptr[3])   &&
       (gray_wr_ptr[2]   != wq2_rptr[2]);

always @ (posedge w_clk or negedge w_rst) begin
    if (!w_rst) begin
        w_bin_ptr <= 'd0;
        w_ptr     <= 'd0;
        full      <= 1'b0;
    end
    else begin
        w_bin_ptr <= w_ptr_next;
        w_ptr     <= gray_wr_ptr;
        full      <= full_next;
    end
end

always @(*) begin
    w_addr = w_bin_ptr[2:0];
end

endmodule
