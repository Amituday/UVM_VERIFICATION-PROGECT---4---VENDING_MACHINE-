class test extends uvm_test; 


  `uvm_component_utils(test);

    env e1;
    env_config en_conf;
    virtual vending_inf vif;
    in_agent_config in_config[];
    out_agent_config out_config[];
    in_seq seq; 


    int no_of_in_agent=1;
    int no_of_out_agent=1;
    

    function new(string name="test",uvm_component parent);
    super.new(name,parent);
    endfunction 

    function void build_phase(uvm_phase phase);
    super.build_phase(phase);

   
    
    en_conf = env_config ::type_id::create("en_conf");

     en_conf.no_of_in_agent = no_of_in_agent;
     en_conf.no_of_out_agent =no_of_out_agent;

     en_conf.in_config = new[no_of_in_agent];
     en_conf.out_config = new[no_of_out_agent];


    uvm_config_db#(env_config)::set(this,"*","env_config",en_conf);

      e1 = env ::type_id::create("e1",this);
      
    if(!uvm_config_db#(virtual vending_inf)::get(this,"","vending_inf",vif))
      `uvm_fatal(get_type_name(),"the signal couldnot get in the test ")

   in_config=new[no_of_in_agent];

    foreach(in_config[i])begin 
     in_config[i] = in_agent_config ::type_id::create($sformatf("in_config[%0d]",i));
     in_config[i].vif=vif;
     in_config[i].is_active = UVM_ACTIVE;
     en_conf.in_config[i] = in_config[i];
    end 
    
    out_config = new[no_of_out_agent];

     foreach(out_config[i])begin 
     out_config[i] = out_agent_config ::type_id::create($sformatf("out_config[%0d]",i));
     out_config[i].vif=vif;
     out_config[i].is_active = UVM_PASSIVE;
     en_conf.out_config[i] = out_config[i];
    end 

endfunction 


      function void end_of_elaboration_phase(uvm_phase phase);
      super.end_of_elaboration_phase(phase);

      uvm_top.print_topology();
endfunction 


  task run_phase(uvm_phase phase);
  super.run_phase(phase);
  seq = in_seq ::type_id::create("seq");

  phase.raise_objection(this);

  seq.start(e1.in_top.agent[0].sequ);

  #100;

  phase.drop_objection(this);
  endtask 


endclass

