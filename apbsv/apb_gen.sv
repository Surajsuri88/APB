class apb_gen;
	apb_tx tx;

	task run_write(mailbox gen2bfm);
			tx=new();
			tx.randomize with {pwrite==1;pselx==0;penable==0;pwdata==0;paddr==0;};
			gen2bfm.put(tx);
			//$display("idle put pwdata=%0d  paddr=%0d",tx.pwdata,tx.paddr);
			for(int i=0;i<100;i++)begin
			tx=new();
			tx.randomize with {pwrite==1;pselx==1;penable==0;pwdata==i;paddr==i;};
			gen2bfm.put(tx);
			//$display("setup put pwdata=%0d  paddr=%0d",tx.pwdata,tx.paddr);
			tx=new();
			tx.randomize with {pwrite==1;pselx==1;penable==1;pwdata==i;paddr==i;};
			gen2bfm.put(tx);
			//$display("access put pwdata=%0d  paddr=%0d",tx.pwdata,tx.paddr)
			//$display("i=%0d",i);
		end
	endtask

	task run_read(mailbox gen2bfm);
		repeat(10)begin
			tx=new();
			tx.randomize with {pwrite==0;pselx==0;penable==0;pwdata==0;paddr==0;};
			gen2bfm.put(tx);

			for(int i=0;i<100;i++)begin
			tx=new();
			tx.randomize with {pwrite==0;pselx==1;penable==0;pwdata==0;paddr==i;};
			gen2bfm.put(tx);
			tx=new();
			tx.randomize with {pwrite==0;pselx==1;penable==1;pwdata==0;paddr==i;};
			gen2bfm.put(tx);
			i=i+1;
			//$display("i=%0d",i);
		end
		end
	endtask

	task run(mailbox gen2bfm);
		run_write(gen2bfm);
		run_read(gen2bfm);
	endtask
endclass
