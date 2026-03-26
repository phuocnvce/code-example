//***********************************************************************
//    Copyright (c) 2016 Corigine, Inc.
//    All Rights Reserved.
//***********************************************************************
//-----------------------------------------------------------------------
// File:        dev_env.svh
// Auther:      Yangyang Ren (yangyang.ren@corigine.com)
// Created:     11:13:36, Jan 28, 2021
//-----------------------------------------------------------------------
// Abstract:    ADD DESCRIPTION HERE
//
//-----------------------------------------------------------------------
`ifndef DEV_ENV_SVH
`define DEV_ENV_SVH
/*
Class: dev_env
	this is the usb device controller top uvm_env, usb2/3_sub_env and dcd_sub_env will be constructed by this class,
  dev_sb also be constructed to check traffic between DCD and usb2/3 host vip. this environment is configured by
  dev_env_cfg object, get from uvm_config_db
*/
class dev_env extends uvm_env;

	/*
	Properties: env_cfg, dcd_sub_env, u2/3_sub_env, sb

	env_cfg		  - <dev_env_cfg>	    // top environment configuration object, get from uvm_config_db
	dcd_sub_env - <dcd_env>			    // DCD sub environment
	u3_hst_ag	  - <usb3_hst_agent>	// usb3 hst agent 
	u2_hst_ag	  - <usb2_hst_agent>	// usb2 hst agent
	sb			    - <dev_sb>          // device scoreboard, used to check traffic between DCD and usb2/3 host vip
	*/
  //----------------------------------------------------------
  // Data Members
  //----------------------------------------------------------
	dev_env_cfg						env_cfg;

  //----------------------------------------------------------
  // Component Members
  //----------------------------------------------------------
//	apb_sub_env						apb_env; // apb bfm if use ahb interface to access register
//	ahb_sub_env						ahb_env; // ahb bfm if use ahb interface to access register
	axi_sub_env						axi_env;
	usb3_hst_agent			  u3_hst_ag;
	usb2_hst_agent			  u2_hst_ag;
  usb2_hub_agent        u2_hub_ag;
	dcd_env							  dcd_sub_env;
	dev_scoreboard				sb;
  usb3_tb_sb_pkt        tx_pkt_sb;
  usb3_tb_sb_pkt        rx_pkt_sb;
  
  `ifdef ASF_EN
//	//env for asf 
//	asf_env               asf_sub_env;
  `endif
  //usb3_tb_dut_mon     dut_mon;
  ral_sys_TOP           ral_top;
  axi_reg_adapter       axi_adapter;
//  aahb_uvm_mem_adapter  ahb_adapter;
//  aapb_uvm_mem_adapter  apb_adapter;

  // coverage
