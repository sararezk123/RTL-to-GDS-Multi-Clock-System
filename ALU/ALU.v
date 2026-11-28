module ALU #(
    parameter ALU_FUN_WIDTH = 4,
    parameter ALU_OUT_WIDTH = 16,
    parameter ALU_IN_WIDTH  = 8
)
(
    input                              CLK,
    input                              RST,
    input                              ALU_EN,
    input      [ALU_IN_WIDTH-1:0]      A, B,
    input      [ALU_FUN_WIDTH-1:0]     ALU_FUN,
    output reg [ALU_OUT_WIDTH-1:0]     ALU_OUT,
    output reg                         OUT_VALID
);

// Sequential ALU logic
// The result and OUT_VALID are updated on the rising edge of CLK
always @(posedge CLK or negedge RST)
begin
    // Reset the ALU output and valid signal
    if(!RST)
    begin
        ALU_OUT   <= 'b0;
        OUT_VALID <= 1'b0;
    end

    // Perform the selected operation when ALU_EN is asserted
    else if(ALU_EN)
    begin

        case(ALU_FUN)

            // Addition: A + B
            4'b0000:
            begin
                ALU_OUT   <= A + B;
                OUT_VALID <= 1'b1;
            end


            // Subtraction: A - B
            4'b0001:
            begin
                ALU_OUT   <= A - B;
                OUT_VALID <= 1'b1;
            end


            // Multiplication: A * B
            4'b0010:
            begin
                ALU_OUT   <= A * B;
                OUT_VALID <= 1'b1;
            end


            // Division: A / B
            4'b0011:
            begin
                ALU_OUT   <= A / B;
                OUT_VALID <= 1'b1;
            end


            // Bitwise AND
            4'b0100:
            begin
                ALU_OUT   <= A & B;
                OUT_VALID <= 1'b1;
            end


            // Bitwise OR
            4'b0101:
            begin
                ALU_OUT   <= A | B;
                OUT_VALID <= 1'b1;
            end


            // Bitwise NAND
            4'b0110:
            begin
                ALU_OUT   <= ~(A & B);
                OUT_VALID <= 1'b1;
            end


            // Bitwise NOR
            4'b0111:
            begin
                ALU_OUT   <= ~(A | B);
                OUT_VALID <= 1'b1;
            end


            // Bitwise XOR
            4'b1000:
            begin
                ALU_OUT   <= A ^ B;
                OUT_VALID <= 1'b1;
            end


            // Bitwise XNOR
            4'b1001:
            begin
                ALU_OUT   <= ~(A ^ B);
                OUT_VALID <= 1'b1;
            end


            // Equality comparison
            // Returns 1 when A is equal to B, otherwise returns 0
            4'b1010:
            begin
                if(A == B)
                    ALU_OUT <= 'd1;
                else
                    ALU_OUT <= 'd0;

                OUT_VALID <= 1'b1;
            end


            // Greater-than comparison
            // Returns 2 when A is greater than B, otherwise returns 0
            4'b1011:
            begin
                if(A > B)
                    ALU_OUT <= 'd2;
                else
                    ALU_OUT <= 'd0;

                OUT_VALID <= 1'b1;
            end


            // Less-than comparison
            // Returns 3 when A is less than B, otherwise returns 0
            4'b1100:
            begin
                if(A < B)
                    ALU_OUT <= 'd3;
                else
                    ALU_OUT <= 'd0;

                OUT_VALID <= 1'b1;
            end


            // Shift A right by one bit
            4'b1101:
            begin
                ALU_OUT   <= A >> 1;
                OUT_VALID <= 1'b1;
            end


            // Shift A left by one bit
            4'b1110:
            begin
                ALU_OUT   <= A << 1;
                OUT_VALID <= 1'b1;
            end
            
            default:
            begin
                ALU_OUT   <= 'd0;
                OUT_VALID <= 1'b0;
            end

        endcase
    end

end

endmodule
