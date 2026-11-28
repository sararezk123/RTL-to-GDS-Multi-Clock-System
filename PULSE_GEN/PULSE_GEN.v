module PULSE_GEN (

input         CLK,
input         RST,
input         LVL_SIG,
output        PULSE_SIG
);

reg       first_ff;
reg       second_ff;

// Two flip-flops used to detect the rising edge of LVL_SIG
always @(posedge CLK or negedge RST)
begin
    // Reset both flip-flops
    if (!RST)
    begin
        first_ff  <= 1'b0;
        second_ff <= 1'b0;
    end
    else
    begin
        // First flip-flop samples the input level
        first_ff <= LVL_SIG;

        // Second flip-flop stores the previous value of first_ff
        second_ff <= first_ff;
    end
end
// Generate a one-clock-cycle pulse when LVL_SIG changes
// from LOW to HIGH
assign PULSE_SIG = first_ff & !second_ff;

endmodule

