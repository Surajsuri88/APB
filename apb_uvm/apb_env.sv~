class apb_env extends uvm_env;
	`uvm_component_utils(apb_env)

	function new(string name="",uvm_component parent=null);
		super.new(name,parent);
	endfunction

	apb_sqr sqr;
	apb_drv drv;
	apb_mon mon;
	apb_sco sco;
	apb_cov cov;

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		sqr=apb_sqr::type_id::create("sqr",this);
		drv=apb_drv::type_id::create("drv",this);
		mon=apb_mon::type_id::create("mon",this);
		sco=apb_sco::type_id::create("sco",this);
		cov=apb_cov::type_id::create("cov",this);
	endfunction

	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
		drv.seq_item_port.connect(sqr.seq_item_export);
		mon.montlm.connect(sco.scotlm.analysis_export);
		mon.montlm.connect(cov.analysis_export);
	endfunction

endclass
