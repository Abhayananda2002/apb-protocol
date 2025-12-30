class apb_test extends uvm_test;
	`uvm_component_utils(apb_test)
  `NEW_COMP
	apb_env env;
  function void build_phase(uvm_phase phase);
		super build_phase(phase);
		env=apb_env::type_id::Create("env",this);
	endfunction
  
	task run_phase(uvm_phase phase);
		seq_wr seq;
		seq=seq_wr::type_id::create("seq");
		phase.raise_objection(this);
		seq.start(env.agt.sqr);
		phase.drop_objection(this);
		phase.phase_done.set_drain_time(this,100);
	endtask

endclass
