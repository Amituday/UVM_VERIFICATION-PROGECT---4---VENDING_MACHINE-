class in_driver extends uvm_driver #(in_trans);

  `uvm_component_utils(in_driver)

    virtual vending_inf.IN_DRV vif;
     in_agent_config in_config;


   function new(string name="in_driver",uvm_component parent);
   super.new(name,parent);
   endfunction

     
    function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    if(!uvm_config_db#(in_agent_config)::get(this,"","in_agent_config",in_config))
      `uvm_fatal(get_type_name(),"the signal couldnot get in the driver")

    endfunction 
    
     function void connect_phase(uvm_phase phase);
     super.connect_phase(phase);
     vif=in_config.vif; 
    endfunction 

    task run_phase(uvm_phase phase);
     forever begin
        seq_item_port.get_next_item(req);
        send_to_dut(req);
        seq_item_port.item_done();

     end

    endtask 

  task send_to_dut(in_trans req);
   @(vif.in_drv)
   vif.in_drv.rst <= req.rst; 
   vif.in_drv.in <= req.in;
    //$display("DRIVED TO DUT");
   // req.print();
  endtask


endclass
