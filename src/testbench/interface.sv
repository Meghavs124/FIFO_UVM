`include "define.svh"
interface fifo_inf (input bit clk);
  logic rst;
  logic wr_cs;
  logic rd_cs;
  logic wr_en;
  logic rd_en;
  logic [`data_width-1:0]data_in;
  logic [`data_width-1:0]data_out;
  logic full;
  logic empty;

  clocking drv_cb @(posedge clk);
    default input #1 output #1;
    output wr_cs,rd_cs,wr_en,rd_en,data_in,rst;
  endclocking

  clocking inp_mon_cb @(posedge clk);
    default input #1 output #1;
    input wr_cs,rd_cs,wr_en,rd_en,data_in,rst;
  endclocking

  clocking out_mon_cb @(posedge clk);
    default input #1 output #1;
    input data_out,full,empty;
  endclocking

  modport INP_DRV(clocking drv_cb);
  modport INP_MON(clocking inp_mon_cb);
  modport OUT_MON(clocking out_mon_cb);
endinterface
