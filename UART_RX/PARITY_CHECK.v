module PARITY_CHECK (
    input               clk,
    input               rst,
    input       [7:0]   p_data,
    input               par_chk_en,
    input               par_typ,
    input               sampled_bit,
    output reg          parity_err
);

always @(posedge clk or negedge rst) begin
    if(!rst) begin
        parity_err <= 1'b0;
    end
    else if(par_chk_en) begin
        if(par_typ) begin
         parity_err <= ((~(^p_data)) ^ sampled_bit);   
        end
        else begin 
            parity_err <= ((^p_data) ^ sampled_bit); 
        end
    end
end

endmodule