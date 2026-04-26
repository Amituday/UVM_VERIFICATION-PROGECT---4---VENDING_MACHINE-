  class in_seq  extends uvm_sequence #(in_trans);

     `uvm_object_utils(in_seq)

     function new(string name = "in_seq");
       super.new(name);

endfunction 


task body();

repeat(2)begin 
    req = in_trans ::type_id :: create("req");

     start_item(req);

     assert(req.randomize () with {rst==1;});

     finish_item(req);
   
end 


repeat(10) begin 

    req = in_trans ::type_id :: create("req");

     start_item(req);

     assert(req.randomize());

     finish_item(req);
   
end 


endtask 

endclass 


