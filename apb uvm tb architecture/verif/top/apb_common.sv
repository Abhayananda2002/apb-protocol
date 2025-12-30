`define NEW_COMP
function new(string name,uvm_component parent);\
	super.new(name,parent);\
endfunction


`define NEW_OBJ
function new(string name="");\
	super.new(name);\
endfunction



  parameter DEPTH=32;
  parameter ADDR_WIDTH=$clog2(DEPTH);
  parameter LAYER=DEPTH/8;
  parameter DATA_WIDTH=32;
  parameter STRB_WIDTH=DATA_WIDTH/8;
