module UART_RX #(parameter RX_OUT_WIDTH = 8, PRESCALE_WIDTH = 6) (
    input                        CLK,
    input                        RST,
    input                        PAR_TYP,
    input                        PAR_EN,
    input  [PRESCALE_WIDTH-1:0]  PRESCALE,
    input                        RX_IN,
    output [RX_OUT_WIDTH-1:0]    P_DATA,
    output                       DATA_VALID,
    output                       PARITY_ERR,
    output                       STOP_ERR
);

wire         DAT_SAMP_EN;
wire  [PRESCALE_WIDTH-1:0]  EDGE_CNT;
wire  [3:0]  BIT_CNT;
wire         ENABLE;
wire         PAR_CHK_EN;
wire         STRT_CHK_EN;
wire         STRT_GLITCH;
wire         STP_CHK_EN;
wire         DESER_EN;
wire         SAMPLED_BIT;


FSM FSM_U0 (
.clk(CLK),
.rst(RST),
.rx_in(RX_IN),
.prescale(PRESCALE),
.edge_cnt(EDGE_CNT),
.par_en(PAR_EN),
.bit_cnt(BIT_CNT),
.par_chk_en(PAR_CHK_EN),
.strt_chk_en(STRT_CHK_EN),
.stp_chk_en(STP_CHK_EN),
.deser_en(DESER_EN),
.dat_samp_en(DAT_SAMP_EN),
.enable(ENABLE),
.parity_err(PARITY_ERR),
.strt_glitch(STRT_GLITCH),
.stop_err(STOP_ERR),
.data_valid(DATA_VALID)
);


DATA_SAMPLING DATA_SAMPLING_U0 (
.clk(CLK),
.rst(RST),
.prescale(PRESCALE),
.rx_in(RX_IN),
.dat_samp_en(DAT_SAMP_EN),
.sampled_bit(SAMPLED_BIT),
.edge_cnt(EDGE_CNT)
);

EDGE_BIT_counter EDGE_BIT_counter_U0 (
.clk(CLK),
.rst(RST),
.enable(ENABLE),
.par_en(PAR_EN),
.prescale(PRESCALE),
.edge_cnt(EDGE_CNT),
.bit_cnt(BIT_CNT)
);

DESERIALIZER DESERIALIZER_U0 (
.clk(CLK),
.rst(RST),
.deser_en(DESER_EN),
.sampled_bit(SAMPLED_BIT),
.p_data(P_DATA)
);

PARITY_CHECK PARITY_CHECK_U0 (
.clk(CLK),
.rst(RST),
.p_data(P_DATA),
.par_chk_en(PAR_CHK_EN),
.par_typ(PAR_TYP),
.parity_err(PARITY_ERR),
.sampled_bit(SAMPLED_BIT)
);

STRT_CHECK STRT_CHECK_U0 (
.clk(CLK),
.rst(RST),
.strt_chk_en(STRT_CHK_EN),
.strt_glitch(STRT_GLITCH),
.sampled_bit(SAMPLED_BIT)
);

STOP_CHECK STOP_CHECK_U0 (
.clk(CLK),
.rst(RST),
.stp_chk_en(STP_CHK_EN),
.stop_err(STOP_ERR),
.sampled_bit(SAMPLED_BIT)
);

endmodule


