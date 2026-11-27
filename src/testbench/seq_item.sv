class trans extends uvm_sequence_item;
  `uvm_object_utils(trans);
   
   rand bit wr_cs,rd_cs,wr_en,rd_en;
   rand bit [`data_width-1:0]data_in;
   bit [`data_width-1:0]data_out;
   bit full;
   bit empty;
   bit rst;

  function new(string name="trans");
    super.new(name);
  endfunction

endclass