//  usb2_pl_coverage      u2_pl_cov;
//	usb3_pl_coverage      pl_cov;
//	usb3_pl_coverage_new  pl_cov_new;
//	usb3_link_coverage    link_cov;
  

  // UVM Factory Registration Macro
  `uvm_component_utils_begin( dev_env )
    `uvm_field_object(env_cfg, UVM_ALL_ON)
  `uvm_component_utils_end

  //----------------------------------------------------------
  // Standard UVM Methods
  //----------------------------------------------------------
  extern function new (string name = "dev_env", uvm_component parent = null);
  extern virtual function void build_phase (uvm_phase phase);
  extern virtual function void connect_phase(uvm_phase phase);
	extern virtual function void start_of_simulation_phase(uvm_phase phase);
	extern virtual task run_phase(uvm_phase phase);
	extern task update_cfg_addr_fields();  

endclass : dev_env

//------------------------------------------------------------
// New Function
//------------------------------------------------------------
function dev_env::new (string name = "dev_env", uvm_component parent = null);
  super.new( name, parent );
endfunction : new

//------------------------------------------------------------
// Build_phase Function
//------------------------------------------------------------
/* in this construct function, get env_cfg objection, and create 
   all sub env and scoreboard dut behavior model also be created 
   if run with vip2vip mode */
function void dev_env::build_phase (uvm_phase phase);

  `COR_INFO("DEV_ENV: build_phase starting", UVM_LOW)
  super.build_phase(phase);
  // get env_cfg
	assert(uvm_config_db#(dev_env_cfg)::get(this, "", "env_cfg", env_cfg)) else
	  `uvm_fatal(get_name(), "Can't get env_cfg from uvm_config_db. Have you set it ?")

	// create usb3_hst_agent and set some config for it
	u3_hst_ag = usb3_hst_agent::type_id::create("u3_hst_ag", this);
	uvm_config_db#(int)::set( this, "u3_hst_ag.drv", "dev_type", AUSB_HOST );
	uvm_config_db#(usb3_hst_agent_config)::set(this, "u3_hst_ag", "u3_agent_cfg", env_cfg.u3_agent_cfg);

	// create usb2_hst_agent and set some config for it
	u2_hst_ag = usb2_hst_agent::type_id::create("u2_hst_ag", this);
	uvm_config_db#(int)::set( this, "u2_hst_ag.drv", "dev_type", AUSB_HOST );
	uvm_config_db#(usb2_hst_agent_config)::set(this, "u2_hst_ag", "u2_agent_cfg", env_cfg.u2_agent_cfg);
	uvm_config_db#(int)::set(this, "u2_hst_ag", "ulp_mode", env_cfg.usb2_ulp_mode);

  // create usb2_hub_agent and set some config for it 
  if (env_cfg.usb2_hub_mode) begin
    `COR_INFO("Start USB2_HUB_MODE", UVM_LOW)
    u2_hub_ag = usb2_hub_agent::type_id::create("u2_hub_ag", this);
		uvm_config_db#(int)::set(this, "u2_hub_ag", "speed",  env_cfg.usb2_hub_speed);
		uvm_config_db#(int)::set(this, "u2_hub_ag", "dsp_num", env_cfg.usb2_dev_num);    
	  uvm_config_db#(usb2_hub_agent_config)::set(this, "u2_hub_ag", "u2_hub_cfg", env_cfg.u2_hub_agent_cfg);
  end

	axi_env = axi_sub_env::type_id::create("axi_env", this);
	uvm_config_db#(axi_agent_config)::set(this, "axi_env.axi_mst_ag", "axi_agent_cfg", env_cfg.axi_mst_agent_cfg);
	uvm_config_db#(axi_agent_config)::set(this, "axi_env.axi_slv_ag", "axi_agent_cfg", env_cfg.axi_slv_agent_cfg);

  `ifdef AHB_REG_IF
//	  ahb_env = ahb_sub_env::type_id::create("ahb_env", this);
  `elsif APB_REG_IF
//	  apb_env = apb_sub_env::type_id::create("apb_env", this);
  `endif

  `ifdef ASF_EN
//	//create asf_env
//	asf_sub_env = asf_env::type_id::create("asf_sub_env", this);
  `endif

	uvm_config_db#(usb_dev_cfg)::set(this, "dcd_sub_env", "cfg", env_cfg.dev_cfg);
	dcd_sub_env = dcd_env::type_id::create("dcd_sub_env", this);

	sb = dev_scoreboard::type_id::create("sb", this);

  //dut_mon = new ("dut_mon", this);

  ral_top = new("ral_top");
  ral_top.configure(null,"");
  ral_top.build();
  ral_top.lock_model();
  ral_top.reset();

  axi_adapter = axi_reg_adapter::type_id::create("axi_adapter");
//  ahb_adapter = aahb_uvm_mem_adapter::type_id::create("ahb_adapter");
//  apb_adapter = aapb_uvm_mem_adapter::type_id::create("apb_adapter");

  
  // coverage create
//  u2_pl_cov  = usb2_pl_coverage::type_id::create("u2_pl_cov", this);
//	pl_cov     = usb3_pl_coverage::type_id::create("pl_cov", this);
//	pl_cov_new = usb3_pl_coverage_new::type_id::create("pl_cov_new", this);
//	link_cov   = usb3_link_coverage::type_id::create("link_cov", this);

  tx_pkt_sb = new ("tx_pkt_sb", this);
  rx_pkt_sb = new ("rx_pkt_sb", this);

  `COR_INFO("DEV_ENV: build_phase finishing", UVM_LOW)
  
endfunction : build_phase

//------------------------------------------------------------
// Connect_phase Function
//------------------------------------------------------------
function void dev_env::connect_phase(uvm_phase phase);

  `COR_INFO("DEV_ENV: connect_phase starting", UVM_LOW)
  super.connect_phase(phase);

	axi_env.dcd_mem_handler = dcd_sub_env.mem_handler;
	dcd_sub_env.mem_handler.axi = axi_env;

	//dcd_sub_env.commit_data_ap.connect(sb.dcd_commit_data_exp);
	dcd_sub_env.dcd.td_done_ap.connect(sb.dcd_td_exp);
	sb.dcd = dcd_sub_env.dcd;

	u2_hst_ag.commit_data_ap.connect(sb.hst_commit_data_exp);
	u3_hst_ag.commit_data_ap.connect(sb.hst_commit_data_exp);
  //if (env_cfg.usb2_hub_mode) begin
  //  u2_hub_ag.commit_data_ap.connect(sb.hst_commit_data_exp);
  //end

  
  ral_top.default_map.set_auto_predict(1);

  `ifdef AHB_REG_IF
//    ral_top.default_map.set_sequencer(ahb_env.mst.sequencer, ahb_adapter);
  `elsif APB_REG_IF
//    ral_top.default_map.set_sequencer(apb_env.brdg.sequencer,apb_adapter);
  `else
    ral_top.default_map.set_sequencer(axi_env.axi_mst_ag.sequencer,axi_adapter);
  `endif

	dcd_sub_env.dcd.dev_ral = this.ral_top;

  `ifdef ASF_EN
//	asf_sub_env.dev_ral = this.ral_top;
  `endif
  // connect u3_hst_ag to u3_pkt_sb
  if (env_cfg.enable_usb3_port_sb) begin
    u3_hst_ag.rx_pkt_ap.connect (tx_pkt_sb.rx_imp);
    u3_hst_ag.tx_pkt_ap.connect (rx_pkt_sb.tx_imp);
    u3_hst_ag.rx_lnkcmd_ap.connect (tx_pkt_sb.lnkcmd_imp);
    tx_pkt_sb.cfg.active = 1;
    rx_pkt_sb.cfg.active = 1;
  end
  
  // coverage connect
//  u2_hst_ag.pkt_ap.connect (u2_pl_cov.packet_imp);

//  u3_hst_ag.rx_pkt_ap.connect (pl_cov.rx_packet_imp);
//  u3_hst_ag.tx_pkt_ap.connect (pl_cov.tx_packet_imp);
//  u3_hst_ag.rx_pkt_ap.connect (pl_cov_new.rx_packet_imp);
//  u3_hst_ag.tx_pkt_ap.connect (pl_cov_new.tx_packet_imp);

//  u3_hst_ag.rx_pkt_ap.connect (link_cov.rx_packet_lnk_imp);
//  u3_hst_ag.tx_pkt_ap.connect (link_cov.tx_packet_lnk_imp);
//  u3_hst_ag.rx_lnkcmd_ap.connect (link_cov.rx_lnkcmd_imp);
//  u3_hst_ag.tx_lnkcmd_ap.connect (link_cov.tx_lnkcmd_imp);

  `COR_INFO("DEV_ENV: connect_phase finishing", UVM_LOW)
  
endfunction: connect_phase

//------------------------------------------------------------
// Start_of_simulation_phase Function
//------------------------------------------------------------
function void dev_env::start_of_simulation_phase(uvm_phase phase);

  `COR_INFO("DEV_ENV: start_of_simulation_phase starting", UVM_LOW)
		super.start_of_simulation_phase(phase);
		check_config_usage(1);

  `COR_INFO("DEV_ENV: start_of_simulation_phase finishing", UVM_LOW)
endfunction: start_of_simulation_phase

//------------------------------------------------------------
// Run_phase Task
//------------------------------------------------------------
task dev_env::run_phase(uvm_phase phase);

  `COR_INFO("DEV_ENV: run_phase starting", UVM_LOW)
	phase.raise_objection(this, "dev_env run_phase");

  fork

		begin //{
			if (env_cfg.usb2_hub_mode) begin
				wait (u2_hub_ag.bfm.ports.size());
				wait (u2_hub_ag.bfm.ports[0].dspt_dev_g != null);
				#1;
				u2_hub_ag.bfm.ports[0].dspt_dev_g.cfg_array[0].intf_array[0].ept_array[0].bInterval=1;
		  end
		end //}

    begin
      if (env_cfg.usb2_hub_mode) begin
        update_cfg_addr_fields();
      end
    end

  join_none

	phase.drop_objection(this, "dev_env run_phase");

  `COR_INFO("DEV_ENV: run_phase finishing", UVM_LOW)
endtask: run_phase

//------------------------------------------------------------
// Run_phase Task
//------------------------------------------------------------
/*
Task: update_cfg_addr_feilds
	this task used to update xhci_env_cfg's device address fields base on simulation run results,
*/
task dev_env::update_cfg_addr_fields();
	
	fork
		begin
			wait (u2_hub_ag.bfm.ports.size());
			u2_hub_ag.bfm.ports[0].wait_event("event_reset");
			#1ps;
			env_cfg.usb2_hub_dspt = u2_hub_ag.bfm.ports[0].dspt_dev_g;
		end
		begin
			wait (u2_hub_ag.bfm.ports.size());
			wait(u2_hub_ag.bfm.ports[0].device_address_g != 0);
			env_cfg.usb2_hub_addr = u2_hub_ag.bfm.ports[0].device_address_g;
		end
	join

endtask: update_cfg_addr_fields

`endif //DEV_ENV_SVH
