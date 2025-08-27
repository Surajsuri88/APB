class apb_sco extends uvm_scoreboard;
	`uvm_component_utils(apb_sco)

	function new(string name="",uvm_component parent=null);
		super.new(name,parent);
	endfunction

	uvm_tlm_analysis_fifo#(apb_tx) scotlm;
	apb_tx tx;
	bit [31:0]xmem[1000];

	int pcount=0;
	int fcount=0;

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		scotlm=new("scotlm",this);
	endfunction

	task run_phase(uvm_phase phase);
		super.run_phase(phase);

		forever begin
			scotlm.get(tx);

			if(tx.pwrite==1)begin
				xmem[tx.paddr]=tx.pwdata;
				//$display("sco passcount=%0d  failcount=%0d   time=%0t\n",pcount,fcount,$time);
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
