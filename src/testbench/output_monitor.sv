class out_mon extends uvm_monitor;
  `uvm_component_utils(out_mon);

   fifo_config m_conf;
   virtual fifo_inf.OUT_MON vif;
   uvm_analysis_port #(trans)ap_out;
   trans rd_data;

   function new(string name="out_mon", uvm_component parent=null);
     super.new(name,parent);
   endfunction

   function void build_phase(uvm_phase phase);
     super.build_phase(phase);
     if(!uvm_config_db #(fifo_config) ::get(this,"","fifo_config",m_conf))
     `uvm_fatal(get_type_name(),"OP_MON failed")
     ap_out=new("ap_out",this);
   endfunction

   function void connect_phase(uvm_phase phase);
     super.connect_phase(phase);
     vif=m_conf.vif;
   endfunction

   task run_phase(uvm_phase phase);
     rd_data=trans::type_id::create("rd_data");
     forever begin
       collect_data();
    // `uvm_info("OUT_MON", $sformatf("OUT_MON: data_out=%0d | empty=%0d | full=%0d ",rd_data.data_out,rd_data.empty,rd_data.full),UVM_NONE)
     end
   endtask

   virtual task collect_data();
     begin
       @(vif.out_mon_cb);
         begin
           rd_data.data_out=vif.out_mon_cb.data_out;
           rd_data.full=vif.out_mon_cb.full;
           rd_data.empty=vif.out_mon_cb.empty;
         end
       ap_out.write(rd_data);
     $display("\n=====================================================collect_data_output_monitor========================================================================\n");
     `uvm_info("OUT_MON", $sformatf("OUT_MON: data_out=%0d | empty=%0d | full=%0d ",rd_data.data_out,rd_data.empty,rd_data.full),UVM_NONE) 
     end
   endtask
endclass
