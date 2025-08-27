class apb_sco;
	apb_tx tx;
	bit [31:0]xmem[1000];

	int pcount=0;
	int fcount=0;

	task run(mailbox mon2sco);
		forever begin
			mon2sco.get(tx);

			if(tx.pwrite==1)begin
				xmem[tx.paddr]=tx.pwdata;
			end
			else begin
				if(xmem[tx.paddr]==tx.prdata)begin
					pcount=pcount+1;
					$display("sco pass passcount=%0d  failcount=%0d   time=%0t\n",pcount,fcount,$time);
				end
				else begin
					fcount=fcount+1;
					$display("sco fail passcount=%0d  failcount=%0d   time=%0t\n",pcount,fcount,$time);
				end
			end
		end

	endtask
endclass
