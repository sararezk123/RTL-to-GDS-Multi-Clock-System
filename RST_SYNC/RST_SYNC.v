module RST_SYNC #( parameter NUM_STAGES = 2)
(
    input      CLK,
    input      RST,
    output     SYNC_RST

);
reg [NUM_STAGES-1:0] SYNC_FF;

integer i;
// Reset synchronization logic
// The reset is asynchronously asserted and synchronously de-asserted
always @(posedge CLK or negedge RST)
begin

    // When RST is LOW, immediately clear all flip-flops
    if(!RST)
    begin
        SYNC_FF <= 'd0;
    end
    else
    begin
        // The first flip-flop is set to 1 after reset is released
        SYNC_FF[0] <= 1'b1;

        // Pass the value through the remaining flip-flops
        // to synchronize the reset release with CLK
        for (i = 1; i < NUM_STAGES; i = i + 1)
        begin
            SYNC_FF[i] <= SYNC_FF[i-1];
        end
    end

end

// The last flip-flop provides the synchronized reset output
assign SYNC_RST = SYNC_FF[NUM_STAGES-1];

endmodule


