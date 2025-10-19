vlib work
vmap work work

vlog  ../../hdl/semafor.v
vlog  ../hdl/semafortb.v

vsim -gui work.semafortb
add log -r /*
do wave.do

run -all

