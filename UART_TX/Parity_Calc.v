module Parity_Calc (
input         clk,
input         rst,
input  [7:0]  p_data,
input         Data_Valid,
input         par_typ,
input         busy,
output reg    par_bit
);

always @ (posedge clk or negedge rst)
 begin
  if (!rst)
   par_bit <= 1'b0;
  else if (Data_Valid && !busy)
   begin
    if(par_typ)
   par_bit <= ~(^p_data);
    else
   par_bit <= ^p_data;
    end 
end
endmodule

 
 
