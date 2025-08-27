class apb_cov;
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

	function new();
		cg=new();
		tx=new();
	endfunction

	task run(mailbox mon2cov);
		forever begin
			mon2cov.get(tx);
			cg.sample();
		end
	endtask
endclass
