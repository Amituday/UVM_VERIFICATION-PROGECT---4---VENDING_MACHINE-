class in_trans extends uvm_sequence_item; 

     `uvm_object_utils(in_trans)

   rand bit rst; 
   rand bit [1:0]in; 

   bit out; 
   bit [1:0] change;

   constraint c1 {(in<3);}
   constraint c3 { in dist{0:=10, 1:=50, 2:=40};}
   constraint c2 { rst dist{0:=90 , 1:=10};}

     function new(string name= "in_trans");
     super.new(name);
     endfunction 

     
   function  void do_print(uvm_printer printer);
    super.do_print(printer);

    printer.print_field("rst",this.rst,1,UVM_DEC);
    printer.print_field("in",this.in,2,UVM_DEC);
    printer.print_field("out",this.out,1,UVM_DEC);
    printer.print_field("change",this.change,2,UVM_DEC);

    
   endfunction

endclass

