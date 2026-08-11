class environment extends uvm_env;
  `uvm_component_utils(environment);

  fifo_config m_conf;
  inp_agent i_ag;
  out_agent o_ag;
  scoreboard scb;

  function new(string name="environment",uvm_component parent=null);
    super.new(name,parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if(!uvm_config_db#(fifo_config)::get(this,"","fifo_config",m_conf))
     `uvm_fatal(get_type_name(),"ENV failed")
    
    i_ag=inp_agent::type_id::create("i_ag",this);
    o_ag=out_agent::type_id::create("o_ag",this);
    scb=scoreboard::type_id::create("scb",this);
  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    i_ag.mon.ap_in.connect(scb.inp_mon_fifo.analysis_export);
    o_ag.mon.ap_out.connect(scb.out_mon_fifo.analysis_export);
  endfunction
endclass
