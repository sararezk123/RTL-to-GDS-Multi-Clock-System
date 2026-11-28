module SYSTEM_TOP # (parameter DATA_WIDTH = 8)
(
input              REF_CLK,
input              UART_CLK,
input              RST,
input              RX_IN,
output             TX_OUT,
output             PAR_ERR,
output             STOP_ERR
);

wire                SYNC_UART_RST;
wire                SYNC_SYS_RST;


wire                UART_TX_CLK;
wire                UART_RX_CLK;

wire                   CLK_DIV_EN;

wire [DATA_WIDTH-1:0]  DIV_RATIO_TX;
wire [DATA_WIDTH-1:0]  DIV_RATIO_RX;

wire [DATA_WIDTH-1:0]  RX_P_DATA;
wire [DATA_WIDTH-1:0]  SYNC_RX_P_DATA;
wire                   RX_D_Vld;
wire                   SYNC_RX_D_Vld;
wire                   TX_OUT_busy;


wire [DATA_WIDTH-1:0]  WR_DATA_FIFO;
wire                   WR_INC_FIFO;
wire [DATA_WIDTH-1:0]  RD_DATA_FIFO;
wire                   UART_TX_R_INC;
wire                   FIFO_FULL;

wire                   UART_TX_V;
wire [DATA_WIDTH-1:0]  UART_Config;

wire [DATA_WIDTH-1:0]    WR_DATA_RF_SYS_CTRL; 
wire [DATA_WIDTH-1:0]    RD_DATA_RF_SYS_CTRL;
wire                     RD_DATA_V_RF_SYS_CTRL;
wire [3:0]               ADDR_RF_SYS_CTRL;
wire                     WR_EN_RF_SYS_CTRL;
wire                     RD_EN_RF_SYS_CTRL;

wire [DATA_WIDTH-1:0]    OPERAND_A;
wire [DATA_WIDTH-1:0]    OPERAND_B;
wire [2*DATA_WIDTH -1:0] ALU_OUT;
wire                     ALU_OUT_Vld;
wire                     ALU_CLK;
wire [3:0]               ALU_FUN;
wire                     ALU_EN;

wire                     GATE_EN;





/////////////////////////////////////////////////////////////
///////////////RST_SYNC FOR UART////////////////////////////
///////////////////////////////////////////////////////////

RST_SYNC #(.NUM_STAGES(2)) UART_RST_SYNC (
.CLK(UART_CLK),
.RST(RST),
.SYNC_RST(SYNC_UART_RST)
);

/////////////////////////////////////////////////////////////
////////////////RST_SYNC FOR SYSTEM//////////////////////////
////////////////////////////////////////////////////////////

RST_SYNC #(.NUM_STAGES(2)) SYS_RST_SYNC (
.CLK(REF_CLK),
.RST(RST),
.SYNC_RST(SYNC_SYS_RST)
);

////////////////////////////////////////////////////////////////
/////////////CLK_DIVIDER FOR UART_ TX//////////////////////////
//////////////////////////////////////////////////////////////

CLK_DIV #(.DIV_WIDTH(8)) UART_TX_CLK_DIV (
.i_ref_clk(UART_CLK),
.i_rst_n(SYNC_UART_RST),
.i_clk_en(CLK_DIV_EN),
.i_div_ratio(DIV_RATIO_TX),
.o_div_clk(UART_TX_CLK)
);

////////////////////////////////////////////////////////////////
/////////////CLK_DIVIDER FOR UART_ RX//////////////////////////
//////////////////////////////////////////////////////////////

CLK_DIV #(.DIV_WIDTH(8)) UART_RX_CLK_DIV (
.i_ref_clk(UART_CLK),
.i_rst_n(SYNC_UART_RST),
.i_clk_en(CLK_DIV_EN),
.i_div_ratio(DIV_RATIO_RX),
.o_div_clk(UART_RX_CLK)
);

/////////////////////////////////////////////////////////////
///////////////DATA_SYNCHRONIZER////////////////////////////
///////////////////////////////////////////////////////////

DATA_SYNC #(.BUS_WIDTH(8)) UART_RX_DATA_SYNC (
.CLK(REF_CLK),
.RST(SYNC_SYS_RST),
.Unsync_bus(RX_P_DATA),
.Bus_enable(RX_D_Vld),
.Sync_bus(SYNC_RX_P_DATA),
.Enable_pulse(SYNC_RX_D_Vld)
);

///////////////////////////////////////////////////////////////
//////////////////////ASYNC_FIFO//////////////////////////////
/////////////////////////////////////////////////////////////

Async_FIFO #(.DATA_BUS(8)) U_ASYNC_FIFO (
.W_CLK(REF_CLK),
.W_RST(SYNC_SYS_RST),
.W_INC(WR_INC_FIFO),
.R_CLK(UART_TX_CLK),
.R_RST(SYNC_UART_RST),
.R_INC(UART_TX_R_INC),
.WR_DATA(WR_DATA_FIFO),
.FULL(FIFO_FULL),
.RD_DATA(RD_DATA_FIFO),
.EMPTY(UART_TX_V)
);

