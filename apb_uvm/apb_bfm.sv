class apb_drv extends uvm_driver#(apb_tx);
	`uvm_component_utils(apb_drv)

	function new(string name="", uvm_component parent=null);
		super.new(name,parent);
	endfunction

	virtual apb_intf vi;

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		uvm_config_db#(virtual apb_intf)::get(this,"","vif",vi);
	endfunction


	task run_phase(uvm_phase phase);
		super.run_phase(phase);
		forever begin
			@(posedge vi.pclk);
			if(vi.preset==0)begin
				//$display("data to interface time=%0t",$time);
				vi.penable=0;
				seq_item_port.get_next_item(req);
				vi.paddr=req.paddr;
				vi.pwdata=req.pwdata;
				vi.pwrite=req.pwrite;
				vi.penable=req.penable;
				vi.pselx=req.pselx;
				if(req.penable==1 && req.pselx==1)
					wait(vi.pready==1);
				seq_item_port.item_done();
			end
		end
	endtask
endclass
