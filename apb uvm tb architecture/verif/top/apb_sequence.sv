class apb_sequence extends uvm_sequence#(apb_tx);
	`uvm_object_utils(apb_sequence)
	`NEW_OBJ
	task body();
	endtask
endclass

class seq_wr extends apb_sequence;

	`uvm_object_utils(seq_wr)
	`NEW_OBJ
	task body();
		`uvm_do(req,{req.wr_rd==1;})
	endtask
endclass