///////////////////////////////////////////////////////////////
//////////////////////PULSE_GENERATOR/////////////////////////
/////////////////////////////////////////////////////////////

PULSE_GEN U_PULSE_GEN (
.CLK(UART_TX_CLK),
.RST(SYNC_UART_RST),
.LVL_SIG(TX_OUT_busy),
.PULSE_SIG(UART_TX_R_INC)
);

///////////////////////////////////////////////////////////////
//////////////////////UART////////////////////////////////////
/////////////////////////////////////////////////////////////

UART_TOP #(.DATA_WIDTH(8), .PRESCALE_WIDTH(6)) U_UART_TOP (
.TX_CLK(UART_TX_CLK),
.RX_CLK(UART_RX_CLK),
.RST(SYNC_UART_RST),
.PAR_TYP(UART_Config[1]),
.PAR_EN(UART_Config[0]),
.PRESCALE(UART_Config[7:2]),
.TX_IN_P(RD_DATA_FIFO),
.RX_IN_S(RX_IN),
.TX_IN_V(!UART_TX_V),
.TX_OUT_S(TX_OUT),
.TX_OUT_V(TX_OUT_busy),
.RX_OUT_P(RX_P_DATA),
.RX_OUT_V(RX_D_Vld),
.PARITY_ERR(PAR_ERR),
.STOP_ERR(STOP_ERR)
);

///////////////////////////////////////////////////////////////
//////////////////////REG_File////////////////////////////////
/////////////////////////////////////////////////////////////

REG_File #(.WIDTH(8), .DEPTH(8), .ADDR(4)) U_REG_File (
.CLK(REF_CLK),
.RST(SYNC_SYS_RST),
.WrData(WR_DATA_RF_SYS_CTRL),
.Address(ADDR_RF_SYS_CTRL),
.WrEn(WR_EN_RF_SYS_CTRL),
.RdEn(RD_EN_RF_SYS_CTRL),
.RdData(RD_DATA_RF_SYS_CTRL),
.REG0(OPERAND_A),
.REG1(OPERAND_B),
.REG2(UART_Config),
.REG3(DIV_RATIO_TX),
.RdData_Valid(RD_DATA_V_RF_SYS_CTRL)
);

///////////////////////////////////////////////////////////////
//////////////////////SYS_Control/////////////////////////////
/////////////////////////////////////////////////////////////

SYS_CTRL #(.BUS_WIDTH(8), .ADDR_WIDTH(4), .ALU_WIDTH(16)) U_SYS_CTRL (
.CLK(REF_CLK),
.RST(SYNC_SYS_RST),
.RX_P_DATA(SYNC_RX_P_DATA),
.RX_D_Vld(SYNC_RX_D_Vld),
.Rd_D_REG_file(RD_DATA_RF_SYS_CTRL),
.Rd_D_Vld_REG_file(RD_DATA_V_RF_SYS_CTRL),
.ALU_OUT(ALU_OUT),
.ALU_OUT_Vld(ALU_OUT_Vld),
.FIFO_FULL(FIFO_FULL),
.ALU_FUN(ALU_FUN),
.ALU_EN(ALU_EN),
.CLK_DIV_EN(CLK_DIV_EN),
.GATE_EN(GATE_EN),
.Address_REG_file(ADDR_RF_SYS_CTRL),
.WrEn_REG_file(WR_EN_RF_SYS_CTRL),
.RdEn_REG_file(RD_EN_RF_SYS_CTRL),
.Wr_D_REG_file(WR_DATA_RF_SYS_CTRL),
.TX_P_DATA(WR_DATA_FIFO),
.wr_inc(WR_INC_FIFO)
);

///////////////////////////////////////////////////////////////
//////////////////////ALU/////////////////////////////////////
/////////////////////////////////////////////////////////////

ALU #(.ALU_FUN_WIDTH(4), .ALU_OUT_WIDTH(16), .ALU_IN_WIDTH(8)) U_ALU (
.CLK(ALU_CLK),
.RST(SYNC_SYS_RST),
.ALU_EN(ALU_EN),
.A(OPERAND_A),
.B(OPERAND_B),
.ALU_FUN(ALU_FUN),
.ALU_OUT(ALU_OUT),
.OUT_VALID(ALU_OUT_Vld)
);

///////////////////////////////////////////////////////////////
//////////////////////CLK_GATE////////////////////////////////
/////////////////////////////////////////////////////////////

CLK_GATE U_CLK_GATE (
.CLK(REF_CLK),
.CLK_EN(GATE_EN),
.GATED_CLK(ALU_CLK)
);

///////////////////////////////////////////////////////////////
//////////////////////MUX_CLKDIV//////////////////////////////
/////////////////////////////////////////////////////////////

MUX_CLKDIV U_MUX_CLKDIV (
.in_prescale(UART_Config[7:2]),
.OUT_DIV(DIV_RATIO_RX)
);


endmodule




























