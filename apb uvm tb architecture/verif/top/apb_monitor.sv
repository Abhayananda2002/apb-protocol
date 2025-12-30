class apb_monitor extends uvm_monitor;
	`uvm_component_utils(apb_monitor)
  `NEW_COMP
	apb_tx tx;
  function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		tx=apb_tx::type_id::create("tx");
	endfunction
  task run_phase(uvm_phase phase);
		
	endtask
endclass



