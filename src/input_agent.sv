class inp_agent extends uvm_agent;
  `uvm_component_utils(inp_agent)

   fifo_config m_conf;
   sequencer seqr;
   my_driver drv;
   inp_mon mon;

   function new(string name="inp_agent",uvm_component parent=null);
     super.new(name,parent);
   endfunction

   function void build_phase(uvm_phase phase);
     super.build_phase(phase);
     if(!uvm_config_db #(fifo_config)::get(this,"","fifo_config",m_conf))
     `uvm_fatal(get_type_name(),"INP_AGENT failed")
     mon=inp_mon::type_id::create("mon",this);
   
     if(m_conf.input_agent==UVM_ACTIVE);
      begin
        seqr=sequencer::type_id::create("seq",this);
        drv=my_driver::type_id::create("drv",this);
      end
   endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    if(m_conf.input_agent==UVM_ACTIVE)
    drv.seq_item_port.connect(seqr.seq_item_export);
  endfunction
endclass
