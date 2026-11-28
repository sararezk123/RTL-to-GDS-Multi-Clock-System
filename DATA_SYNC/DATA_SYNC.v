module DATA_SYNC # (parameter BUS_WIDTH = 8)

(
input                         CLK,
input                         RST,
input [BUS_WIDTH-1:0]         Unsync_bus,
input                         Bus_enable,
output reg [BUS_WIDTH-1:0]    Sync_bus,
output reg                    Enable_pulse
);

// Number of flip-flop stages used to synchronize Bus_enable
parameter NUM_STAGES = 2;

wire                    Enable_pulse_c;
wire [BUS_WIDTH-1:0]    Sync_bus_c;

reg                     enable_flop;
reg [NUM_STAGES-1:0]    enable_flops;

integer i;


// Synchronize the Bus_enable signal using multiple flip-flop stages
always @ (posedge CLK or negedge RST) 
begin

    // Asynchronous reset
    if(!RST)
    begin
        enable_flops <= 'd0;
    end

    else
    begin

        // First synchronization stage samples Bus_enable
        enable_flops[0] <= Bus_enable;

        // Pass the signal through the remaining synchronization stages
        for (i = 1; i < NUM_STAGES; i = i + 1)
        begin
            enable_flops[i] <= enable_flops[i-1];
        end

    end

end


// Additional flip-flop used to detect the rising edge
// of the synchronized enable signal
always @ (posedge CLK or negedge RST) 
begin

    // Asynchronous reset
    if(!RST)
    begin
        enable_flop <= 1'b0;
    end

    else
    begin
        // Store the previous value of the synchronized enable
        enable_flop <= enable_flops[NUM_STAGES-1];
    end

end

// Generate a pulse when the synchronized enable
// changes from LOW to HIGH
assign Enable_pulse_c = !enable_flop &&
                         enable_flops[NUM_STAGES-1];

// Capture the input bus only when a new enable pulse occurs
// Otherwise, keep the previous synchronized bus value
assign Sync_bus_c = Enable_pulse_c ? Unsync_bus : Sync_bus;

// Register the synchronized bus and enable pulse
always @ (posedge CLK or negedge RST) 
begin

    // Asynchronous reset
    if(!RST)
    begin
        Enable_pulse <= 1'b0;
        Sync_bus <= 'd0;
    end

    else
    begin

        // Register the generated enable pulse
        Enable_pulse <= Enable_pulse_c;

        // Update the synchronized bus when new data is detected
        Sync_bus <= Sync_bus_c;
    end

end

endmodule