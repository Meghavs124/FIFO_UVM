class scoreboard extends uvm_scoreboard;
  `uvm_component_utils(scoreboard);

   uvm_tlm_analysis_fifo #(trans)inp_mon_fifo;
   uvm_tlm_analysis_fifo #(trans)out_mon_fifo;

   trans inp_mon_xn;
   trans out_mon_xn;

 
   bit [`data_width-1:0] mem[0:`depth-1];
   bit [`addr_width-1:0] wr_ptr;
   bit [`addr_width-1:0] rd_ptr;
   bit [`addr_width:0]   count;
   bit [`data_width-1:0] expected_data_out; //stores data for next clk cycle

   int match;
   int mismatch;
   
   function new(string name="scoreboard",uvm_component parent=null);
     super.new(name,parent);
     inp_mon_fifo=new("inp_mon_fifo",this);
     out_mon_fifo=new("out_mon_fifo",this);
   endfunction

   task run_phase(uvm_phase phase);
     forever begin
       inp_mon_fifo.get(inp_mon_xn);
       out_mon_fifo.get(out_mon_xn);

       reference_model(inp_mon_xn);
        $display("\n=====================================================ref========================================================================\n\n\n");
      `uvm_info("REFERENCE_MODEL",$sformatf("REF: wr_en=%0d | wr_cs=%0d | rd_en=%0d |rd_cs=%0d |data_in=%0d |data_out=%0d ",inp_mon_xn.wr_en,inp_mon_xn.wr_cs,inp_mon_xn.rd_en,inp_mon_xn.rd_cs,inp_mon_xn.data_in,inp_mon_xn.data_out),UVM_NONE)
       
       check_data(out_mon_xn);
        $display("\n=====================================================check========================================================================\n\n\n");
      `uvm_info("Check_data", $sformatf(" data_out=%0d | empty=%0d | full=%0d ",out_mon_xn.data_out,out_mon_xn.empty,out_mon_xn.full),UVM_NONE) 
     end
   endtask

  

    task check_data(trans ch);
      begin
        if ((inp_mon_xn.data_out == ch.data_out) && (inp_mon_xn.full == ch.full) && (inp_mon_xn.empty== ch.empty)) begin
           match++;
           $display("RES IS MATCHING, match=%0d",match);
         end
        else
           begin
           $display("RES IS MISMATCHING, mismatch=%0d",mismatch);
           mismatch++;
        end
      end
    endtask
   
    virtual task reference_model(trans t); 
      if(t.rst) begin
        wr_ptr=0;
        rd_ptr=0;
        count=0;
        expected_data_out = 0;
        t.data_out=0;
        t.full=0;
        t.empty=1;
      end

     else begin

//assigning expected data_out for current cycle
     t.data_out=expected_data_out;

//full and empty
     t.full=(count==`depth);
     t.empty=(count==0);

//write data
     if(t.wr_en && t.wr_cs && !t.full) begin
       mem[wr_ptr]=t.data_in;
       wr_ptr=wr_ptr+1;
       count=count+1;
     end

//read
     if(t.rd_en && t.rd_cs && !t.empty) begin
       //t.data_out=mem[rd_ptr];
       expected_data_out=mem[rd_ptr]; //storing in the expected data for the next cycle
       rd_ptr=rd_ptr+1;
       count=count-1;
     end  

    // t.full=(count==`depth);
    // t.empty=(count==0);
     end
     $display("\n============\n");
    $display("Memory fifo=%p",mem);
   endtask

  virtual task validate_output();
      if(inp_mon_xn.compare(out_mon_xn))
       `uvm_info(get_type_name(),$sformatf("DATA MATCH"),UVM_NONE)
      else
       `uvm_info(get_type_name(),$sformatf("DATA MISMATCH"),UVM_NONE)
  endtask
endclass
