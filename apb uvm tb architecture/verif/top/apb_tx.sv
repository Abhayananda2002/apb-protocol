class apb_tx extends uvm_sequence_item;
  rand	logic write;
  rand	logic [DATA_WIDTH_1:0]wdata;
  rand	logic[ADDR_WIDTH-1:0]addr;
  rand	logic sel,enable;
  rand	logic [STRB_WIDTH-1:0]strb;
  rand	logic [2:0]prot;
	logic ready;
	logic slverr;
	logic [DATA_WIDTH_1:0]rdata;


	`uvm_object_utils_begin(apb_tx)
   `uvm_field_int(write,UVM_ALL_ON)
   `uvm_field_int(wdata,UVM_ALL_ON)
   `uvm_field_int(addr,UVM_ALL_ON)
   `uvm_field_int(sel,UVM_ALL_ON)
   `uvm_field_int(enable,UVM_ALL_ON)
   `uvm_field_int(strb,UVM_ALL_ON)
   `uvm_field_int(prot,UVM_ALL_ON)
   `uvm_field_int(ready,UVM_ALL_ON)
   `uvm_field_int(slverr,UVM_ALL_ON)
   `uvm_field_int(rdata,UVM_ALL_ON)
   `uvm_object_utils_end
 

endclass
