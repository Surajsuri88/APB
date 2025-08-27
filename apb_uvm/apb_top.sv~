module top;
	bit pclk;
	bit preset;

	initial begin
		pclk=0;
		forever #5 pclk=~pclk;
	end

	initial begin
		preset=1;
		repeat(2)@(posedge pclk);
		preset=0;
	end


	apb_intf pif(pclk,preset);

	apb dut(.pclk(pif.pclk),.preset(pif.preset),.paddr(pif.paddr),.penable(pif.penable),.pselx(pif.pselx),.pwdata(pif.pwdata),.prdata(pif.prdata),.pwrite(pif.pwrite),.pready(pif.pready));


	initial begin
		uvm_config_db#(virtual apb_intf)::set(null,"*","vif",pif);
	end
	initial begin
		run_test("apb_test");
	end

	initial begin
		#6200;
		$finish();
	end
endmodule
