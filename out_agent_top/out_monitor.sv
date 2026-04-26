class out_monitor extends uvm_monitor; 

 `uvm_component_utils(out_monitor)

  out_agent_config out_config;
  virtual vending_inf.OUT_MON vif; 

  uvm_analysis_port #(in_trans) out_port; 

  in_trans rx;


  function new(string name ="out_monitor",uvm_component parent);
   super.new(name,parent);
   out_port=new("out_port",this);

  endfunction 

   function void build_phase (uvm_phase phase);
    super.build_phase(phase);
    if(!uvm_config_db#(out_agent_config)::get(this,"","out_agent_config",out_config))
    `uvm_fatal(get_type_name(),"the couldnot signal in the monitor")
  endfunction

   function void connect_phase(uvm_phase phase);
   super.connect_phase(phase);
   vif=out_config.vif; 
   endfunction


  task run_phase(uvm_phase phase);

  forever begin 
    collect();
  end 

endtask 

task collect();

rx = in_trans ::type_id::create("rx");

@(vif.out_mon)

rx.out = vif.out_mon.out; 
rx.change= vif.out_mon.change; 
//$display(" FROM THE TO DUT");
//rx.print();
out_port.write(rx);

 
endtask

endclass 


