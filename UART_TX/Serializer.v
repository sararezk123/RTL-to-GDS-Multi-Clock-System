module Serializer (
    input         RST,
    input         CLK,
    input  [7:0]  p_data,
    input         ser_en,
    input         data_valid,
    input         busy,
    output reg    ser_done,
    output reg    ser_data
);

reg [7:0] loaded_data;
reg [2:0] Counter;

// next-state signals
reg [2:0] Counter_nxt;
reg       ser_done_nxt;
reg       ser_data_nxt;


always @(*) begin
    // defaults
    Counter_nxt  = 3'd0;
    ser_done_nxt = 1'b0;
    ser_data_nxt = 1'b1;

    if (ser_en) begin
        ser_data_nxt = loaded_data[Counter];
        if (Counter == 3'd7) begin
            Counter_nxt  = 3'd0;
            ser_done_nxt = 1'b1;
        end
        else begin
            Counter_nxt  = Counter + 1'b1;
            ser_done_nxt = 1'b0;
        end
    end
end


always @(posedge CLK or negedge RST) begin
    if (!RST) begin
        ser_data    <= 1'b1;
        ser_done    <= 1'b0;
        Counter     <= 3'd0;
        loaded_data <= 8'd0;
    end
    else begin
        ser_data <= ser_data_nxt;
        ser_done <= ser_done_nxt;
        Counter  <= Counter_nxt;

        if (data_valid && !busy)
            loaded_data <= p_data;
    end
end

endmodule


