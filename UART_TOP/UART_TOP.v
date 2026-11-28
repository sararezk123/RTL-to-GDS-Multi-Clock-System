module UART_TOP #(parameter PRESCALE_WIDTH = 6 , DATA_WIDTH = 8)
(
input                      TX_CLK,
input                      RX_CLK,
input                      RST,
input                      PAR_TYP,
input                      PAR_EN,
input [PRESCALE_WIDTH-1:0] PRESCALE,    
input [DATA_WIDTH-1:0]     TX_IN_P,
input                      RX_IN_S,
input                      TX_IN_V,
output                     TX_OUT_S,
output                     TX_OUT_V,
output [DATA_WIDTH-1:0]    RX_OUT_P,
output                     RX_OUT_V,
output                     PARITY_ERR,
output                     STOP_ERR   
);

UART_TX #(.TX_IN_WIDTH(DATA_WIDTH)) UART_TX_block (
.CLK(TX_CLK),
.RST(RST),
.PAR_TYP(PAR_TYP),
.PAR_EN(PAR_EN),
.P_DATA(TX_IN_P),
.DATA_VALID(TX_IN_V),
.TX_OUT(TX_OUT_S),
.Busy(TX_OUT_V)
);

UART_RX #(.RX_OUT_WIDTH(DATA_WIDTH), .PRESCALE_WIDTH(PRESCALE_WIDTH)) UART_RX_block (
.CLK(RX_CLK),
.RST(RST),
.PRESCALE(PRESCALE),
.PAR_TYP(PAR_TYP),
.PAR_EN(PAR_EN),
.RX_IN(RX_IN_S),
.P_DATA(RX_OUT_P),
.DATA_VALID(RX_OUT_V),
.PARITY_ERR(PARITY_ERR),
.STOP_ERR(STOP_ERR)
);

endmodule