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

reg [31:0] mem[1000];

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
            if(pselx==1 && penable==0)
                  state=SETUP;             
           end
      SETUP:begin             
            if(pselx==1 && penable==1)
                  state=ACCESS;

	      pready=1;

	      if(pwrite==1)
		      mem[paddr]=pwdata;
	      else
		      prdata=mem[paddr];
           end
      ACCESS:begin
	      pready=0;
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
	penable=1;pwdata=32'd200;paddr=32'd10;pwrite=1;//pselx=1 penable=0 setup
	#10;
	penable=0;
	#10;
	penable=1;pwdata=32'd201;paddr=32'd11;//setup
	#10;
	penable=0;
	#10;
	penable=1;pwdata=32'd202;paddr=32'd12;//setup
	#10;
	penable=0;pselx=0;
	#10;
	pselx=1;//idle
	#10;
	pwrite=0;//setup
	#10;
	#10;
	penable=1;paddr=32'd10;//setup
	#10;
	penable=0;//access
	#10;
	penable=1;paddr=32'd11;//setup
	#10;
	penable=0;//access
	#10;
	penable=1;paddr=32'd12;//setup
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
