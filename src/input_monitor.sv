class inp_mon extends uvm_monitor;
  `uvm_component_utils(inp_mon)

   fifo_config m_conf;
   virtual fifo_inf.INP_MON vif;
  // virtual fifo_inf vif;
   uvm_analysis_port #(trans) ap_in;
   trans drv2mon;

   function new(string name="inp_mon",uvm_component parent=null);
     super.new(name,parent);
   endfunction

  function void build_phase(uvm_phase phase);
    if(!uvm_config_db #(fifo_config)::get(this,"","fifo_config",m_conf))
    `uvm_fatal(get_type_name(),"INP_MON getting failed")
    ap_in=new("ap_in",this);
  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    vif=m_conf.vif;
  endfunction

  task run_phase(uvm_phase phase);
    drv2mon=trans::type_id::create("drv2mon");
    forever 
    begin
      collect_inp_mon();
   //   `uvm_info("INP_MON", $sformatf("INP_MON: wr_en=%0d | wr_cs=%0d | rd_en=%0d |rd_cs=%0d |data_in=%0d",drv2mon.wr_en,drv2mon.wr_cs,drv2mon.rd_en,drv2mon.rd_cs,drv2mon.data_in),UVM_NONE)
    end
  endtask

  virtual task collect_inp_mon();
   begin
    @(vif.inp_mon_cb);
    drv2mon.wr_cs= vif.inp_mon_cb.wr_cs;
    drv2mon.rd_cs= vif.inp_mon_cb.rd_cs;
    drv2mon.wr_en= vif.inp_mon_cb.wr_en;
    drv2mon.rd_en= vif.inp_mon_cb.rd_en;
    drv2mon.data_in= vif.inp_mon_cb.data_in;
    ap_in.write(drv2mon);
    $display("\n=====================================================collect_inp_mon========================================================================\n");
    `uvm_info("INP_MON", $sformatf("INP_MON: wr_en=%0d | wr_cs=%0d | rd_en=%0d |rd_cs=%0d |data_in=%0d",drv2mon.wr_en,drv2mon.wr_cs,drv2mon.rd_en,drv2mon.rd_cs,drv2mon.data_in),UVM_NONE)
   end
  endtask
endclass
