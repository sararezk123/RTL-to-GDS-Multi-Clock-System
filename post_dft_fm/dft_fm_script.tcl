
###################################################################
########################### Variables #############################
###################################################################

set SSLIB "/home/ICer/Labs/SYSTEM_TOP_post_DFT_formality/std_cells/scmetro_tsmc_cl013g_rvt_ss_1p08v_125c.db"
set TTLIB "/home/ICer/Labs/SYSTEM_TOP_post_DFT_formality/std_cells/scmetro_tsmc_cl013g_rvt_tt_1p2v_25c.db"
set FFLIB "/home/ICer/Labs/SYSTEM_TOP_post_DFT_formality/std_cells/scmetro_tsmc_cl013g_rvt_ff_1p32v_m40c.db"

###################################################################
############################ Guidance #############################
###################################################################

# Synopsys setup variable
set synopsys_auto_setup true

# Formality Setup File
set_svf "/home/ICer/Labs/SYSTEM_TOP_post_DFT_formality/dft_fm/SYSTEM_TOP.svf"

###################################################################
###################### Reference Container ########################
###################################################################

# Read Reference Design Verilog Files
read_verilog -container Ref "/home/ICer/Labs/SYSTEM_TOP_post_DFT_formality/rtl/ALU.v"
read_verilog -container Ref "/home/ICer/Labs/SYSTEM_TOP_post_DFT_formality/rtl/Async_FIFO.v"
read_verilog -container Ref "/home/ICer/Labs/SYSTEM_TOP_post_DFT_formality/rtl/CLK_DIV.v"
read_verilog -container Ref "/home/ICer/Labs/SYSTEM_TOP_post_DFT_formality/rtl/CLK_GATE.v"
read_verilog -container Ref "/home/ICer/Labs/SYSTEM_TOP_post_DFT_formality/rtl/DATA_SAMPLING.v"
read_verilog -container Ref "/home/ICer/Labs/SYSTEM_TOP_post_DFT_formality/rtl/DATA_SYNC.v"
read_verilog -container Ref "/home/ICer/Labs/SYSTEM_TOP_post_DFT_formality/rtl/DESERIALIZER.v"
read_verilog -container Ref "/home/ICer/Labs/SYSTEM_TOP_post_DFT_formality/rtl/DF_sync.v"
read_verilog -container Ref "/home/ICer/Labs/SYSTEM_TOP_post_DFT_formality/rtl/EDGE_BIT_counter.v"
read_verilog -container Ref "/home/ICer/Labs/SYSTEM_TOP_post_DFT_formality/rtl/FIFO_MEM.v"
read_verilog -container Ref "/home/ICer/Labs/SYSTEM_TOP_post_DFT_formality/rtl/FIFO_RD.v"
read_verilog -container Ref "/home/ICer/Labs/SYSTEM_TOP_post_DFT_formality/rtl/FIFO_WR.v"
read_verilog -container Ref "/home/ICer/Labs/SYSTEM_TOP_post_DFT_formality/rtl/FSM_RX.v"
read_verilog -container Ref "/home/ICer/Labs/SYSTEM_TOP_post_DFT_formality/rtl/FSM_TX.v"
read_verilog -container Ref "/home/ICer/Labs/SYSTEM_TOP_post_DFT_formality/rtl/MUX.v"
read_verilog -container Ref "/home/ICer/Labs/SYSTEM_TOP_post_DFT_formality/rtl/MUX_CLKDIV.v"
read_verilog -container Ref "/home/ICer/Labs/SYSTEM_TOP_post_DFT_formality/rtl/Parity_Calc.v"
read_verilog -container Ref "/home/ICer/Labs/SYSTEM_TOP_post_DFT_formality/rtl/PARITY_CHECK.v"
read_verilog -container Ref "/home/ICer/Labs/SYSTEM_TOP_post_DFT_formality/rtl/PULSE_GEN.v"
read_verilog -container Ref "/home/ICer/Labs/SYSTEM_TOP_post_DFT_formality/rtl/REG_File.v"
read_verilog -container Ref "/home/ICer/Labs/SYSTEM_TOP_post_DFT_formality/rtl/RST_SYNC.v"
read_verilog -container Ref "/home/ICer/Labs/SYSTEM_TOP_post_DFT_formality/rtl/Serializer.v"
read_verilog -container Ref "/home/ICer/Labs/SYSTEM_TOP_post_DFT_formality/rtl/STOP_CHECK.v"
read_verilog -container Ref "/home/ICer/Labs/SYSTEM_TOP_post_DFT_formality/rtl/STRT_CHECK.v"
read_verilog -container Ref "/home/ICer/Labs/SYSTEM_TOP_post_DFT_formality/rtl/SYS_CTRL.v"
read_verilog -container Ref "/home/ICer/Labs/SYSTEM_TOP_post_DFT_formality/rtl/UART_RX.v"
read_verilog -container Ref "/home/ICer/Labs/SYSTEM_TOP_post_DFT_formality/rtl/UART_TOP.v"
read_verilog -container Ref "/home/ICer/Labs/SYSTEM_TOP_post_DFT_formality/rtl/UART_TX.v"
read_verilog -container Ref "/home/ICer/Labs/SYSTEM_TOP_post_DFT_formality/rtl/SYS_TOP_dft.v"


# Read Reference technology libraries
read_db -container Ref [list $SSLIB $TTLIB $FFLIB]

# set the top Reference Design 
set_reference_design SYSTEM_TOP
set_top SYSTEM_TOP


###################################################################
#################### Implementation Container #####################
###################################################################


# Read Implementation technology libraries
read_db -container Imp [list $SSLIB $TTLIB $FFLIB]

# Read Implementation Design Files
read_verilog -container Imp -netlist "/home/ICer/Labs/SYSTEM_TOP_post_DFT_formality/dft_fm/SYSTEM_TOP.v"

# set the top Implementation Design
set_implementation_design SYSTEM_TOP
set_top SYSTEM_TOP


###################################################################
#################### Implementation Container #####################
###################################################################

########################## Don't verify ###########################

# do not verify scan in & scan out ports as a compare point as it is existed only after synthesis and not existed in the RTL

#scan in
set_dont_verify_points -type port {Ref:/WORK/SYSTEM_TOP/SI[*]}
set_dont_verify_points -type port {Imp:/WORK/SYSTEM_TOP/SI[*]}
#scan_out
set_dont_verify_points -type port {Ref:/WORK/SYSTEM_TOP/SO[*]}
set_dont_verify_points -type port {Imp:/WORK/SYSTEM_TOP/SO[*]}


############################### contants #####################################

# all atpg enable (test_mode, scan_enable) are zero during formal compare

#test_mode
set_constant Ref:/WORK/*/TEST_MODE 0
set_constant Imp:/WORK/*/TEST_MODE 0

#scan_enable
set_constant Ref:/WORK/*/SE 0
set_constant Imp:/WORK/*/SE 0
###################### Matching Compare points ####################

match

######################### Run Verification ########################

set successful [verify]
if {!$successful} {
diagnose
analyze_points -failing
}

########################### Reporting ############################# 
report_passing_points > "passing_points.rpt"
report_failing_points > "failing_points.rpt"
report_aborted_points > "aborted_points.rpt"
report_unverified_points > "unverified_points.rpt"

########################### Start GUI ############################# 
start_gui
