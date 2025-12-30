                       APB
                      =====

0=> APB= Advanced peripheral bus
AMBA= Advanced microcontroller bus architecture
=> APB is a part of AMBA.
=> APB is optimized for minimal power cons and reduced interface complexity also cost is low.
=> This protocol should be used to interface to any peripherals which are low bw and don't require the high performance of a pipelined bus interface.
=> it is used for designed to accessing the programmable control registers of peripheral devices.
=> it is generally connected to main memory through apb bridge.
=>The latest rev of the apb ensures that all signal transitions  are only related to the rising edge of clock.
=>apb transfers are initiated by an apb bridge. 
=>APB bridges can also be referred to as a requester.
=>peripheral interface responds to a requests.
=>peripheral also referred as a completer.
=> so both requester and completer  term is for apb peripherals only.


                                                    SIGNAL
                                                    ======
SIGNAL            SOURCE               WIDTH                           DESCRIPTION
=====             =====                =====                           ===========

1. PCLK           CLOCK                 1                              Global, all signals time against rising edge of clk           



2. PRSETN         SYSTEM BUS REGISTER   1                              active low signal,directly connected to system bus reset signal.


3. PADDR          REQUESTER          ADDR_WIDTH                        address it can be max 32 bits wide


4. PPROT          REQUESTER             3                              protection type, it can be normal,privilaged and secured protection level of trx.


5. PNSE           REQUESTER             1                              ext to prot type

6. PSELX          REQUESTER             1                              slect,  the requester generate pselx signal in each completer. it indicates that completer is selected and data trx is required.


7. PENABLE        REQUESTER             1                              enable signal indicates the second and subsequent cycles of a  transfer.

8. PWRITE         REQUESTER             1                              high= write and low= read access


9. PWDATA         REQUESTER          DATA_WIDTH                        write data, during write cycle its active and it can be 8,16,32 bits.

10.PSTRB          REQUESTER          DATA_WIDTH/8                      w strobe ,i tells which byte of data is valid during write cycle and pstrb must not be active during read transfer.
pstRB[N]==Pwdata[(8N+7):8N]


11. PREADY        COMPLETER             1                             ready is used to extend an apb transfer by the completer.


12. PRDATA        COMPLETER          DATA_WIDTH                       read_data, it is active  during read cycle. it can be 8,16,32 bits.

13.PSLVERR        COMPLETER             1                             transfer error ,optional signal and can be raised by completer to raise an error in the apb transfer.


14.PWAKEUP        REQUESTER             1                             it indicates any activity with an apb interface
 
15.PAUSER         REQUESTER          USER_REQ_WIDTH                   user req attribute ,recommended that max width can be 128 bits

16.PWUSER         REQUESTER          USER_DATA_WIDTH                  user data attribute ,recommended that max width can data_width/8

17.PRUSER         COMPLETER          USER_DATA_WIDTH                  user data attribute ,recommended that max width can data_width/8
  
18. PBUSER        COMPLETER          USER_RESP_WIDTH                  user_resp_attribute       width=16 bits


  
         														ADDRESS BUS
																		============
	
=> it has single addr bus bot for read and write transfer.
=> it can be unaligned wrt to data width
=> but the result is unpredictable.
 

	                                 DATA BUS
																	 ========

=> Apb has two ind data bus pwdata and prdata.
=> Bus can be 8,16,32 bits and always pwdata==prdata.
=>Here concurrent tansfer is not possible due to absent of individual handshake signal in read and write transfers.
 


                            

                     write transfer with no wait states
										 ==================================


=> The Setup phase of the write transfer occurs at T1 in Figure 3-1. The select signal, PSEL, is asserted, which means that PADDR, PWRITE, and PWDATA must be valid. 

=>The Access phase of the write transfer is shown at T2 in Figure 3-1 where PENABLE is asserted. PREADY is asserted by the Completer at the rising edge of PCLK to indicate that the write data will be accepted at T3. PADDR,PWDATA, and any other control signals, must be stable until the transfer completes.

=>At the end of the transfer, PENABLE is deasserted. PSEL is also deasserted, unless there is another transfer to the same peripheral.											 


                      write transfer with  wait states      
                   	 ==================================



=>During an Access phase, when PENABLE is HIGH, the Completer extends the transfer by driving PREADY LOW. 

=>The following signals remain unchanged while PREADY remains LOW:
 • Address signal, PADDR
 • Direction signal, PWRITE
 • Select signal, PSELx
 • Enable signal, PENABLE
 • Write data signal, PWDATA
 • Write strobe signal, PSTRB
 • Protection type signal, PPROT
 • User request attribute, PAUSER
 • User write data attribute, PWUSER
=>PREADY can take any value when PENABLE is LOW. This ensures that peripherals that have a fixed two cycle access can tie PREADY HIGH.



	
                          write strobes
									        =============
	
=> PSTRB enables sparse data transfer on the write data bus. Each PSTRB co   rresponds to 1 byte of the write data bus. When asserted HIGH, PSTRB in   dicates that the corresponding byte lane of the write data bus contains   valid information.

=>There is one write strobe for each 8 bits of the write data bus, so PSTR  B[n] corresponds to PWDATA[(8n + 7):(8n)]. 
  31 24      23   16  15     8      7     0   
  PSTRB[3]  PSTRB[2]  PSTRB[1]      PSTRB[0]

=>For read transfers, the Requester must drive all bits of PSTRB LOW


=> when sparse write are not supported the all bytes of data lane is valid


                                                     
 PSTRB                                    Completer: signal not present                                  Completer: signal present
Requester: signal not present                   Compatible.                                                    Compatible
                                          Sparse writes are not supported.                            All write data byte lanes are valid for a write.Tie the PSTRB inputs to the 
PWRITE output from the Requester.


 Requester: signal                               Compatible.                                                 present
                                       Sparse writes are not supported.                                     Compatible







