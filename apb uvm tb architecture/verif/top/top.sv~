module tb;
  apb_intf pif(pclk,presetn);
  bit pclk,presetn;
  apb dut(
                      .pwrite(pif.pwrite),
	                    .pselx(pif.pselx),
	                   .pnse(pif.pnse),
	                   .penable(pif.penable),
                     .paddr(pif.paddr),
                     .pwdata(pif.pwdata),
                     .pstrb(pif.pstrb),
                     .pprot(pif.pprot),
                     .pready(pif.pready),
	                   .pslverr(pif.pslverr),
	                   .pwakeup(pif.pwakeup),
                     .prdata(pif.prdata));



	always  #5 pclk=~pclk;

  initial begin
    pclk=0;
    presetn=0;
    reset();
    repeat(2)@(posedge pclk);
    presetn=1;
  end


  initial begin
    uvm_config_db#(virtual apb_intf)::set(uvm_root::get(),"*","vif",pif);
  end
  initial begin
    run_test("base_test");
  end

  task reset();
    pwrite<=0;
    pselx<=0;
    pnse<=0;
    penable<=0;
    paddr<=0;
    pwdata<=0;
    pstrb<=1111;
    pprot<=0;
  endtask

endmodule

