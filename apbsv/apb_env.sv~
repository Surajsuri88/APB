class apb_env;
	mailbox gen2bfm;
	mailbox mon2sco;
	mailbox mon2cov;

	apb_gen gen;
	apb_bfm bfm;
	apb_mon mon;
	apb_sco sco;
	apb_cov cov;


	task run(virtual apb_intf vif);
		fork
			gen2bfm=new();
			mon2sco=new();
			mon2cov=new();

			gen=new();
			bfm=new();
			mon=new();
			sco=new();
			cov=new();

			gen.run(gen2bfm);
			bfm.run(gen2bfm,vif);
			mon.run(mon2sco,mon2cov,vif);
			sco.run(mon2sco);
			cov.run(mon2cov);
		join
	endtask
endclass
