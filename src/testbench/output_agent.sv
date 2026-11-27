class out_agent extends uvm_agent;
  `uvm_component_utils(out_agent)

   fifo_config m_conf;
   out_mon mon;

   function new(string name="out_agent",uvm_component parent=null);
     super.new(name,parent);
   endfunction

   function void build_phase(uvm_phase phase);
     super.build_phase(phase);
     if(!uvm_config_db #(fifo_config)::get(this,"","fifo_config",m_conf))
     `uvm_fatal(get_type_name(),"OUT_AGENT failed")
     
   
     if(m_conf.output_agent==UVM_PASSIVE)
      begin
        mon=out_mon::type_id::create("mon",this);
      end
   endfunction

endclass
