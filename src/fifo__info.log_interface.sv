QuestaSim vlog 10.6c Compiler 2017.07 Jul 25 2017
Start time: 21:05:28 on Aug 06,2026
vlog -sv "+acc" "+cover" "+fcover" -l fifo__info.log_interface.sv test_pkg.sv top.sv ram_dp_ar_aw.sv sync_fifo.sv 
-- Compiling package test_pkg
-- Importing package mtiUvm.uvm_pkg (uvm-1.1d Built-in)
** Note: (vlog-2286) test_pkg.sv(4): Using implicit +incdir+/tools/mentor/questasim_10.6c/questasim/uvm-1.1d/../verilog_src/uvm-1.1d/src from import uvm_pkg
-- Compiling module ram_dp_ar_aw
-- Compiling module syn_fifo
-- Compiling module top
** Warning: ram_dp_ar_aw.sv(1): (vlog-2275) 'ram_dp_ar_aw' already exists and will be overwritten.
-- Compiling module ram_dp_ar_aw
** Warning: sync_fifo.sv(1): (vlog-2275) 'syn_fifo' already exists and will be overwritten.
-- Compiling module syn_fifo

Top level modules:
	syn_fifo
	top
End time: 21:05:29 on Aug 06,2026, Elapsed time: 0:00:01
Errors: 0, Warnings: 2
