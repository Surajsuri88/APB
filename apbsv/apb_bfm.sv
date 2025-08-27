class apb_bfm;
	apb_tx tx;

	task run(mailbox gen2bfm,virtual apb_intf vif);
		forever begin
			@(posedge vif.pclk);
			if(vif.preset==0)begin
				//$display("data to interface time=%0t",$time);
				vif.penable=0;
				gen2bfm.get(tx);
				vif.paddr=tx.paddr;
				vif.pwdata=tx.pwdata;
				vif.pwrite=tx.pwrite;
				vif.penable=tx.penable;
				vif.pselx=tx.pselx;
				if(tx.penable==1 && tx.pselx==1)
					wait(vif.pready==1);
			end
		end
	endtask
endclass
