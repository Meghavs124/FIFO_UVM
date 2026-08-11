class test extends uvm_test;
  `uvm_component_utils(test);

  fifo_config m_conf;
  
  environment env;

  function new(string name="test",uvm_component parent);
	super.new(name,parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
 
     m_conf=fifo_config::type_id::create("m_conf");

     if(!uvm_config_db#(virtual fifo_inf)::get(this,"","fifo_inf",m_conf.vif))
	`uvm_fatal(get_type_name(),"Can't get the interface")

     m_conf.input_agent=UVM_ACTIVE;
     m_conf.output_agent=UVM_PASSIVE;

    uvm_config_db #(fifo_config)::set(this,"*","fifo_config",m_conf);

     env=environment::type_id::create("env",this);

  endfunction

  function void end_of_elaboration_phase(uvm_phase phase);
    super.end_of_elaboration_phase(phase);
    uvm_top.print_topology();
  endfunction

endclass

class test1 extends test;

`uvm_component_utils(test1)

my_sequence s1;
seq1 s2;

function new(string name="test1",uvm_component parent=null);
	super.new(name,parent);
endfunction

function void build_phase(uvm_phase phase);
  super.build_phase(phase);
endfunction

task run_phase(uvm_phase phase);
phase.raise_objection(this);
s1=my_sequence::type_id::create("s1");
s2=seq1::type_id::create("s2");
//fork 
s1.start(env.i_ag.seqr);
#10;
s2.start(env.i_ag.seqr);
//sjoin
#50;
phase.drop_objection(this);
endtask
endclass
