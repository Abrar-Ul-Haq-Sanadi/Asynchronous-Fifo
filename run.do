##To compile file
vsim -voptargs=+acc -L design testbench.tb_Async_Fifo -logfile run.log


##run the file till 10ms
run        600 ns


##exit(stop) the simulation
exit
