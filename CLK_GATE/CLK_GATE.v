module CLK_GATE (

input        CLK,
input        CLK_EN,
output       GATED_CLK
);

reg latch_out;

// Level-sensitive latch
// The enable signal is sampled only while CLK is LOW
always @(CLK or CLK_EN)
begin

    // When the clock is LOW, update the latch
    // with the value of CLK_EN
    if (!CLK)
        latch_out = CLK_EN;

end
// Generate the gated clock
// Clock is allowed to pass only when latch_out is HIGH
assign GATED_CLK = CLK & latch_out;

endmodule