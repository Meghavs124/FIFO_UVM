//`include "ram_dp_ar_aw.sv"
//`include "sync_fifo.sv"

`include "interface.sv"
module top();
  import uvm_pkg::*;
  import test_pkg::*;
  bit clk;
  fifo_inf DUV_IF(clk);

 //design instantiation
 syn_fifo dut(.clk(DUV_IF.clk),.rst(DUV_IF.rst),.wr_cs(DUV_IF.wr_cs),.rd_cs(DUV_IF.rd_cs),.rd_en(DUV_IF.rd_en),.wr_en(DUV_IF.wr_en),.data_in(DUV_IF.data_in),.data_out(DUV_IF.data_out),.full(DUV_IF.full),.empty(DUV_IF.empty));

  initial begin
    clk=1'b0;
    forever 
     #5 clk=~clk;
  end

  initial begin
    uvm_config_db #(virtual fifo_inf)::set(null,"*","fifo_inf",DUV_IF);
    run_test("test1");
  end

endmodule
