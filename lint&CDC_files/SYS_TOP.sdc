
current_design SYSTEM_TOP


create_clock -name "SYSTEM_CLOCK_REF" -period 20 -waveform "0 10" [get_ports REF_CLK]
set_clock_uncertainty -setup 0.2  [get_clocks SYSTEM_CLOCK_REF]
set_clock_uncertainty -hold 0.1   [get_clocks SYSTEM_CLOCK_REF]

create_generated_clock -master_clock SYSTEM_CLOCK_REF -source [get_ports REF_CLK] \
                       -name "ALU_CLK" [get_pins U_CLK_GATE/GATED_CLK] \
                       -divide_by 1 -add

create_clock -name "SYSTEM_CLOCK_UART" -period 271.267 -waveform "0 135.6335" [get_ports UART_CLK]
set_clock_uncertainty -setup 0.2  [get_clocks SYSTEM_CLOCK_UART]
set_clock_uncertainty -hold 0.1   [get_clocks SYSTEM_CLOCK_UART]


create_generated_clock -master_clock SYSTEM_CLOCK_UART -source [get_ports UART_CLK] \
                       -name "RX_CLK" [get_pins UART_RX_CLK_DIV/o_div_clk] \
                       -divide_by 1 -add
set_clock_uncertainty -setup 0.2 [get_clocks RX_CLK]
set_clock_uncertainty -hold 0.1  [get_clocks RX_CLK]

create_generated_clock -master_clock SYSTEM_CLOCK_UART -source [get_ports UART_CLK] \
                       -name "TX_CLK" [get_pins UART_TX_CLK_DIV/o_div_clk] \
                       -divide_by 32 -add 
set_clock_uncertainty -setup 0.2 [get_clocks TX_CLK]
set_clock_uncertainty -hold 0.1  [get_clocks TX_CLK]

set_clock_groups -asynchronous -group [get_clocks {SYSTEM_CLOCK_UART RX_CLK TX_CLK}] \
                               -group [get_clocks {SYSTEM_CLOCK_REF ALU_CLK}]


####################################################################################
           #########################################################
             #### Section 3 : set input/output delay on ports ####
####################################################################################

#Constrain Input Paths
set_input_delay -clock SYSTEM_CLOCK_UART  54.2534  [get_ports RX_IN]

#Constrain Output Paths
set_output_delay -clock TX_CLK  54.2534  [get_ports TX_OUT]
set_output_delay -clock SYSTEM_CLOCK_UART  54.2534  [get_ports PAR_ERR]
set_output_delay -clock SYSTEM_CLOCK_UART  54.2534  [get_ports STOP_ERR]



