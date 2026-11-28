module FIFO_MEM #( parameter DATA_WIDTH =8, parameter FIFO_DEPTH =8)
(
    input                        w_clk,
    input                        w_rst,
    input                        w_clk_en,
    input      [DATA_WIDTH-1:0]  wr_data,
    input      [2:0]             w_addr,
    input      [2:0]             r_addr,
    output  [DATA_WIDTH-1:0]     rd_data
    
);

reg [DATA_WIDTH-1:0] memory [FIFO_DEPTH-1:0];
integer i;
   
always @(posedge w_clk or negedge w_rst)
 begin
  if(!w_rst) begin
    for(i=0; i<FIFO_DEPTH; i=i+1) 
     memory[i] <= {DATA_WIDTH{1'b0}};
  end
    else if(w_clk_en)
    memory[w_addr] <= wr_data;
 end


assign rd_data = memory[r_addr];

endmodule