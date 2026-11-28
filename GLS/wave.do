onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -expand -group system_tb /SYSTEM_TOP_tb/REF_CLK_PERIOD
add wave -noupdate -expand -group system_tb /SYSTEM_TOP_tb/UART_CLK_PERIOD
add wave -noupdate -expand -group system_tb /SYSTEM_TOP_tb/REF_CLK_tb
add wave -noupdate -expand -group system_tb /SYSTEM_TOP_tb/UART_CLK_tb
add wave -noupdate -expand -group system_tb /SYSTEM_TOP_tb/RST_tb
add wave -noupdate -expand -group system_tb /SYSTEM_TOP_tb/RX_IN_tb
add wave -noupdate -expand -group system_tb /SYSTEM_TOP_tb/TX_OUT_tb
add wave -noupdate -expand -group system_tb /SYSTEM_TOP_tb/PAR_ERR_tb
add wave -noupdate -expand -group system_tb /SYSTEM_TOP_tb/STOP_ERR_tb
add wave -noupdate -expand -group UART /SYSTEM_TOP_tb/DUT/U_UART_TOP/PRESCALE_WIDTH
add wave -noupdate -expand -group UART /SYSTEM_TOP_tb/DUT/U_UART_TOP/DATA_WIDTH
add wave -noupdate -expand -group UART /SYSTEM_TOP_tb/DUT/U_UART_TOP/TX_CLK
add wave -noupdate -expand -group UART /SYSTEM_TOP_tb/DUT/U_UART_TOP/RX_CLK
add wave -noupdate -expand -group UART /SYSTEM_TOP_tb/DUT/U_UART_TOP/RST
add wave -noupdate -expand -group UART /SYSTEM_TOP_tb/DUT/U_UART_TOP/PAR_TYP
add wave -noupdate -expand -group UART /SYSTEM_TOP_tb/DUT/U_UART_TOP/PAR_EN
add wave -noupdate -expand -group UART -radix unsigned /SYSTEM_TOP_tb/DUT/U_UART_TOP/PRESCALE
add wave -noupdate -expand -group UART -radix hexadecimal /SYSTEM_TOP_tb/DUT/U_UART_TOP/TX_IN_P
add wave -noupdate -expand -group UART /SYSTEM_TOP_tb/DUT/U_UART_TOP/RX_IN_S
add wave -noupdate -expand -group UART /SYSTEM_TOP_tb/DUT/U_UART_TOP/TX_IN_V
add wave -noupdate -expand -group UART /SYSTEM_TOP_tb/DUT/U_UART_TOP/TX_OUT_S
add wave -noupdate -expand -group UART /SYSTEM_TOP_tb/DUT/U_UART_TOP/TX_OUT_V
add wave -noupdate -expand -group UART -color Magenta -radix hexadecimal /SYSTEM_TOP_tb/DUT/U_UART_TOP/RX_OUT_P
add wave -noupdate -expand -group UART -color Cyan /SYSTEM_TOP_tb/DUT/U_UART_TOP/RX_OUT_V
add wave -noupdate -expand -group UART /SYSTEM_TOP_tb/DUT/U_UART_TOP/PARITY_ERR
add wave -noupdate -expand -group UART /SYSTEM_TOP_tb/DUT/U_UART_TOP/STOP_ERR
add wave -noupdate -expand -group DATA_SYNC /SYSTEM_TOP_tb/DUT/UART_RX_DATA_SYNC/BUS_WIDTH
add wave -noupdate -expand -group DATA_SYNC /SYSTEM_TOP_tb/DUT/UART_RX_DATA_SYNC/NUM_STAGES
add wave -noupdate -expand -group DATA_SYNC /SYSTEM_TOP_tb/DUT/UART_RX_DATA_SYNC/CLK
add wave -noupdate -expand -group DATA_SYNC /SYSTEM_TOP_tb/DUT/UART_RX_DATA_SYNC/RST
add wave -noupdate -expand -group DATA_SYNC -color {Light Steel Blue} -radix hexadecimal /SYSTEM_TOP_tb/DUT/UART_RX_DATA_SYNC/Unsync_bus
add wave -noupdate -expand -group DATA_SYNC /SYSTEM_TOP_tb/DUT/UART_RX_DATA_SYNC/Bus_enable
add wave -noupdate -expand -group DATA_SYNC -color Magenta -radix hexadecimal /SYSTEM_TOP_tb/DUT/UART_RX_DATA_SYNC/Sync_bus
add wave -noupdate -expand -group DATA_SYNC -color Orchid /SYSTEM_TOP_tb/DUT/UART_RX_DATA_SYNC/Enable_pulse
add wave -noupdate -expand -group SYS_CTRL /SYSTEM_TOP_tb/DUT/U_SYS_CTRL/BUS_WIDTH
add wave -noupdate -expand -group SYS_CTRL /SYSTEM_TOP_tb/DUT/U_SYS_CTRL/ADDR_WIDTH
add wave -noupdate -expand -group SYS_CTRL /SYSTEM_TOP_tb/DUT/U_SYS_CTRL/ALU_WIDTH
add wave -noupdate -expand -group SYS_CTRL /SYSTEM_TOP_tb/DUT/U_SYS_CTRL/CLK
add wave -noupdate -expand -group SYS_CTRL /SYSTEM_TOP_tb/DUT/U_SYS_CTRL/RST
add wave -noupdate -expand -group SYS_CTRL -color Magenta -radix hexadecimal /SYSTEM_TOP_tb/DUT/U_SYS_CTRL/RX_P_DATA
add wave -noupdate -expand -group SYS_CTRL -color Orchid /SYSTEM_TOP_tb/DUT/U_SYS_CTRL/RX_D_Vld
add wave -noupdate -expand -group SYS_CTRL /SYSTEM_TOP_tb/DUT/U_SYS_CTRL/Rd_D_REG_file
add wave -noupdate -expand -group SYS_CTRL /SYSTEM_TOP_tb/DUT/U_SYS_CTRL/Rd_D_Vld_REG_file
add wave -noupdate -expand -group SYS_CTRL -color Coral -radix hexadecimal /SYSTEM_TOP_tb/DUT/U_SYS_CTRL/ALU_OUT
add wave -noupdate -expand -group SYS_CTRL -color Salmon /SYSTEM_TOP_tb/DUT/U_SYS_CTRL/ALU_OUT_Vld
add wave -noupdate -expand -group SYS_CTRL /SYSTEM_TOP_tb/DUT/U_SYS_CTRL/FIFO_FULL
add wave -noupdate -expand -group SYS_CTRL /SYSTEM_TOP_tb/DUT/U_SYS_CTRL/ALU_FUN
add wave -noupdate -expand -group SYS_CTRL /SYSTEM_TOP_tb/DUT/U_SYS_CTRL/ALU_EN
add wave -noupdate -expand -group SYS_CTRL /SYSTEM_TOP_tb/DUT/U_SYS_CTRL/GATE_EN
add wave -noupdate -expand -group SYS_CTRL /SYSTEM_TOP_tb/DUT/U_SYS_CTRL/CLK_DIV_EN
add wave -noupdate -expand -group SYS_CTRL /SYSTEM_TOP_tb/DUT/U_SYS_CTRL/Address_REG_file
add wave -noupdate -expand -group SYS_CTRL /SYSTEM_TOP_tb/DUT/U_SYS_CTRL/WrEn_REG_file
add wave -noupdate -expand -group SYS_CTRL /SYSTEM_TOP_tb/DUT/U_SYS_CTRL/RdEn_REG_file
add wave -noupdate -expand -group SYS_CTRL /SYSTEM_TOP_tb/DUT/U_SYS_CTRL/Wr_D_REG_file
add wave -noupdate -expand -group SYS_CTRL /SYSTEM_TOP_tb/DUT/U_SYS_CTRL/TX_P_DATA
add wave -noupdate -expand -group SYS_CTRL /SYSTEM_TOP_tb/DUT/U_SYS_CTRL/wr_inc
add wave -noupdate -expand -group SYS_CTRL -radix hexadecimal /SYSTEM_TOP_tb/DUT/U_SYS_CTRL/ALU_OUT_reg
add wave -noupdate -expand -group SYS_CTRL /SYSTEM_TOP_tb/DUT/U_SYS_CTRL/WR_addr_reg
add wave -noupdate -expand -group SYS_CTRL /SYSTEM_TOP_tb/DUT/U_SYS_CTRL/RD_data_reg
add wave -noupdate -expand -group SYS_CTRL -color Firebrick /SYSTEM_TOP_tb/DUT/U_SYS_CTRL/current_state
add wave -noupdate -expand -group SYS_CTRL /SYSTEM_TOP_tb/DUT/U_SYS_CTRL/next_state
add wave -noupdate -expand -group REG_FILE /SYSTEM_TOP_tb/DUT/U_REG_File/WIDTH
add wave -noupdate -expand -group REG_FILE /SYSTEM_TOP_tb/DUT/U_REG_File/DEPTH
add wave -noupdate -expand -group REG_FILE /SYSTEM_TOP_tb/DUT/U_REG_File/ADDR
add wave -noupdate -expand -group REG_FILE /SYSTEM_TOP_tb/DUT/U_REG_File/CLK
add wave -noupdate -expand -group REG_FILE /SYSTEM_TOP_tb/DUT/U_REG_File/RST
add wave -noupdate -expand -group REG_FILE -radix hexadecimal /SYSTEM_TOP_tb/DUT/U_REG_File/WrData
add wave -noupdate -expand -group REG_FILE /SYSTEM_TOP_tb/DUT/U_REG_File/Address
add wave -noupdate -expand -group REG_FILE /SYSTEM_TOP_tb/DUT/U_REG_File/WrEn
add wave -noupdate -expand -group REG_FILE /SYSTEM_TOP_tb/DUT/U_REG_File/RdEn
add wave -noupdate -expand -group REG_FILE -radix hexadecimal /SYSTEM_TOP_tb/DUT/U_REG_File/RdData
add wave -noupdate -expand -group REG_FILE /SYSTEM_TOP_tb/DUT/U_REG_File/REG0
add wave -noupdate -expand -group REG_FILE /SYSTEM_TOP_tb/DUT/U_REG_File/REG1
add wave -noupdate -expand -group REG_FILE /SYSTEM_TOP_tb/DUT/U_REG_File/REG2
add wave -noupdate -expand -group REG_FILE /SYSTEM_TOP_tb/DUT/U_REG_File/REG3
add wave -noupdate -expand -group REG_FILE /SYSTEM_TOP_tb/DUT/U_REG_File/RdData_Valid
add wave -noupdate -expand -group REG_FILE /SYSTEM_TOP_tb/DUT/U_REG_File/Reg_File
add wave -noupdate -expand -group REG_FILE /SYSTEM_TOP_tb/DUT/U_REG_File/i
add wave -noupdate -expand -group ASYNC_FIFO /SYSTEM_TOP_tb/DUT/U_ASYNC_FIFO/DATA_BUS
add wave -noupdate -expand -group ASYNC_FIFO /SYSTEM_TOP_tb/DUT/U_ASYNC_FIFO/W_CLK
add wave -noupdate -expand -group ASYNC_FIFO /SYSTEM_TOP_tb/DUT/U_ASYNC_FIFO/W_RST
add wave -noupdate -expand -group ASYNC_FIFO /SYSTEM_TOP_tb/DUT/U_ASYNC_FIFO/W_INC
add wave -noupdate -expand -group ASYNC_FIFO /SYSTEM_TOP_tb/DUT/U_ASYNC_FIFO/R_CLK
add wave -noupdate -expand -group ASYNC_FIFO /SYSTEM_TOP_tb/DUT/U_ASYNC_FIFO/R_RST
add wave -noupdate -expand -group ASYNC_FIFO /SYSTEM_TOP_tb/DUT/U_ASYNC_FIFO/R_INC
add wave -noupdate -expand -group ASYNC_FIFO -color Magenta -radix hexadecimal /SYSTEM_TOP_tb/DUT/U_ASYNC_FIFO/WR_DATA
add wave -noupdate -expand -group ASYNC_FIFO /SYSTEM_TOP_tb/DUT/U_ASYNC_FIFO/FULL
add wave -noupdate -expand -group ASYNC_FIFO -color {Steel Blue} -radix hexadecimal /SYSTEM_TOP_tb/DUT/U_ASYNC_FIFO/RD_DATA
add wave -noupdate -expand -group ASYNC_FIFO /SYSTEM_TOP_tb/DUT/U_ASYNC_FIFO/EMPTY
add wave -noupdate -expand -group ASYNC_FIFO /SYSTEM_TOP_tb/DUT/U_ASYNC_FIFO/w_CLK_en
add wave -noupdate -expand -group ASYNC_FIFO /SYSTEM_TOP_tb/DUT/U_ASYNC_FIFO/W_ADDR
add wave -noupdate -expand -group ASYNC_FIFO /SYSTEM_TOP_tb/DUT/U_ASYNC_FIFO/R_ADDR
add wave -noupdate -expand -group ASYNC_FIFO /SYSTEM_TOP_tb/DUT/U_ASYNC_FIFO/r_ptr
add wave -noupdate -expand -group ASYNC_FIFO /SYSTEM_TOP_tb/DUT/U_ASYNC_FIFO/rq2_wptr
add wave -noupdate -expand -group ASYNC_FIFO /SYSTEM_TOP_tb/DUT/U_ASYNC_FIFO/wq2_rptr
add wave -noupdate -expand -group ASYNC_FIFO /SYSTEM_TOP_tb/DUT/U_ASYNC_FIFO/w_ptr
add wave -noupdate -expand -group ALU /SYSTEM_TOP_tb/DUT/U_ALU/ALU_FUN_WIDTH
add wave -noupdate -expand -group ALU /SYSTEM_TOP_tb/DUT/U_ALU/ALU_OUT_WIDTH
add wave -noupdate -expand -group ALU /SYSTEM_TOP_tb/DUT/U_ALU/ALU_IN_WIDTH
add wave -noupdate -expand -group ALU /SYSTEM_TOP_tb/DUT/U_ALU/CLK
add wave -noupdate -expand -group ALU /SYSTEM_TOP_tb/DUT/U_ALU/RST
add wave -noupdate -expand -group ALU /SYSTEM_TOP_tb/DUT/U_ALU/ALU_EN
add wave -noupdate -expand -group ALU -radix hexadecimal /SYSTEM_TOP_tb/DUT/U_ALU/A
add wave -noupdate -expand -group ALU -radix hexadecimal /SYSTEM_TOP_tb/DUT/U_ALU/B
add wave -noupdate -expand -group ALU /SYSTEM_TOP_tb/DUT/U_ALU/ALU_FUN
add wave -noupdate -expand -group ALU -color Coral -radix hexadecimal /SYSTEM_TOP_tb/DUT/U_ALU/ALU_OUT
add wave -noupdate -expand -group ALU -color Salmon /SYSTEM_TOP_tb/DUT/U_ALU/OUT_VALID
add wave -noupdate -expand -group CLOCK_GATE /SYSTEM_TOP_tb/DUT/U_CLK_GATE/CLK
add wave -noupdate -expand -group CLOCK_GATE /SYSTEM_TOP_tb/DUT/U_CLK_GATE/CLK_EN
add wave -noupdate -expand -group CLOCK_GATE -color Gold /SYSTEM_TOP_tb/DUT/U_CLK_GATE/GATED_CLK
add wave -noupdate -expand -group CLOCK_GATE /SYSTEM_TOP_tb/DUT/U_CLK_GATE/latch_out
add wave -noupdate -expand -group PULSE_GEN /SYSTEM_TOP_tb/DUT/U_PULSE_GEN/CLK
add wave -noupdate -expand -group PULSE_GEN /SYSTEM_TOP_tb/DUT/U_PULSE_GEN/RST
add wave -noupdate -expand -group PULSE_GEN /SYSTEM_TOP_tb/DUT/U_PULSE_GEN/LVL_SIG
add wave -noupdate -expand -group PULSE_GEN /SYSTEM_TOP_tb/DUT/U_PULSE_GEN/PULSE_SIG
add wave -noupdate -expand -group PULSE_GEN /SYSTEM_TOP_tb/DUT/U_PULSE_GEN/first_ff
add wave -noupdate -expand -group PULSE_GEN /SYSTEM_TOP_tb/DUT/U_PULSE_GEN/second_ff
add wave -noupdate -expand -group TX_CLK_DIV /SYSTEM_TOP_tb/DUT/UART_TX_CLK_DIV/DIV_WIDTH
add wave -noupdate -expand -group TX_CLK_DIV /SYSTEM_TOP_tb/DUT/UART_TX_CLK_DIV/i_ref_clk
add wave -noupdate -expand -group TX_CLK_DIV /SYSTEM_TOP_tb/DUT/UART_TX_CLK_DIV/i_rst_n
add wave -noupdate -expand -group TX_CLK_DIV /SYSTEM_TOP_tb/DUT/UART_TX_CLK_DIV/i_clk_en
add wave -noupdate -expand -group TX_CLK_DIV -color Blue -radix unsigned /SYSTEM_TOP_tb/DUT/UART_TX_CLK_DIV/i_div_ratio
add wave -noupdate -expand -group TX_CLK_DIV /SYSTEM_TOP_tb/DUT/UART_TX_CLK_DIV/o_div_clk
add wave -noupdate -expand -group RX_CLK_DIV /SYSTEM_TOP_tb/DUT/UART_RX_CLK_DIV/DIV_WIDTH
add wave -noupdate -expand -group RX_CLK_DIV /SYSTEM_TOP_tb/DUT/UART_RX_CLK_DIV/i_ref_clk
add wave -noupdate -expand -group RX_CLK_DIV /SYSTEM_TOP_tb/DUT/UART_RX_CLK_DIV/i_rst_n
add wave -noupdate -expand -group RX_CLK_DIV /SYSTEM_TOP_tb/DUT/UART_RX_CLK_DIV/i_clk_en
add wave -noupdate -expand -group RX_CLK_DIV -color {Medium Violet Red} -radix unsigned /SYSTEM_TOP_tb/DUT/UART_RX_CLK_DIV/i_div_ratio
add wave -noupdate -expand -group RX_CLK_DIV /SYSTEM_TOP_tb/DUT/UART_RX_CLK_DIV/o_div_clk
add wave -noupdate -expand -group UART_RST_SYNC /SYSTEM_TOP_tb/DUT/UART_RST_SYNC/NUM_STAGES
add wave -noupdate -expand -group UART_RST_SYNC /SYSTEM_TOP_tb/DUT/UART_RST_SYNC/CLK
add wave -noupdate -expand -group UART_RST_SYNC /SYSTEM_TOP_tb/DUT/UART_RST_SYNC/RST
add wave -noupdate -expand -group UART_RST_SYNC /SYSTEM_TOP_tb/DUT/UART_RST_SYNC/SYNC_RST
add wave -noupdate -expand -group SYSTEM_RST_SYNC /SYSTEM_TOP_tb/DUT/SYS_RST_SYNC/NUM_STAGES
add wave -noupdate -expand -group SYSTEM_RST_SYNC /SYSTEM_TOP_tb/DUT/SYS_RST_SYNC/CLK
add wave -noupdate -expand -group SYSTEM_RST_SYNC /SYSTEM_TOP_tb/DUT/SYS_RST_SYNC/RST
add wave -noupdate -expand -group SYSTEM_RST_SYNC /SYSTEM_TOP_tb/DUT/SYS_RST_SYNC/SYNC_RST
add wave -noupdate -expand -group MUX_CLKDIV -radix unsigned /SYSTEM_TOP_tb/DUT/U_MUX_CLKDIV/in_prescale
add wave -noupdate -expand -group MUX_CLKDIV -radix unsigned /SYSTEM_TOP_tb/DUT/U_MUX_CLKDIV/OUT_DIV
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {90589006 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ns
update
WaveRestoreZoom {0 ps} {679692056 ps}
