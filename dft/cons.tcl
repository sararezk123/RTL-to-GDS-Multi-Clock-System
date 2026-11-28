
####################################################################################
# Constraints
# ----------------------------------------------------------------------------
#
# 0. Design Compiler variables
#
# 1. Master Clock Definitions
#
# 2. Generated Clock Definitions
#
# 3. Clock Uncertainties
#
# 4. Clock Latencies 
#
# 5. Clock Relationships
#
# 6. #set input/output delay on ports
#
# 7. Driving cells
#
# 8. Output load

####################################################################################
           #########################################################
                  #### Section 0 : DC Variables ####
           #########################################################
#################################################################################### 

# Prevent assign statements in the generated netlist (must be applied before compile command)
set_fix_multiple_port_nets -all -buffer_constants -feedthroughs

####################################################################################
           #########################################################
                  #### Section 1 : Clock Definition ####
           #########################################################
#################################################################################### 
# 1. Master Clock Definitions 
# 2. Generated Clock Definitions
# 3. Clock Latencies
# 4. Clock Uncertainties
# 4. Clock Transitions
####################################################################################

####################################################################################
#############################FUNC Clocks#############################################

#1. Master Clocks

set CLK_NAME_REF REF_CLK
set CLK_NAME_UART UART_CLK
set CLK_PER_REF 20
set CLK_PER_UART 271.296
set CLK_SETUP_SKEW 0.2
set CLK_HOLD_SKEW 0.1
set CLK_TRANSITION 0.05


create_clock -period $CLK_PER_REF -name REF_CLK [get_ports REF_CLK]
create_clock -period $CLK_PER_UART -name UART_CLK [get_ports UART_CLK]
set_clock_uncertainty -setup $CLK_SETUP_SKEW [get_clocks {REF_CLK UART_CLK}]
set_clock_uncertainty -hold $CLK_HOLD_SKEW [get_clocks {REF_CLK UART_CLK}]
set_clock_transition $CLK_TRANSITION [get_clocks {REF_CLK UART_CLK}]


create_generated_clock -master_clock $CLK_NAME_REF -source [get_ports REF_CLK] \
                       -name "ALU_CLK" [get_pins U_CLK_GATE/GATED_CLK] \
                       -divide_by 1

set_clock_uncertainty -setup $CLK_SETUP_SKEW [get_clocks ALU_CLK]
set_clock_uncertainty -hold $CLK_HOLD_SKEW  [get_clocks ALU_CLK]

create_generated_clock -master_clock $CLK_NAME_UART -source [get_ports UART_CLK] \
                       -name "RX_CLK" [get_pins UART_RX_CLK_DIV/o_div_clk] \
                       -divide_by 1

set_clock_uncertainty -setup $CLK_SETUP_SKEW [get_clocks RX_CLK]
set_clock_uncertainty -hold $CLK_HOLD_SKEW  [get_clocks RX_CLK]

create_generated_clock -master_clock $CLK_NAME_UART -source [get_ports UART_CLK] \
                       -name "TX_CLK" [get_pins UART_TX_CLK_DIV/o_div_clk] \
                       -divide_by 32

set_clock_uncertainty -setup $CLK_SETUP_SKEW [get_clocks TX_CLK]
set_clock_uncertainty -hold $CLK_HOLD_SKEW  [get_clocks TX_CLK]

set_dont_touch_network [get_clocks {REF_CLK UART_CLK}]
set_dont_touch_network [get_clocks {ALU_CLK RX_CLK TX_CLK}]

set_clock_groups -asynchronous -group [get_clocks {REF_CLK ALU_CLK}] -group [get_clocks {UART_CLK TX_CLK RX_CLK}]

####################################SCAN Clocks####################################

set DFT_CLK_NAME DFTCLK
set DFT_CLK_PER 1000
set DFT_CLK_SETUP_SKEW 0.025
set DFT_CLK_HOLD_SKEW 0.01



