module apb(pclk,preset,paddr,penable,pselx,pwdata,prdata,pwrite,pready);
input pclk,preset;
input [31:0] paddr;
input [31:0] pwdata;
input pwrite;
input pselx,penable;
output reg [31:0] prdata;
output reg pready;
parameter RESET=2'b00;
parameter IDLE=2'b01;
parameter SETUP=2'b10;
parameter ACCESS=2'b11;

reg [1:0] state;

reg [31:0] mem[100];

always@(posedge pclk)begin 
  if(preset==1)begin 
      prdata=0;
      pready=0;
      state=RESET;
   end
  else begin 
   case(state)
     RESET:begin
            if(pselx==0 && penable==0)
                  state=IDLE; 
         end
      IDLE:begin
            if(pselx==0 && penable==0)
                  state=IDLE; 
            if(pselx==1 && penable==0)
                  state=SETUP;    
            
           end
      SETUP:begin             
            if(pselx==1 && penable==0)
                  state=SETUP; 
            if(pselx==1 && penable==1)
                  state=ACCESS; 
           end
      ACCESS:begin
                pready=1;//am ready to recive address and data
                if(pwrite==1) 
                 mem[paddr]=pwdata;
                 else
                  prdata=mem[paddr];

            if(pselx==1 && penable==0)
                  state=SETUP; 
            if(pselx==0 && penable==0)
                  state=IDLE; 
                     
            end
    endcase
    
         end       
end
endmodule 

module top1;
reg pclk,preset;
reg [31:0] paddr;
reg [31:0] pwdata;
reg pwrite;
reg pselx,penable;
wire [31:0] prdata;
wire pready;

apb dut(pclk,preset,paddr,penable,pselx,pwdata,prdata,pwrite,pready);

initial begin
	pclk=0;
	forever #5 pclk=~pclk;
end

initial begin
	#5;
	preset=1;
	#10;
	preset=0;
	#10;
	pselx=1;//pselx=0 penable=0  idle
	#10;
	penable=1;pwdata=32'd200;paddr=32'd1000;pwrite=1;//pselx=1 penable=0 setup
	#10;
	penable=0;
	#10;
	penable=1;pwdata=32'd201;paddr=32'd1100;//setup
	#10;
	penable=0;
	#10;
	penable=1;pwdata=32'd202;paddr=32'd1200;//setup
	#10;
	penable=0;
	#10;
	pselx=0;//setup
	#10;
	pwrite=0;//idle
	#10;
	pselx=1;
	#10;
	penable=1;paddr=32'd1000;//setup
	#10;
	penable=0;//access
	#10;
	penable=1;paddr=32'd1100;//setup
	#10;
	penable=0;//access
	#10;
	penable=1;paddr=32'd1200;//setup
	#10;
	penable=0;//access
	#10;
	penable=0;pselx=0;
	#40;
end

initial begin
	#500;
	$finish();
end

always@(posedge preset)begin
	paddr=0;
	pwdata=0;
	pwrite=0;
	pselx=0;
	penable=0;
end
endmodule
