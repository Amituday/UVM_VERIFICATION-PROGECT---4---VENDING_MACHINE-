class in_agent extends uvm_agent; 

   `uvm_component_utils(in_agent)

    in_driver drv; 
    in_monitor mon;
    in_sequencer sequ;

    in_agent_config in_config;


    function new(string name ="in_agent",uvm_component parent);
    super.new(name,parent);
    endfunction

    function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    mon=in_monitor ::type_id::create("mon",this);

    if(!uvm_config_db#(in_agent_config)::get(this,"","in_agent_config",in_config))
       `uvm_fatal(get_type_name(),"the signal couldnot get in the montior")

    if(in_config.is_active==UVM_ACTIVE)begin

      drv = in_driver :: type_id::create("drv",this);
      sequ= in_sequencer::type_id::create("sequ",this);
      
    end 
 
   endfunction 

    function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);

    if(in_config.is_active == UVM_ACTIVE)begin 

      drv.seq_item_port.connect(sequ.seq_item_export);

    end 

   endfunction 

endclass



   
    