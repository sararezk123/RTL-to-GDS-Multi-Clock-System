vlib work
vmap work

# Compile Standard Cell Library
vlog -sv /home/ICer/Labs/SYSTEM_GLS/std_cells/tsmc13_m.v

# Compile Gate-Level Netlist
vlog -sv /home/ICer/Labs/SYSTEM_GLS/syn/SYSTEM_TOP.v

# Compile Testbench
vlog -sv TOP_SYSTEM_TB.v

# Start Simulation
vsim -voptargs=+acc -sdfmax /SYSTEM_TOP_tb/DUT=/home/ICer/Labs/SYSTEM_GLS/syn/SYSTEM_TOP.sdf work.SYSTEM_TOP_tb

# Load waveform
do wave.do

# Run
run -all
