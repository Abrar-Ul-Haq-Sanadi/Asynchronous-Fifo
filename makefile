clean:
	rmdir /s /q design
	rmdir /s /q testbench

compile:
	vlog -work design -vopt -sv  -stats=none sync_r2w.sv
	vlog -work design -vopt -sv  -stats=none sync_w2r.sv
	vlog -work design -vopt -sv  -stats=none Fifo_Full.sv
	vlog -work design -vopt -sv  -stats=none Fifo_Empty.sv
	vlog -work design -vopt -sv  -stats=none memory.sv
	vlog -work design -vopt -sv  -stats=none Async_Fifo.sv

	vlog -work testbench -vopt -sv  +cover=sbceft1 -stats=none tb_Async_Fifo.sv

simulate:
	vsim -c -do run.do -logfile run.log 

waveform:
	gtkwave wave.vcd

all:
#	make clean
	make compile
	make simulate
	make waveform

 
