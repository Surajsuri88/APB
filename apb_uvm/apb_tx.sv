class apb_tx extends uvm_sequence_item;
	`uvm_object_utils(apb_tx)

	function new(string name="");
		super.new(name);
	endfunction
	bit preset;
	rand logic [31:0] paddr;
	rand logic [31:0] pwdata;
	rand logic pwrite;
	rand logic pselx;
	rand logic penable;
	logic [31:0] prdata;
	logic pready;
endclass
