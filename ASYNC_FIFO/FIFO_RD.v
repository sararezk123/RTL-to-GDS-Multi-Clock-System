module FIFO_RD(
    input            r_clk,
    input            r_rst,
    input            r_inc,
    input      [3:0] rq2_wptr,
    output reg [2:0] r_addr,
    output reg [3:0] r_ptr,
    output           empty
);

wire [3:0]  gray_rd_ptr;

reg  [3:0] r_bin_ptr;

assign gray_rd_ptr = r_bin_ptr ^ (r_bin_ptr >> 1);

assign empty = (gray_rd_ptr == rq2_wptr);

always @ (posedge r_clk or negedge r_rst)
 begin
    if(!r_rst) begin 
      r_bin_ptr <= 'd0;
    end
    else if(r_inc && !empty) begin
     r_bin_ptr <= r_bin_ptr+ 1'b1;
    end
 end

  always @ (posedge r_clk or negedge r_rst)
 begin
    if(!r_rst) begin 
      r_ptr <= 'd0;
    end
    else if(r_inc && !empty) begin
     r_ptr <= gray_rd_ptr;
    end
 end

 always @(*)
begin
    r_addr = r_bin_ptr[2:0];
end

endmodule
