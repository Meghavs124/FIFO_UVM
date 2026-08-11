class my_sequence extends uvm_sequence;
  `uvm_object_utils(my_sequence);
   trans req;

  function new(string name="my_sequence");
    super.new(name);
  endfunction

  task body();
    req=trans::type_id::create("req");
begin
    repeat(10) begin
    start_item(req);
    assert(req.randomize() with {wr_cs==1'b1;wr_en==1'b1; rd_en==0; rd_cs==0;});
    finish_item(req);
   end
  end
endtask
endclass

class seq1 extends uvm_sequence #(trans);
  `uvm_object_utils(seq1)

   function new(string name="seq1");
     super.new(name);
   endfunction
   task body();
    req=trans::type_id::create("req");
   begin
    repeat(10) begin
    start_item(req);
    assert(req.randomize() with {wr_cs==1'b0;wr_en==1'b0;rd_en==1;rd_cs==1;});
    finish_item(req);
    end
   end
  endtask
endclass
