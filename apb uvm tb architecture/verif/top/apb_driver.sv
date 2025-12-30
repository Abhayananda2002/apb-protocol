class apb_driver extends uvm_driver#(apb_tx);
	`uvm_component_utils(apb_driver)
  `NEW_COMP
	apb_tx tx;
  function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		tx=apb_tx::type_id::create("tx");
	endfunction

	task run_phase(uvm_phase phase);
    seq_item_port.get_next_item(req);
		drive(req);
		req.print();
		seq_item_port.item_done();
	endtask

endclass



