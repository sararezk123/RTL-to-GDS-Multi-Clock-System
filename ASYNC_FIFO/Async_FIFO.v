module Async_FIFO # (parameter DATA_BUS =8)
(
    input                       W_CLK,
    input                       W_RST,
    input                       W_INC,
    input                       R_CLK,
    input                       R_RST,
    input                       R_INC,
    input   [DATA_BUS-1:0]      WR_DATA,
    output                      FULL,
    output  [DATA_BUS-1:0]      RD_DATA,
    output                      EMPTY
);

wire        w_CLK_en;
wire [2:0]  W_ADDR;
wire [2:0]  R_ADDR;
wire [3:0]  r_ptr;
wire [3:0]  rq2_wptr;
wire [3:0]  wq2_rptr;
wire [3:0]  w_ptr;

assign w_CLK_en = W_INC && !FULL;

FIFO_MEM U0 (
.w_clk(W_CLK),
.w_clk_en(w_CLK_en),
.w_rst(W_RST),
.wr_data(WR_DATA),
.rd_data(RD_DATA),
.r_addr(R_ADDR),
.w_addr(W_ADDR)
);

DF_sync sync_r2w(
.clk(W_CLK),
.rst(W_RST),
.ptr_in(r_ptr),
.ptr_out(wq2_rptr)
);

DF_sync sync_w2r(
.clk(R_CLK),
.rst(R_RST),
.ptr_in(w_ptr),
.ptr_out(rq2_wptr)
);

FIFO_WR U1(
.w_clk(W_CLK),
.w_rst(W_RST),
.w_inc(W_INC),
.wq2_rptr(wq2_rptr),
.w_addr(W_ADDR),
.w_ptr(w_ptr),
.full(FULL)
);

FIFO_RD U2(
.r_clk(R_CLK),
.r_rst(R_RST),
.r_inc(R_INC),
.rq2_wptr(rq2_wptr),
.r_addr(R_ADDR),
.r_ptr(r_ptr),
.empty(EMPTY)
);

endmodule

