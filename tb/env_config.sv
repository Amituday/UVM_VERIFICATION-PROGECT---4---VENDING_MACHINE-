class env_config extends uvm_object;
  `uvm_object_utils(env_config)

   virtual vending_inf vif; 

   int no_of_in_agent;
   int no_of_out_agent;

   in_agent_config in_config[];
   out_agent_config out_config[];


  function new(string name="env_config");
  super.new(name);
  endfunction

endclass
