class fifo_config extends uvm_object;
  `uvm_object_utils(fifo_config)

  virtual fifo_inf vif; 

  uvm_active_passive_enum input_agent;
  uvm_active_passive_enum output_agent;

  function new(string name="fifo_config");
    super.new(name);
  endfunction

endclass
