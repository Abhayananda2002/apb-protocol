class apb_coverage extends uvm_subscriber#(apb_tx);
	`uvm_component_utils(apb_coverage)
	`NEW_COMP
	apb_tx tx;
	  function void build_phase(uvm_phase phase);
		super build_phase(phase);
		tx=apb_tx::type_id::create("tx");
	endfunction
  
  virtual function void write(apb_tx t);
   
	endfunction
endclass
