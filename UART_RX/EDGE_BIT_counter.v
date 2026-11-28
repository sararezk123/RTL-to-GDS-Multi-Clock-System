module EDGE_BIT_counter (
    input         clk,
    input         rst,
    input         enable,
    input  [5:0]  prescale,
    input              par_en,
    output reg  [5:0]  edge_cnt,
    output reg  [3:0]  bit_cnt
);

always @(posedge clk or negedge rst) begin
    if(!rst) begin
        edge_cnt <= 6'd0;
        bit_cnt <= 4'd0;
    end
    else if(enable) begin
        if(edge_cnt == prescale - 1'b1) begin
            edge_cnt <= 6'd0;
            if(!par_en && bit_cnt == 6'd9)
            bit_cnt <= 4'd0;
            else if(par_en && bit_cnt == 6'd10)
            bit_cnt <= 4'd0;
            else
            bit_cnt <= bit_cnt + 1'b1;
        end
        else begin
            edge_cnt <= edge_cnt + 1'b1;
        end
    end
    else begin
        edge_cnt <= 1'b0;
        bit_cnt <= 1'b0;
    end
end

endmodule