vlib work

vlog ../*/*.*v
vsim -voptargs=+acc work.SYSTEM_TOP_tb
do wave.do
run -all