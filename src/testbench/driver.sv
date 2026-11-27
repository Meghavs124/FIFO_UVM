class my_driver extends uvm_driver #(trans);
  `uvm_component_utils(my_driver);

  fifo_config m_conf;
  virtual fifo_inf.INP_DRV vif;

  //trans req;

  function new(string name="my_driver", uvm_component parent=null);
    super.new(name,parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    if(!uvm_config_db #(fifo_config)::get(this,"","fifo_config",m_conf))
    `uvm_fatal(get_type_name(),"Canot get the m_conf") 
  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    vif=m_conf.vif;
  endfunction

  task run_phase(uvm_phase phase);
   begin
    @(vif.drv_cb);
      vif.drv_cb.rst<=1'b1;
    @(vif.drv_cb);
      vif.drv_cb.rst<=1'b0;
    forever
      begin
        seq_item_port.get_next_item(req);
        drive(req);
        seq_item_port.item_done();
      end
   end
  endtask

  task drive(trans data2duv);
    begin
    @(vif.drv_cb);
      vif.drv_cb.wr_cs <= data2duv.wr_cs;
      vif.drv_cb.rd_cs <= data2duv.rd_cs;
      vif.drv_cb.wr_en <= data2duv.wr_en;
      vif.drv_cb.rd_en <= data2duv.rd_en;
      vif.drv_cb.data_in<=data2duv.data_in;
      //@vif.drv_cb.rst<=data2duv.rst;
      
    end
  endtask
endclass
