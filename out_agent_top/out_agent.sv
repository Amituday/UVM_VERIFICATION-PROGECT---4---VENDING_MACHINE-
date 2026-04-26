class out_agent extends uvm_agent; 

   `uvm_component_utils(out_agent)

    out_driver drv; 
    out_monitor mon;
    out_sequencer sequ;

    out_agent_config out_config;


    function new(string name ="in_agent",uvm_component parent);
    super.new(name,parent);
    endfunction

    function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    mon=out_monitor ::type_id::create("mon",this);

    if(!uvm_config_db#(out_agent_config)::get(this,"","out_agent_config",out_config))
       `uvm_fatal(get_type_name(),"the signal couldnot get in the montior")

    if(out_config.is_active==UVM_ACTIVE)begin

      drv = out_driver :: type_id::create("drv",this);
      sequ= out_sequencer::type_id::create("sequ",this);
      
    end 
 
   endfunction 

    function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);

    if(out_config.is_active == UVM_ACTIVE)begin 

      drv.seq_item_port.connect(sequ.seq_item_export);

    end 

   endfunction 

endclass



   
    