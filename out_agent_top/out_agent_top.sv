class out_agent_top extends uvm_component; 

   `uvm_component_utils(out_agent_top)

      env_config en_conf;
      out_agent agent[];

    function new(string name="in_agent_top",uvm_component parent);
    super.new(name,parent);
    endfunction 

    
     function void build_phase(uvm_phase phase);
     super.build_phase(phase);

     if(!uvm_config_db #(env_config)::get(this,"","env_config",en_conf))
       `uvm_fatal(get_type_name(),"the signal couldnot get in the inagent top")

    agent = new[en_conf.no_of_out_agent];

      foreach(agent[i])begin 
         uvm_config_db #(out_agent_config)::set(this,$sformatf("agent[%0d]*",i),"out_agent_config",en_conf.out_config[i]);
        agent[i]= out_agent ::type_id ::create($sformatf("agent[%0d]",i),this);
      end 

    endfunction

endclass