create_clock -name $DFT_CLK_NAME -period $DFT_CLK_PER -waveform "0 [expr $DFT_CLK_PER/2]" [get_ports SCAN_CLK]
set_clock_uncertainty -setup $DFT_CLK_SETUP_SKEW [get_clocks $DFT_CLK_NAME]
set_clock_uncertainty -hold $DFT_CLK_HOLD_SKEW  [get_clocks $DFT_CLK_NAME]


		   
set_dont_touch_network "$DFT_CLK_NAME"



####################################################################################
           #########################################################
             #### Section 2 : Clocks Relationship ####
           #########################################################
####################################################################################

set_clock_groups -logically_exclusive -group [get_clocks {REF_CLK ALU_CLK}]     \
                                      -group [get_clocks DFTCLK] 

set_clock_groups -logically_exclusive -group [get_clocks {UART_CLK TX_CLK RX_CLK}]     \
                                      -group [get_clocks DFTCLK] 




####################################################################################
           #########################################################
             #### Section 3 : #set input/output delay on ports ####
           #########################################################
####################################################################################

set in_delay  [expr 0.2*$CLK_PER_UART]
set out_delay [expr 0.2*$CLK_PER_UART]


set in2_delay  [expr 0.2*$DFT_CLK_PER]
set out2_delay [expr 0.2*$DFT_CLK_PER]


#Constrain Input Paths
set_input_delay $in_delay -clock UART_CLK [get_port RX_IN]

#Constrain Scan Input Paths
set_input_delay $in2_delay -clock $DFT_CLK_NAME [get_ports {TEST_MODE SE SI} ]

#Constrain Output Paths
set_output_delay $out_delay -clock UART_CLK [get_port TX_OUT]
set_output_delay $out_delay -clock UART_CLK [get_port PAR_ERR]
set_output_delay $out_delay -clock UART_CLK [get_port STOP_ERR]

#Constrain Scan Output Paths
set_output_delay $out2_delay -clock $DFT_CLK_NAME [get_port SO]

####################################################################################
           #########################################################
                  #### Section 4 : Driving cells ####
           #########################################################
####################################################################################

#functional ports
set_driving_cell -library scmetro_tsmc_cl013g_rvt_ss_1p08v_125c -lib_cell BUFX2M [get_ports RX_IN]

#scan ports{
set_driving_cell -library scmetro_tsmc_cl013g_rvt_ss_1p08v_125c -lib_cell BUFX2M [get_ports {TEST_MODE SI SE} ]

####################################################################################
           #########################################################
                  #### Section 5 : Output load ####
           #########################################################
####################################################################################

#functional ports
set_load 0.5 [get_port TX_OUT]
set_load 0.5 [get_port PAR_ERR]
set_load 0.5 [get_port STOP_ERR]

#scan ports
set_load 0.1 [get_port SO]


####################################################################################
           #########################################################
                 #### Section 6 : Operating Condition ####
           #########################################################
####################################################################################

# Define the Worst Library for Max(#setup) analysis
# Define the Best Library for Min(hold) analysis

set_operating_conditions -min_library "scmetro_tsmc_cl013g_rvt_ff_1p32v_m40c" -min "scmetro_tsmc_cl013g_rvt_ff_1p32v_m40c" -max_library "scmetro_tsmc_cl013g_rvt_ss_1p08v_125c" -max "scmetro_tsmc_cl013g_rvt_ss_1p08v_125c"

####################################################################################
           #########################################################
                  #### Section 7 : wireload Model ####
           #########################################################
####################################################################################

set_wire_load_model -name tsmc13_wl20 -library scmetro_tsmc_cl013g_rvt_ss_1p08v_125c

####################################################################################
           #########################################################
                  #### Section 8 : Case Analysis ####
           #########################################################
####################################################################################

set_case_analysis 1 [get_port TEST_MODE]

####################################################################################
           #########################################################
                  #### Section 9: premapped cells ####
           #########################################################
####################################################################################



####################################################################################

