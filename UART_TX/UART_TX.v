module UART_TX #(parameter TX_IN_WIDTH = 8)
(
input                     CLK,
input                     RST,
input                     PAR_EN,
input                     PAR_TYP,
input  [TX_IN_WIDTH-1:0]  P_DATA,
input                     DATA_VALID,
output                    TX_OUT,
output                    Busy
);

wire         PAR_bit;
wire [1:0]   MUX_sel;
wire         SER_en;
wire         SER_done;
wire         SER_data;



Serializer SER_block (
.CLK(CLK),
.RST(RST),
.busy(Busy),
.data_valid(DATA_VALID),
.p_data(P_DATA),
.ser_data(SER_data),
.ser_en(SER_en),
.ser_done(SER_done)
);


FSM_TX FSM_block (
.CLK(CLK),
.RST(RST),
.Data_Valid(DATA_VALID),
.par_en(PAR_EN),
.ser_en(SER_en),
.ser_done(SER_done),
.mux_sel(MUX_sel),
.busy(Busy)
);


Parity_Calc parity_calc_block (
.clk(CLK),
.rst(RST),
.busy(Busy),
.p_data(P_DATA),
.Data_Valid(DATA_VALID),
.par_typ(PAR_TYP),
.par_bit(PAR_bit)
);


MUX MUX_block (
.mux_sel(MUX_sel),
.ser_data(SER_data),
.par_bit(PAR_bit),
.tx_out(TX_OUT)
);

endmodule