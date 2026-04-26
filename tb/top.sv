



 module top ;

 `include "uvm_macros.svh"

 import uvm_pkg::*;

 import vending_pkg::*;
 bit clk=0;
 
 always #5 clk = ~clk; 

 vending_inf inf(clk);

 vending_machine dut (
                  .clk(clk),
                  .rst(inf.rst),
                  .in(inf.in),
                  .out(inf.out),
                  .change(inf.change)
 );

 initial begin
     uvm_config_db#(virtual vending_inf)::set(null,"*","vending_inf",inf);
     run_test("test");

 end

endmodule 
