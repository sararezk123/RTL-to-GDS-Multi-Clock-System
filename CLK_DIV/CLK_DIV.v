module CLK_DIV # (parameter DIV_WIDTH = 8)
(
input                   i_ref_clk,
input                   i_rst_n,
input                   i_clk_en,
input [DIV_WIDTH-1:0]   i_div_ratio,
output wire             o_div_clk
);

wire  [DIV_WIDTH-1:0]   half_p;
wire  [DIV_WIDTH-1:0]   half;
reg                     flag;
reg   [DIV_WIDTH-1:0]   counter;
reg                     div_clk;

assign half = (i_div_ratio >>1) ;
assign half_p = half + 1'b1;

always @(posedge i_ref_clk or negedge i_rst_n )
 begin
  if(!i_rst_n) begin
    div_clk <= 1'b0;
    counter <= {DIV_WIDTH{1'b0}};
    flag <= 1'b0;
  end
   else if(i_clk_en) begin
        // For division ratios 0 or 1,
        // the output should follow the reference clock directly
     if ( i_div_ratio == 'd0 || i_div_ratio == 'd1)
  begin
    counter <= {DIV_WIDTH{1'b0}};
    flag <= 1'b0;
  end
       // Even division ratio:
      // Toggle the divided clock after reaching half of the ratio
  else if(counter == half && (i_div_ratio[0] ==0) ) begin

     // Counter is set to 1 instead of 0 to ensure the correct number
    // of clock cycles in each half-period

    // For example, for division ratio = 4, setting it to 0 would
   // make the output remain HIGH for 3 clock cycles instead of 2
    counter <= 'd1;
    div_clk <= ~div_clk;
    flag <= 1'b0;
   end
      // Odd division ratio:
      // Alternate between half and half+1 clock cycles
      // to achieve the required average division ratio
  else if(((counter == half  && flag) || (counter == half_p && !flag)) && (i_div_ratio[0] ==1)) begin
   counter <= 'd1;
   flag <= ~flag;
   div_clk <= ~div_clk;
  end
  else
   counter <= counter + 1'b1;
   end
 end

assign o_div_clk = ( i_div_ratio == 'd0 || i_div_ratio == 'd1) ? i_ref_clk : div_clk;

endmodule


