class apb_env extends uvm_env;
	`uvm_component_utils(apb_env)
  `NEW_COMP
	apb_agent agent;
  function void build_phase(uvm_phase phase);
		super build_phase(phase);
		agent=apb_agent::type_id::Create("agent",this);
	endfunction
	function void end_of_elaboration_phase(uvm_phase);
		uvm_top.print_topology();
	endfunction

endclass

