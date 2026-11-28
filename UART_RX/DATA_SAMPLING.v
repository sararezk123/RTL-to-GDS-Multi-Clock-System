module DATA_SAMPLING (
    input               clk,
    input               rst,
    input    [5:0]      prescale,
    input               rx_in,
    input               dat_samp_en,
    input    [5:0]      edge_cnt,
    output reg          sampled_bit
);
reg     sample_1;
reg     sample_2;

 always @(posedge clk or negedge rst) begin
    if(!rst) begin
        sample_1 <= 1'b0;
        sample_2 <= 1'b0;
        sampled_bit <= 1'b0;
    end
    else if (dat_samp_en) begin
        if(edge_cnt == (prescale/2) -2'b10) begin
            sample_1 <= rx_in;
        end
        else if(edge_cnt == (prescale/2)-1'b1) begin
            sample_2 <= rx_in;
        end
        else if(edge_cnt == (prescale/2)) begin
            sampled_bit <= (sample_1 & sample_2) | (sample_1 & rx_in) | (sample_2 & rx_in);
        end
 end
  end 
  endmodule

