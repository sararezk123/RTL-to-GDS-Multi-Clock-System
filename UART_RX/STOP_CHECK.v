module STOP_CHECK (
    input               clk,
    input               rst,
    input               stp_chk_en,
    input               sampled_bit,
    output reg          stop_err
);

always @(posedge clk or negedge rst) begin
    if(!rst) begin
        stop_err <= 1'b0;
    end
    else if(stp_chk_en) begin
        stop_err <= ~sampled_bit;
    end
end

endmodule