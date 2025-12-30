class apb_agent extends uvm_agent;
	`uvm_component_utils(apb_agent)
  `NEW_COMP
	apb_sequencer sqr;
	apb_driver    drv;
	apb_coverage  cov;
	apb_monitor   mon;
  function void build_phase(uvm_phase phase);
		super build_phase(phase);
		sqr=apb_sequencer::type_id::Create("sqr",this);
		drv=apb_driver   ::type_id::Create("drv",this);
		cov=apb_coverage ::type_id::Create("cov",this);
		mon=apb_monitor  ::type_id::Create("mon",this);
	endfunction
	function void connect_phase(uvm_phase phase);
	  drv.seq_item_port.connect(sqr.seq_item_export);
	endfunction
endclass
