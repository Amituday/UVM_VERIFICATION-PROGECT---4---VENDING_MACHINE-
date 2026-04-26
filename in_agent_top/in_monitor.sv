class in_monitor extends uvm_monitor; 

 `uvm_component_utils(in_monitor)

  in_agent_config in_config;
  virtual vending_inf.IN_MON vif; 

  uvm_analysis_port #(in_trans) in_port; 

  in_trans tx;


  function new(string name ="in_monitor",uvm_component parent);
   super.new(name,parent);
   in_port=new("in_port",this);

  endfunction 

   function void build_phase (uvm_phase phase);
    super.build_phase(phase);
    if(!uvm_config_db#(in_agent_config)::get(this,"","in_agent_config",in_config))
    `uvm_fatal(get_type_name(),"the couldnot signal in the monitor")
  endfunction

   function void connect_phase(uvm_phase phase);
   super.connect_phase(phase);
   vif=in_config.vif; 
   endfunction


  task run_phase(uvm_phase phase);

  forever begin 
    collect();
  end 

endtask 

task collect();

tx = in_trans ::type_id::create("tx");

@(vif.in_mon)

tx.rst = vif.in_mon.rst; 
tx.in = vif.in_mon.in; 
//$display(" FROM THE TO DUT");
//tx.print();
in_port.write(tx);
endtask

endclass 


