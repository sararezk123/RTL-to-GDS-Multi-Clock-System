module DF_sync(
    input             clk,
    input             rst,
    input      [3:0]  ptr_in,
    output reg [3:0]  ptr_out

);

reg [3:0] sync_ff;

always @(posedge clk or negedge rst)
begin
    if(!rst)
    begin
        sync_ff <= 4'd0;
        ptr_out <= 4'd0;
    end
    else
    begin
        sync_ff <= ptr_in;
        ptr_out <= sync_ff;
    end
end

endmodule
