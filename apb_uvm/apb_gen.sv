class apb_seq extends uvm_sequence#(apb_tx);
	`uvm_object_utils(apb_seq)

	function new(string name="");
		super.new(name);
	endfunction

	task body();
		`uvm_do_with(req,{pwrite==1;pselx==0;penable==0;pwdata==0;paddr==0;});
		for(int i=0;i<100;i++)begin
			`uvm_do_with(req,{pwrite==1;pselx==1;penable==0;pwdata==i;paddr==i;});
			`uvm_do_with(req,{pwrite==1;pselx==1;penable==1;pwdata==i;paddr==i;});
		end

		`uvm_do_with(req,{pwrite==0;pselx==0;penable==0;pwdata==0;paddr==0;});
		for(int i=0;i<100;i++)begin
			`uvm_do_with(req,{pwrite==0;pselx==1;penable==0;pwdata==i;paddr==i;});
			`uvm_do_with(req,{pwrite==0;pselx==1;penable==1;pwdata==i;paddr==i;});
		end
	endtask
endclass


