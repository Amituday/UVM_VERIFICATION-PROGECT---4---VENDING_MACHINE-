interface vending_inf(input bit clk);

    logic rst;
    logic [1:0]in;
    logic out ; 
    logic [1:0] change;
   
       clocking in_drv @(posedge clk);
         default input #1 output #0 ;
          
         output rst;
         output in; 

       endclocking 

      clocking in_mon @(posedge clk);
      default input #1 output #0 ;
        input rst; 
        input in; 

     endclocking

    clocking out_mon @(posedge clk);
    default input #1 output #0 ;
      input out; 
      input change; 

   endclocking 

   modport IN_DRV(clocking in_drv);
   modport IN_MON(clocking in_mon);
   modport OUT_MON(clocking out_mon);

   

endinterface