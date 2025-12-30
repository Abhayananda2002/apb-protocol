interface apb_intf(input pclk,presetn);
  logic  pwrite,pselx,pnse,penable;
  logic  [ADDR_WIDTH-1:0]paddr;
  logic  [DATA_WIDTH-1:0]pwdata;
  logic  [STRB_WIDTH-1:0]pstrb;
  logic  [2:0]pprot;

  //output signal
  logic pready,pslverr,pwakeup;
  logic [DATA_WIDTH-1:0]prdata;





endinterface
