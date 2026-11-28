module DESERIALIZER (
    input               clk,
    input               rst,
    input               deser_en,
    input               sampled_bit,
    output reg [7:0]    p_data
);

always @(posedge clk or negedge rst) begin
    if(!rst) begin
        p_data <= 8'b0;
    end
    else if(deser_en) begin
        p_data <= {sampled_bit, p_data[7:1]};
    end
end

endmodule

