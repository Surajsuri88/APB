class apb_mon extends uvm_monitor;
	`uvm_component_utils(apb_mon)

	function new(string name="",uvm_component parent=null);
		super.new(name,parent);
	endfunction

	apb_tx tx;
	virtual apb_intf vii;
	uvm_analysis_port#(apb_tx) montlm;

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		montlm=new("montlm",this);
		uvm_config_db#(virtual apb_intf)::get(this,"","vif",vii);
	endfunction



	task run_phase(uvm_phase phase);
		super.run_phase(phase);
		forever begin
			@(negedge vii.pclk);
			if(vii.penable==1 && vii.pselx==1)begin
				tx=new();
				tx.pwdata=vii.pwdata;
				tx.paddr=vii.paddr;
				tx.pwrite=vii.pwrite;
				tx.pselx=vii.pselx;
				tx.penable=vii.penable;
				@(negedge vii.pclk);
				tx.prdata=vii.prdata;
				tx.pready=vii.pready;
				montlm.write(tx);
				$display("mon %p  time=%0t",tx,$time);
			end

		end
	endtask
endclass
