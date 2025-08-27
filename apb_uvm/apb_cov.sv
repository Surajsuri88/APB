class apb_cov extends uvm_subscriber#(apb_tx);
	`uvm_component_utils(apb_cov)

	apb_tx tx;

	
	covergroup cg;
		//coverpoint tx.paddr;
		//coverpoint tx.pwdata;
		PWRITE:coverpoint tx.pwrite;
		PSELX:coverpoint tx.pselx;
		PENEBLE:coverpoint tx.penable;
		//coverpoint tx.prdata;
		//coverpoint tx.pready;
	endgroup

	function new(string name="",uvm_component parent=null);
		super.new(name,parent);
		cg=new();
		tx=new();
	endfunction


	function void write(apb_tx t);
		tx=t;
		cg.sample();
	endfunction

endclass
