class seq1 extends uvm_sequence;
  `uvm_object_utils(seq1);
   trans req;

  function new(string name="seq1");
    super.new(name);
  endfunction

  task body();
    req=trans::type_id::create("req");
begin
    repeat(10) begin
    start_item(req);
    assert(req.randomize() with {wr_cs==1'b1;wr_en==1'b1; rd_en==0; rd_cs==0;});  //continous write
    finish_item(req);
   end
  end
endtask
endclass

//continuous read
class seq2 extends uvm_sequence #(trans);
  `uvm_object_utils(seq2)

   function new(string name="seq2");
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

//fifo full
class seq3 extends uvm_sequence #(trans);
  `uvm_object_utils(seq3)

   function new(string name="seq3");
     super.new(name);
   endfunction
   task body();
    req=trans::type_id::create("req");
   begin
    repeat(`depth) begin
    start_item(req);
    assert(req.randomize() with {wr_cs==1'b1;wr_en==1'b1;rd_en==0;rd_cs==0;});
    finish_item(req);
    end
   end
  endtask
endclass

//fifo full then write
class seq4 extends uvm_sequence #(trans);
  `uvm_object_utils(seq4)

   function new(string name="seq4");
     super.new(name);
   endfunction
   task body();
    req=trans::type_id::create("req");
   begin
    repeat(5) begin
    start_item(req);
    assert(req.randomize() with {wr_cs==1'b1;wr_en==1'b1;rd_en==0;rd_cs==0;});
    finish_item(req);
    end
   end
  endtask
endclass


//read till fifo is empty
class seq5 extends uvm_sequence #(trans);
  `uvm_object_utils(seq5)

   function new(string name="seq5");
     super.new(name);
   endfunction
   task body();
    req=trans::type_id::create("req");
   begin
    repeat(`depth) begin
    start_item(req);
    assert(req.randomize() with {wr_cs==1'b0;wr_en==1'b0;rd_en==1;rd_cs==1;});
    finish_item(req);
    end
   end
  endtask
endclass

//simultaneous read and write
class seq6 extends uvm_sequence #(trans);
  `uvm_object_utils(seq6)

  function new(string name="seq6");
    super.new(name);
  endfunction

  task body();
    trans req;

    repeat(10) begin
      req = trans::type_id::create("req");

      start_item(req);

      assert(req.randomize() with {
        wr_cs == 1'b1;
        wr_en == 1'b1;
        rd_cs == 1'b1;
        rd_en == 1'b1;
      });

      finish_item(req);
    end
  endtask
endclass
