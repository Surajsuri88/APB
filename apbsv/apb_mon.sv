class apb_mon;
	apb_tx tx;

	task run(mailbox mon2sco,mailbox mon2cov,virtual apb_intf vif);
		forever begin
			@(negedge vif.pclk);
			if(vif.penable==1 && vif.pselx==1)begin
				tx=new();
				tx.pwdata=vif.pwdata;
				tx.paddr=vif.paddr;
				tx.pwrite=vif.pwrite;
				tx.pselx=vif.pselx;
				tx.penable=vif.penable;
				@(negedge vif.pclk);
				tx.prdata=vif.prdata;
				tx.pready=vif.pready;
				mon2sco.put(tx);
				$display("mon %p  time=%0t",tx,$time);
			end
			tx=new();
			tx.paddr=vif.paddr;
			tx.pwdata=vif.pwdata;
			tx.pwrite=vif.pwrite;
			tx.penable=vif.penable;
			tx.pselx=vif.pselx;
			@(negedge vif.pclk);
			tx.prdata=vif.prdata;
			tx.pready=vif.pready;
			mon2cov.put(tx);
		end
	endtask
endclass
