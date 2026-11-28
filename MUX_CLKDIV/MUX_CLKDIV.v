module MUX_CLKDIV (
input      [5:0]  in_prescale,
output reg [7:0]  OUT_DIV
);

always @(*) begin
    case(in_prescale)
     6'b100000:
      OUT_DIV = 'd1;
    6'b010000 :
      OUT_DIV = 'd2;
    6'b001000 :
      OUT_DIV = 'd4;
    default :
      OUT_DIV = 'd1;
    endcase
    
end

endmodule
