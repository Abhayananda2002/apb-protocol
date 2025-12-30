module apb(pclk,presetn,pwrite,paddr,pnse,pprot,pwdata,pselx,pstrb,penable,pready,prdata,pslverr,pwakeup);

  parameter DEPTH=10000;
  //   parameter ADDR_WIDTH=$clog2(DEPTH);
  parameter ADDR_WIDTH=32;

  parameter DATA_WIDTH=32;
  parameter STRB_WIDTH=DATA_WIDTH/8;
  parameter IDLE=3'b001;
  parameter SETUP=3'b010;
  parameter ACCESS=3'b100;

  //input signal
  input pclk,presetn;
  input pwrite,pselx,pnse,penable;
  input [ADDR_WIDTH-1:0]paddr;
  input [DATA_WIDTH-1:0]pwdata;
  input [STRB_WIDTH-1:0]pstrb;
  input [2:0]pprot;

  //output signal
  output reg pready,pslverr,pwakeup;
  output reg [DATA_WIDTH-1:0]prdata;
  reg [2:0]states;
  reg [DATA_WIDTH-1:0]mem[DEPTH-1:0];

  always@(posedge pclk or posedge presetn)begin
    if(!presetn)begin
      pready<=0;
      pslverr<=0;
      pwakeup<=0;
      prdata<=0;
      states<=IDLE;
      for(int i=0;i<DEPTH;i++)mem[i]<=0;
    end
    else begin
      case(states)
        IDLE:begin
          if(pselx &&!penable)
            states=SETUP;
          else
            states=IDLE;
        end
        SETUP:begin
          states=ACCESS;
          pready=0;
        end
        ACCESS:begin
          if( penable )begin
            pready <= 1;
            if(pwrite)begin
              mem[paddr]<=pwdata;
              //for(int i=0;i<STRB_WIDTH;i++)begin
              //if(pstrb[i])begin
              // mem[paddr]<=pwdata[(8*i+7):8*i];
              // end
              // end
              if(paddr[31])
                pslverr<=1;
            end
            else begin
              prdata<=mem[paddr];
              if(paddr[31])
                pslverr<=1;
            end 
          end
          else
            pready <= 0;
          if(pselx && pready)begin
            states=SETUP;
          end
          if(!pselx && pready)begin
            states=IDLE;
          end
          else begin
            states=ACCESS;
          end
        end
        default:begin
          states=IDLE;
        end
      endcase
    end
  end
endmodule

