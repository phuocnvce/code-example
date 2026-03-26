`ifndef RAL_TOP
`define RAL_TOP

import uvm_pkg::*;

`ifdef ASF_EN
`include "reg_model_asf.sv"
`endif

class ral_reg_TOP_mmio_CAPABILITY extends uvm_reg;
	uvm_reg_field VERSION;
	uvm_reg_field OBEPN;
	uvm_reg_field IBEPN;
	uvm_reg_field MAX_INT;
	uvm_reg_field G1S;
	uvm_reg_field G2S;
	uvm_reg_field ISOS;
	uvm_reg_field STREAMS;

	function new(string name = "TOP_mmio_CAPABILITY");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.VERSION = uvm_reg_field::type_id::create("VERSION",,get_full_name());
      this.VERSION.configure(this, 8, 0, "RO", 0, 1, 1, 0, 1);
      this.OBEPN = uvm_reg_field::type_id::create("OBEPN",,get_full_name());
      this.OBEPN.configure(this, 4, 8, "RO", 0, 4, 1, 0, 0);
      this.IBEPN = uvm_reg_field::type_id::create("IBEPN",,get_full_name());
      this.IBEPN.configure(this, 4, 12, "RO", 0, 4, 1, 0, 0);
      this.MAX_INT = uvm_reg_field::type_id::create("MAX_INT",,get_full_name());
      this.MAX_INT.configure(this, 11, 16, "RO", 0, 1, 1, 0, 0);
      this.G1S = uvm_reg_field::type_id::create("G1S",,get_full_name());
      this.G1S.configure(this, 1, 27, "RO", 0, 1, 1, 0, 0);
      this.G2S = uvm_reg_field::type_id::create("G2S",,get_full_name());
      this.G2S.configure(this, 1, 28, "RO", 0, 1, 1, 0, 0);
      this.ISOS = uvm_reg_field::type_id::create("ISOS",,get_full_name());
      this.ISOS.configure(this, 1, 29, "RO", 0, 1, 1, 0, 0);
      this.STREAMS = uvm_reg_field::type_id::create("STREAMS",,get_full_name());
      this.STREAMS.configure(this, 1, 30, "RO", 0, 0, 1, 0, 0);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_CAPABILITY)

endclass : ral_reg_TOP_mmio_CAPABILITY


class ral_reg_TOP_mmio_CONFIG_0 extends uvm_reg;
	rand uvm_reg_field MAX_SPEED;
	rand uvm_reg_field U3_DISABLE_CNT_LIMIT;

	function new(string name = "TOP_mmio_CONFIG_0");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.MAX_SPEED = uvm_reg_field::type_id::create("MAX_SPEED",,get_full_name());
      this.MAX_SPEED.configure(this, 4, 0, "RW", 0, 5, 1, 0, 0);
      this.U3_DISABLE_CNT_LIMIT = uvm_reg_field::type_id::create("U3_DISABLE_CNT_LIMIT",,get_full_name());
      this.U3_DISABLE_CNT_LIMIT.configure(this, 4, 4, "RW", 0, 8, 1, 0, 0);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_CONFIG_0)

endclass : ral_reg_TOP_mmio_CONFIG_0


class ral_reg_TOP_mmio_CONFIG_1 extends uvm_reg;
	rand uvm_reg_field CSCEE;
	rand uvm_reg_field PECEE;
	rand uvm_reg_field PPCEE;
	rand uvm_reg_field PRCEE;
	rand uvm_reg_field PLCEE;
	rand uvm_reg_field CECEE;
	rand uvm_reg_field U3EPLCE;
	rand uvm_reg_field L1EPLCE;
	rand uvm_reg_field U3RPLCE;
	rand uvm_reg_field L1RPLCE;
	rand uvm_reg_field IPLCE;
	rand uvm_reg_field U3RNRPLCE;
	rand uvm_reg_field U2RNRPLCE;
	rand uvm_reg_field SETUPEE;
	rand uvm_reg_field STOPLIEE;
	rand uvm_reg_field HALTLIEE;
	rand uvm_reg_field DISABLEDLIEE;
	rand uvm_reg_field DISABLEDEE;

	function new(string name = "TOP_mmio_CONFIG_1");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.CSCEE = uvm_reg_field::type_id::create("CSCEE",,get_full_name());
      this.CSCEE.configure(this, 1, 0, "RW", 0, 1, 1, 0, 0);
      this.PECEE = uvm_reg_field::type_id::create("PECEE",,get_full_name());
      this.PECEE.configure(this, 1, 1, "RW", 0, 1, 1, 0, 0);
      this.PPCEE = uvm_reg_field::type_id::create("PPCEE",,get_full_name());
      this.PPCEE.configure(this, 1, 3, "RW", 0, 1, 1, 0, 0);
      this.PRCEE = uvm_reg_field::type_id::create("PRCEE",,get_full_name());
      this.PRCEE.configure(this, 1, 4, "RW", 0, 1, 1, 0, 0);
      this.PLCEE = uvm_reg_field::type_id::create("PLCEE",,get_full_name());
      this.PLCEE.configure(this, 1, 5, "RW", 0, 1, 1, 0, 0);
      this.CECEE = uvm_reg_field::type_id::create("CECEE",,get_full_name());
      this.CECEE.configure(this, 1, 6, "RW", 0, 1, 1, 0, 0);
      this.U3EPLCE = uvm_reg_field::type_id::create("U3EPLCE",,get_full_name());
      this.U3EPLCE.configure(this, 1, 8, "RW", 0, 1, 1, 0, 0);
      this.L1EPLCE = uvm_reg_field::type_id::create("L1EPLCE",,get_full_name());
      this.L1EPLCE.configure(this, 1, 9, "RW", 0, 0, 1, 0, 0);
      this.U3RPLCE = uvm_reg_field::type_id::create("U3RPLCE",,get_full_name());
      this.U3RPLCE.configure(this, 1, 10, "RW", 0, 1, 1, 0, 0);
      this.L1RPLCE = uvm_reg_field::type_id::create("L1RPLCE",,get_full_name());
      this.L1RPLCE.configure(this, 1, 11, "RW", 0, 0, 1, 0, 0);
      this.IPLCE = uvm_reg_field::type_id::create("IPLCE",,get_full_name());
      this.IPLCE.configure(this, 1, 12, "RW", 0, 1, 1, 0, 0);
      this.U3RNRPLCE = uvm_reg_field::type_id::create("U3RNRPLCE",,get_full_name());
      this.U3RNRPLCE.configure(this, 1, 13, "RW", 0, 0, 1, 0, 0);
      this.U2RNRPLCE = uvm_reg_field::type_id::create("U2RNRPLCE",,get_full_name());
      this.U2RNRPLCE.configure(this, 1, 14, "RW", 0, 1, 1, 0, 0);
      this.SETUPEE = uvm_reg_field::type_id::create("SETUPEE",,get_full_name());
      this.SETUPEE.configure(this, 1, 16, "RW", 0, 0, 1, 0, 0);
      this.STOPLIEE = uvm_reg_field::type_id::create("STOPLIEE",,get_full_name());
      this.STOPLIEE.configure(this, 1, 17, "RW", 0, 0, 1, 0, 0);
      this.HALTLIEE = uvm_reg_field::type_id::create("HALTLIEE",,get_full_name());
      this.HALTLIEE.configure(this, 1, 18, "RW", 0, 0, 1, 0, 0);
      this.DISABLEDLIEE = uvm_reg_field::type_id::create("DISABLEDLIEE",,get_full_name());
      this.DISABLEDLIEE.configure(this, 1, 19, "RW", 0, 0, 1, 0, 0);
      this.DISABLEDEE = uvm_reg_field::type_id::create("DISABLEDEE",,get_full_name());
      this.DISABLEDEE.configure(this, 1, 20, "RW", 0, 1, 1, 0, 0);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_CONFIG_1)

endclass : ral_reg_TOP_mmio_CONFIG_1


class ral_reg_TOP_mmio_CONTROL extends uvm_reg;
	rand uvm_reg_field RS;
	rand uvm_reg_field SOFT_RESET;
	rand uvm_reg_field INT_EN;
	rand uvm_reg_field SYS_ERR_EN;
	rand uvm_reg_field CSS;
	rand uvm_reg_field CRS;
	rand uvm_reg_field EWE;
	rand uvm_reg_field KEEP_CONNECT;

	function new(string name = "TOP_mmio_CONTROL");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.RS = uvm_reg_field::type_id::create("RS",,get_full_name());
      this.RS.configure(this, 1, 0, "RW", 0, 0, 1, 0, 0);
      this.SOFT_RESET = uvm_reg_field::type_id::create("SOFT_RESET",,get_full_name());
      this.SOFT_RESET.configure(this, 1, 1, "RW", 0, 0, 1, 0, 0);
      this.INT_EN = uvm_reg_field::type_id::create("INT_EN",,get_full_name());
      this.INT_EN.configure(this, 1, 2, "RW", 0, 0, 1, 0, 0);
      this.SYS_ERR_EN = uvm_reg_field::type_id::create("SYS_ERR_EN",,get_full_name());
      this.SYS_ERR_EN.configure(this, 1, 3, "RW", 0, 0, 1, 0, 0);
      this.CSS = uvm_reg_field::type_id::create("CSS",,get_full_name());
      this.CSS.configure(this, 1, 8, "RW", 0, 0, 1, 0, 0);
      this.CRS = uvm_reg_field::type_id::create("CRS",,get_full_name());
      this.CRS.configure(this, 1, 9, "RW", 0, 0, 1, 0, 0);
      this.EWE = uvm_reg_field::type_id::create("EWE",,get_full_name());
      this.EWE.configure(this, 1, 10, "RW", 0, 0, 1, 0, 0);
      this.KEEP_CONNECT = uvm_reg_field::type_id::create("KEEP_CONNECT",,get_full_name());
      this.KEEP_CONNECT.configure(this, 1, 11, "RW", 0, 0, 1, 0, 0);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_CONTROL)

endclass : ral_reg_TOP_mmio_CONTROL


class ral_reg_TOP_mmio_STATUS extends uvm_reg;
	uvm_reg_field CTRL_HALTED;
	rand uvm_reg_field SYS_ERR;
	rand uvm_reg_field EINT;
	rand uvm_reg_field PCD;
	uvm_reg_field SSS;
	uvm_reg_field RSS;
	uvm_reg_field CNR;

	function new(string name = "TOP_mmio_STATUS");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.CTRL_HALTED = uvm_reg_field::type_id::create("CTRL_HALTED",,get_full_name());
      this.CTRL_HALTED.configure(this, 1, 0, "RO", 0, 1, 1, 0, 0);
      this.SYS_ERR = uvm_reg_field::type_id::create("SYS_ERR",,get_full_name());
      this.SYS_ERR.configure(this, 1, 2, "W1C", 0, 0, 1, 0, 0);
      this.EINT = uvm_reg_field::type_id::create("EINT",,get_full_name());
      this.EINT.configure(this, 1, 3, "W1C", 0, 0, 1, 0, 0);
      this.PCD = uvm_reg_field::type_id::create("PCD",,get_full_name());
      this.PCD.configure(this, 1, 4, "W1C", 0, 0, 1, 0, 0);
      this.SSS = uvm_reg_field::type_id::create("SSS",,get_full_name());
      this.SSS.configure(this, 1, 8, "RO", 0, 0, 1, 0, 0);
      this.RSS = uvm_reg_field::type_id::create("RSS",,get_full_name());
      this.RSS.configure(this, 1, 9, "RO", 0, 0, 1, 0, 0);
      this.CNR = uvm_reg_field::type_id::create("CNR",,get_full_name());
      this.CNR.configure(this, 1, 11, "RO", 0, 0, 1, 0, 0);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_STATUS)

endclass : ral_reg_TOP_mmio_STATUS


class ral_reg_TOP_mmio_DCBAPLO extends uvm_reg;
	rand uvm_reg_field DCBAPLO;

	function new(string name = "TOP_mmio_DCBAPLO");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.DCBAPLO = uvm_reg_field::type_id::create("DCBAPLO",,get_full_name());
      this.DCBAPLO.configure(this, 26, 6, "RW", 0, 0, 1, 0, 1);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_DCBAPLO)

endclass : ral_reg_TOP_mmio_DCBAPLO


class ral_reg_TOP_mmio_DCBAPHI extends uvm_reg;
	rand uvm_reg_field DCBAPHI;

	function new(string name = "TOP_mmio_DCBAPHI");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.DCBAPHI = uvm_reg_field::type_id::create("DCBAPHI",,get_full_name());
      this.DCBAPHI.configure(this, 32, 0, "RW", 0, 0, 1, 0, 1);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_DCBAPHI)

endclass : ral_reg_TOP_mmio_DCBAPHI


class ral_reg_TOP_mmio_PORTSC extends uvm_reg;
	uvm_reg_field CCS;
	rand uvm_reg_field PED;
	uvm_reg_field PP;
	uvm_reg_field PR;
	rand uvm_reg_field PLS;
	uvm_reg_field SPEED;
	rand uvm_reg_field LWS;
	rand uvm_reg_field CSC;
	rand uvm_reg_field PEC;
	rand uvm_reg_field PPC;
	rand uvm_reg_field PRC;
	rand uvm_reg_field PLC;
	rand uvm_reg_field CEC;
	rand uvm_reg_field WCE;
	rand uvm_reg_field WDE;
	uvm_reg_field WPR;

	function new(string name = "TOP_mmio_PORTSC");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.CCS = uvm_reg_field::type_id::create("CCS",,get_full_name());
      this.CCS.configure(this, 1, 0, "RO", 0, 0, 1, 0, 0);
      this.PED = uvm_reg_field::type_id::create("PED",,get_full_name());
      this.PED.configure(this, 1, 1, "RW", 0, 0, 1, 0, 0);
      this.PP = uvm_reg_field::type_id::create("PP",,get_full_name());
      this.PP.configure(this, 1, 3, "RO", 0, 0, 1, 0, 0);
      this.PR = uvm_reg_field::type_id::create("PR",,get_full_name());
      this.PR.configure(this, 1, 4, "RO", 0, 0, 1, 0, 0);
      this.PLS = uvm_reg_field::type_id::create("PLS",,get_full_name());
      this.PLS.configure(this, 4, 5, "RW", 0, 5, 1, 0, 0);
      this.SPEED = uvm_reg_field::type_id::create("SPEED",,get_full_name());
      this.SPEED.configure(this, 4, 10, "RO", 0, 0, 1, 0, 0);
      this.LWS = uvm_reg_field::type_id::create("LWS",,get_full_name());
      this.LWS.configure(this, 1, 16, "RW", 0, 0, 1, 0, 0);
      this.CSC = uvm_reg_field::type_id::create("CSC",,get_full_name());
      this.CSC.configure(this, 1, 17, "W1C", 0, 0, 1, 0, 0);
      this.PEC = uvm_reg_field::type_id::create("PEC",,get_full_name());
      this.PEC.configure(this, 1, 18, "W1C", 0, 0, 1, 0, 0);
      this.PPC = uvm_reg_field::type_id::create("PPC",,get_full_name());
      this.PPC.configure(this, 1, 20, "W1C", 0, 0, 1, 0, 0);
      this.PRC = uvm_reg_field::type_id::create("PRC",,get_full_name());
      this.PRC.configure(this, 1, 21, "W1C", 0, 0, 1, 0, 0);
      this.PLC = uvm_reg_field::type_id::create("PLC",,get_full_name());
      this.PLC.configure(this, 1, 22, "W1C", 0, 0, 1, 0, 0);
      this.CEC = uvm_reg_field::type_id::create("CEC",,get_full_name());
      this.CEC.configure(this, 1, 23, "W1C", 0, 0, 1, 0, 0);
      this.WCE = uvm_reg_field::type_id::create("WCE",,get_full_name());
      this.WCE.configure(this, 1, 25, "RW", 0, 0, 1, 0, 0);
      this.WDE = uvm_reg_field::type_id::create("WDE",,get_full_name());
      this.WDE.configure(this, 1, 26, "RW", 0, 0, 1, 0, 0);
      this.WPR = uvm_reg_field::type_id::create("WPR",,get_full_name());
      this.WPR.configure(this, 1, 31, "RO", 0, 0, 1, 0, 0);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_PORTSC)

endclass : ral_reg_TOP_mmio_PORTSC


class ral_reg_TOP_mmio_U3PORTPMSC extends uvm_reg;
	rand uvm_reg_field U1TO;
	rand uvm_reg_field U2TO;
	uvm_reg_field FLA;
	rand uvm_reg_field U1_INIT_EN;
	rand uvm_reg_field U2_INIT_EN;
	rand uvm_reg_field U1_ACC_EN;
	rand uvm_reg_field U2_ACC_EN;
	uvm_reg_field U1U2TO;

	function new(string name = "TOP_mmio_U3PORTPMSC");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.U1TO = uvm_reg_field::type_id::create("U1TO",,get_full_name());
      this.U1TO.configure(this, 8, 0, "RW", 0, 0, 1, 0, 1);
      this.U2TO = uvm_reg_field::type_id::create("U2TO",,get_full_name());
      this.U2TO.configure(this, 8, 8, "RW", 0, 0, 1, 0, 1);
      this.FLA = uvm_reg_field::type_id::create("FLA",,get_full_name());
      this.FLA.configure(this, 1, 16, "RO", 0, 0, 1, 0, 0);
      this.U1_INIT_EN = uvm_reg_field::type_id::create("U1_INIT_EN",,get_full_name());
      this.U1_INIT_EN.configure(this, 1, 20, "RW", 0, 0, 1, 0, 0);
      this.U2_INIT_EN = uvm_reg_field::type_id::create("U2_INIT_EN",,get_full_name());
      this.U2_INIT_EN.configure(this, 1, 21, "RW", 0, 0, 1, 0, 0);
      this.U1_ACC_EN = uvm_reg_field::type_id::create("U1_ACC_EN",,get_full_name());
      this.U1_ACC_EN.configure(this, 1, 22, "RW", 0, 1, 1, 0, 0);
      this.U2_ACC_EN = uvm_reg_field::type_id::create("U2_ACC_EN",,get_full_name());
      this.U2_ACC_EN.configure(this, 1, 23, "RW", 0, 1, 1, 0, 0);
      this.U1U2TO = uvm_reg_field::type_id::create("U1U2TO",,get_full_name());
      this.U1U2TO.configure(this, 8, 24, "RO", 0, 0, 1, 0, 1);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_U3PORTPMSC)

endclass : ral_reg_TOP_mmio_U3PORTPMSC


class ral_reg_TOP_mmio_U2PORTPMSC extends uvm_reg;
	rand uvm_reg_field HBRT;
	rand uvm_reg_field HBDST;
	rand uvm_reg_field LPME;
	rand uvm_reg_field HBRTE;
	rand uvm_reg_field DSE;
	rand uvm_reg_field SE;
	rand uvm_reg_field LPMFA;
	rand uvm_reg_field L1AEE;
	uvm_reg_field HB;
	uvm_reg_field RWE;
	rand uvm_reg_field TM;

	function new(string name = "TOP_mmio_U2PORTPMSC");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.HBRT = uvm_reg_field::type_id::create("HBRT",,get_full_name());
      this.HBRT.configure(this, 4, 0, "RW", 0, 0, 1, 0, 0);
      this.HBDST = uvm_reg_field::type_id::create("HBDST",,get_full_name());
      this.HBDST.configure(this, 4, 4, "RW", 0, 0, 1, 0, 0);
      this.LPME = uvm_reg_field::type_id::create("LPME",,get_full_name());
      this.LPME.configure(this, 1, 8, "RW", 0, 1, 1, 0, 0);
      this.HBRTE = uvm_reg_field::type_id::create("HBRTE",,get_full_name());
      this.HBRTE.configure(this, 1, 9, "RW", 0, 0, 1, 0, 0);
      this.DSE = uvm_reg_field::type_id::create("DSE",,get_full_name());
      this.DSE.configure(this, 1, 10, "RW", 0, 0, 1, 0, 0);
      this.SE = uvm_reg_field::type_id::create("SE",,get_full_name());
      this.SE.configure(this, 1, 11, "RW", 0, 0, 1, 0, 0);
      this.LPMFA = uvm_reg_field::type_id::create("LPMFA",,get_full_name());
      this.LPMFA.configure(this, 1, 12, "RW", 0, 0, 1, 0, 0);
      this.L1AEE = uvm_reg_field::type_id::create("L1AEE",,get_full_name());
      this.L1AEE.configure(this, 1, 13, "RW", 0, 1, 1, 0, 0);
      this.HB = uvm_reg_field::type_id::create("HB",,get_full_name());
      this.HB.configure(this, 4, 16, "RO", 0, 0, 1, 0, 0);
      this.RWE = uvm_reg_field::type_id::create("RWE",,get_full_name());
      this.RWE.configure(this, 1, 20, "RO", 0, 0, 1, 0, 0);
      this.TM = uvm_reg_field::type_id::create("TM",,get_full_name());
      this.TM.configure(this, 4, 28, "RW", 0, 0, 1, 0, 1);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_U2PORTPMSC)

endclass : ral_reg_TOP_mmio_U2PORTPMSC


class ral_reg_TOP_mmio_U3PORTLI extends uvm_reg;
	uvm_reg_field LEC;

	function new(string name = "TOP_mmio_U3PORTLI");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.LEC = uvm_reg_field::type_id::create("LEC",,get_full_name());
      this.LEC.configure(this, 16, 0, "RO", 0, 0, 1, 0, 1);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_U3PORTLI)

endclass : ral_reg_TOP_mmio_U3PORTLI


class ral_reg_TOP_mmio_DOORBELL extends uvm_reg;
	rand uvm_reg_field DBT;
	rand uvm_reg_field SID;

	function new(string name = "TOP_mmio_DOORBELL");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.DBT = uvm_reg_field::type_id::create("DBT",,get_full_name());
      this.DBT.configure(this, 8, 0, "RW", 0, 0, 1, 0, 1);
      this.SID = uvm_reg_field::type_id::create("SID",,get_full_name());
      this.SID.configure(this, 16, 16, "RW", 0, 0, 1, 0, 1);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_DOORBELL)

endclass : ral_reg_TOP_mmio_DOORBELL


class ral_reg_TOP_mmio_MFINDEX extends uvm_reg;
	rand uvm_reg_field MFINDEXSE;
	rand uvm_reg_field MFINDEXOOSIE;
	uvm_reg_field MFINDEXIS;
	rand uvm_reg_field MFINDEXOOSD;
	uvm_reg_field MFINDEX;
	uvm_reg_field MFOFFSET;

	function new(string name = "TOP_mmio_MFINDEX");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.MFINDEXSE = uvm_reg_field::type_id::create("MFINDEXSE",,get_full_name());
      this.MFINDEXSE.configure(this, 1, 0, "RW", 0, 1, 1, 0, 0);
      this.MFINDEXOOSIE = uvm_reg_field::type_id::create("MFINDEXOOSIE",,get_full_name());
      this.MFINDEXOOSIE.configure(this, 1, 1, "RW", 0, 0, 1, 0, 0);
      this.MFINDEXIS = uvm_reg_field::type_id::create("MFINDEXIS",,get_full_name());
      this.MFINDEXIS.configure(this, 1, 2, "RO", 0, 0, 1, 0, 0);
      this.MFINDEXOOSD = uvm_reg_field::type_id::create("MFINDEXOOSD",,get_full_name());
      this.MFINDEXOOSD.configure(this, 1, 3, "W1C", 0, 0, 1, 0, 0);
      this.MFINDEX = uvm_reg_field::type_id::create("MFINDEX",,get_full_name());
      this.MFINDEX.configure(this, 14, 4, "RO", 0, 0, 1, 0, 0);
      this.MFOFFSET = uvm_reg_field::type_id::create("MFOFFSET",,get_full_name());
      this.MFOFFSET.configure(this, 13, 18, "RO", 0, 0, 1, 0, 0);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_MFINDEX)

endclass : ral_reg_TOP_mmio_MFINDEX


class ral_reg_TOP_mmio_PTM_CONTROL extends uvm_reg;
	rand uvm_reg_field LDM_DELAY;

	function new(string name = "TOP_mmio_PTM_CONTROL");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.LDM_DELAY = uvm_reg_field::type_id::create("LDM_DELAY",,get_full_name());
      this.LDM_DELAY.configure(this, 13, 0, "RW", 0, 0, 1, 0, 1);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_PTM_CONTROL)

endclass : ral_reg_TOP_mmio_PTM_CONTROL


class ral_reg_TOP_mmio_PTM_STATUS extends uvm_reg;
	uvm_reg_field MFINDEX_IN_SYNC;
	uvm_reg_field MFINDEX;
	uvm_reg_field MFOFFSET;

	function new(string name = "TOP_mmio_PTM_STATUS");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.MFINDEX_IN_SYNC = uvm_reg_field::type_id::create("MFINDEX_IN_SYNC",,get_full_name());
      this.MFINDEX_IN_SYNC.configure(this, 1, 2, "RO", 0, 0, 1, 0, 0);
      this.MFINDEX = uvm_reg_field::type_id::create("MFINDEX",,get_full_name());
      this.MFINDEX.configure(this, 14, 4, "RO", 0, 0, 1, 0, 0);
      this.MFOFFSET = uvm_reg_field::type_id::create("MFOFFSET",,get_full_name());
      this.MFOFFSET.configure(this, 13, 18, "RO", 0, 0, 1, 0, 0);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_PTM_STATUS)

endclass : ral_reg_TOP_mmio_PTM_STATUS


class ral_reg_TOP_mmio_EP_ENABLED extends uvm_reg;
	rand uvm_reg_field EPE;

	function new(string name = "TOP_mmio_EP_ENABLED");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.EPE = uvm_reg_field::type_id::create("EPE",,get_full_name());
      this.EPE.configure(this, 30, 2, "W1C", 0, 0, 1, 0, 1);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_EP_ENABLED)

endclass : ral_reg_TOP_mmio_EP_ENABLED


class ral_reg_TOP_mmio_EP_RUNNING extends uvm_reg;
	uvm_reg_field EPR;

	function new(string name = "TOP_mmio_EP_RUNNING");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.EPR = uvm_reg_field::type_id::create("EPR",,get_full_name());
      this.EPR.configure(this, 30, 2, "RO", 0, 0, 1, 0, 1);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_EP_RUNNING)

endclass : ral_reg_TOP_mmio_EP_RUNNING


class ral_reg_TOP_mmio_COMMAND_PARAMETER_0 extends uvm_reg;
	rand uvm_reg_field CP0;

	function new(string name = "TOP_mmio_COMMAND_PARAMETER_0");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.CP0 = uvm_reg_field::type_id::create("CP0",,get_full_name());
      this.CP0.configure(this, 32, 0, "RW", 0, 0, 1, 0, 1);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_COMMAND_PARAMETER_0)

endclass : ral_reg_TOP_mmio_COMMAND_PARAMETER_0


class ral_reg_TOP_mmio_COMMAND_PARAMETER_1 extends uvm_reg;
	rand uvm_reg_field CP1;

	function new(string name = "TOP_mmio_COMMAND_PARAMETER_1");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.CP1 = uvm_reg_field::type_id::create("CP1",,get_full_name());
      this.CP1.configure(this, 32, 0, "RW", 0, 0, 1, 0, 1);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_COMMAND_PARAMETER_1)

endclass : ral_reg_TOP_mmio_COMMAND_PARAMETER_1


class ral_reg_TOP_mmio_COMMAND_CONTROL extends uvm_reg;
	rand uvm_reg_field ACTIVE;
	rand uvm_reg_field IOC;
	rand uvm_reg_field TYPE;
	uvm_reg_field STATUS;

	function new(string name = "TOP_mmio_COMMAND_CONTROL");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.ACTIVE = uvm_reg_field::type_id::create("ACTIVE",,get_full_name());
      this.ACTIVE.configure(this, 1, 0, "RW", 0, 0, 1, 0, 0);
      this.IOC = uvm_reg_field::type_id::create("IOC",,get_full_name());
      this.IOC.configure(this, 1, 1, "RW", 0, 0, 1, 0, 0);
      this.TYPE = uvm_reg_field::type_id::create("TYPE",,get_full_name());
      this.TYPE.configure(this, 4, 4, "RW", 0, 0, 1, 0, 0);
      this.STATUS = uvm_reg_field::type_id::create("STATUS",,get_full_name());
      this.STATUS.configure(this, 4, 16, "RO", 0, 0, 1, 0, 1);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_COMMAND_CONTROL)

endclass : ral_reg_TOP_mmio_COMMAND_CONTROL


class ral_reg_TOP_mmio_ODB_CAPABILITY extends uvm_reg;
	uvm_reg_field ODB_RAM_SIZE;

	function new(string name = "TOP_mmio_ODB_CAPABILITY");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.ODB_RAM_SIZE = uvm_reg_field::type_id::create("ODB_RAM_SIZE",,get_full_name());
      this.ODB_RAM_SIZE.configure(this, 11, 0, "RO", 0, 0, 1, 0, 1);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_ODB_CAPABILITY)

endclass : ral_reg_TOP_mmio_ODB_CAPABILITY

// RYY add
class ral_reg_TOP_mmio_ODB_CONFIG extends uvm_reg;
	rand uvm_reg_field OB_EP_0_ODB_OFFSET;
	rand uvm_reg_field OB_EP_0_ODB_SIZE;
	rand uvm_reg_field OB_EP_1_ODB_OFFSET;
	rand uvm_reg_field OB_EP_1_ODB_SIZE;

	function new(string name = "TOP_mmio_ODB_CONFIG");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.OB_EP_0_ODB_OFFSET = uvm_reg_field::type_id::create("OB_EP_0_ODB_OFFSET",,get_full_name());
      this.OB_EP_0_ODB_OFFSET.configure(this, 10, 0, "RW", 0, 0, 1, 0, 0);
      this.OB_EP_0_ODB_SIZE = uvm_reg_field::type_id::create("OB_EP_0_ODB_SIZE",,get_full_name());
      this.OB_EP_0_ODB_SIZE.configure(this, 3, 10, "RW", 0, 0, 1, 0, 0);
      this.OB_EP_1_ODB_OFFSET = uvm_reg_field::type_id::create("OB_EP_1_ODB_OFFSET",,get_full_name());
      this.OB_EP_1_ODB_OFFSET.configure(this, 10, 16, "RW", 0, 0, 1, 0, 0);
      this.OB_EP_1_ODB_SIZE = uvm_reg_field::type_id::create("OB_EP_1_ODB_SIZE",,get_full_name());
      this.OB_EP_1_ODB_SIZE.configure(this, 3, 26, "RW", 0, 0, 1, 0, 0);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_ODB_CONFIG)

endclass : ral_reg_TOP_mmio_ODB_CONFIG

//class ral_reg_TOP_mmio_ODB_CONFIG_0 extends uvm_reg;
//	rand uvm_reg_field OB_EP_0_ODB_OFFSET;
//	rand uvm_reg_field OB_EP_0_ODB_SIZE;
//	rand uvm_reg_field OB_EP_1_ODB_OFFSET;
//	rand uvm_reg_field OB_EP_1_ODB_SIZE;
//
//	function new(string name = "TOP_mmio_ODB_CONFIG_0");
//		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
//	endfunction: new
//   virtual function void build();
//      this.OB_EP_0_ODB_OFFSET = uvm_reg_field::type_id::create("OB_EP_0_ODB_OFFSET",,get_full_name());
//      this.OB_EP_0_ODB_OFFSET.configure(this, 10, 0, "RW", 0, 0, 1, 0, 0);
//      this.OB_EP_0_ODB_SIZE = uvm_reg_field::type_id::create("OB_EP_0_ODB_SIZE",,get_full_name());
//      this.OB_EP_0_ODB_SIZE.configure(this, 3, 10, "RW", 0, 0, 1, 0, 0);
//      this.OB_EP_1_ODB_OFFSET = uvm_reg_field::type_id::create("OB_EP_1_ODB_OFFSET",,get_full_name());
//      this.OB_EP_1_ODB_OFFSET.configure(this, 10, 16, "RW", 0, 0, 1, 0, 0);
//      this.OB_EP_1_ODB_SIZE = uvm_reg_field::type_id::create("OB_EP_1_ODB_SIZE",,get_full_name());
//      this.OB_EP_1_ODB_SIZE.configure(this, 3, 26, "RW", 0, 0, 1, 0, 0);
//   endfunction: build
//
//	`uvm_object_utils(ral_reg_TOP_mmio_ODB_CONFIG_0)
//
//endclass : ral_reg_TOP_mmio_ODB_CONFIG_0


//class ral_reg_TOP_mmio_ODB_CONFIG_1 extends uvm_reg;
//	rand uvm_reg_field OB_EP_2_ODB_OFFSET;
//	rand uvm_reg_field OB_EP_2_ODB_SIZE;
//	rand uvm_reg_field OB_EP_3_ODB_OFFSET;
//	rand uvm_reg_field OB_EP_3_ODB_SIZE;
//
//	function new(string name = "TOP_mmio_ODB_CONFIG_1");
//		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
//	endfunction: new
//   virtual function void build();
//      this.OB_EP_2_ODB_OFFSET = uvm_reg_field::type_id::create("OB_EP_2_ODB_OFFSET",,get_full_name());
//      this.OB_EP_2_ODB_OFFSET.configure(this, 10, 0, "RW", 0, 0, 1, 0, 0);
//      this.OB_EP_2_ODB_SIZE = uvm_reg_field::type_id::create("OB_EP_2_ODB_SIZE",,get_full_name());
//      this.OB_EP_2_ODB_SIZE.configure(this, 3, 10, "RW", 0, 0, 1, 0, 0);
//      this.OB_EP_3_ODB_OFFSET = uvm_reg_field::type_id::create("OB_EP_3_ODB_OFFSET",,get_full_name());
//      this.OB_EP_3_ODB_OFFSET.configure(this, 10, 16, "RW", 0, 0, 1, 0, 0);
//      this.OB_EP_3_ODB_SIZE = uvm_reg_field::type_id::create("OB_EP_3_ODB_SIZE",,get_full_name());
//      this.OB_EP_3_ODB_SIZE.configure(this, 3, 26, "RW", 0, 0, 1, 0, 0);
//   endfunction: build
//
//	`uvm_object_utils(ral_reg_TOP_mmio_ODB_CONFIG_1)
//
//endclass : ral_reg_TOP_mmio_ODB_CONFIG_1


//class ral_reg_TOP_mmio_ODB_CONFIG_2 extends uvm_reg;
//	rand uvm_reg_field OB_EP_4_ODB_OFFSET;
//	rand uvm_reg_field OB_EP_4_ODB_SIZE;
//	rand uvm_reg_field OB_EP_5_ODB_OFFSET;
//	rand uvm_reg_field OB_EP_5_ODB_SIZE;
//
//	function new(string name = "TOP_mmio_ODB_CONFIG_2");
//		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
//	endfunction: new
//   virtual function void build();
//      this.OB_EP_4_ODB_OFFSET = uvm_reg_field::type_id::create("OB_EP_4_ODB_OFFSET",,get_full_name());
//      this.OB_EP_4_ODB_OFFSET.configure(this, 10, 0, "RW", 0, 0, 1, 0, 0);
//      this.OB_EP_4_ODB_SIZE = uvm_reg_field::type_id::create("OB_EP_4_ODB_SIZE",,get_full_name());
//      this.OB_EP_4_ODB_SIZE.configure(this, 3, 10, "RW", 0, 0, 1, 0, 0);
//      this.OB_EP_5_ODB_OFFSET = uvm_reg_field::type_id::create("OB_EP_5_ODB_OFFSET",,get_full_name());
//      this.OB_EP_5_ODB_OFFSET.configure(this, 10, 16, "RW", 0, 0, 1, 0, 0);
//      this.OB_EP_5_ODB_SIZE = uvm_reg_field::type_id::create("OB_EP_5_ODB_SIZE",,get_full_name());
//      this.OB_EP_5_ODB_SIZE.configure(this, 3, 26, "RW", 0, 0, 1, 0, 0);
//   endfunction: build
//
//	`uvm_object_utils(ral_reg_TOP_mmio_ODB_CONFIG_2)
//
//endclass : ral_reg_TOP_mmio_ODB_CONFIG_2


//class ral_reg_TOP_mmio_ODB_CONFIG_3 extends uvm_reg;
//	rand uvm_reg_field OB_EP_6_ODB_OFFSET;
//	rand uvm_reg_field OB_EP_6_ODB_SIZE;
//	rand uvm_reg_field OB_EP_7_ODB_OFFSET;
//	rand uvm_reg_field OB_EP_7_ODB_SIZE;
//
//	function new(string name = "TOP_mmio_ODB_CONFIG_3");
//		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
//	endfunction: new
//   virtual function void build();
//      this.OB_EP_6_ODB_OFFSET = uvm_reg_field::type_id::create("OB_EP_6_ODB_OFFSET",,get_full_name());
//      this.OB_EP_6_ODB_OFFSET.configure(this, 10, 0, "RW", 0, 0, 1, 0, 0);
//      this.OB_EP_6_ODB_SIZE = uvm_reg_field::type_id::create("OB_EP_6_ODB_SIZE",,get_full_name());
//      this.OB_EP_6_ODB_SIZE.configure(this, 3, 10, "RW", 0, 0, 1, 0, 0);
//      this.OB_EP_7_ODB_OFFSET = uvm_reg_field::type_id::create("OB_EP_7_ODB_OFFSET",,get_full_name());
//      this.OB_EP_7_ODB_OFFSET.configure(this, 10, 16, "RW", 0, 0, 1, 0, 0);
//      this.OB_EP_7_ODB_SIZE = uvm_reg_field::type_id::create("OB_EP_7_ODB_SIZE",,get_full_name());
//      this.OB_EP_7_ODB_SIZE.configure(this, 3, 26, "RW", 0, 0, 1, 0, 0);
//   endfunction: build
//
//	`uvm_object_utils(ral_reg_TOP_mmio_ODB_CONFIG_3)
//
//endclass : ral_reg_TOP_mmio_ODB_CONFIG_3


//class ral_reg_TOP_mmio_ODB_CONFIG_4 extends uvm_reg;
//	rand uvm_reg_field OB_EP_8_ODB_OFFSET;
//	rand uvm_reg_field OB_EP_8_ODB_SIZE;
//	rand uvm_reg_field OB_EP_9_ODB_OFFSET;
//	rand uvm_reg_field OB_EP_9_ODB_SIZE;
//
//	function new(string name = "TOP_mmio_ODB_CONFIG_4");
//		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
//	endfunction: new
//   virtual function void build();
//      this.OB_EP_8_ODB_OFFSET = uvm_reg_field::type_id::create("OB_EP_8_ODB_OFFSET",,get_full_name());
//      this.OB_EP_8_ODB_OFFSET.configure(this, 10, 0, "RW", 0, 0, 1, 0, 0);
//      this.OB_EP_8_ODB_SIZE = uvm_reg_field::type_id::create("OB_EP_8_ODB_SIZE",,get_full_name());
//      this.OB_EP_8_ODB_SIZE.configure(this, 3, 10, "RW", 0, 0, 1, 0, 0);
//      this.OB_EP_9_ODB_OFFSET = uvm_reg_field::type_id::create("OB_EP_9_ODB_OFFSET",,get_full_name());
//      this.OB_EP_9_ODB_OFFSET.configure(this, 10, 16, "RW", 0, 0, 1, 0, 0);
//      this.OB_EP_9_ODB_SIZE = uvm_reg_field::type_id::create("OB_EP_9_ODB_SIZE",,get_full_name());
//      this.OB_EP_9_ODB_SIZE.configure(this, 3, 26, "RW", 0, 0, 1, 0, 0);
//   endfunction: build
//
//	`uvm_object_utils(ral_reg_TOP_mmio_ODB_CONFIG_4)
//
//endclass : ral_reg_TOP_mmio_ODB_CONFIG_4


//class ral_reg_TOP_mmio_ODB_CONFIG_5 extends uvm_reg;
//	rand uvm_reg_field OB_EP_10_ODB_OFFSET;
//	rand uvm_reg_field OB_EP_10_ODB_SIZE;
//	rand uvm_reg_field OB_EP_11_ODB_OFFSET;
//	rand uvm_reg_field OB_EP_11_ODB_SIZE;
//
//	function new(string name = "TOP_mmio_ODB_CONFIG_5");
//		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
//	endfunction: new
//   virtual function void build();
//      this.OB_EP_10_ODB_OFFSET = uvm_reg_field::type_id::create("OB_EP_10_ODB_OFFSET",,get_full_name());
//      this.OB_EP_10_ODB_OFFSET.configure(this, 10, 0, "RW", 0, 0, 1, 0, 0);
//      this.OB_EP_10_ODB_SIZE = uvm_reg_field::type_id::create("OB_EP_10_ODB_SIZE",,get_full_name());
//      this.OB_EP_10_ODB_SIZE.configure(this, 3, 10, "RW", 0, 0, 1, 0, 0);
//      this.OB_EP_11_ODB_OFFSET = uvm_reg_field::type_id::create("OB_EP_11_ODB_OFFSET",,get_full_name());
//      this.OB_EP_11_ODB_OFFSET.configure(this, 10, 16, "RW", 0, 0, 1, 0, 0);
//      this.OB_EP_11_ODB_SIZE = uvm_reg_field::type_id::create("OB_EP_11_ODB_SIZE",,get_full_name());
//      this.OB_EP_11_ODB_SIZE.configure(this, 3, 26, "RW", 0, 0, 1, 0, 0);
//   endfunction: build
//
//	`uvm_object_utils(ral_reg_TOP_mmio_ODB_CONFIG_5)
//
//endclass : ral_reg_TOP_mmio_ODB_CONFIG_5


//class ral_reg_TOP_mmio_ODB_CONFIG_6 extends uvm_reg;
//	rand uvm_reg_field OB_EP_12_ODB_OFFSET;
//	rand uvm_reg_field OB_EP_12_ODB_SIZE;
//	rand uvm_reg_field OB_EP_13_ODB_OFFSET;
//	rand uvm_reg_field OB_EP_13_ODB_SIZE;
//
//	function new(string name = "TOP_mmio_ODB_CONFIG_6");
//		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
//	endfunction: new
//   virtual function void build();
//      this.OB_EP_12_ODB_OFFSET = uvm_reg_field::type_id::create("OB_EP_12_ODB_OFFSET",,get_full_name());
//      this.OB_EP_12_ODB_OFFSET.configure(this, 10, 0, "RW", 0, 0, 1, 0, 0);
//      this.OB_EP_12_ODB_SIZE = uvm_reg_field::type_id::create("OB_EP_12_ODB_SIZE",,get_full_name());
//      this.OB_EP_12_ODB_SIZE.configure(this, 3, 10, "RW", 0, 0, 1, 0, 0);
//      this.OB_EP_13_ODB_OFFSET = uvm_reg_field::type_id::create("OB_EP_13_ODB_OFFSET",,get_full_name());
//      this.OB_EP_13_ODB_OFFSET.configure(this, 10, 16, "RW", 0, 0, 1, 0, 0);
//      this.OB_EP_13_ODB_SIZE = uvm_reg_field::type_id::create("OB_EP_13_ODB_SIZE",,get_full_name());
//      this.OB_EP_13_ODB_SIZE.configure(this, 3, 26, "RW", 0, 0, 1, 0, 0);
//   endfunction: build
//
//	`uvm_object_utils(ral_reg_TOP_mmio_ODB_CONFIG_6)
//
//endclass : ral_reg_TOP_mmio_ODB_CONFIG_6


//class ral_reg_TOP_mmio_ODB_CONFIG_7 extends uvm_reg;
//	rand uvm_reg_field OB_EP_14_ODB_OFFSET;
//	rand uvm_reg_field OB_EP_14_ODB_SIZE;
//	rand uvm_reg_field OB_EP_15_ODB_OFFSET;
//	rand uvm_reg_field OB_EP_15_ODB_SIZE;
//
//	function new(string name = "TOP_mmio_ODB_CONFIG_7");
//		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
//	endfunction: new
//   virtual function void build();
//      this.OB_EP_14_ODB_OFFSET = uvm_reg_field::type_id::create("OB_EP_14_ODB_OFFSET",,get_full_name());
//      this.OB_EP_14_ODB_OFFSET.configure(this, 10, 0, "RW", 0, 0, 1, 0, 0);
//      this.OB_EP_14_ODB_SIZE = uvm_reg_field::type_id::create("OB_EP_14_ODB_SIZE",,get_full_name());
//      this.OB_EP_14_ODB_SIZE.configure(this, 3, 10, "RW", 0, 0, 1, 0, 0);
//      this.OB_EP_15_ODB_OFFSET = uvm_reg_field::type_id::create("OB_EP_15_ODB_OFFSET",,get_full_name());
//      this.OB_EP_15_ODB_OFFSET.configure(this, 10, 16, "RW", 0, 0, 1, 0, 0);
//      this.OB_EP_15_ODB_SIZE = uvm_reg_field::type_id::create("OB_EP_15_ODB_SIZE",,get_full_name());
//      this.OB_EP_15_ODB_SIZE.configure(this, 3, 26, "RW", 0, 0, 1, 0, 0);
//   endfunction: build
//
//	`uvm_object_utils(ral_reg_TOP_mmio_ODB_CONFIG_7)
//
//endclass : ral_reg_TOP_mmio_ODB_CONFIG_7


class ral_reg_TOP_mmio_DEBUG_0 extends uvm_reg;
	rand uvm_reg_field DEV_ADDR;
	rand uvm_reg_field NUMP_LIMIT;

	function new(string name = "TOP_mmio_DEBUG_0");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.DEV_ADDR = uvm_reg_field::type_id::create("DEV_ADDR",,get_full_name());
      this.DEV_ADDR.configure(this, 7, 0, "RW", 0, 0, 1, 0, 1);
      this.NUMP_LIMIT = uvm_reg_field::type_id::create("NUMP_LIMIT",,get_full_name());
      this.NUMP_LIMIT.configure(this, 4, 8, "RW", 0, 4, 1, 0, 1);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_DEBUG_0)

endclass : ral_reg_TOP_mmio_DEBUG_0


class ral_reg_TOP_mmio_DEBUG_1 extends uvm_reg;
	uvm_reg_field USB2_LINESTATE;

	function new(string name = "TOP_mmio_DEBUG_1");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.USB2_LINESTATE = uvm_reg_field::type_id::create("USB2_LINESTATE",,get_full_name());
      this.USB2_LINESTATE.configure(this, 32, 0, "RO", 0, {8'd10,8'd64,4'd4,4'd4}, 1, 0, 1);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_DEBUG_1)

endclass : ral_reg_TOP_mmio_DEBUG_1


class ral_reg_TOP_mmio_IRS_IMAN extends uvm_reg;
	rand uvm_reg_field IP;
	rand uvm_reg_field IE;

	function new(string name = "TOP_mmio_IRS_IMAN");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.IP = uvm_reg_field::type_id::create("IP",,get_full_name());
      this.IP.configure(this, 1, 0, "W1C", 0, 0, 1, 0, 0);
      this.IE = uvm_reg_field::type_id::create("IE",,get_full_name());
      this.IE.configure(this, 1, 1, "RW", 0, 0, 1, 0, 0);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_IRS_IMAN)

endclass : ral_reg_TOP_mmio_IRS_IMAN


class ral_reg_TOP_mmio_IRS_IMOD extends uvm_reg;
	rand uvm_reg_field IMODI;
	rand uvm_reg_field IMODC;

	function new(string name = "TOP_mmio_IRS_IMOD");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.IMODI = uvm_reg_field::type_id::create("IMODI",,get_full_name());
      this.IMODI.configure(this, 16, 0, "RW", 0, 4000, 1, 0, 1);
      this.IMODC = uvm_reg_field::type_id::create("IMODC",,get_full_name());
      this.IMODC.configure(this, 16, 16, "RW", 0, 0, 1, 0, 1);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_IRS_IMOD)

endclass : ral_reg_TOP_mmio_IRS_IMOD


class ral_reg_TOP_mmio_IRS_ERSTSZ extends uvm_reg;
	rand uvm_reg_field ERSTS;

	function new(string name = "TOP_mmio_IRS_ERSTSZ");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.ERSTS = uvm_reg_field::type_id::create("ERSTS",,get_full_name());
      this.ERSTS.configure(this, 16, 0, "RW", 0, 0, 1, 0, 1);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_IRS_ERSTSZ)

endclass : ral_reg_TOP_mmio_IRS_ERSTSZ


class ral_reg_TOP_mmio_IRS_ERSTBALO extends uvm_reg;
	rand uvm_reg_field ERSTBA_LO;

	function new(string name = "TOP_mmio_IRS_ERSTBALO");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.ERSTBA_LO = uvm_reg_field::type_id::create("ERSTBA_LO",,get_full_name());
      this.ERSTBA_LO.configure(this, 26, 6, "RW", 0, 0, 1, 0, 1);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_IRS_ERSTBALO)

endclass : ral_reg_TOP_mmio_IRS_ERSTBALO


class ral_reg_TOP_mmio_IRS_ERSTBAHI extends uvm_reg;
	rand uvm_reg_field ERSTBA_HI;

	function new(string name = "TOP_mmio_IRS_ERSTBAHI");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.ERSTBA_HI = uvm_reg_field::type_id::create("ERSTBA_HI",,get_full_name());
      this.ERSTBA_HI.configure(this, 32, 0, "RW", 0, 0, 1, 0, 1);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_IRS_ERSTBAHI)

endclass : ral_reg_TOP_mmio_IRS_ERSTBAHI


class ral_reg_TOP_mmio_IRS_ERDPLO extends uvm_reg;
	rand uvm_reg_field DESI;
	rand uvm_reg_field EHB;
	rand uvm_reg_field ERDP_LO;

	function new(string name = "TOP_mmio_IRS_ERDPLO");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.DESI = uvm_reg_field::type_id::create("DESI",,get_full_name());
      this.DESI.configure(this, 3, 0, "RW", 0, 0, 1, 0, 0);
      this.EHB = uvm_reg_field::type_id::create("EHB",,get_full_name());
      this.EHB.configure(this, 1, 3, "W1C", 0, 0, 1, 0, 0);
      this.ERDP_LO = uvm_reg_field::type_id::create("ERDP_LO",,get_full_name());
      this.ERDP_LO.configure(this, 28, 4, "RW", 0, 0, 1, 0, 0);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_IRS_ERDPLO)

endclass : ral_reg_TOP_mmio_IRS_ERDPLO


class ral_reg_TOP_mmio_IRS_ERDPHI extends uvm_reg;
	rand uvm_reg_field ERDP_HI;

	function new(string name = "TOP_mmio_IRS_ERDPHI");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.ERDP_HI = uvm_reg_field::type_id::create("ERDP_HI",,get_full_name());
      this.ERDP_HI.configure(this, 32, 0, "RW", 0, 0, 1, 0, 1);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_IRS_ERDPHI)

endclass : ral_reg_TOP_mmio_IRS_ERDPHI


//class ral_reg_TOP_mmio_IRS0_IMAN extends uvm_reg;
//	rand uvm_reg_field IP;
//	rand uvm_reg_field IE;
//
//	function new(string name = "TOP_mmio_IRS0_IMAN");
//		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
//	endfunction: new
//   virtual function void build();
//      this.IP = uvm_reg_field::type_id::create("IP",,get_full_name());
//      this.IP.configure(this, 1, 0, "W1C", 0, 0, 1, 0, 0);
//      this.IE = uvm_reg_field::type_id::create("IE",,get_full_name());
//      this.IE.configure(this, 1, 1, "RW", 0, 0, 1, 0, 0);
//   endfunction: build
//
//	`uvm_object_utils(ral_reg_TOP_mmio_IRS0_IMAN)
//
//endclass : ral_reg_TOP_mmio_IRS0_IMAN


//class ral_reg_TOP_mmio_IRS0_IMOD extends uvm_reg;
//	rand uvm_reg_field IMODI;
//	rand uvm_reg_field IMODC;
//
//	function new(string name = "TOP_mmio_IRS0_IMOD");
//		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
//	endfunction: new
//   virtual function void build();
//      this.IMODI = uvm_reg_field::type_id::create("IMODI",,get_full_name());
//      this.IMODI.configure(this, 16, 0, "RW", 0, 4000, 1, 0, 1);
//      this.IMODC = uvm_reg_field::type_id::create("IMODC",,get_full_name());
//      this.IMODC.configure(this, 16, 16, "RW", 0, 0, 1, 0, 1);
//   endfunction: build
//
//	`uvm_object_utils(ral_reg_TOP_mmio_IRS0_IMOD)
//
//endclass : ral_reg_TOP_mmio_IRS0_IMOD


//class ral_reg_TOP_mmio_IRS0_ERSTSZ extends uvm_reg;
//	rand uvm_reg_field ERSTS;
//
//	function new(string name = "TOP_mmio_IRS0_ERSTSZ");
//		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
//	endfunction: new
//   virtual function void build();
//      this.ERSTS = uvm_reg_field::type_id::create("ERSTS",,get_full_name());
//      this.ERSTS.configure(this, 16, 0, "RW", 0, 0, 1, 0, 1);
//   endfunction: build
//
//	`uvm_object_utils(ral_reg_TOP_mmio_IRS0_ERSTSZ)
//
//endclass : ral_reg_TOP_mmio_IRS0_ERSTSZ


//class ral_reg_TOP_mmio_IRS0_ERSTBALO extends uvm_reg;
//	rand uvm_reg_field ERSTBA_LO;
//
//	function new(string name = "TOP_mmio_IRS0_ERSTBALO");
//		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
//	endfunction: new
//   virtual function void build();
//      this.ERSTBA_LO = uvm_reg_field::type_id::create("ERSTBA_LO",,get_full_name());
//      this.ERSTBA_LO.configure(this, 26, 6, "RW", 0, 0, 1, 0, 1);
//   endfunction: build
//
//	`uvm_object_utils(ral_reg_TOP_mmio_IRS0_ERSTBALO)
//
//endclass : ral_reg_TOP_mmio_IRS0_ERSTBALO


//class ral_reg_TOP_mmio_IRS0_ERSTBAHI extends uvm_reg;
//	rand uvm_reg_field ERSTBA_HI;
//
//	function new(string name = "TOP_mmio_IRS0_ERSTBAHI");
//		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
//	endfunction: new
//   virtual function void build();
//      this.ERSTBA_HI = uvm_reg_field::type_id::create("ERSTBA_HI",,get_full_name());
//      this.ERSTBA_HI.configure(this, 32, 0, "RW", 0, 0, 1, 0, 1);
//   endfunction: build
//
//	`uvm_object_utils(ral_reg_TOP_mmio_IRS0_ERSTBAHI)
//
//endclass : ral_reg_TOP_mmio_IRS0_ERSTBAHI


//class ral_reg_TOP_mmio_IRS0_ERDPLO extends uvm_reg;
//	rand uvm_reg_field DESI;
//	rand uvm_reg_field EHB;
//	rand uvm_reg_field ERDP_LO;
//
//	function new(string name = "TOP_mmio_IRS0_ERDPLO");
//		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
//	endfunction: new
//   virtual function void build();
//      this.DESI = uvm_reg_field::type_id::create("DESI",,get_full_name());
//      this.DESI.configure(this, 3, 0, "RW", 0, 0, 1, 0, 0);
//      this.EHB = uvm_reg_field::type_id::create("EHB",,get_full_name());
//      this.EHB.configure(this, 1, 3, "W1C", 0, 0, 1, 0, 0);
//      this.ERDP_LO = uvm_reg_field::type_id::create("ERDP_LO",,get_full_name());
//      this.ERDP_LO.configure(this, 28, 4, "RW", 0, 0, 1, 0, 0);
//   endfunction: build
//
//	`uvm_object_utils(ral_reg_TOP_mmio_IRS0_ERDPLO)
//
//endclass : ral_reg_TOP_mmio_IRS0_ERDPLO


//class ral_reg_TOP_mmio_IRS0_ERDPHI extends uvm_reg;
//	rand uvm_reg_field ERDP_HI;
//
//	function new(string name = "TOP_mmio_IRS0_ERDPHI");
//		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
//	endfunction: new
//   virtual function void build();
//      this.ERDP_HI = uvm_reg_field::type_id::create("ERDP_HI",,get_full_name());
//      this.ERDP_HI.configure(this, 32, 0, "RW", 0, 0, 1, 0, 1);
//   endfunction: build
//
//	`uvm_object_utils(ral_reg_TOP_mmio_IRS0_ERDPHI)
//
//endclass : ral_reg_TOP_mmio_IRS0_ERDPHI


//class ral_reg_TOP_mmio_IRS1_IMAN extends uvm_reg;
//	rand uvm_reg_field IP;
//	rand uvm_reg_field IE;
//
//	function new(string name = "TOP_mmio_IRS1_IMAN");
//		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
//	endfunction: new
//   virtual function void build();
//      this.IP = uvm_reg_field::type_id::create("IP",,get_full_name());
//      this.IP.configure(this, 1, 0, "W1C", 0, 0, 1, 0, 0);
//      this.IE = uvm_reg_field::type_id::create("IE",,get_full_name());
//      this.IE.configure(this, 1, 1, "RW", 0, 0, 1, 0, 0);
//   endfunction: build
//
//	`uvm_object_utils(ral_reg_TOP_mmio_IRS1_IMAN)
//
//endclass : ral_reg_TOP_mmio_IRS1_IMAN


//class ral_reg_TOP_mmio_IRS1_IMOD extends uvm_reg;
//	rand uvm_reg_field IMODI;
//	rand uvm_reg_field IMODC;
//
//	function new(string name = "TOP_mmio_IRS1_IMOD");
//		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
//	endfunction: new
//   virtual function void build();
//      this.IMODI = uvm_reg_field::type_id::create("IMODI",,get_full_name());
//      this.IMODI.configure(this, 16, 0, "RW", 0, 4000, 1, 0, 1);
//      this.IMODC = uvm_reg_field::type_id::create("IMODC",,get_full_name());
//      this.IMODC.configure(this, 16, 16, "RW", 0, 0, 1, 0, 1);
//   endfunction: build
//
//	`uvm_object_utils(ral_reg_TOP_mmio_IRS1_IMOD)
//
//endclass : ral_reg_TOP_mmio_IRS1_IMOD


//class ral_reg_TOP_mmio_IRS1_ERSTSZ extends uvm_reg;
//	rand uvm_reg_field ERSTS;
//
//	function new(string name = "TOP_mmio_IRS1_ERSTSZ");
//		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
//	endfunction: new
//   virtual function void build();
//      this.ERSTS = uvm_reg_field::type_id::create("ERSTS",,get_full_name());
//      this.ERSTS.configure(this, 16, 0, "RW", 0, 0, 1, 0, 1);
//   endfunction: build
//
//	`uvm_object_utils(ral_reg_TOP_mmio_IRS1_ERSTSZ)
//
//endclass : ral_reg_TOP_mmio_IRS1_ERSTSZ


//class ral_reg_TOP_mmio_IRS1_ERSTBALO extends uvm_reg;
//	rand uvm_reg_field ERSTBA_LO;
//
//	function new(string name = "TOP_mmio_IRS1_ERSTBALO");
//		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
//	endfunction: new
//   virtual function void build();
//      this.ERSTBA_LO = uvm_reg_field::type_id::create("ERSTBA_LO",,get_full_name());
//      this.ERSTBA_LO.configure(this, 26, 6, "RW", 0, 0, 1, 0, 1);
//   endfunction: build
//
//	`uvm_object_utils(ral_reg_TOP_mmio_IRS1_ERSTBALO)
//
//endclass : ral_reg_TOP_mmio_IRS1_ERSTBALO


//class ral_reg_TOP_mmio_IRS1_ERSTBAHI extends uvm_reg;
//	rand uvm_reg_field ERSTBA_HI;
//
//	function new(string name = "TOP_mmio_IRS1_ERSTBAHI");
//		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
//	endfunction: new
//   virtual function void build();
//      this.ERSTBA_HI = uvm_reg_field::type_id::create("ERSTBA_HI",,get_full_name());
//      this.ERSTBA_HI.configure(this, 32, 0, "RW", 0, 0, 1, 0, 1);
//   endfunction: build
//
//	`uvm_object_utils(ral_reg_TOP_mmio_IRS1_ERSTBAHI)
//
//endclass : ral_reg_TOP_mmio_IRS1_ERSTBAHI


//class ral_reg_TOP_mmio_IRS1_ERDPLO extends uvm_reg;
//	rand uvm_reg_field DESI;
//	rand uvm_reg_field EHB;
//	rand uvm_reg_field ERDP_LO;
//
//	function new(string name = "TOP_mmio_IRS1_ERDPLO");
//		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
//	endfunction: new
//   virtual function void build();
//      this.DESI = uvm_reg_field::type_id::create("DESI",,get_full_name());
//      this.DESI.configure(this, 3, 0, "RW", 0, 0, 1, 0, 0);
//      this.EHB = uvm_reg_field::type_id::create("EHB",,get_full_name());
//      this.EHB.configure(this, 1, 3, "W1C", 0, 0, 1, 0, 0);
//      this.ERDP_LO = uvm_reg_field::type_id::create("ERDP_LO",,get_full_name());
//      this.ERDP_LO.configure(this, 28, 4, "RW", 0, 0, 1, 0, 0);
//   endfunction: build
//
//	`uvm_object_utils(ral_reg_TOP_mmio_IRS1_ERDPLO)
//
//endclass : ral_reg_TOP_mmio_IRS1_ERDPLO


//class ral_reg_TOP_mmio_IRS1_ERDPHI extends uvm_reg;
//	rand uvm_reg_field ERDP_HI;
//
//	function new(string name = "TOP_mmio_IRS1_ERDPHI");
//		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
//	endfunction: new
//   virtual function void build();
//      this.ERDP_HI = uvm_reg_field::type_id::create("ERDP_HI",,get_full_name());
//      this.ERDP_HI.configure(this, 32, 0, "RW", 0, 0, 1, 0, 1);
//   endfunction: build
//
//	`uvm_object_utils(ral_reg_TOP_mmio_IRS1_ERDPHI)
//
//endclass : ral_reg_TOP_mmio_IRS1_ERDPHI


//class ral_reg_TOP_mmio_IRS2_IMAN extends uvm_reg;
//	rand uvm_reg_field IP;
//	rand uvm_reg_field IE;
//
//	function new(string name = "TOP_mmio_IRS2_IMAN");
//		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
//	endfunction: new
//   virtual function void build();
//      this.IP = uvm_reg_field::type_id::create("IP",,get_full_name());
//      this.IP.configure(this, 1, 0, "W1C", 0, 0, 1, 0, 0);
//      this.IE = uvm_reg_field::type_id::create("IE",,get_full_name());
//      this.IE.configure(this, 1, 1, "RW", 0, 0, 1, 0, 0);
//   endfunction: build
//
//	`uvm_object_utils(ral_reg_TOP_mmio_IRS2_IMAN)
//
//endclass : ral_reg_TOP_mmio_IRS2_IMAN


//class ral_reg_TOP_mmio_IRS2_IMOD extends uvm_reg;
//	rand uvm_reg_field IMODI;
//	rand uvm_reg_field IMODC;
//
//	function new(string name = "TOP_mmio_IRS2_IMOD");
//		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
//	endfunction: new
//   virtual function void build();
//      this.IMODI = uvm_reg_field::type_id::create("IMODI",,get_full_name());
//      this.IMODI.configure(this, 16, 0, "RW", 0, 4000, 1, 0, 1);
//      this.IMODC = uvm_reg_field::type_id::create("IMODC",,get_full_name());
//      this.IMODC.configure(this, 16, 16, "RW", 0, 0, 1, 0, 1);
//   endfunction: build
//
//	`uvm_object_utils(ral_reg_TOP_mmio_IRS2_IMOD)
//
//endclass : ral_reg_TOP_mmio_IRS2_IMOD


//class ral_reg_TOP_mmio_IRS2_ERSTSZ extends uvm_reg;
//	rand uvm_reg_field ERSTS;
//
//	function new(string name = "TOP_mmio_IRS2_ERSTSZ");
//		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
//	endfunction: new
//   virtual function void build();
//      this.ERSTS = uvm_reg_field::type_id::create("ERSTS",,get_full_name());
//      this.ERSTS.configure(this, 16, 0, "RW", 0, 0, 1, 0, 1);
//   endfunction: build
//
//	`uvm_object_utils(ral_reg_TOP_mmio_IRS2_ERSTSZ)
//
//endclass : ral_reg_TOP_mmio_IRS2_ERSTSZ


//class ral_reg_TOP_mmio_IRS2_ERSTBALO extends uvm_reg;
//	rand uvm_reg_field ERSTBA_LO;
//
//	function new(string name = "TOP_mmio_IRS2_ERSTBALO");
//		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
//	endfunction: new
//   virtual function void build();
//      this.ERSTBA_LO = uvm_reg_field::type_id::create("ERSTBA_LO",,get_full_name());
//      this.ERSTBA_LO.configure(this, 26, 6, "RW", 0, 0, 1, 0, 1);
//   endfunction: build
//
//	`uvm_object_utils(ral_reg_TOP_mmio_IRS2_ERSTBALO)
//
//endclass : ral_reg_TOP_mmio_IRS2_ERSTBALO


//class ral_reg_TOP_mmio_IRS2_ERSTBAHI extends uvm_reg;
//	rand uvm_reg_field ERSTBA_HI;
//
//	function new(string name = "TOP_mmio_IRS2_ERSTBAHI");
//		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
//	endfunction: new
//   virtual function void build();
//      this.ERSTBA_HI = uvm_reg_field::type_id::create("ERSTBA_HI",,get_full_name());
//      this.ERSTBA_HI.configure(this, 32, 0, "RW", 0, 0, 1, 0, 1);
//   endfunction: build
//
//	`uvm_object_utils(ral_reg_TOP_mmio_IRS2_ERSTBAHI)
//
//endclass : ral_reg_TOP_mmio_IRS2_ERSTBAHI


//class ral_reg_TOP_mmio_IRS2_ERDPLO extends uvm_reg;
//	rand uvm_reg_field DESI;
//	rand uvm_reg_field EHB;
//	rand uvm_reg_field ERDP_LO;
//
//	function new(string name = "TOP_mmio_IRS2_ERDPLO");
//		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
//	endfunction: new
//   virtual function void build();
//      this.DESI = uvm_reg_field::type_id::create("DESI",,get_full_name());
//      this.DESI.configure(this, 3, 0, "RW", 0, 0, 1, 0, 0);
//      this.EHB = uvm_reg_field::type_id::create("EHB",,get_full_name());
//      this.EHB.configure(this, 1, 3, "W1C", 0, 0, 1, 0, 0);
//      this.ERDP_LO = uvm_reg_field::type_id::create("ERDP_LO",,get_full_name());
//      this.ERDP_LO.configure(this, 28, 4, "RW", 0, 0, 1, 0, 0);
//   endfunction: build
//
//	`uvm_object_utils(ral_reg_TOP_mmio_IRS2_ERDPLO)
//
//endclass : ral_reg_TOP_mmio_IRS2_ERDPLO


//class ral_reg_TOP_mmio_IRS2_ERDPHI extends uvm_reg;
//	rand uvm_reg_field ERDP_HI;
//
//	function new(string name = "TOP_mmio_IRS2_ERDPHI");
//		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
//	endfunction: new
//   virtual function void build();
//      this.ERDP_HI = uvm_reg_field::type_id::create("ERDP_HI",,get_full_name());
//      this.ERDP_HI.configure(this, 32, 0, "RW", 0, 0, 1, 0, 1);
//   endfunction: build
//
//	`uvm_object_utils(ral_reg_TOP_mmio_IRS2_ERDPHI)
//
//endclass : ral_reg_TOP_mmio_IRS2_ERDPHI


//class ral_reg_TOP_mmio_IRS3_IMAN extends uvm_reg;
//	rand uvm_reg_field IP;
//	rand uvm_reg_field IE;
//
//	function new(string name = "TOP_mmio_IRS3_IMAN");
//		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
//	endfunction: new
//   virtual function void build();
//      this.IP = uvm_reg_field::type_id::create("IP",,get_full_name());
//      this.IP.configure(this, 1, 0, "W1C", 0, 0, 1, 0, 0);
//      this.IE = uvm_reg_field::type_id::create("IE",,get_full_name());
//      this.IE.configure(this, 1, 1, "RW", 0, 0, 1, 0, 0);
//   endfunction: build
//
//	`uvm_object_utils(ral_reg_TOP_mmio_IRS3_IMAN)
//
//endclass : ral_reg_TOP_mmio_IRS3_IMAN


//class ral_reg_TOP_mmio_IRS3_IMOD extends uvm_reg;
//	rand uvm_reg_field IMODI;
//	rand uvm_reg_field IMODC;
//
//	function new(string name = "TOP_mmio_IRS3_IMOD");
//		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
//	endfunction: new
//   virtual function void build();
//      this.IMODI = uvm_reg_field::type_id::create("IMODI",,get_full_name());
//      this.IMODI.configure(this, 16, 0, "RW", 0, 4000, 1, 0, 1);
//      this.IMODC = uvm_reg_field::type_id::create("IMODC",,get_full_name());
//      this.IMODC.configure(this, 16, 16, "RW", 0, 0, 1, 0, 1);
//   endfunction: build
//
//	`uvm_object_utils(ral_reg_TOP_mmio_IRS3_IMOD)
//
//endclass : ral_reg_TOP_mmio_IRS3_IMOD


//class ral_reg_TOP_mmio_IRS3_ERSTSZ extends uvm_reg;
//	rand uvm_reg_field ERSTS;
//
//	function new(string name = "TOP_mmio_IRS3_ERSTSZ");
//		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
//	endfunction: new
//   virtual function void build();
//      this.ERSTS = uvm_reg_field::type_id::create("ERSTS",,get_full_name());
//      this.ERSTS.configure(this, 16, 0, "RW", 0, 0, 1, 0, 1);
//   endfunction: build
//
//	`uvm_object_utils(ral_reg_TOP_mmio_IRS3_ERSTSZ)
//
//endclass : ral_reg_TOP_mmio_IRS3_ERSTSZ


//class ral_reg_TOP_mmio_IRS3_ERSTBALO extends uvm_reg;
//	rand uvm_reg_field ERSTBA_LO;
//
//	function new(string name = "TOP_mmio_IRS3_ERSTBALO");
//		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
//	endfunction: new
//   virtual function void build();
//      this.ERSTBA_LO = uvm_reg_field::type_id::create("ERSTBA_LO",,get_full_name());
//      this.ERSTBA_LO.configure(this, 26, 6, "RW", 0, 0, 1, 0, 1);
//   endfunction: build
//
//	`uvm_object_utils(ral_reg_TOP_mmio_IRS3_ERSTBALO)
//
//endclass : ral_reg_TOP_mmio_IRS3_ERSTBALO


//class ral_reg_TOP_mmio_IRS3_ERSTBAHI extends uvm_reg;
//	rand uvm_reg_field ERSTBA_HI;
//
//	function new(string name = "TOP_mmio_IRS3_ERSTBAHI");
//		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
//	endfunction: new
//   virtual function void build();
//      this.ERSTBA_HI = uvm_reg_field::type_id::create("ERSTBA_HI",,get_full_name());
//      this.ERSTBA_HI.configure(this, 32, 0, "RW", 0, 0, 1, 0, 1);
//   endfunction: build
//
//	`uvm_object_utils(ral_reg_TOP_mmio_IRS3_ERSTBAHI)
//
//endclass : ral_reg_TOP_mmio_IRS3_ERSTBAHI


//class ral_reg_TOP_mmio_IRS3_ERDPLO extends uvm_reg;
//	rand uvm_reg_field DESI;
//	rand uvm_reg_field EHB;
//	rand uvm_reg_field ERDP_LO;
//
//	function new(string name = "TOP_mmio_IRS3_ERDPLO");
//		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
//	endfunction: new
//   virtual function void build();
//      this.DESI = uvm_reg_field::type_id::create("DESI",,get_full_name());
//      this.DESI.configure(this, 3, 0, "RW", 0, 0, 1, 0, 0);
//      this.EHB = uvm_reg_field::type_id::create("EHB",,get_full_name());
//      this.EHB.configure(this, 1, 3, "W1C", 0, 0, 1, 0, 0);
//      this.ERDP_LO = uvm_reg_field::type_id::create("ERDP_LO",,get_full_name());
//      this.ERDP_LO.configure(this, 28, 4, "RW", 0, 0, 1, 0, 0);
//   endfunction: build
//
//	`uvm_object_utils(ral_reg_TOP_mmio_IRS3_ERDPLO)
//
//endclass : ral_reg_TOP_mmio_IRS3_ERDPLO


//class ral_reg_TOP_mmio_IRS3_ERDPHI extends uvm_reg;
//	rand uvm_reg_field ERDP_HI;
//
//	function new(string name = "TOP_mmio_IRS3_ERDPHI");
//		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
//	endfunction: new
//   virtual function void build();
//      this.ERDP_HI = uvm_reg_field::type_id::create("ERDP_HI",,get_full_name());
//      this.ERDP_HI.configure(this, 32, 0, "RW", 0, 0, 1, 0, 1);
//   endfunction: build
//
//	`uvm_object_utils(ral_reg_TOP_mmio_IRS3_ERDPHI)
//
//endclass : ral_reg_TOP_mmio_IRS3_ERDPHI


class ral_reg_TOP_mmio_VSR_CAP extends uvm_reg;
	uvm_reg_field CAP_ID;
	uvm_reg_field NEXT_PT;

	function new(string name = "TOP_mmio_VSR_CAP");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.CAP_ID = uvm_reg_field::type_id::create("CAP_ID",,get_full_name());
        this.CAP_ID.configure(this, 8, 0, "RO", 0, 0, 1, 0, 1);
      this.NEXT_PT = uvm_reg_field::type_id::create("NEXT_PT",,get_full_name());
      this.NEXT_PT.configure(this, 8, 8, "RO", 0, 0, 1, 0, 1);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_VSR_CAP)

endclass : ral_reg_TOP_mmio_VSR_CAP


class ral_reg_TOP_mmio_USB2_VSR extends uvm_reg;
	rand uvm_reg_field VD_TDRST;
	rand uvm_reg_field VD_TDCNN;

	function new(string name = "TOP_mmio_USB2_VSR");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.VD_TDRST = uvm_reg_field::type_id::create("VD_TDRST",,get_full_name());
        this.VD_TDRST.configure(this, 21, 0, "RW", 0, 1800000, 1, 0, 0);
      this.VD_TDCNN = uvm_reg_field::type_id::create("VD_TDCNN",,get_full_name());
        this.VD_TDCNN.configure(this, 11, 21, "RW", 0, 2000, 1, 0, 0);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_USB2_VSR)

endclass : ral_reg_TOP_mmio_USB2_VSR


class ral_reg_TOP_mmio_USB3_VSR1 extends uvm_reg;
	rand uvm_reg_field POL_SEND_TBST;
	rand uvm_reg_field POL_SEND_TRPT;
	rand uvm_reg_field POL_SEND_TBST_MIN;
	rand uvm_reg_field POL_SEND_TRPT_MIN;

	function new(string name = "TOP_mmio_USB3_VSR1");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.POL_SEND_TBST = uvm_reg_field::type_id::create("POL_SEND_TBST",,get_full_name());
      this.POL_SEND_TBST.configure(this, 8, 0, "RW", 0, 9, 1, 0, 1);
      this.POL_SEND_TRPT = uvm_reg_field::type_id::create("POL_SEND_TRPT",,get_full_name());
      this.POL_SEND_TRPT.configure(this, 8, 8, "RW", 0, 100, 1, 0, 1);
      this.POL_SEND_TBST_MIN = uvm_reg_field::type_id::create("POL_SEND_TBST_MIN",,get_full_name());
      this.POL_SEND_TBST_MIN.configure(this, 8, 16, "RW", 0, 6, 1, 0, 1);
      this.POL_SEND_TRPT_MIN = uvm_reg_field::type_id::create("POL_SEND_TRPT_MIN",,get_full_name());
      this.POL_SEND_TRPT_MIN.configure(this, 8, 24, "RW", 0, 59, 1, 0, 1);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_USB3_VSR1)

endclass : ral_reg_TOP_mmio_USB3_VSR1


class ral_reg_TOP_mmio_USB3_VSR2 extends uvm_reg;
	rand uvm_reg_field PIN_SEND_TBIST_GEN1;
	rand uvm_reg_field PIN_SEND_TRPT;
	rand uvm_reg_field PIN_RECV_TBST_MIN_GEN1;
	rand uvm_reg_field PIN_RECV_TBST_MAX_GEN1;

	function new(string name = "TOP_mmio_USB3_VSR2");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.PIN_SEND_TBIST_GEN1 = uvm_reg_field::type_id::create("PIN_SEND_TBIST_GEN1",,get_full_name());
        this.PIN_SEND_TBIST_GEN1.configure(this, 8, 0, "RW", 0, 9, 1, 0, 1);
      this.PIN_SEND_TRPT = uvm_reg_field::type_id::create("PIN_SEND_TRPT",,get_full_name());
        this.PIN_SEND_TRPT.configure(this, 8, 8, "RW", 0, 201, 1, 0, 1);
      this.PIN_RECV_TBST_MIN_GEN1 = uvm_reg_field::type_id::create("PIN_RECV_TBST_MIN_GEN1",,get_full_name());
      this.PIN_RECV_TBST_MIN_GEN1.configure(this, 8, 16, "RW", 0, 4, 1, 0, 1);
      this.PIN_RECV_TBST_MAX_GEN1 = uvm_reg_field::type_id::create("PIN_RECV_TBST_MAX_GEN1",,get_full_name());
      this.PIN_RECV_TBST_MAX_GEN1.configure(this, 8, 24, "RW", 0, 13, 1, 0, 1);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_USB3_VSR2)

endclass : ral_reg_TOP_mmio_USB3_VSR2


class ral_reg_TOP_mmio_USB3_VSR3 extends uvm_reg;
	rand uvm_reg_field REG_TS1_SEND_NUM;
	rand uvm_reg_field REG_TS2_SEND_NUM;
	rand uvm_reg_field WR_SEND_TRESET;
	rand uvm_reg_field RECV_U1_T11_T10;

	function new(string name = "TOP_mmio_USB3_VSR3");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.REG_TS1_SEND_NUM = uvm_reg_field::type_id::create("REG_TS1_SEND_NUM",,get_full_name());
      this.REG_TS1_SEND_NUM.configure(this, 8, 0, "RW", 0, 80, 1, 0, 1);
      this.REG_TS2_SEND_NUM = uvm_reg_field::type_id::create("REG_TS2_SEND_NUM",,get_full_name());
      //this.REG_TS2_SEND_NUM.configure(this, 8, 8, "RW", 0, 80, 1, 0, 1);
      this.REG_TS2_SEND_NUM.configure(this, 8, 8, "RW", 0, 16, 1, 0, 1);
      this.WR_SEND_TRESET = uvm_reg_field::type_id::create("WR_SEND_TRESET",,get_full_name());
      this.WR_SEND_TRESET.configure(this, 8, 16, "RW", 0, 101, 1, 0, 1);
      this.RECV_U1_T11_T10 = uvm_reg_field::type_id::create("RECV_U1_T11_T10",,get_full_name());
      this.RECV_U1_T11_T10.configure(this, 8, 24, "RW", 0, 4, 1, 0, 1);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_USB3_VSR3)

endclass : ral_reg_TOP_mmio_USB3_VSR3


class ral_reg_TOP_mmio_USB3_VSR4 extends uvm_reg;
    rand uvm_reg_field RX_TERM_DET_NUM;
	rand uvm_reg_field SEND_U1_T13_T11_TYPE2;
	rand uvm_reg_field SEND_U2_T12_T11;
	rand uvm_reg_field SEND_U2_T13_T11;

	function new(string name = "TOP_mmio_USB3_VSR4");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.RX_TERM_DET_NUM = uvm_reg_field::type_id::create("RX_TERM_DET_NUM",,get_full_name());
      //this.RX_TERM_DET_NUM.configure(this, 8, 0, "RW", 0, 1, 1, 0, 1);
      this.RX_TERM_DET_NUM.configure(this, 8, 0, "RW", 0, 7, 1, 0, 1);

      this.SEND_U1_T13_T11_TYPE2 = uvm_reg_field::type_id::create("SEND_U1_T13_T11_TYPE2",,get_full_name());
      //this.SEND_U1_T13_T11_TYPE2.configure(this, 8, 8, "RW", 0, 7, 1, 0, 1);
      this.SEND_U1_T13_T11_TYPE2.configure(this, 8, 8, "RW", 0, 1, 1, 0, 1);
      this.SEND_U2_T12_T11 = uvm_reg_field::type_id::create("SEND_U2_T12_T11",,get_full_name());
      this.SEND_U2_T12_T11.configure(this, 8, 16, "RW", 0, 6, 1, 0, 1);
      this.SEND_U2_T13_T11 = uvm_reg_field::type_id::create("SEND_U2_T13_T11",,get_full_name());
      this.SEND_U2_T13_T11.configure(this, 8, 24, "RW", 0, 19, 1, 0, 1);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_USB3_VSR4)

endclass : ral_reg_TOP_mmio_USB3_VSR4


class ral_reg_TOP_mmio_USB3_VSR5 extends uvm_reg;
	rand uvm_reg_field RECV_U3_T11_T10;
	rand uvm_reg_field SEND_U3_T12_T11;
	rand uvm_reg_field SEND_U3_T13_T11;
	rand uvm_reg_field TIMEOUT_VALUE_U1_U2;

	function new(string name = "TOP_mmio_USB3_VSR5");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.RECV_U3_T11_T10 = uvm_reg_field::type_id::create("RECV_U3_T11_T10",,get_full_name());
      this.RECV_U3_T11_T10.configure(this, 8, 0, "RW", 0, 4, 1, 0, 1);
      this.SEND_U3_T12_T11 = uvm_reg_field::type_id::create("SEND_U3_T12_T11",,get_full_name());
      this.SEND_U3_T12_T11.configure(this, 8, 8, "RW", 0, 32, 1, 0, 1);
      this.SEND_U3_T13_T11 = uvm_reg_field::type_id::create("SEND_U3_T13_T11",,get_full_name());
      this.SEND_U3_T13_T11.configure(this, 8, 16, "RW", 0, 32, 1, 0, 1);
      this.TIMEOUT_VALUE_U1_U2 = uvm_reg_field::type_id::create("TIMEOUT_VALUE_U1_U2",,get_full_name());
      this.TIMEOUT_VALUE_U1_U2.configure(this, 8, 24, "RW", 0, 21, 1, 0, 1);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_USB3_VSR5)

endclass : ral_reg_TOP_mmio_USB3_VSR5


class ral_reg_TOP_mmio_USB3_VSR6 extends uvm_reg;
	rand uvm_reg_field TIMEOUT_VALUE_U3;
	rand uvm_reg_field TIMEOUT_VALUE_UX_EXIT;
	rand uvm_reg_field SEND_SCD_B0_TRPT;
	rand uvm_reg_field RECV_SCD_B0_TRPT_MIN;

	function new(string name = "TOP_mmio_USB3_VSR6");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.TIMEOUT_VALUE_U3 = uvm_reg_field::type_id::create("TIMEOUT_VALUE_U3",,get_full_name());
      this.TIMEOUT_VALUE_U3.configure(this, 8, 0, "RW", 0, 101, 1, 0, 1);
      this.TIMEOUT_VALUE_UX_EXIT = uvm_reg_field::type_id::create("TIMEOUT_VALUE_UX_EXIT",,get_full_name());
      this.TIMEOUT_VALUE_UX_EXIT.configure(this, 8, 8, "RW", 0, 61, 1, 0, 1);
      this.SEND_SCD_B0_TRPT = uvm_reg_field::type_id::create("SEND_SCD_B0_TRPT",,get_full_name());
      this.SEND_SCD_B0_TRPT.configure(this, 8, 16, "RW", 0, 75, 1, 0, 1);
      this.RECV_SCD_B0_TRPT_MIN = uvm_reg_field::type_id::create("RECV_SCD_B0_TRPT_MIN",,get_full_name());
      this.RECV_SCD_B0_TRPT_MIN.configure(this, 8, 24, "RW", 0, 59, 1, 0, 1);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_USB3_VSR6)

endclass : ral_reg_TOP_mmio_USB3_VSR6


class ral_reg_TOP_mmio_USB3_VSR7 extends uvm_reg;
	rand uvm_reg_field RECV_SCD_B1_TRPT_MIN;
	rand uvm_reg_field RECV_SCD_B1_TRPT_MAX;
	rand uvm_reg_field SEND_LBPS_TPWM;
	rand uvm_reg_field RECV_LBPS_TPWM_MIN;

	function new(string name = "TOP_mmio_USB3_VSR7");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.RECV_SCD_B1_TRPT_MIN = uvm_reg_field::type_id::create("RECV_SCD_B1_TRPT_MIN",,get_full_name());
      this.RECV_SCD_B1_TRPT_MIN.configure(this, 8, 0, "RW", 0, 110, 1, 0, 1);
      this.RECV_SCD_B1_TRPT_MAX = uvm_reg_field::type_id::create("RECV_SCD_B1_TRPT_MAX",,get_full_name());
      this.RECV_SCD_B1_TRPT_MAX.configure(this, 8, 8, "RW", 0, 140, 1, 0, 1);
      this.SEND_LBPS_TPWM = uvm_reg_field::type_id::create("SEND_LBPS_TPWM",,get_full_name());
      this.SEND_LBPS_TPWM.configure(this, 8, 16, "RW", 0, 22, 1, 0, 1);
      this.RECV_LBPS_TPWM_MIN = uvm_reg_field::type_id::create("RECV_LBPS_TPWM_MIN",,get_full_name());
      this.RECV_LBPS_TPWM_MIN.configure(this, 8, 24, "RW", 0, 20, 1, 0, 1);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_USB3_VSR7)

endclass : ral_reg_TOP_mmio_USB3_VSR7


class ral_reg_TOP_mmio_USB3_VSR8 extends uvm_reg;
	rand uvm_reg_field RECV_LBPS_TLFPS0_MAX;
	rand uvm_reg_field RECV_LBPS_TLFPS0_MIN;
	rand uvm_reg_field SEND_LBPS_TLFPS0;
	rand uvm_reg_field RECV_LBPS_TPWM_MAX;

	function new(string name = "TOP_mmio_USB3_VSR8");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.RECV_LBPS_TLFPS0_MAX = uvm_reg_field::type_id::create("RECV_LBPS_TLFPS0_MAX",,get_full_name());
      this.RECV_LBPS_TLFPS0_MAX.configure(this, 8, 0, "RW", 0, 8, 1, 0, 1);
      this.RECV_LBPS_TLFPS0_MIN = uvm_reg_field::type_id::create("RECV_LBPS_TLFPS0_MIN",,get_full_name());
      this.RECV_LBPS_TLFPS0_MIN.configure(this, 8, 8, "RW", 0, 4, 1, 0, 1);
      this.SEND_LBPS_TLFPS0 = uvm_reg_field::type_id::create("SEND_LBPS_TLFPS0",,get_full_name());
      this.SEND_LBPS_TLFPS0.configure(this, 8, 16, "RW", 0, 6, 1, 0, 1);
      this.RECV_LBPS_TPWM_MAX = uvm_reg_field::type_id::create("RECV_LBPS_TPWM_MAX",,get_full_name());
      this.RECV_LBPS_TPWM_MAX.configure(this, 8, 24, "RW", 0, 24, 1, 0, 1);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_USB3_VSR8)

endclass : ral_reg_TOP_mmio_USB3_VSR8


class ral_reg_TOP_mmio_USB3_VSR9 extends uvm_reg;
	rand uvm_reg_field SEND_LBPS_TLFPS1;
	rand uvm_reg_field RECV_LBPS_TLFPS1_Min;
	rand uvm_reg_field RECV_LBPS_TLFPS1_MAX;
	rand uvm_reg_field TIMEOUT_VALUE_60US;

	function new(string name = "TOP_mmio_USB3_VSR9");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.SEND_LBPS_TLFPS1 = uvm_reg_field::type_id::create("SEND_LBPS_TLFPS1",,get_full_name());
      this.SEND_LBPS_TLFPS1.configure(this, 8, 0, "RW", 0, 15, 1, 0, 1);
      this.RECV_LBPS_TLFPS1_Min = uvm_reg_field::type_id::create("RECV_LBPS_TLFPS1_Min",,get_full_name());
      this.RECV_LBPS_TLFPS1_Min.configure(this, 8, 8, "RW", 0, 12, 1, 0, 1);
      this.RECV_LBPS_TLFPS1_MAX = uvm_reg_field::type_id::create("RECV_LBPS_TLFPS1_MAX",,get_full_name());
      this.RECV_LBPS_TLFPS1_MAX.configure(this, 8, 16, "RW", 0, 18, 1, 0, 1);
      this.TIMEOUT_VALUE_60US = uvm_reg_field::type_id::create("TIMEOUT_VALUE_60US",,get_full_name());
      this.TIMEOUT_VALUE_60US.configure(this, 8, 24, "RW", 0, 61, 1, 0, 1);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_USB3_VSR9)

endclass : ral_reg_TOP_mmio_USB3_VSR9


class ral_reg_TOP_mmio_USB3_VSR10 extends uvm_reg;
	rand uvm_reg_field TIMEOUT_VALUE_2MS;
	rand uvm_reg_field TIMEOUT_VALUE_6MS;
	rand uvm_reg_field TIMEOUT_VALUE_12MS;
	rand uvm_reg_field TIMEOUT_VALUE_100MS;

	function new(string name = "TOP_mmio_USB3_VSR10");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.TIMEOUT_VALUE_2MS = uvm_reg_field::type_id::create("TIMEOUT_VALUE_2MS",,get_full_name());
      this.TIMEOUT_VALUE_2MS.configure(this, 8, 0, "RW", 0, 21, 1, 0, 1);
      this.TIMEOUT_VALUE_6MS = uvm_reg_field::type_id::create("TIMEOUT_VALUE_6MS",,get_full_name());
      this.TIMEOUT_VALUE_6MS.configure(this, 8, 8, "RW", 0, 61, 1, 0, 1);
      this.TIMEOUT_VALUE_12MS = uvm_reg_field::type_id::create("TIMEOUT_VALUE_12MS",,get_full_name());
      this.TIMEOUT_VALUE_12MS.configure(this, 8, 16, "RW", 0, 121, 1, 0, 1);
      this.TIMEOUT_VALUE_100MS = uvm_reg_field::type_id::create("TIMEOUT_VALUE_100MS",,get_full_name());
      this.TIMEOUT_VALUE_100MS.configure(this, 8, 24, "RW", 0, 101, 1, 0, 1);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_USB3_VSR10)

endclass : ral_reg_TOP_mmio_USB3_VSR10


class ral_reg_TOP_mmio_USB3_VSR11 extends uvm_reg;
	rand uvm_reg_field TIMEOUT_VALUE_300MS;
	rand uvm_reg_field TIMEOUT_VALUE_360MS;
	rand uvm_reg_field REG_DISABLE_SCRAMBLE;
	rand uvm_reg_field REG_CPOLLING_TO_VALUE;
	rand uvm_reg_field REG_TXMARGIN;
	rand uvm_reg_field REG_TXSWING;
	rand uvm_reg_field U3_P2_CTRL;
	rand uvm_reg_field SIM_SPEED_UP;
	rand uvm_reg_field DISABLE_SCRAM_BOTH_PATH;

	function new(string name = "TOP_mmio_USB3_VSR11");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.TIMEOUT_VALUE_300MS = uvm_reg_field::type_id::create("TIMEOUT_VALUE_300MS",,get_full_name());
      this.TIMEOUT_VALUE_300MS.configure(this, 8, 0, "RW", 0, 31, 1, 0, 1);
      this.TIMEOUT_VALUE_360MS = uvm_reg_field::type_id::create("TIMEOUT_VALUE_360MS",,get_full_name());
      this.TIMEOUT_VALUE_360MS.configure(this, 8, 8, "RW", 0, 37, 1, 0, 1);
      this.REG_DISABLE_SCRAMBLE = uvm_reg_field::type_id::create("REG_DISABLE_SCRAMBLE",,get_full_name());
      this.REG_DISABLE_SCRAMBLE.configure(this, 1, 16, "RW", 0, 0, 1, 0, 0);
      this.REG_CPOLLING_TO_VALUE = uvm_reg_field::type_id::create("REG_CPOLLING_TO_VALUE",,get_full_name());
      this.REG_CPOLLING_TO_VALUE.configure(this, 4, 18, "RW", 0, 2, 1, 0, 0);
      this.REG_TXMARGIN = uvm_reg_field::type_id::create("REG_TXMARGIN",,get_full_name());
      this.REG_TXMARGIN.configure(this, 3, 22, "RW", 0, 0, 1, 0, 0);
      this.REG_TXSWING = uvm_reg_field::type_id::create("REG_TXSWING",,get_full_name());
      this.REG_TXSWING.configure(this, 1, 25, "RW", 0, 0, 1, 0, 0);
      this.U3_P2_CTRL = uvm_reg_field::type_id::create("U3_P2_CTRL",,get_full_name());
      this.U3_P2_CTRL.configure(this, 1, 26, "RW", 0, 0, 1, 0, 0);
      this.SIM_SPEED_UP = uvm_reg_field::type_id::create("SIM_SPEED_UP",,get_full_name());
      this.SIM_SPEED_UP.configure(this, 1, 27, "RW", 0, 0, 1, 0, 0);
      this.DISABLE_SCRAM_BOTH_PATH = uvm_reg_field::type_id::create("DISABLE_SCRAM_BOTH_PATH",,get_full_name());
      this.DISABLE_SCRAM_BOTH_PATH.configure(this, 1, 28, "RW", 0, 0, 1, 0, 0);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_USB3_VSR11)

endclass : ral_reg_TOP_mmio_USB3_VSR11


class ral_reg_TOP_mmio_USB3_VSR12 extends uvm_reg;
	rand uvm_reg_field WR_RECV_TRESET;
	rand uvm_reg_field SEND_U1_T13_T11_TYPE1;
	rand uvm_reg_field PIN_RECV_TBST_MIN_GEN2;
	rand uvm_reg_field PIN_RECV_TBST_MAX_GEN2;

	function new(string name = "TOP_mmio_USB3_VSR12");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.WR_RECV_TRESET = uvm_reg_field::type_id::create("WR_RECV_TRESET",,get_full_name());
      this.WR_RECV_TRESET.configure(this, 8, 0, "RW", 0, 3, 1, 0, 1);
      this.SEND_U1_T13_T11_TYPE1 = uvm_reg_field::type_id::create("SEND_U1_T13_T11_TYPE1",,get_full_name());
      this.SEND_U1_T13_T11_TYPE1.configure(this, 8, 8, "RW", 0, 11, 1, 0, 1);
      this.PIN_RECV_TBST_MIN_GEN2 = uvm_reg_field::type_id::create("PIN_RECV_TBST_MIN_GEN2",,get_full_name());
      this.PIN_RECV_TBST_MIN_GEN2.configure(this, 8, 16, "RW", 0, 7, 1, 0, 1);
      this.PIN_RECV_TBST_MAX_GEN2 = uvm_reg_field::type_id::create("PIN_RECV_TBST_MAX_GEN2",,get_full_name());
      this.PIN_RECV_TBST_MAX_GEN2.configure(this, 8, 24, "RW", 0, 32, 1, 0, 1);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_USB3_VSR12)

endclass : ral_reg_TOP_mmio_USB3_VSR12


class ral_reg_TOP_mmio_USB3_VSR13 extends uvm_reg;
	rand uvm_reg_field POL_RECV_TBST_MAX;
	rand uvm_reg_field POL_RECV_TRPT_MAX;
	rand uvm_reg_field SEND_U1_T12_T11;
	rand uvm_reg_field RECV_U2_T11_T10;

	function new(string name = "TOP_mmio_USB3_VSR13");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.POL_RECV_TBST_MAX = uvm_reg_field::type_id::create("POL_RECV_TBST_MAX",,get_full_name());
      this.POL_RECV_TBST_MAX.configure(this, 8, 0, "RW", 0, 14, 1, 0, 1);
      this.POL_RECV_TRPT_MAX = uvm_reg_field::type_id::create("POL_RECV_TRPT_MAX",,get_full_name());
      this.POL_RECV_TRPT_MAX.configure(this, 8, 8, "RW", 0, 140, 1, 0, 1);
      this.SEND_U1_T12_T11 = uvm_reg_field::type_id::create("SEND_U1_T12_T11",,get_full_name());
      this.SEND_U1_T12_T11.configure(this, 8, 16, "RW", 0, 9, 1, 0, 1);
      this.RECV_U2_T11_T10 = uvm_reg_field::type_id::create("RECV_U2_T11_T10",,get_full_name());
      this.RECV_U2_T11_T10.configure(this, 8, 24, "RW", 0, 4, 1, 0, 1);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_USB3_VSR13)

endclass : ral_reg_TOP_mmio_USB3_VSR13


class ral_reg_TOP_mmio_USB3_VSR14 extends uvm_reg;
	rand uvm_reg_field RECV_SCD_B0_TRPT_MAX;
	rand uvm_reg_field SEND_SCD_B1_TRPT;
	rand uvm_reg_field TIMEOUT_VALUE_300NS_AON;
	rand uvm_reg_field U2_FILTER_TIME;
	rand uvm_reg_field U1_FILTER_TIME;

	function new(string name = "TOP_mmio_USB3_VSR14");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.RECV_SCD_B0_TRPT_MAX = uvm_reg_field::type_id::create("RECV_SCD_B0_TRPT_MAX",,get_full_name());
      this.RECV_SCD_B0_TRPT_MAX.configure(this, 8, 0, "RW", 0, 90, 1, 0, 1);
      this.SEND_SCD_B1_TRPT = uvm_reg_field::type_id::create("SEND_SCD_B1_TRPT",,get_full_name());
      this.SEND_SCD_B1_TRPT.configure(this, 8, 8, "RW", 0, 125, 1, 0, 1);
      this.TIMEOUT_VALUE_300NS_AON = uvm_reg_field::type_id::create("TIMEOUT_VALUE_300NS_AON",,get_full_name());
      this.TIMEOUT_VALUE_300NS_AON.configure(this, 8, 16, "RW", 0, 7, 1, 0, 1);
      this.U2_FILTER_TIME = uvm_reg_field::type_id::create("U2_FILTER_TIME",,get_full_name());
      this.U2_FILTER_TIME.configure(this, 4, 24, "RW", 0, 4, 1, 0, 0);
      this.U1_FILTER_TIME = uvm_reg_field::type_id::create("U1_FILTER_TIME",,get_full_name());
      this.U1_FILTER_TIME.configure(this, 4, 28, "RW", 0, 4, 1, 0, 0);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_USB3_VSR14)

endclass : ral_reg_TOP_mmio_USB3_VSR14


class ral_reg_TOP_mmio_USB3_VSR15 extends uvm_reg;
	rand uvm_reg_field LDM_ENABLE;
	rand uvm_reg_field LDM_RESPONSE_DELAY;

	function new(string name = "TOP_mmio_USB3_VSR15");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.LDM_ENABLE = uvm_reg_field::type_id::create("LDM_ENABLE",,get_full_name());
      this.LDM_ENABLE.configure(this, 1, 0, "RW", 0, 0, 1, 0, 0);
      this.LDM_RESPONSE_DELAY = uvm_reg_field::type_id::create("LDM_RESPONSE_DELAY",,get_full_name());
      this.LDM_RESPONSE_DELAY.configure(this, 14, 1, "RW", 0, 13, 1, 0, 0);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_USB3_VSR15)

endclass : ral_reg_TOP_mmio_USB3_VSR15


class ral_reg_TOP_mmio_MISC_VSR1 extends uvm_reg;
	rand uvm_reg_field PORTN_DR;

	function new(string name = "TOP_mmio_MISC_VSR1");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.PORTN_DR = uvm_reg_field::type_id::create("PORTN_DR",,get_full_name());
      this.PORTN_DR.configure(this, 2, 0, "RW", 0, 0, 1, 0, 1);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_MISC_VSR1)

endclass : ral_reg_TOP_mmio_MISC_VSR1


class ral_reg_TOP_mmio_MISC_VSR2 extends uvm_reg;
	rand uvm_reg_field U1_DEV_EXIT_LAT;
	rand uvm_reg_field U2_DEV_EXIT_LAT;

	function new(string name = "TOP_mmio_MISC_VSR2");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.U1_DEV_EXIT_LAT = uvm_reg_field::type_id::create("U1_DEV_EXIT_LAT",,get_full_name());
      this.U1_DEV_EXIT_LAT.configure(this, 4, 0, "RW", 0, 4'hA, 1, 0, 1);
      this.U2_DEV_EXIT_LAT = uvm_reg_field::type_id::create("U2_DEV_EXIT_LAT",,get_full_name());
      this.U2_DEV_EXIT_LAT.configure(this, 16, 16, "RW", 0, 16'h07FF, 1, 0, 1);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_MISC_VSR2)

endclass : ral_reg_TOP_mmio_MISC_VSR2


class ral_reg_TOP_mmio_CMR_BW1 extends uvm_reg;
	rand uvm_reg_field BI_TOTAL_BW_SSP;
	rand uvm_reg_field BI_TOTAL_BW_SS;

	function new(string name = "TOP_mmio_CMR_BW1");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.BI_TOTAL_BW_SSP = uvm_reg_field::type_id::create("BI_TOTAL_BW_SSP",,get_full_name());
      this.BI_TOTAL_BW_SSP.configure(this, 16, 0, "RW", 0, 58000, 1, 0, 1);
      this.BI_TOTAL_BW_SS = uvm_reg_field::type_id::create("BI_TOTAL_BW_SS",,get_full_name());
      this.BI_TOTAL_BW_SS.configure(this, 16, 16, "RW", 0, 50000, 1, 0, 1);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_CMR_BW1)

endclass : ral_reg_TOP_mmio_CMR_BW1


class ral_reg_TOP_mmio_CMR_BW2 extends uvm_reg;
	rand uvm_reg_field BI_TOTAL_BW_HS;
	rand uvm_reg_field BI_TOTAL_BW_FLS;

	function new(string name = "TOP_mmio_CMR_BW2");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.BI_TOTAL_BW_HS = uvm_reg_field::type_id::create("BI_TOTAL_BW_HS",,get_full_name());
      this.BI_TOTAL_BW_HS.configure(this, 16, 0, "RW", 0, 63000, 1, 0, 1);
      this.BI_TOTAL_BW_FLS = uvm_reg_field::type_id::create("BI_TOTAL_BW_FLS",,get_full_name());
      this.BI_TOTAL_BW_FLS.configure(this, 16, 16, "RW", 0, 50000, 1, 0, 1);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_CMR_BW2)

endclass : ral_reg_TOP_mmio_CMR_BW2


class ral_reg_TOP_mmio_CMR_BW3 extends uvm_reg;
	rand uvm_reg_field BI_LIMIT_BW_SSP;
	rand uvm_reg_field BI_LIMIT_BW_SS;

	function new(string name = "TOP_mmio_CMR_BW3");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.BI_LIMIT_BW_SSP = uvm_reg_field::type_id::create("BI_LIMIT_BW_SSP",,get_full_name());
      this.BI_LIMIT_BW_SSP.configure(this, 16, 0, "RW", 0, 52200, 1, 0, 1);
      this.BI_LIMIT_BW_SS = uvm_reg_field::type_id::create("BI_LIMIT_BW_SS",,get_full_name());
      this.BI_LIMIT_BW_SS.configure(this, 16, 16, "RW", 0, 45000, 1, 0, 1);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_CMR_BW3)

endclass : ral_reg_TOP_mmio_CMR_BW3


class ral_reg_TOP_mmio_CMR_BW4 extends uvm_reg;
	rand uvm_reg_field BI_LIMIT_BW_HS;
	rand uvm_reg_field BI_LIMIT_BW_FLS;

	function new(string name = "TOP_mmio_CMR_BW4");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.BI_LIMIT_BW_HS = uvm_reg_field::type_id::create("BI_LIMIT_BW_HS",,get_full_name());
      this.BI_LIMIT_BW_HS.configure(this, 16, 0, "RW", 0, 50400, 1, 0, 1);
      this.BI_LIMIT_BW_FLS = uvm_reg_field::type_id::create("BI_LIMIT_BW_FLS",,get_full_name());
      this.BI_LIMIT_BW_FLS.configure(this, 16, 16, "RW", 0, 45000, 1, 0, 1);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_CMR_BW4)

endclass : ral_reg_TOP_mmio_CMR_BW4


class ral_reg_TOP_mmio_TIMER1 extends uvm_reg;
	rand uvm_reg_field CLOCK_EN_1US;
	rand uvm_reg_field CLOCK_EN_1MS;
	rand uvm_reg_field CLOCK_EN_10MS;

	function new(string name = "TOP_mmio_TIMER1");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.CLOCK_EN_1US = uvm_reg_field::type_id::create("CLOCK_EN_1US",,get_full_name());
      this.CLOCK_EN_1US.configure(this, 8, 0, "RW", 0, 25, 1, 0, 1);
      this.CLOCK_EN_1MS = uvm_reg_field::type_id::create("CLOCK_EN_1MS",,get_full_name());
      this.CLOCK_EN_1MS.configure(this, 8, 8, "RW", 0, 10, 1, 0, 1);
      this.CLOCK_EN_10MS = uvm_reg_field::type_id::create("CLOCK_EN_10MS",,get_full_name());
      this.CLOCK_EN_10MS.configure(this, 8, 16, "RW", 0, 100, 1, 0, 1);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_TIMER1)

endclass : ral_reg_TOP_mmio_TIMER1


class ral_reg_TOP_mmio_TIMER2 extends uvm_reg;
	rand uvm_reg_field CLOCK_EN_100US;
	rand uvm_reg_field CLOCK_EN_125US;

	function new(string name = "TOP_mmio_TIMER2");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.CLOCK_EN_100US = uvm_reg_field::type_id::create("CLOCK_EN_100US",,get_full_name());
      this.CLOCK_EN_100US.configure(this, 16, 0, "RW", 0, 125, 1, 0, 1);
      this.CLOCK_EN_125US = uvm_reg_field::type_id::create("CLOCK_EN_125US",,get_full_name());
      this.CLOCK_EN_125US.configure(this, 16, 16, "RW", 0, 3125, 1, 0, 1);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_TIMER2)

endclass : ral_reg_TOP_mmio_TIMER2


class ral_reg_TOP_mmio_TRR_VSR1 extends uvm_reg;
	rand uvm_reg_field PDR_OUT_XACT_TIMEOUT;
	rand uvm_reg_field PDR_IN_XACT_TIMEOUT;

	function new(string name = "TOP_mmio_TRR_VSR1");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.PDR_OUT_XACT_TIMEOUT = uvm_reg_field::type_id::create("PDR_OUT_XACT_TIMEOUT",,get_full_name());
      this.PDR_OUT_XACT_TIMEOUT.configure(this, 16, 0, "RW", 0, 16'h61a8, 1, 0, 1);
      this.PDR_IN_XACT_TIMEOUT = uvm_reg_field::type_id::create("PDR_IN_XACT_TIMEOUT",,get_full_name());
      this.PDR_IN_XACT_TIMEOUT.configure(this, 16, 16, "RW", 0, 16'h61A8, 1, 0, 1);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_TRR_VSR1)

endclass : ral_reg_TOP_mmio_TRR_VSR1


class ral_reg_TOP_mmio_TRR_VSR2 extends uvm_reg;
	rand uvm_reg_field PDR_IN_BURST_SIZE_LIMIT;
	rand uvm_reg_field PDR_IN_ISO_FORCE_FB;
	rand uvm_reg_field PDR_IN_EN_SSP_ISO_SEQ;
	rand uvm_reg_field RELAX_TT_CHECK;
	rand uvm_reg_field HS_PRESCH_BOUNDARY;
	rand uvm_reg_field SSO_PRESCH_BOUNDARY;
	rand uvm_reg_field SSI_PRESCH_BOUNDARY;

	function new(string name = "TOP_mmio_TRR_VSR2");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.PDR_IN_BURST_SIZE_LIMIT = uvm_reg_field::type_id::create("PDR_IN_BURST_SIZE_LIMIT",,get_full_name());
      this.PDR_IN_BURST_SIZE_LIMIT.configure(this, 4, 0, "RW", 0, 3, 1, 0, 0);
      this.PDR_IN_ISO_FORCE_FB = uvm_reg_field::type_id::create("PDR_IN_ISO_FORCE_FB",,get_full_name());
      this.PDR_IN_ISO_FORCE_FB.configure(this, 1, 4, "RW", 0, 0, 1, 0, 0);
      this.PDR_IN_EN_SSP_ISO_SEQ = uvm_reg_field::type_id::create("PDR_IN_EN_SSP_ISO_SEQ",,get_full_name());
      this.PDR_IN_EN_SSP_ISO_SEQ.configure(this, 1, 5, "RW", 0, 1, 1, 0, 0);
      this.RELAX_TT_CHECK = uvm_reg_field::type_id::create("RELAX_TT_CHECK",,get_full_name());
      this.RELAX_TT_CHECK.configure(this, 1, 6, "RW", 0, 0, 1, 0, 0);
      this.HS_PRESCH_BOUNDARY = uvm_reg_field::type_id::create("HS_PRESCH_BOUNDARY",,get_full_name());
      this.HS_PRESCH_BOUNDARY.configure(this, 8, 8, "RW", 0, 125, 1, 0, 1);
      this.SSO_PRESCH_BOUNDARY = uvm_reg_field::type_id::create("SSO_PRESCH_BOUNDARY",,get_full_name());
      this.SSO_PRESCH_BOUNDARY.configure(this, 8, 16, "RW", 0, 125, 1, 0, 1);
      this.SSI_PRESCH_BOUNDARY = uvm_reg_field::type_id::create("SSI_PRESCH_BOUNDARY",,get_full_name());
      this.SSI_PRESCH_BOUNDARY.configure(this, 8, 24, "RW", 0, 125, 1, 0, 1);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_TRR_VSR2)

endclass : ral_reg_TOP_mmio_TRR_VSR2


class ral_reg_TOP_mmio_TRR_VSR3 extends uvm_reg;
	rand uvm_reg_field M_PULSE_WIDTH;
	rand uvm_reg_field N_PULSE_WIDTH;
	rand uvm_reg_field FIRST_PHASE_M_NUM;
	rand uvm_reg_field FIRST_PHASE_N_NUM;
	rand uvm_reg_field SECOND_PHASE_M_Num;
	rand uvm_reg_field SECOND_PHASE_N_Num;

	function new(string name = "TOP_mmio_TRR_VSR3");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.M_PULSE_WIDTH = uvm_reg_field::type_id::create("M_PULSE_WIDTH",,get_full_name());
      this.M_PULSE_WIDTH.configure(this, 4, 0, "RW", 0, 2, 1, 0, 0);
      this.N_PULSE_WIDTH = uvm_reg_field::type_id::create("N_PULSE_WIDTH",,get_full_name());
      this.N_PULSE_WIDTH.configure(this, 4, 4, "RW", 0, 3, 1, 0, 0);
      this.FIRST_PHASE_M_NUM = uvm_reg_field::type_id::create("FIRST_PHASE_M_NUM",,get_full_name());
      this.FIRST_PHASE_M_NUM.configure(this, 6, 8, "RW", 0, 25, 1, 0, 0);
      this.FIRST_PHASE_N_NUM = uvm_reg_field::type_id::create("FIRST_PHASE_N_NUM",,get_full_name());
      this.FIRST_PHASE_N_NUM.configure(this, 6, 14, "RW", 0, 25, 1, 0, 0);
      this.SECOND_PHASE_M_Num = uvm_reg_field::type_id::create("SECOND_PHASE_M_Num",,get_full_name());
      this.SECOND_PHASE_M_Num.configure(this, 6, 20, "RW", 0, 25, 1, 0, 0);
      this.SECOND_PHASE_N_Num = uvm_reg_field::type_id::create("SECOND_PHASE_N_Num",,get_full_name());
      this.SECOND_PHASE_N_Num.configure(this, 6, 26, "RW", 0, 25, 1, 0, 0);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_TRR_VSR3)

endclass : ral_reg_TOP_mmio_TRR_VSR3


class ral_reg_TOP_mmio_TRR_VSR4 extends uvm_reg;
	rand uvm_reg_field SSO_SYNC_THRESHOLD;
	rand uvm_reg_field SSI_SYNC_THRESHOLD;

	function new(string name = "TOP_mmio_TRR_VSR4");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.SSO_SYNC_THRESHOLD = uvm_reg_field::type_id::create("SSO_SYNC_THRESHOLD",,get_full_name());
      this.SSO_SYNC_THRESHOLD.configure(this, 16, 0, "RW", 0, 14500, 1, 0, 1);
      this.SSI_SYNC_THRESHOLD = uvm_reg_field::type_id::create("SSI_SYNC_THRESHOLD",,get_full_name());
      this.SSI_SYNC_THRESHOLD.configure(this, 16, 16, "RW", 0, 14500, 1, 0, 1);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_TRR_VSR4)

endclass : ral_reg_TOP_mmio_TRR_VSR4


class ral_reg_TOP_mmio_USB2_VSR2 extends uvm_reg;
	rand uvm_reg_field VD_DCHBIT;

	function new(string name = "TOP_mmio_USB2_VSR2");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.VD_DCHBIT = uvm_reg_field::type_id::create("VD_DCHBIT",,get_full_name());
      this.VD_DCHBIT.configure(this, 11, 0, "RW", 0, 1500, 1, 0, 1);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_USB2_VSR2)

endclass : ral_reg_TOP_mmio_USB2_VSR2


class ral_reg_TOP_mmio_MISC_VSR3 extends uvm_reg;
	rand uvm_reg_field MSI_EN;
	rand uvm_reg_field HOST_MAX_SPEED;

	function new(string name = "TOP_mmio_MISC_VSR3");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.MSI_EN = uvm_reg_field::type_id::create("MSI_EN",,get_full_name());
      this.MSI_EN.configure(this, 1, 0, "RW", 0, 0, 1, 0, 0);
      this.HOST_MAX_SPEED = uvm_reg_field::type_id::create("HOST_MAX_SPEED",,get_full_name());
      this.HOST_MAX_SPEED.configure(this, 4, 4, "RW", 0, 5, 1, 0, 0);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_MISC_VSR3)

endclass : ral_reg_TOP_mmio_MISC_VSR3


class ral_reg_TOP_mmio_DEV_VSR1 extends uvm_reg;
	rand uvm_reg_field DEVICE_MODE_EN;
	rand uvm_reg_field DISABLE_ISO_MSE;

	function new(string name = "TOP_mmio_DEV_VSR1");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.DEVICE_MODE_EN = uvm_reg_field::type_id::create("DEVICE_MODE_EN",,get_full_name());
      this.DEVICE_MODE_EN.configure(this, 1, 0, "RW", 0, 0, 1, 0, 0);
      this.DISABLE_ISO_MSE = uvm_reg_field::type_id::create("DISABLE_ISO_MSE",,get_full_name());
      this.DISABLE_ISO_MSE.configure(this, 1, 1, "RW", 0, 1, 1, 0, 0);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_DEV_VSR1)

endclass : ral_reg_TOP_mmio_DEV_VSR1


class ral_reg_TOP_mmio_PME_VSR1 extends uvm_reg;
	rand uvm_reg_field PME_TIMEOUT_COUNTER;

	function new(string name = "TOP_mmio_PME_VSR1");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.PME_TIMEOUT_COUNTER = uvm_reg_field::type_id::create("PME_TIMEOUT_COUNTER",,get_full_name());
      this.PME_TIMEOUT_COUNTER.configure(this, 32, 0, "RW", 0, 38000000, 1, 0, 1);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_PME_VSR1)

endclass : ral_reg_TOP_mmio_PME_VSR1


class ral_reg_TOP_mmio_TRR_VSR5 extends uvm_reg;
	rand uvm_reg_field SS_DELAY_ACK;
	rand uvm_reg_field DIS_MULT_IN_SAME_DEV;
	rand uvm_reg_field DIS_MULT_IN_ALL;

	function new(string name = "TOP_mmio_TRR_VSR5");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.SS_DELAY_ACK = uvm_reg_field::type_id::create("SS_DELAY_ACK",,get_full_name());
      this.SS_DELAY_ACK.configure(this, 1, 0, "RW", 0, 0, 1, 0, 0);
      this.DIS_MULT_IN_SAME_DEV = uvm_reg_field::type_id::create("DIS_MULT_IN_SAME_DEV",,get_full_name());
      this.DIS_MULT_IN_SAME_DEV.configure(this, 1, 1, "RW", 0, 1, 1, 0, 0);
      this.DIS_MULT_IN_ALL = uvm_reg_field::type_id::create("DIS_MULT_IN_ALL",,get_full_name());
      this.DIS_MULT_IN_ALL.configure(this, 1, 2, "RW", 0, 0, 1, 0, 0);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_TRR_VSR5)

endclass : ral_reg_TOP_mmio_TRR_VSR5

class ral_reg_TOP_mmio_USER_PARAM extends uvm_reg;
	rand uvm_reg_field DEVICE_VBUS;

	function new(string name = "TOP_mmio_USER_PARAM");
		super.new(name, 32,build_coverage(UVM_NO_COVERAGE));
	endfunction: new
   virtual function void build();
      this.DEVICE_VBUS = uvm_reg_field::type_id::create("DEVICE_VBUS",,get_full_name());
      //this.DEVICE_VBUS.configure(this, 1, 26, "RW", 0, 1, 1, 0, 0);
      this.DEVICE_VBUS.configure(this, 32, 0, "RW", 0, 'h24810023, 1, 0, 0);
   endfunction: build

	`uvm_object_utils(ral_reg_TOP_mmio_USER_PARAM)

endclass : ral_reg_TOP_mmio_USER_PARAM


class ral_block_TOP_mmio extends uvm_reg_block;
	rand ral_reg_TOP_mmio_CAPABILITY CAPABILITY;
	rand ral_reg_TOP_mmio_CONFIG_0 CONFIG_0;
	rand ral_reg_TOP_mmio_CONFIG_1 CONFIG_1;
	rand ral_reg_TOP_mmio_CONTROL CONTROL;
	rand ral_reg_TOP_mmio_STATUS STATUS;
	rand ral_reg_TOP_mmio_DCBAPLO DCBAPLO;
	rand ral_reg_TOP_mmio_DCBAPHI DCBAPHI;
	rand ral_reg_TOP_mmio_PORTSC PORTSC;
	rand ral_reg_TOP_mmio_U3PORTPMSC U3PORTPMSC;
	rand ral_reg_TOP_mmio_U2PORTPMSC U2PORTPMSC;
	rand ral_reg_TOP_mmio_U3PORTLI U3PORTLI;
	rand ral_reg_TOP_mmio_DOORBELL DOORBELL;
	rand ral_reg_TOP_mmio_MFINDEX MFINDEX;
	rand ral_reg_TOP_mmio_PTM_CONTROL PTM_CONTROL;
	rand ral_reg_TOP_mmio_PTM_STATUS PTM_STATUS;
	rand ral_reg_TOP_mmio_EP_ENABLED EP_ENABLED;
	rand ral_reg_TOP_mmio_EP_RUNNING EP_RUNNING;
	rand ral_reg_TOP_mmio_COMMAND_PARAMETER_0 COMMAND_PARAMETER_0;
	rand ral_reg_TOP_mmio_COMMAND_PARAMETER_1 COMMAND_PARAMETER_1;
	rand ral_reg_TOP_mmio_COMMAND_CONTROL COMMAND_CONTROL;
	rand ral_reg_TOP_mmio_ODB_CAPABILITY ODB_CAPABILITY;
	rand ral_reg_TOP_mmio_ODB_CONFIG ODB_CONFIG[8];
	//rand ral_reg_TOP_mmio_ODB_CONFIG_0 ODB_CONFIG_0;
	//rand ral_reg_TOP_mmio_ODB_CONFIG_1 ODB_CONFIG_1;
	//rand ral_reg_TOP_mmio_ODB_CONFIG_2 ODB_CONFIG_2;
	//rand ral_reg_TOP_mmio_ODB_CONFIG_3 ODB_CONFIG_3;
	//rand ral_reg_TOP_mmio_ODB_CONFIG_4 ODB_CONFIG_4;
	//rand ral_reg_TOP_mmio_ODB_CONFIG_5 ODB_CONFIG_5;
	//rand ral_reg_TOP_mmio_ODB_CONFIG_6 ODB_CONFIG_6;
	//rand ral_reg_TOP_mmio_ODB_CONFIG_7 ODB_CONFIG_7;
	rand ral_reg_TOP_mmio_DEBUG_0 DEBUG_0;
	rand ral_reg_TOP_mmio_DEBUG_1 DEBUG_1;
  // RYY modified
	rand ral_reg_TOP_mmio_IRS_IMAN IRS_IMAN[1];
	rand ral_reg_TOP_mmio_IRS_IMOD IRS_IMOD[1];
	rand ral_reg_TOP_mmio_IRS_ERSTSZ IRS_ERSTSZ[1];
	rand ral_reg_TOP_mmio_IRS_ERSTBALO IRS_ERSTBALO[1];
	rand ral_reg_TOP_mmio_IRS_ERSTBAHI IRS_ERSTBAHI[1];
	rand ral_reg_TOP_mmio_IRS_ERDPLO IRS_ERDPLO[1];
	rand ral_reg_TOP_mmio_IRS_ERDPHI IRS_ERDPHI[1];

	//rand ral_reg_TOP_mmio_IRS0_IMAN IRS0_IMAN;
	//rand ral_reg_TOP_mmio_IRS0_IMOD IRS0_IMOD;
	//rand ral_reg_TOP_mmio_IRS0_ERSTSZ IRS0_ERSTSZ;
	//rand ral_reg_TOP_mmio_IRS0_ERSTBALO IRS0_ERSTBALO;
	//rand ral_reg_TOP_mmio_IRS0_ERSTBAHI IRS0_ERSTBAHI;
	//rand ral_reg_TOP_mmio_IRS0_ERDPLO IRS0_ERDPLO;
	//rand ral_reg_TOP_mmio_IRS0_ERDPHI IRS0_ERDPHI;
	//rand ral_reg_TOP_mmio_IRS1_IMAN IRS1_IMAN;
	//rand ral_reg_TOP_mmio_IRS1_IMOD IRS1_IMOD;
	//rand ral_reg_TOP_mmio_IRS1_ERSTSZ IRS1_ERSTSZ;
	//rand ral_reg_TOP_mmio_IRS1_ERSTBALO IRS1_ERSTBALO;
	//rand ral_reg_TOP_mmio_IRS1_ERSTBAHI IRS1_ERSTBAHI;
	//rand ral_reg_TOP_mmio_IRS1_ERDPLO IRS1_ERDPLO;
	//rand ral_reg_TOP_mmio_IRS1_ERDPHI IRS1_ERDPHI;
	//rand ral_reg_TOP_mmio_IRS2_IMAN IRS2_IMAN;
	//rand ral_reg_TOP_mmio_IRS2_IMOD IRS2_IMOD;
	//rand ral_reg_TOP_mmio_IRS2_ERSTSZ IRS2_ERSTSZ;
	//rand ral_reg_TOP_mmio_IRS2_ERSTBALO IRS2_ERSTBALO;
	//rand ral_reg_TOP_mmio_IRS2_ERSTBAHI IRS2_ERSTBAHI;
	//rand ral_reg_TOP_mmio_IRS2_ERDPLO IRS2_ERDPLO;
	//rand ral_reg_TOP_mmio_IRS2_ERDPHI IRS2_ERDPHI;
	//rand ral_reg_TOP_mmio_IRS3_IMAN IRS3_IMAN;
	//rand ral_reg_TOP_mmio_IRS3_IMOD IRS3_IMOD;
	//rand ral_reg_TOP_mmio_IRS3_ERSTSZ IRS3_ERSTSZ;
	//rand ral_reg_TOP_mmio_IRS3_ERSTBALO IRS3_ERSTBALO;
	//rand ral_reg_TOP_mmio_IRS3_ERSTBAHI IRS3_ERSTBAHI;
	//rand ral_reg_TOP_mmio_IRS3_ERDPLO IRS3_ERDPLO;
	//rand ral_reg_TOP_mmio_IRS3_ERDPHI IRS3_ERDPHI;
	rand ral_reg_TOP_mmio_VSR_CAP VSR_CAP;
	rand ral_reg_TOP_mmio_USB2_VSR USB2_VSR;
	rand ral_reg_TOP_mmio_USB3_VSR1 USB3_VSR1;
	rand ral_reg_TOP_mmio_USB3_VSR2 USB3_VSR2;
	rand ral_reg_TOP_mmio_USB3_VSR3 USB3_VSR3;
	rand ral_reg_TOP_mmio_USB3_VSR4 USB3_VSR4;
	rand ral_reg_TOP_mmio_USB3_VSR5 USB3_VSR5;
	rand ral_reg_TOP_mmio_USB3_VSR6 USB3_VSR6;
	rand ral_reg_TOP_mmio_USB3_VSR7 USB3_VSR7;
	rand ral_reg_TOP_mmio_USB3_VSR8 USB3_VSR8;
	rand ral_reg_TOP_mmio_USB3_VSR9 USB3_VSR9;
	rand ral_reg_TOP_mmio_USB3_VSR10 USB3_VSR10;
	rand ral_reg_TOP_mmio_USB3_VSR11 USB3_VSR11;
	rand ral_reg_TOP_mmio_USB3_VSR12 USB3_VSR12;
	rand ral_reg_TOP_mmio_USB3_VSR13 USB3_VSR13;
	rand ral_reg_TOP_mmio_USB3_VSR14 USB3_VSR14;
	rand ral_reg_TOP_mmio_USB3_VSR15 USB3_VSR15;
	rand ral_reg_TOP_mmio_MISC_VSR1 MISC_VSR1;
	rand ral_reg_TOP_mmio_MISC_VSR2 MISC_VSR2;
	rand ral_reg_TOP_mmio_CMR_BW1 CMR_BW1;
	rand ral_reg_TOP_mmio_CMR_BW2 CMR_BW2;
	rand ral_reg_TOP_mmio_CMR_BW3 CMR_BW3;
	rand ral_reg_TOP_mmio_CMR_BW4 CMR_BW4;
	rand ral_reg_TOP_mmio_TIMER1 TIMER1;
	rand ral_reg_TOP_mmio_TIMER2 TIMER2;
	rand ral_reg_TOP_mmio_TRR_VSR1 TRR_VSR1;
	rand ral_reg_TOP_mmio_TRR_VSR2 TRR_VSR2;
	rand ral_reg_TOP_mmio_TRR_VSR3 TRR_VSR3;
	rand ral_reg_TOP_mmio_TRR_VSR4 TRR_VSR4;
	rand ral_reg_TOP_mmio_USB2_VSR2 USB2_VSR2;
	rand ral_reg_TOP_mmio_MISC_VSR3 MISC_VSR3;
	rand ral_reg_TOP_mmio_DEV_VSR1 DEV_VSR1;
	rand ral_reg_TOP_mmio_PME_VSR1 PME_VSR1;
	rand ral_reg_TOP_mmio_TRR_VSR5 TRR_VSR5;
    rand ral_reg_TOP_mmio_USER_PARAM USER_PARAM;
	uvm_reg_field CAPABILITY_VERSION;
	uvm_reg_field VERSION;
	uvm_reg_field CAPABILITY_OBEPN;
	uvm_reg_field OBEPN;
	uvm_reg_field CAPABILITY_IBEPN;
	uvm_reg_field IBEPN;
	uvm_reg_field CAPABILITY_MAX_INT;
	uvm_reg_field MAX_INT;
	uvm_reg_field CAPABILITY_G1S;
	uvm_reg_field G1S;
	uvm_reg_field CAPABILITY_G2S;
	uvm_reg_field G2S;
	uvm_reg_field CAPABILITY_ISOS;
	uvm_reg_field ISOS;
	uvm_reg_field CAPABILITY_STREAMS;
	uvm_reg_field STREAMS;
	rand uvm_reg_field CONFIG_0_MAX_SPEED;
	rand uvm_reg_field MAX_SPEED;
	rand uvm_reg_field CONFIG_0_U3_DISABLE_CNT_LIMIT;
	rand uvm_reg_field U3_DISABLE_CNT_LIMIT;
	rand uvm_reg_field CONFIG_1_CSCEE;
	rand uvm_reg_field CSCEE;
	rand uvm_reg_field CONFIG_1_PECEE;
	rand uvm_reg_field PECEE;
	rand uvm_reg_field CONFIG_1_PPCEE;
	rand uvm_reg_field PPCEE;
	rand uvm_reg_field CONFIG_1_PRCEE;
	rand uvm_reg_field PRCEE;
	rand uvm_reg_field CONFIG_1_PLCEE;
	rand uvm_reg_field PLCEE;
	rand uvm_reg_field CONFIG_1_CECEE;
	rand uvm_reg_field CECEE;
	rand uvm_reg_field CONFIG_1_U3EPLCE;
	rand uvm_reg_field U3EPLCE;
	rand uvm_reg_field CONFIG_1_L1EPLCE;
	rand uvm_reg_field L1EPLCE;
	rand uvm_reg_field CONFIG_1_U3RPLCE;
	rand uvm_reg_field U3RPLCE;
	rand uvm_reg_field CONFIG_1_L1RPLCE;
	rand uvm_reg_field L1RPLCE;
	rand uvm_reg_field CONFIG_1_IPLCE;
	rand uvm_reg_field IPLCE;
	rand uvm_reg_field CONFIG_1_U3RNRPLCE;
	rand uvm_reg_field U3RNRPLCE;
	rand uvm_reg_field CONFIG_1_U2RNRPLCE;
	rand uvm_reg_field U2RNRPLCE;
	rand uvm_reg_field CONFIG_1_SETUPEE;
	rand uvm_reg_field SETUPEE;
	rand uvm_reg_field CONFIG_1_STOPLIEE;
	rand uvm_reg_field STOPLIEE;
	rand uvm_reg_field CONFIG_1_HALTLIEE;
	rand uvm_reg_field HALTLIEE;
	rand uvm_reg_field CONFIG_1_DISABLEDLIEE;
	rand uvm_reg_field DISABLEDLIEE;
	rand uvm_reg_field CONFIG_1_DISABLEDEE;
	rand uvm_reg_field DISABLEDEE;
	rand uvm_reg_field CONTROL_RS;
	rand uvm_reg_field RS;
	rand uvm_reg_field CONTROL_SOFT_RESET;
	rand uvm_reg_field SOFT_RESET;
	rand uvm_reg_field CONTROL_INT_EN;
	rand uvm_reg_field INT_EN;
	rand uvm_reg_field CONTROL_SYS_ERR_EN;
	rand uvm_reg_field SYS_ERR_EN;
	rand uvm_reg_field CONTROL_CSS;
	rand uvm_reg_field CSS;
	rand uvm_reg_field CONTROL_CRS;
	rand uvm_reg_field CRS;
	rand uvm_reg_field CONTROL_EWE;
	rand uvm_reg_field EWE;
	rand uvm_reg_field CONTROL_KEEP_CONNECT;
	rand uvm_reg_field KEEP_CONNECT;
	uvm_reg_field STATUS_CTRL_HALTED;
	uvm_reg_field CTRL_HALTED;
	rand uvm_reg_field STATUS_SYS_ERR;
	rand uvm_reg_field SYS_ERR;
	rand uvm_reg_field STATUS_EINT;
	rand uvm_reg_field EINT;
	rand uvm_reg_field STATUS_PCD;
	rand uvm_reg_field PCD;
	uvm_reg_field STATUS_SSS;
	uvm_reg_field SSS;
	uvm_reg_field STATUS_RSS;
	uvm_reg_field RSS;
	uvm_reg_field STATUS_CNR;
	uvm_reg_field CNR;
	rand uvm_reg_field DCBAPLO_DCBAPLO;
	rand uvm_reg_field DCBAPHI_DCBAPHI;
	uvm_reg_field PORTSC_CCS;
	uvm_reg_field CCS;
	rand uvm_reg_field PORTSC_PED;
	rand uvm_reg_field PED;
	uvm_reg_field PORTSC_PP;
	uvm_reg_field PP;
	uvm_reg_field PORTSC_PR;
	uvm_reg_field PR;
	rand uvm_reg_field PORTSC_PLS;
	rand uvm_reg_field PLS;
	uvm_reg_field PORTSC_SPEED;
	uvm_reg_field SPEED;
	rand uvm_reg_field PORTSC_LWS;
	rand uvm_reg_field LWS;
	rand uvm_reg_field PORTSC_CSC;
	rand uvm_reg_field CSC;
	rand uvm_reg_field PORTSC_PEC;
	rand uvm_reg_field PEC;
	rand uvm_reg_field PORTSC_PPC;
	rand uvm_reg_field PPC;
	rand uvm_reg_field PORTSC_PRC;
	rand uvm_reg_field PRC;
	rand uvm_reg_field PORTSC_PLC;
	rand uvm_reg_field PLC;
	rand uvm_reg_field PORTSC_CEC;
	rand uvm_reg_field CEC;
	rand uvm_reg_field PORTSC_WCE;
	rand uvm_reg_field WCE;
	rand uvm_reg_field PORTSC_WDE;
	rand uvm_reg_field WDE;
	uvm_reg_field PORTSC_WPR;
	uvm_reg_field WPR;
	rand uvm_reg_field U3PORTPMSC_U1TO;
	rand uvm_reg_field U1TO;
	rand uvm_reg_field U3PORTPMSC_U2TO;
	rand uvm_reg_field U2TO;
	uvm_reg_field U3PORTPMSC_FLA;
	uvm_reg_field FLA;
	rand uvm_reg_field U3PORTPMSC_U1_INIT_EN;
	rand uvm_reg_field U1_INIT_EN;
	rand uvm_reg_field U3PORTPMSC_U2_INIT_EN;
	rand uvm_reg_field U2_INIT_EN;
	rand uvm_reg_field U3PORTPMSC_U1_ACC_EN;
	rand uvm_reg_field U1_ACC_EN;
	rand uvm_reg_field U3PORTPMSC_U2_ACC_EN;
	rand uvm_reg_field U2_ACC_EN;
	uvm_reg_field U3PORTPMSC_U1U2TO;
	uvm_reg_field U1U2TO;
	rand uvm_reg_field U2PORTPMSC_HBRT;
	rand uvm_reg_field HBRT;
	rand uvm_reg_field U2PORTPMSC_HBDST;
	rand uvm_reg_field HBDST;
	rand uvm_reg_field U2PORTPMSC_LPME;
	rand uvm_reg_field LPME;
	rand uvm_reg_field U2PORTPMSC_HBRTE;
	rand uvm_reg_field HBRTE;
	rand uvm_reg_field U2PORTPMSC_DSE;
	rand uvm_reg_field DSE;
	rand uvm_reg_field U2PORTPMSC_SE;
	rand uvm_reg_field SE;
	rand uvm_reg_field U2PORTPMSC_LPMFA;
	rand uvm_reg_field LPMFA;
	rand uvm_reg_field U2PORTPMSC_L1AEE;
	rand uvm_reg_field L1AEE;
	uvm_reg_field U2PORTPMSC_HB;
	uvm_reg_field HB;
	uvm_reg_field U2PORTPMSC_RWE;
	uvm_reg_field RWE;
	rand uvm_reg_field U2PORTPMSC_TM;
	rand uvm_reg_field TM;
	uvm_reg_field U3PORTLI_LEC;
	uvm_reg_field LEC;
	rand uvm_reg_field DOORBELL_DBT;
	rand uvm_reg_field DBT;
	rand uvm_reg_field DOORBELL_SID;
	rand uvm_reg_field SID;
	rand uvm_reg_field MFINDEX_MFINDEXSE;
	rand uvm_reg_field MFINDEXSE;
	rand uvm_reg_field MFINDEX_MFINDEXOOSIE;
	rand uvm_reg_field MFINDEXOOSIE;
	uvm_reg_field MFINDEX_MFINDEXIS;
	uvm_reg_field MFINDEXIS;
	rand uvm_reg_field MFINDEX_MFINDEXOOSD;
	rand uvm_reg_field MFINDEXOOSD;
	uvm_reg_field MFINDEX_MFINDEX;
	uvm_reg_field MFINDEX_MFOFFSET;
	rand uvm_reg_field PTM_CONTROL_LDM_DELAY;
	rand uvm_reg_field LDM_DELAY;
	uvm_reg_field PTM_STATUS_MFINDEX_IN_SYNC;
	uvm_reg_field MFINDEX_IN_SYNC;
	uvm_reg_field PTM_STATUS_MFINDEX;
	uvm_reg_field PTM_STATUS_MFOFFSET;
	rand uvm_reg_field EP_ENABLED_EPE;
	rand uvm_reg_field EPE;
	uvm_reg_field EP_RUNNING_EPR;
	uvm_reg_field EPR;
	rand uvm_reg_field COMMAND_PARAMETER_0_CP0;
	rand uvm_reg_field CP0;
	rand uvm_reg_field COMMAND_PARAMETER_1_CP1;
	rand uvm_reg_field CP1;
	rand uvm_reg_field COMMAND_CONTROL_ACTIVE;
	rand uvm_reg_field ACTIVE;
	rand uvm_reg_field COMMAND_CONTROL_IOC;
	rand uvm_reg_field IOC;
	rand uvm_reg_field COMMAND_CONTROL_TYPE;
	rand uvm_reg_field TYPE;
	uvm_reg_field COMMAND_CONTROL_STATUS;
	uvm_reg_field ODB_CAPABILITY_ODB_RAM_SIZE;
	uvm_reg_field ODB_RAM_SIZE;
  //RYY add
  
	rand uvm_reg_field ODB_CONFIG_OB_EP_0_ODB_OFFSET[8];
	rand uvm_reg_field ODB_CONFIG_OB_EP_0_ODB_SIZE[8];
	rand uvm_reg_field ODB_CONFIG_OB_EP_1_ODB_OFFSET[8];
	rand uvm_reg_field ODB_CONFIG_OB_EP_1_ODB_SIZE[8];

	//rand uvm_reg_field ODB_CONFIG_0_OB_EP_0_ODB_OFFSET;
	//rand uvm_reg_field OB_EP_0_ODB_OFFSET;
	//rand uvm_reg_field ODB_CONFIG_0_OB_EP_0_ODB_SIZE;
	//rand uvm_reg_field OB_EP_0_ODB_SIZE;
	//rand uvm_reg_field ODB_CONFIG_0_OB_EP_1_ODB_OFFSET;
	//rand uvm_reg_field OB_EP_1_ODB_OFFSET;
	//rand uvm_reg_field ODB_CONFIG_0_OB_EP_1_ODB_SIZE;
	//rand uvm_reg_field OB_EP_1_ODB_SIZE;
	//rand uvm_reg_field ODB_CONFIG_1_OB_EP_2_ODB_OFFSET;
	//rand uvm_reg_field OB_EP_2_ODB_OFFSET;
	//rand uvm_reg_field ODB_CONFIG_1_OB_EP_2_ODB_SIZE;
	//rand uvm_reg_field OB_EP_2_ODB_SIZE;
	//rand uvm_reg_field ODB_CONFIG_1_OB_EP_3_ODB_OFFSET;
	//rand uvm_reg_field OB_EP_3_ODB_OFFSET;
	//rand uvm_reg_field ODB_CONFIG_1_OB_EP_3_ODB_SIZE;
	//rand uvm_reg_field OB_EP_3_ODB_SIZE;
	//rand uvm_reg_field ODB_CONFIG_2_OB_EP_4_ODB_OFFSET;
	//rand uvm_reg_field OB_EP_4_ODB_OFFSET;
	//rand uvm_reg_field ODB_CONFIG_2_OB_EP_4_ODB_SIZE;
	//rand uvm_reg_field OB_EP_4_ODB_SIZE;
	//rand uvm_reg_field ODB_CONFIG_2_OB_EP_5_ODB_OFFSET;
	//rand uvm_reg_field OB_EP_5_ODB_OFFSET;
	//rand uvm_reg_field ODB_CONFIG_2_OB_EP_5_ODB_SIZE;
	//rand uvm_reg_field OB_EP_5_ODB_SIZE;
	//rand uvm_reg_field ODB_CONFIG_3_OB_EP_6_ODB_OFFSET;
	//rand uvm_reg_field OB_EP_6_ODB_OFFSET;
	//rand uvm_reg_field ODB_CONFIG_3_OB_EP_6_ODB_SIZE;
	//rand uvm_reg_field OB_EP_6_ODB_SIZE;
	//rand uvm_reg_field ODB_CONFIG_3_OB_EP_7_ODB_OFFSET;
	//rand uvm_reg_field OB_EP_7_ODB_OFFSET;
	//rand uvm_reg_field ODB_CONFIG_3_OB_EP_7_ODB_SIZE;
	//rand uvm_reg_field OB_EP_7_ODB_SIZE;
	//rand uvm_reg_field ODB_CONFIG_4_OB_EP_8_ODB_OFFSET;
	//rand uvm_reg_field OB_EP_8_ODB_OFFSET;
	//rand uvm_reg_field ODB_CONFIG_4_OB_EP_8_ODB_SIZE;
	//rand uvm_reg_field OB_EP_8_ODB_SIZE;
	//rand uvm_reg_field ODB_CONFIG_4_OB_EP_9_ODB_OFFSET;
	//rand uvm_reg_field OB_EP_9_ODB_OFFSET;
	//rand uvm_reg_field ODB_CONFIG_4_OB_EP_9_ODB_SIZE;
	//rand uvm_reg_field OB_EP_9_ODB_SIZE;
	//rand uvm_reg_field ODB_CONFIG_5_OB_EP_10_ODB_OFFSET;
	//rand uvm_reg_field OB_EP_10_ODB_OFFSET;
	//rand uvm_reg_field ODB_CONFIG_5_OB_EP_10_ODB_SIZE;
	//rand uvm_reg_field OB_EP_10_ODB_SIZE;
	//rand uvm_reg_field ODB_CONFIG_5_OB_EP_11_ODB_OFFSET;
	//rand uvm_reg_field OB_EP_11_ODB_OFFSET;
	//rand uvm_reg_field ODB_CONFIG_5_OB_EP_11_ODB_SIZE;
	//rand uvm_reg_field OB_EP_11_ODB_SIZE;
	//rand uvm_reg_field ODB_CONFIG_6_OB_EP_12_ODB_OFFSET;
	//rand uvm_reg_field OB_EP_12_ODB_OFFSET;
	//rand uvm_reg_field ODB_CONFIG_6_OB_EP_12_ODB_SIZE;
	//rand uvm_reg_field OB_EP_12_ODB_SIZE;
	//rand uvm_reg_field ODB_CONFIG_6_OB_EP_13_ODB_OFFSET;
	//rand uvm_reg_field OB_EP_13_ODB_OFFSET;
	//rand uvm_reg_field ODB_CONFIG_6_OB_EP_13_ODB_SIZE;
	//rand uvm_reg_field OB_EP_13_ODB_SIZE;
	//rand uvm_reg_field ODB_CONFIG_7_OB_EP_14_ODB_OFFSET;
	//rand uvm_reg_field OB_EP_14_ODB_OFFSET;
	//rand uvm_reg_field ODB_CONFIG_7_OB_EP_14_ODB_SIZE;
	//rand uvm_reg_field OB_EP_14_ODB_SIZE;
	//rand uvm_reg_field ODB_CONFIG_7_OB_EP_15_ODB_OFFSET;
	//rand uvm_reg_field OB_EP_15_ODB_OFFSET;
	//rand uvm_reg_field ODB_CONFIG_7_OB_EP_15_ODB_SIZE;
	//rand uvm_reg_field OB_EP_15_ODB_SIZE;
	rand uvm_reg_field DEBUG_0_DEV_ADDR;
	rand uvm_reg_field DEV_ADDR;
	rand uvm_reg_field DEBUG_0_NUMP_LIMIT;
	rand uvm_reg_field NUMP_LIMIT;
	uvm_reg_field DEBUG_1_USB2_LINESTATE;
	uvm_reg_field USB2_LINESTATE;
  //RYY add
	rand uvm_reg_field IRS_IMAN_IP[1];
	rand uvm_reg_field IRS_IMAN_IE[1];
	rand uvm_reg_field IRS_IMOD_IMODI[1];
	rand uvm_reg_field IRS_IMOD_IMODC[1];
	rand uvm_reg_field IRS_ERSTSZ_ERSTS[1];
	rand uvm_reg_field IRS_ERSTBALO_ERSTBA_LO[1];
	rand uvm_reg_field IRS_ERSTBAHI_ERSTBA_HI[1];
	rand uvm_reg_field IRS_ERDPLO_DESI[1];
	rand uvm_reg_field IRS_ERDPLO_EHB[1];
	rand uvm_reg_field IRS_ERDPLO_ERDP_LO[1];
	rand uvm_reg_field IRS_ERDPHI_ERDP_HI[1];

	//rand uvm_reg_field IRS0_IMAN_IP;
	//rand uvm_reg_field IRS0_IMAN_IE;
	//rand uvm_reg_field IRS0_IMOD_IMODI;
	//rand uvm_reg_field IRS0_IMOD_IMODC;
	//rand uvm_reg_field IRS0_ERSTSZ_ERSTS;
	//rand uvm_reg_field IRS0_ERSTBALO_ERSTBA_LO;
	//rand uvm_reg_field IRS0_ERSTBAHI_ERSTBA_HI;
	//rand uvm_reg_field IRS0_ERDPLO_DESI;
	//rand uvm_reg_field IRS0_ERDPLO_EHB;
	//rand uvm_reg_field IRS0_ERDPLO_ERDP_LO;
	//rand uvm_reg_field IRS0_ERDPHI_ERDP_HI;
	//rand uvm_reg_field IRS1_IMAN_IP;
	//rand uvm_reg_field IRS1_IMAN_IE;
	//rand uvm_reg_field IRS1_IMOD_IMODI;
	//rand uvm_reg_field IRS1_IMOD_IMODC;
	//rand uvm_reg_field IRS1_ERSTSZ_ERSTS;
	//rand uvm_reg_field IRS1_ERSTBALO_ERSTBA_LO;
	//rand uvm_reg_field IRS1_ERSTBAHI_ERSTBA_HI;
	//rand uvm_reg_field IRS1_ERDPLO_DESI;
	//rand uvm_reg_field IRS1_ERDPLO_EHB;
	//rand uvm_reg_field IRS1_ERDPLO_ERDP_LO;
	//rand uvm_reg_field IRS1_ERDPHI_ERDP_HI;
	//rand uvm_reg_field IRS2_IMAN_IP;
	//rand uvm_reg_field IRS2_IMAN_IE;
	//rand uvm_reg_field IRS2_IMOD_IMODI;
	//rand uvm_reg_field IRS2_IMOD_IMODC;
	//rand uvm_reg_field IRS2_ERSTSZ_ERSTS;
	//rand uvm_reg_field IRS2_ERSTBALO_ERSTBA_LO;
	//rand uvm_reg_field IRS2_ERSTBAHI_ERSTBA_HI;
	//rand uvm_reg_field IRS2_ERDPLO_DESI;
	//rand uvm_reg_field IRS2_ERDPLO_EHB;
	//rand uvm_reg_field IRS2_ERDPLO_ERDP_LO;
	//rand uvm_reg_field IRS2_ERDPHI_ERDP_HI;
	//rand uvm_reg_field IRS3_IMAN_IP;
	//rand uvm_reg_field IRS3_IMAN_IE;
	//rand uvm_reg_field IRS3_IMOD_IMODI;
	//rand uvm_reg_field IRS3_IMOD_IMODC;
	//rand uvm_reg_field IRS3_ERSTSZ_ERSTS;
	//rand uvm_reg_field IRS3_ERSTBALO_ERSTBA_LO;
	//rand uvm_reg_field IRS3_ERSTBAHI_ERSTBA_HI;
	//rand uvm_reg_field IRS3_ERDPLO_DESI;
	//rand uvm_reg_field IRS3_ERDPLO_EHB;
	//rand uvm_reg_field IRS3_ERDPLO_ERDP_LO;
	//rand uvm_reg_field IRS3_ERDPHI_ERDP_HI;
	uvm_reg_field VSR_CAP_CAP_ID;
	uvm_reg_field CAP_ID;
	uvm_reg_field VSR_CAP_NEXT_PT;
	uvm_reg_field NEXT_PT;
	rand uvm_reg_field USB2_VSR_VD_TDRST;
	rand uvm_reg_field VD_TDRST;
	rand uvm_reg_field USB2_VSR_VD_TDCNN;
	rand uvm_reg_field VD_TDCNN;
	rand uvm_reg_field USB3_VSR1_POL_SEND_TBST;
	rand uvm_reg_field POL_SEND_TBST;
	rand uvm_reg_field USB3_VSR1_POL_SEND_TRPT;
	rand uvm_reg_field POL_SEND_TRPT;
	rand uvm_reg_field USB3_VSR1_POL_SEND_TBST_MIN;
	rand uvm_reg_field POL_SEND_TBST_MIN;
	rand uvm_reg_field USB3_VSR1_POL_SEND_TRPT_MIN;
	rand uvm_reg_field POL_SEND_TRPT_MIN;
	rand uvm_reg_field USB3_VSR2_PIN_SEND_TBIST_GEN1;
	rand uvm_reg_field PIN_SEND_TBIST_GEN1;
	rand uvm_reg_field USB3_VSR2_PIN_SEND_TRPT;
	rand uvm_reg_field PIN_SEND_TRPT;
	rand uvm_reg_field USB3_VSR2_PIN_RECV_TBST_MIN_GEN1;
	rand uvm_reg_field PIN_RECV_TBST_MIN_GEN1;
	rand uvm_reg_field USB3_VSR2_PIN_RECV_TBST_MAX_GEN1;
	rand uvm_reg_field PIN_RECV_TBST_MAX_GEN1;
	rand uvm_reg_field USB3_VSR3_REG_TS1_SEND_NUM;
	rand uvm_reg_field REG_TS1_SEND_NUM;
	rand uvm_reg_field USB3_VSR3_REG_TS2_SEND_NUM;
	rand uvm_reg_field REG_TS2_SEND_NUM;
	rand uvm_reg_field USB3_VSR3_WR_SEND_TRESET;
	rand uvm_reg_field WR_SEND_TRESET;
	rand uvm_reg_field USB3_VSR3_RECV_U1_T11_T10;
	rand uvm_reg_field RECV_U1_T11_T10;
    rand uvm_reg_field USB3_VSR4_RX_TERM_DET_NUM;
    rand uvm_reg_field RX_TERM_DET_NUM;
	rand uvm_reg_field USB3_VSR4_SEND_U1_T13_T11_TYPE2;
	rand uvm_reg_field SEND_U1_T13_T11_TYPE2;
	rand uvm_reg_field USB3_VSR4_SEND_U2_T12_T11;
	rand uvm_reg_field SEND_U2_T12_T11;
	rand uvm_reg_field USB3_VSR4_SEND_U2_T13_T11;
	rand uvm_reg_field SEND_U2_T13_T11;
	rand uvm_reg_field USB3_VSR5_RECV_U3_T11_T10;
	rand uvm_reg_field RECV_U3_T11_T10;
	rand uvm_reg_field USB3_VSR5_SEND_U3_T12_T11;
	rand uvm_reg_field SEND_U3_T12_T11;
	rand uvm_reg_field USB3_VSR5_SEND_U3_T13_T11;
	rand uvm_reg_field SEND_U3_T13_T11;
	rand uvm_reg_field USB3_VSR5_TIMEOUT_VALUE_U1_U2;
	rand uvm_reg_field TIMEOUT_VALUE_U1_U2;
	rand uvm_reg_field USB3_VSR6_TIMEOUT_VALUE_U3;
	rand uvm_reg_field TIMEOUT_VALUE_U3;
	rand uvm_reg_field USB3_VSR6_TIMEOUT_VALUE_UX_EXIT;
	rand uvm_reg_field TIMEOUT_VALUE_UX_EXIT;
	rand uvm_reg_field USB3_VSR6_SEND_SCD_B0_TRPT;
	rand uvm_reg_field SEND_SCD_B0_TRPT;
	rand uvm_reg_field USB3_VSR6_RECV_SCD_B0_TRPT_MIN;
	rand uvm_reg_field RECV_SCD_B0_TRPT_MIN;
	rand uvm_reg_field USB3_VSR7_RECV_SCD_B1_TRPT_MIN;
	rand uvm_reg_field RECV_SCD_B1_TRPT_MIN;
	rand uvm_reg_field USB3_VSR7_RECV_SCD_B1_TRPT_MAX;
	rand uvm_reg_field RECV_SCD_B1_TRPT_MAX;
	rand uvm_reg_field USB3_VSR7_SEND_LBPS_TPWM;
	rand uvm_reg_field SEND_LBPS_TPWM;
	rand uvm_reg_field USB3_VSR7_RECV_LBPS_TPWM_MIN;
	rand uvm_reg_field RECV_LBPS_TPWM_MIN;
	rand uvm_reg_field USB3_VSR8_RECV_LBPS_TLFPS0_MAX;
	rand uvm_reg_field RECV_LBPS_TLFPS0_MAX;
	rand uvm_reg_field USB3_VSR8_RECV_LBPS_TLFPS0_MIN;
	rand uvm_reg_field RECV_LBPS_TLFPS0_MIN;
	rand uvm_reg_field USB3_VSR8_SEND_LBPS_TLFPS0;
	rand uvm_reg_field SEND_LBPS_TLFPS0;
	rand uvm_reg_field USB3_VSR8_RECV_LBPS_TPWM_MAX;
	rand uvm_reg_field RECV_LBPS_TPWM_MAX;
	rand uvm_reg_field USB3_VSR9_SEND_LBPS_TLFPS1;
	rand uvm_reg_field SEND_LBPS_TLFPS1;
	rand uvm_reg_field USB3_VSR9_RECV_LBPS_TLFPS1_Min;
	rand uvm_reg_field RECV_LBPS_TLFPS1_Min;
	rand uvm_reg_field USB3_VSR9_RECV_LBPS_TLFPS1_MAX;
	rand uvm_reg_field RECV_LBPS_TLFPS1_MAX;
	rand uvm_reg_field USB3_VSR9_TIMEOUT_VALUE_60US;
	rand uvm_reg_field TIMEOUT_VALUE_60US;
	rand uvm_reg_field USB3_VSR10_TIMEOUT_VALUE_2MS;
	rand uvm_reg_field TIMEOUT_VALUE_2MS;
	rand uvm_reg_field USB3_VSR10_TIMEOUT_VALUE_6MS;
	rand uvm_reg_field TIMEOUT_VALUE_6MS;
	rand uvm_reg_field USB3_VSR10_TIMEOUT_VALUE_12MS;
	rand uvm_reg_field TIMEOUT_VALUE_12MS;
	rand uvm_reg_field USB3_VSR10_TIMEOUT_VALUE_100MS;
	rand uvm_reg_field TIMEOUT_VALUE_100MS;
	rand uvm_reg_field USB3_VSR11_TIMEOUT_VALUE_300MS;
	rand uvm_reg_field TIMEOUT_VALUE_300MS;
	rand uvm_reg_field USB3_VSR11_TIMEOUT_VALUE_360MS;
	rand uvm_reg_field TIMEOUT_VALUE_360MS;
	rand uvm_reg_field USB3_VSR11_REG_DISABLE_SCRAMBLE;
	rand uvm_reg_field REG_DISABLE_SCRAMBLE;
	rand uvm_reg_field USB3_VSR11_REG_CPOLLING_TO_VALUE;
	rand uvm_reg_field REG_CPOLLING_TO_VALUE;
	rand uvm_reg_field USB3_VSR11_REG_TXMARGIN;
	rand uvm_reg_field REG_TXMARGIN;
	rand uvm_reg_field USB3_VSR11_REG_TXSWING;
	rand uvm_reg_field REG_TXSWING;
	rand uvm_reg_field USB3_VSR11_U3_P2_CTRL;
	rand uvm_reg_field U3_P2_CTRL;
	rand uvm_reg_field USB3_VSR11_SIM_SPEED_UP;
	rand uvm_reg_field SIM_SPEED_UP;
	rand uvm_reg_field USB3_VSR11_DISABLE_SCRAM_BOTH_PATH;
	rand uvm_reg_field DISABLE_SCRAM_BOTH_PATH;
	rand uvm_reg_field USB3_VSR12_WR_RECV_TRESET;
	rand uvm_reg_field WR_RECV_TRESET;
	rand uvm_reg_field USB3_VSR12_SEND_U1_T13_T11_TYPE1;
	rand uvm_reg_field SEND_U1_T13_T11_TYPE1;
	rand uvm_reg_field USB3_VSR12_PIN_RECV_TBST_MIN_GEN2;
	rand uvm_reg_field PIN_RECV_TBST_MIN_GEN2;
	rand uvm_reg_field USB3_VSR12_PIN_RECV_TBST_MAX_GEN2;
	rand uvm_reg_field PIN_RECV_TBST_MAX_GEN2;
	rand uvm_reg_field USB3_VSR13_POL_RECV_TBST_MAX;
	rand uvm_reg_field POL_RECV_TBST_MAX;
	rand uvm_reg_field USB3_VSR13_POL_RECV_TRPT_MAX;
	rand uvm_reg_field POL_RECV_TRPT_MAX;
	rand uvm_reg_field USB3_VSR13_SEND_U1_T12_T11;
	rand uvm_reg_field SEND_U1_T12_T11;
	rand uvm_reg_field USB3_VSR13_RECV_U2_T11_T10;
	rand uvm_reg_field RECV_U2_T11_T10;
	rand uvm_reg_field USB3_VSR14_RECV_SCD_B0_TRPT_MAX;
	rand uvm_reg_field RECV_SCD_B0_TRPT_MAX;
	rand uvm_reg_field USB3_VSR14_SEND_SCD_B1_TRPT;
	rand uvm_reg_field SEND_SCD_B1_TRPT;
	rand uvm_reg_field USB3_VSR14_TIMEOUT_VALUE_300NS_AON;
	rand uvm_reg_field TIMEOUT_VALUE_300NS_AON;
	rand uvm_reg_field USB3_VSR14_U2_FILTER_TIME;
	rand uvm_reg_field U2_FILTER_TIME;
	rand uvm_reg_field USB3_VSR14_U1_FILTER_TIME;
	rand uvm_reg_field U1_FILTER_TIME;
	rand uvm_reg_field USB3_VSR15_LDM_ENABLE;
	rand uvm_reg_field LDM_ENABLE;
	rand uvm_reg_field USB3_VSR15_LDM_RESPONSE_DELAY;
	rand uvm_reg_field LDM_RESPONSE_DELAY;
	rand uvm_reg_field MISC_VSR1_PORTN_DR;
	rand uvm_reg_field PORTN_DR;
	rand uvm_reg_field MISC_VSR2_U1_DEV_EXIT_LAT;
	rand uvm_reg_field U1_DEV_EXIT_LAT;
	rand uvm_reg_field MISC_VSR2_U2_DEV_EXIT_LAT;
	rand uvm_reg_field U2_DEV_EXIT_LAT;
	rand uvm_reg_field CMR_BW1_BI_TOTAL_BW_SSP;
	rand uvm_reg_field BI_TOTAL_BW_SSP;
	rand uvm_reg_field CMR_BW1_BI_TOTAL_BW_SS;
	rand uvm_reg_field BI_TOTAL_BW_SS;
	rand uvm_reg_field CMR_BW2_BI_TOTAL_BW_HS;
	rand uvm_reg_field BI_TOTAL_BW_HS;
	rand uvm_reg_field CMR_BW2_BI_TOTAL_BW_FLS;
	rand uvm_reg_field BI_TOTAL_BW_FLS;
	rand uvm_reg_field CMR_BW3_BI_LIMIT_BW_SSP;
	rand uvm_reg_field BI_LIMIT_BW_SSP;
	rand uvm_reg_field CMR_BW3_BI_LIMIT_BW_SS;
	rand uvm_reg_field BI_LIMIT_BW_SS;
	rand uvm_reg_field CMR_BW4_BI_LIMIT_BW_HS;
	rand uvm_reg_field BI_LIMIT_BW_HS;
	rand uvm_reg_field CMR_BW4_BI_LIMIT_BW_FLS;
	rand uvm_reg_field BI_LIMIT_BW_FLS;
	rand uvm_reg_field TIMER1_CLOCK_EN_1US;
	rand uvm_reg_field CLOCK_EN_1US;
	rand uvm_reg_field TIMER1_CLOCK_EN_1MS;
	rand uvm_reg_field CLOCK_EN_1MS;
	rand uvm_reg_field TIMER1_CLOCK_EN_10MS;
	rand uvm_reg_field CLOCK_EN_10MS;
	rand uvm_reg_field TIMER2_CLOCK_EN_100US;
	rand uvm_reg_field CLOCK_EN_100US;
	rand uvm_reg_field TIMER2_CLOCK_EN_125US;
	rand uvm_reg_field CLOCK_EN_125US;
	rand uvm_reg_field TRR_VSR1_PDR_OUT_XACT_TIMEOUT;
	rand uvm_reg_field PDR_OUT_XACT_TIMEOUT;
	rand uvm_reg_field TRR_VSR1_PDR_IN_XACT_TIMEOUT;
	rand uvm_reg_field PDR_IN_XACT_TIMEOUT;
	rand uvm_reg_field TRR_VSR2_PDR_IN_BURST_SIZE_LIMIT;
	rand uvm_reg_field PDR_IN_BURST_SIZE_LIMIT;
	rand uvm_reg_field TRR_VSR2_PDR_IN_ISO_FORCE_FB;
	rand uvm_reg_field PDR_IN_ISO_FORCE_FB;
	rand uvm_reg_field TRR_VSR2_PDR_IN_EN_SSP_ISO_SEQ;
	rand uvm_reg_field PDR_IN_EN_SSP_ISO_SEQ;
	rand uvm_reg_field TRR_VSR2_RELAX_TT_CHECK;
	rand uvm_reg_field RELAX_TT_CHECK;
	rand uvm_reg_field TRR_VSR2_HS_PRESCH_BOUNDARY;
	rand uvm_reg_field HS_PRESCH_BOUNDARY;
	rand uvm_reg_field TRR_VSR2_SSO_PRESCH_BOUNDARY;
	rand uvm_reg_field SSO_PRESCH_BOUNDARY;
	rand uvm_reg_field TRR_VSR2_SSI_PRESCH_BOUNDARY;
	rand uvm_reg_field SSI_PRESCH_BOUNDARY;
	rand uvm_reg_field TRR_VSR3_M_PULSE_WIDTH;
	rand uvm_reg_field M_PULSE_WIDTH;
	rand uvm_reg_field TRR_VSR3_N_PULSE_WIDTH;
	rand uvm_reg_field N_PULSE_WIDTH;
	rand uvm_reg_field TRR_VSR3_FIRST_PHASE_M_NUM;
	rand uvm_reg_field FIRST_PHASE_M_NUM;
	rand uvm_reg_field TRR_VSR3_FIRST_PHASE_N_NUM;
	rand uvm_reg_field FIRST_PHASE_N_NUM;
	rand uvm_reg_field TRR_VSR3_SECOND_PHASE_M_Num;
	rand uvm_reg_field SECOND_PHASE_M_Num;
	rand uvm_reg_field TRR_VSR3_SECOND_PHASE_N_Num;
	rand uvm_reg_field SECOND_PHASE_N_Num;
	rand uvm_reg_field TRR_VSR4_SSO_SYNC_THRESHOLD;
	rand uvm_reg_field SSO_SYNC_THRESHOLD;
	rand uvm_reg_field TRR_VSR4_SSI_SYNC_THRESHOLD;
	rand uvm_reg_field SSI_SYNC_THRESHOLD;
	rand uvm_reg_field USB2_VSR2_VD_DCHBIT;
	rand uvm_reg_field VD_DCHBIT;
	rand uvm_reg_field MISC_VSR3_MSI_EN;
	rand uvm_reg_field MSI_EN;
	rand uvm_reg_field MISC_VSR3_HOST_MAX_SPEED;
	rand uvm_reg_field HOST_MAX_SPEED;
	rand uvm_reg_field DEV_VSR1_DEVICE_MODE_EN;
	rand uvm_reg_field DEVICE_MODE_EN;
	rand uvm_reg_field DEV_VSR1_DISABLE_ISO_MSE;
	rand uvm_reg_field DISABLE_ISO_MSE;
	rand uvm_reg_field PME_VSR1_PME_TIMEOUT_COUNTER;
	rand uvm_reg_field PME_TIMEOUT_COUNTER;
	rand uvm_reg_field TRR_VSR5_SS_DELAY_ACK;
	rand uvm_reg_field SS_DELAY_ACK;
	rand uvm_reg_field TRR_VSR5_DIS_MULT_IN_SAME_DEV;
	rand uvm_reg_field DIS_MULT_IN_SAME_DEV;
	rand uvm_reg_field TRR_VSR5_DIS_MULT_IN_ALL;
	rand uvm_reg_field DIS_MULT_IN_ALL;
    rand uvm_reg_field USER_PARAM_DEVICE_VBUS;
	rand uvm_reg_field DEVICE_VBUS;

	function new(string name = "TOP_mmio");
		super.new(name, build_coverage(UVM_NO_COVERAGE));
	endfunction: new

   virtual function void build();
      this.default_map = create_map("", 0, 4, UVM_LITTLE_ENDIAN, 0);
      this.CAPABILITY = ral_reg_TOP_mmio_CAPABILITY::type_id::create("CAPABILITY",,get_full_name());
      this.CAPABILITY.configure(this, null, "");
      this.CAPABILITY.build();
      this.default_map.add_reg(this.CAPABILITY, `UVM_REG_ADDR_WIDTH'h2400, "RO", 0);
		this.CAPABILITY_VERSION = this.CAPABILITY.VERSION;
		this.VERSION = this.CAPABILITY.VERSION;
		this.CAPABILITY_OBEPN = this.CAPABILITY.OBEPN;
		this.OBEPN = this.CAPABILITY.OBEPN;
		this.CAPABILITY_IBEPN = this.CAPABILITY.IBEPN;
		this.IBEPN = this.CAPABILITY.IBEPN;
		this.CAPABILITY_MAX_INT = this.CAPABILITY.MAX_INT;
		this.MAX_INT = this.CAPABILITY.MAX_INT;
		this.CAPABILITY_G1S = this.CAPABILITY.G1S;
		this.G1S = this.CAPABILITY.G1S;
		this.CAPABILITY_G2S = this.CAPABILITY.G2S;
		this.G2S = this.CAPABILITY.G2S;
		this.CAPABILITY_ISOS = this.CAPABILITY.ISOS;
		this.ISOS = this.CAPABILITY.ISOS;
		this.CAPABILITY_STREAMS = this.CAPABILITY.STREAMS;
		this.STREAMS = this.CAPABILITY.STREAMS;
      this.CONFIG_0 = ral_reg_TOP_mmio_CONFIG_0::type_id::create("CONFIG_0",,get_full_name());
      this.CONFIG_0.configure(this, null, "");
      this.CONFIG_0.build();
      this.default_map.add_reg(this.CONFIG_0, `UVM_REG_ADDR_WIDTH'h2410, "RW", 0);
		this.CONFIG_0_MAX_SPEED = this.CONFIG_0.MAX_SPEED;
		this.MAX_SPEED = this.CONFIG_0.MAX_SPEED;
		this.CONFIG_0_U3_DISABLE_CNT_LIMIT = this.CONFIG_0.U3_DISABLE_CNT_LIMIT;
		this.U3_DISABLE_CNT_LIMIT = this.CONFIG_0.U3_DISABLE_CNT_LIMIT;
      this.CONFIG_1 = ral_reg_TOP_mmio_CONFIG_1::type_id::create("CONFIG_1",,get_full_name());
      this.CONFIG_1.configure(this, null, "");
      this.CONFIG_1.build();
      this.default_map.add_reg(this.CONFIG_1, `UVM_REG_ADDR_WIDTH'h2414, "RW", 0);
		this.CONFIG_1_CSCEE = this.CONFIG_1.CSCEE;
		this.CSCEE = this.CONFIG_1.CSCEE;
		this.CONFIG_1_PECEE = this.CONFIG_1.PECEE;
		this.PECEE = this.CONFIG_1.PECEE;
		this.CONFIG_1_PPCEE = this.CONFIG_1.PPCEE;
		this.PPCEE = this.CONFIG_1.PPCEE;
		this.CONFIG_1_PRCEE = this.CONFIG_1.PRCEE;
		this.PRCEE = this.CONFIG_1.PRCEE;
		this.CONFIG_1_PLCEE = this.CONFIG_1.PLCEE;
		this.PLCEE = this.CONFIG_1.PLCEE;
		this.CONFIG_1_CECEE = this.CONFIG_1.CECEE;
		this.CECEE = this.CONFIG_1.CECEE;
		this.CONFIG_1_U3EPLCE = this.CONFIG_1.U3EPLCE;
		this.U3EPLCE = this.CONFIG_1.U3EPLCE;
		this.CONFIG_1_L1EPLCE = this.CONFIG_1.L1EPLCE;
		this.L1EPLCE = this.CONFIG_1.L1EPLCE;
		this.CONFIG_1_U3RPLCE = this.CONFIG_1.U3RPLCE;
		this.U3RPLCE = this.CONFIG_1.U3RPLCE;
		this.CONFIG_1_L1RPLCE = this.CONFIG_1.L1RPLCE;
		this.L1RPLCE = this.CONFIG_1.L1RPLCE;
		this.CONFIG_1_IPLCE = this.CONFIG_1.IPLCE;
		this.IPLCE = this.CONFIG_1.IPLCE;
		this.CONFIG_1_U3RNRPLCE = this.CONFIG_1.U3RNRPLCE;
		this.U3RNRPLCE = this.CONFIG_1.U3RNRPLCE;
		this.CONFIG_1_U2RNRPLCE = this.CONFIG_1.U2RNRPLCE;
		this.U2RNRPLCE = this.CONFIG_1.U2RNRPLCE;
		this.CONFIG_1_SETUPEE = this.CONFIG_1.SETUPEE;
		this.SETUPEE = this.CONFIG_1.SETUPEE;
		this.CONFIG_1_STOPLIEE = this.CONFIG_1.STOPLIEE;
		this.STOPLIEE = this.CONFIG_1.STOPLIEE;
		this.CONFIG_1_HALTLIEE = this.CONFIG_1.HALTLIEE;
		this.HALTLIEE = this.CONFIG_1.HALTLIEE;
		this.CONFIG_1_DISABLEDLIEE = this.CONFIG_1.DISABLEDLIEE;
		this.DISABLEDLIEE = this.CONFIG_1.DISABLEDLIEE;
		this.CONFIG_1_DISABLEDEE = this.CONFIG_1.DISABLEDEE;
		this.DISABLEDEE = this.CONFIG_1.DISABLEDEE;
      this.CONTROL = ral_reg_TOP_mmio_CONTROL::type_id::create("CONTROL",,get_full_name());
      this.CONTROL.configure(this, null, "");
      this.CONTROL.build();
      this.default_map.add_reg(this.CONTROL, `UVM_REG_ADDR_WIDTH'h2420, "RW", 0);
		this.CONTROL_RS = this.CONTROL.RS;
		this.RS = this.CONTROL.RS;
		this.CONTROL_SOFT_RESET = this.CONTROL.SOFT_RESET;
		this.SOFT_RESET = this.CONTROL.SOFT_RESET;
		this.CONTROL_INT_EN = this.CONTROL.INT_EN;
		this.INT_EN = this.CONTROL.INT_EN;
		this.CONTROL_SYS_ERR_EN = this.CONTROL.SYS_ERR_EN;
		this.SYS_ERR_EN = this.CONTROL.SYS_ERR_EN;
		this.CONTROL_CSS = this.CONTROL.CSS;
		this.CSS = this.CONTROL.CSS;
		this.CONTROL_CRS = this.CONTROL.CRS;
		this.CRS = this.CONTROL.CRS;
		this.CONTROL_EWE = this.CONTROL.EWE;
		this.EWE = this.CONTROL.EWE;
		this.CONTROL_KEEP_CONNECT = this.CONTROL.KEEP_CONNECT;
		this.KEEP_CONNECT = this.CONTROL.KEEP_CONNECT;
      this.STATUS = ral_reg_TOP_mmio_STATUS::type_id::create("STATUS",,get_full_name());
      this.STATUS.configure(this, null, "");
      this.STATUS.build();
      this.default_map.add_reg(this.STATUS, `UVM_REG_ADDR_WIDTH'h2424, "RW", 0);
		this.STATUS_CTRL_HALTED = this.STATUS.CTRL_HALTED;
		this.CTRL_HALTED = this.STATUS.CTRL_HALTED;
		this.STATUS_SYS_ERR = this.STATUS.SYS_ERR;
		this.SYS_ERR = this.STATUS.SYS_ERR;
		this.STATUS_EINT = this.STATUS.EINT;
		this.EINT = this.STATUS.EINT;
		this.STATUS_PCD = this.STATUS.PCD;
		this.PCD = this.STATUS.PCD;
		this.STATUS_SSS = this.STATUS.SSS;
		this.SSS = this.STATUS.SSS;
		this.STATUS_RSS = this.STATUS.RSS;
		this.RSS = this.STATUS.RSS;
		this.STATUS_CNR = this.STATUS.CNR;
		this.CNR = this.STATUS.CNR;
      this.DCBAPLO = ral_reg_TOP_mmio_DCBAPLO::type_id::create("DCBAPLO",,get_full_name());
      this.DCBAPLO.configure(this, null, "");
      this.DCBAPLO.build();
      this.default_map.add_reg(this.DCBAPLO, `UVM_REG_ADDR_WIDTH'h2428, "RW", 0);
		this.DCBAPLO_DCBAPLO = this.DCBAPLO.DCBAPLO;
      this.DCBAPHI = ral_reg_TOP_mmio_DCBAPHI::type_id::create("DCBAPHI",,get_full_name());
      this.DCBAPHI.configure(this, null, "");
      this.DCBAPHI.build();
      this.default_map.add_reg(this.DCBAPHI, `UVM_REG_ADDR_WIDTH'h242C, "RW", 0);
		this.DCBAPHI_DCBAPHI = this.DCBAPHI.DCBAPHI;
      this.PORTSC = ral_reg_TOP_mmio_PORTSC::type_id::create("PORTSC",,get_full_name());
      this.PORTSC.configure(this, null, "");
      this.PORTSC.build();
      this.default_map.add_reg(this.PORTSC, `UVM_REG_ADDR_WIDTH'h2430, "RW", 0);
		this.PORTSC_CCS = this.PORTSC.CCS;
		this.CCS = this.PORTSC.CCS;
		this.PORTSC_PED = this.PORTSC.PED;
		this.PED = this.PORTSC.PED;
		this.PORTSC_PP = this.PORTSC.PP;
		this.PP = this.PORTSC.PP;
		this.PORTSC_PR = this.PORTSC.PR;
		this.PR = this.PORTSC.PR;
		this.PORTSC_PLS = this.PORTSC.PLS;
		this.PLS = this.PORTSC.PLS;
		this.PORTSC_SPEED = this.PORTSC.SPEED;
		this.SPEED = this.PORTSC.SPEED;
		this.PORTSC_LWS = this.PORTSC.LWS;
		this.LWS = this.PORTSC.LWS;
		this.PORTSC_CSC = this.PORTSC.CSC;
		this.CSC = this.PORTSC.CSC;
		this.PORTSC_PEC = this.PORTSC.PEC;
		this.PEC = this.PORTSC.PEC;
		this.PORTSC_PPC = this.PORTSC.PPC;
		this.PPC = this.PORTSC.PPC;
		this.PORTSC_PRC = this.PORTSC.PRC;
		this.PRC = this.PORTSC.PRC;
		this.PORTSC_PLC = this.PORTSC.PLC;
		this.PLC = this.PORTSC.PLC;
		this.PORTSC_CEC = this.PORTSC.CEC;
		this.CEC = this.PORTSC.CEC;
		this.PORTSC_WCE = this.PORTSC.WCE;
		this.WCE = this.PORTSC.WCE;
		this.PORTSC_WDE = this.PORTSC.WDE;
		this.WDE = this.PORTSC.WDE;
		this.PORTSC_WPR = this.PORTSC.WPR;
		this.WPR = this.PORTSC.WPR;
      this.U3PORTPMSC = ral_reg_TOP_mmio_U3PORTPMSC::type_id::create("U3PORTPMSC",,get_full_name());
      this.U3PORTPMSC.configure(this, null, "");
      this.U3PORTPMSC.build();
      this.default_map.add_reg(this.U3PORTPMSC, `UVM_REG_ADDR_WIDTH'h2434, "RW", 0);
		this.U3PORTPMSC_U1TO = this.U3PORTPMSC.U1TO;
		this.U1TO = this.U3PORTPMSC.U1TO;
		this.U3PORTPMSC_U2TO = this.U3PORTPMSC.U2TO;
		this.U2TO = this.U3PORTPMSC.U2TO;
		this.U3PORTPMSC_FLA = this.U3PORTPMSC.FLA;
		this.FLA = this.U3PORTPMSC.FLA;
		this.U3PORTPMSC_U1_INIT_EN = this.U3PORTPMSC.U1_INIT_EN;
		this.U1_INIT_EN = this.U3PORTPMSC.U1_INIT_EN;
		this.U3PORTPMSC_U2_INIT_EN = this.U3PORTPMSC.U2_INIT_EN;
		this.U2_INIT_EN = this.U3PORTPMSC.U2_INIT_EN;
		this.U3PORTPMSC_U1_ACC_EN = this.U3PORTPMSC.U1_ACC_EN;
		this.U1_ACC_EN = this.U3PORTPMSC.U1_ACC_EN;
		this.U3PORTPMSC_U2_ACC_EN = this.U3PORTPMSC.U2_ACC_EN;
		this.U2_ACC_EN = this.U3PORTPMSC.U2_ACC_EN;
		this.U3PORTPMSC_U1U2TO = this.U3PORTPMSC.U1U2TO;
		this.U1U2TO = this.U3PORTPMSC.U1U2TO;
      this.U2PORTPMSC = ral_reg_TOP_mmio_U2PORTPMSC::type_id::create("U2PORTPMSC",,get_full_name());
      this.U2PORTPMSC.configure(this, null, "");
      this.U2PORTPMSC.build();
      this.default_map.add_reg(this.U2PORTPMSC, `UVM_REG_ADDR_WIDTH'h2438, "RW", 0);
		this.U2PORTPMSC_HBRT = this.U2PORTPMSC.HBRT;
		this.HBRT = this.U2PORTPMSC.HBRT;
		this.U2PORTPMSC_HBDST = this.U2PORTPMSC.HBDST;
		this.HBDST = this.U2PORTPMSC.HBDST;
		this.U2PORTPMSC_LPME = this.U2PORTPMSC.LPME;
		this.LPME = this.U2PORTPMSC.LPME;
		this.U2PORTPMSC_HBRTE = this.U2PORTPMSC.HBRTE;
		this.HBRTE = this.U2PORTPMSC.HBRTE;
		this.U2PORTPMSC_DSE = this.U2PORTPMSC.DSE;
		this.DSE = this.U2PORTPMSC.DSE;
		this.U2PORTPMSC_SE = this.U2PORTPMSC.SE;
		this.SE = this.U2PORTPMSC.SE;
		this.U2PORTPMSC_LPMFA = this.U2PORTPMSC.LPMFA;
		this.LPMFA = this.U2PORTPMSC.LPMFA;
		this.U2PORTPMSC_L1AEE = this.U2PORTPMSC.L1AEE;
		this.L1AEE = this.U2PORTPMSC.L1AEE;
		this.U2PORTPMSC_HB = this.U2PORTPMSC.HB;
		this.HB = this.U2PORTPMSC.HB;
		this.U2PORTPMSC_RWE = this.U2PORTPMSC.RWE;
		this.RWE = this.U2PORTPMSC.RWE;
		this.U2PORTPMSC_TM = this.U2PORTPMSC.TM;
		this.TM = this.U2PORTPMSC.TM;
      this.U3PORTLI = ral_reg_TOP_mmio_U3PORTLI::type_id::create("U3PORTLI",,get_full_name());
      this.U3PORTLI.configure(this, null, "");
      this.U3PORTLI.build();
      this.default_map.add_reg(this.U3PORTLI, `UVM_REG_ADDR_WIDTH'h243C, "RO", 0);
		this.U3PORTLI_LEC = this.U3PORTLI.LEC;
		this.LEC = this.U3PORTLI.LEC;
      this.DOORBELL = ral_reg_TOP_mmio_DOORBELL::type_id::create("DOORBELL",,get_full_name());
      this.DOORBELL.configure(this, null, "");
      this.DOORBELL.build();
      this.default_map.add_reg(this.DOORBELL, `UVM_REG_ADDR_WIDTH'h2440, "RW", 0);
		this.DOORBELL_DBT = this.DOORBELL.DBT;
		this.DBT = this.DOORBELL.DBT;
		this.DOORBELL_SID = this.DOORBELL.SID;
		this.SID = this.DOORBELL.SID;
      this.MFINDEX = ral_reg_TOP_mmio_MFINDEX::type_id::create("MFINDEX",,get_full_name());
      this.MFINDEX.configure(this, null, "");
      this.MFINDEX.build();
      this.default_map.add_reg(this.MFINDEX, `UVM_REG_ADDR_WIDTH'h2444, "RW", 0);
		this.MFINDEX_MFINDEXSE = this.MFINDEX.MFINDEXSE;
		this.MFINDEXSE = this.MFINDEX.MFINDEXSE;
		this.MFINDEX_MFINDEXOOSIE = this.MFINDEX.MFINDEXOOSIE;
		this.MFINDEXOOSIE = this.MFINDEX.MFINDEXOOSIE;
		this.MFINDEX_MFINDEXIS = this.MFINDEX.MFINDEXIS;
		this.MFINDEXIS = this.MFINDEX.MFINDEXIS;
		this.MFINDEX_MFINDEXOOSD = this.MFINDEX.MFINDEXOOSD;
		this.MFINDEXOOSD = this.MFINDEX.MFINDEXOOSD;
		this.MFINDEX_MFINDEX = this.MFINDEX.MFINDEX;
		this.MFINDEX_MFOFFSET = this.MFINDEX.MFOFFSET;
      this.PTM_CONTROL = ral_reg_TOP_mmio_PTM_CONTROL::type_id::create("PTM_CONTROL",,get_full_name());
      this.PTM_CONTROL.configure(this, null, "");
      this.PTM_CONTROL.build();
      this.default_map.add_reg(this.PTM_CONTROL, `UVM_REG_ADDR_WIDTH'h2448, "RW", 0);
		this.PTM_CONTROL_LDM_DELAY = this.PTM_CONTROL.LDM_DELAY;
		this.LDM_DELAY = this.PTM_CONTROL.LDM_DELAY;
      this.PTM_STATUS = ral_reg_TOP_mmio_PTM_STATUS::type_id::create("PTM_STATUS",,get_full_name());
      this.PTM_STATUS.configure(this, null, "");
      this.PTM_STATUS.build();
      this.default_map.add_reg(this.PTM_STATUS, `UVM_REG_ADDR_WIDTH'h244C, "RO", 0);
		this.PTM_STATUS_MFINDEX_IN_SYNC = this.PTM_STATUS.MFINDEX_IN_SYNC;
		this.MFINDEX_IN_SYNC = this.PTM_STATUS.MFINDEX_IN_SYNC;
		this.PTM_STATUS_MFINDEX = this.PTM_STATUS.MFINDEX;
		this.PTM_STATUS_MFOFFSET = this.PTM_STATUS.MFOFFSET;
      this.EP_ENABLED = ral_reg_TOP_mmio_EP_ENABLED::type_id::create("EP_ENABLED",,get_full_name());
      this.EP_ENABLED.configure(this, null, "");
      this.EP_ENABLED.build();
      this.default_map.add_reg(this.EP_ENABLED, `UVM_REG_ADDR_WIDTH'h2460, "RW", 0);
		this.EP_ENABLED_EPE = this.EP_ENABLED.EPE;
		this.EPE = this.EP_ENABLED.EPE;
      this.EP_RUNNING = ral_reg_TOP_mmio_EP_RUNNING::type_id::create("EP_RUNNING",,get_full_name());
      this.EP_RUNNING.configure(this, null, "");
      this.EP_RUNNING.build();
      this.default_map.add_reg(this.EP_RUNNING, `UVM_REG_ADDR_WIDTH'h2464, "RO", 0);
		this.EP_RUNNING_EPR = this.EP_RUNNING.EPR;
		this.EPR = this.EP_RUNNING.EPR;
      this.COMMAND_PARAMETER_0 = ral_reg_TOP_mmio_COMMAND_PARAMETER_0::type_id::create("COMMAND_PARAMETER_0",,get_full_name());
      this.COMMAND_PARAMETER_0.configure(this, null, "");
      this.COMMAND_PARAMETER_0.build();
      this.default_map.add_reg(this.COMMAND_PARAMETER_0, `UVM_REG_ADDR_WIDTH'h2470, "RW", 0);
		this.COMMAND_PARAMETER_0_CP0 = this.COMMAND_PARAMETER_0.CP0;
		this.CP0 = this.COMMAND_PARAMETER_0.CP0;
      this.COMMAND_PARAMETER_1 = ral_reg_TOP_mmio_COMMAND_PARAMETER_1::type_id::create("COMMAND_PARAMETER_1",,get_full_name());
      this.COMMAND_PARAMETER_1.configure(this, null, "");
      this.COMMAND_PARAMETER_1.build();
      this.default_map.add_reg(this.COMMAND_PARAMETER_1, `UVM_REG_ADDR_WIDTH'h2474, "RW", 0);
		this.COMMAND_PARAMETER_1_CP1 = this.COMMAND_PARAMETER_1.CP1;
		this.CP1 = this.COMMAND_PARAMETER_1.CP1;
      this.COMMAND_CONTROL = ral_reg_TOP_mmio_COMMAND_CONTROL::type_id::create("COMMAND_CONTROL",,get_full_name());
      this.COMMAND_CONTROL.configure(this, null, "");
      this.COMMAND_CONTROL.build();
      this.default_map.add_reg(this.COMMAND_CONTROL, `UVM_REG_ADDR_WIDTH'h2478, "RW", 0);
		this.COMMAND_CONTROL_ACTIVE = this.COMMAND_CONTROL.ACTIVE;
		this.ACTIVE = this.COMMAND_CONTROL.ACTIVE;
		this.COMMAND_CONTROL_IOC = this.COMMAND_CONTROL.IOC;
		this.IOC = this.COMMAND_CONTROL.IOC;
		this.COMMAND_CONTROL_TYPE = this.COMMAND_CONTROL.TYPE;
		this.TYPE = this.COMMAND_CONTROL.TYPE;
		this.COMMAND_CONTROL_STATUS = this.COMMAND_CONTROL.STATUS;
      this.ODB_CAPABILITY = ral_reg_TOP_mmio_ODB_CAPABILITY::type_id::create("ODB_CAPABILITY",,get_full_name());
      this.ODB_CAPABILITY.configure(this, null, "");
      this.ODB_CAPABILITY.build();
      this.default_map.add_reg(this.ODB_CAPABILITY, `UVM_REG_ADDR_WIDTH'h2480, "RO", 0);
		this.ODB_CAPABILITY_ODB_RAM_SIZE = this.ODB_CAPABILITY.ODB_RAM_SIZE;
		this.ODB_RAM_SIZE = this.ODB_CAPABILITY.ODB_RAM_SIZE;

    // RYY add
    foreach (ODB_CONFIG[i]) begin
      this.ODB_CONFIG[i] = ral_reg_TOP_mmio_ODB_CONFIG::type_id::create($sformatf("ODB_CONFIG_%0d", i),,get_full_name());
      this.ODB_CONFIG[i].configure(this, null, "");
      this.ODB_CONFIG[i].build();
      this.default_map.add_reg(this.ODB_CONFIG[i], `UVM_REG_ADDR_WIDTH'h2490 + i*`UVM_REG_ADDR_WIDTH'h4, "RW", 0);

		  this.ODB_CONFIG_OB_EP_0_ODB_OFFSET[i] = this.ODB_CONFIG[i].OB_EP_0_ODB_OFFSET;
		  this.ODB_CONFIG_OB_EP_0_ODB_SIZE[i] = this.ODB_CONFIG[i].OB_EP_0_ODB_SIZE;
		  this.ODB_CONFIG_OB_EP_1_ODB_OFFSET[i] = this.ODB_CONFIG[i].OB_EP_1_ODB_OFFSET;
		  this.ODB_CONFIG_OB_EP_1_ODB_SIZE[i] = this.ODB_CONFIG[i].OB_EP_1_ODB_SIZE;
    end
    //  this.ODB_CONFIG_0 = ral_reg_TOP_mmio_ODB_CONFIG_0::type_id::create("ODB_CONFIG_0",,get_full_name());
    //  this.ODB_CONFIG_0.configure(this, null, "");
    //  this.ODB_CONFIG_0.build();
    //  this.default_map.add_reg(this.ODB_CONFIG_0, `UVM_REG_ADDR_WIDTH'h2490, "RW", 0);
		//this.ODB_CONFIG_0_OB_EP_0_ODB_OFFSET = this.ODB_CONFIG_0.OB_EP_0_ODB_OFFSET;
		//this.OB_EP_0_ODB_OFFSET = this.ODB_CONFIG_0.OB_EP_0_ODB_OFFSET;
		//this.ODB_CONFIG_0_OB_EP_0_ODB_SIZE = this.ODB_CONFIG_0.OB_EP_0_ODB_SIZE;
		//this.OB_EP_0_ODB_SIZE = this.ODB_CONFIG_0.OB_EP_0_ODB_SIZE;
		//this.ODB_CONFIG_0_OB_EP_1_ODB_OFFSET = this.ODB_CONFIG_0.OB_EP_1_ODB_OFFSET;
		//this.OB_EP_1_ODB_OFFSET = this.ODB_CONFIG_0.OB_EP_1_ODB_OFFSET;
		//this.ODB_CONFIG_0_OB_EP_1_ODB_SIZE = this.ODB_CONFIG_0.OB_EP_1_ODB_SIZE;
		//this.OB_EP_1_ODB_SIZE = this.ODB_CONFIG_0.OB_EP_1_ODB_SIZE;
    //  this.ODB_CONFIG_1 = ral_reg_TOP_mmio_ODB_CONFIG_1::type_id::create("ODB_CONFIG_1",,get_full_name());
    //  this.ODB_CONFIG_1.configure(this, null, "");
    //  this.ODB_CONFIG_1.build();
    //  this.default_map.add_reg(this.ODB_CONFIG_1, `UVM_REG_ADDR_WIDTH'h2494, "RW", 0);
		//this.ODB_CONFIG_1_OB_EP_2_ODB_OFFSET = this.ODB_CONFIG_1.OB_EP_2_ODB_OFFSET;
		//this.OB_EP_2_ODB_OFFSET = this.ODB_CONFIG_1.OB_EP_2_ODB_OFFSET;
		//this.ODB_CONFIG_1_OB_EP_2_ODB_SIZE = this.ODB_CONFIG_1.OB_EP_2_ODB_SIZE;
		//this.OB_EP_2_ODB_SIZE = this.ODB_CONFIG_1.OB_EP_2_ODB_SIZE;
		//this.ODB_CONFIG_1_OB_EP_3_ODB_OFFSET = this.ODB_CONFIG_1.OB_EP_3_ODB_OFFSET;
		//this.OB_EP_3_ODB_OFFSET = this.ODB_CONFIG_1.OB_EP_3_ODB_OFFSET;
		//this.ODB_CONFIG_1_OB_EP_3_ODB_SIZE = this.ODB_CONFIG_1.OB_EP_3_ODB_SIZE;
		//this.OB_EP_3_ODB_SIZE = this.ODB_CONFIG_1.OB_EP_3_ODB_SIZE;
    //  this.ODB_CONFIG_2 = ral_reg_TOP_mmio_ODB_CONFIG_2::type_id::create("ODB_CONFIG_2",,get_full_name());
    //  this.ODB_CONFIG_2.configure(this, null, "");
    //  this.ODB_CONFIG_2.build();
    //  this.default_map.add_reg(this.ODB_CONFIG_2, `UVM_REG_ADDR_WIDTH'h2498, "RW", 0);
		//this.ODB_CONFIG_2_OB_EP_4_ODB_OFFSET = this.ODB_CONFIG_2.OB_EP_4_ODB_OFFSET;
		//this.OB_EP_4_ODB_OFFSET = this.ODB_CONFIG_2.OB_EP_4_ODB_OFFSET;
		//this.ODB_CONFIG_2_OB_EP_4_ODB_SIZE = this.ODB_CONFIG_2.OB_EP_4_ODB_SIZE;
		//this.OB_EP_4_ODB_SIZE = this.ODB_CONFIG_2.OB_EP_4_ODB_SIZE;
		//this.ODB_CONFIG_2_OB_EP_5_ODB_OFFSET = this.ODB_CONFIG_2.OB_EP_5_ODB_OFFSET;
		//this.OB_EP_5_ODB_OFFSET = this.ODB_CONFIG_2.OB_EP_5_ODB_OFFSET;
		//this.ODB_CONFIG_2_OB_EP_5_ODB_SIZE = this.ODB_CONFIG_2.OB_EP_5_ODB_SIZE;
		//this.OB_EP_5_ODB_SIZE = this.ODB_CONFIG_2.OB_EP_5_ODB_SIZE;
    //  this.ODB_CONFIG_3 = ral_reg_TOP_mmio_ODB_CONFIG_3::type_id::create("ODB_CONFIG_3",,get_full_name());
    //  this.ODB_CONFIG_3.configure(this, null, "");
    //  this.ODB_CONFIG_3.build();
    //  this.default_map.add_reg(this.ODB_CONFIG_3, `UVM_REG_ADDR_WIDTH'h249C, "RW", 0);
		//this.ODB_CONFIG_3_OB_EP_6_ODB_OFFSET = this.ODB_CONFIG_3.OB_EP_6_ODB_OFFSET;
		//this.OB_EP_6_ODB_OFFSET = this.ODB_CONFIG_3.OB_EP_6_ODB_OFFSET;
		//this.ODB_CONFIG_3_OB_EP_6_ODB_SIZE = this.ODB_CONFIG_3.OB_EP_6_ODB_SIZE;
		//this.OB_EP_6_ODB_SIZE = this.ODB_CONFIG_3.OB_EP_6_ODB_SIZE;
		//this.ODB_CONFIG_3_OB_EP_7_ODB_OFFSET = this.ODB_CONFIG_3.OB_EP_7_ODB_OFFSET;
		//this.OB_EP_7_ODB_OFFSET = this.ODB_CONFIG_3.OB_EP_7_ODB_OFFSET;
		//this.ODB_CONFIG_3_OB_EP_7_ODB_SIZE = this.ODB_CONFIG_3.OB_EP_7_ODB_SIZE;
		//this.OB_EP_7_ODB_SIZE = this.ODB_CONFIG_3.OB_EP_7_ODB_SIZE;
    //  this.ODB_CONFIG_4 = ral_reg_TOP_mmio_ODB_CONFIG_4::type_id::create("ODB_CONFIG_4",,get_full_name());
    //  this.ODB_CONFIG_4.configure(this, null, "");
    //  this.ODB_CONFIG_4.build();
    //  this.default_map.add_reg(this.ODB_CONFIG_4, `UVM_REG_ADDR_WIDTH'h24A0, "RW", 0);
		//this.ODB_CONFIG_4_OB_EP_8_ODB_OFFSET = this.ODB_CONFIG_4.OB_EP_8_ODB_OFFSET;
		//this.OB_EP_8_ODB_OFFSET = this.ODB_CONFIG_4.OB_EP_8_ODB_OFFSET;
		//this.ODB_CONFIG_4_OB_EP_8_ODB_SIZE = this.ODB_CONFIG_4.OB_EP_8_ODB_SIZE;
		//this.OB_EP_8_ODB_SIZE = this.ODB_CONFIG_4.OB_EP_8_ODB_SIZE;
		//this.ODB_CONFIG_4_OB_EP_9_ODB_OFFSET = this.ODB_CONFIG_4.OB_EP_9_ODB_OFFSET;
		//this.OB_EP_9_ODB_OFFSET = this.ODB_CONFIG_4.OB_EP_9_ODB_OFFSET;
		//this.ODB_CONFIG_4_OB_EP_9_ODB_SIZE = this.ODB_CONFIG_4.OB_EP_9_ODB_SIZE;
		//this.OB_EP_9_ODB_SIZE = this.ODB_CONFIG_4.OB_EP_9_ODB_SIZE;
    //  this.ODB_CONFIG_5 = ral_reg_TOP_mmio_ODB_CONFIG_5::type_id::create("ODB_CONFIG_5",,get_full_name());
    //  this.ODB_CONFIG_5.configure(this, null, "");
    //  this.ODB_CONFIG_5.build();
    //  this.default_map.add_reg(this.ODB_CONFIG_5, `UVM_REG_ADDR_WIDTH'h24A4, "RW", 0);
		//this.ODB_CONFIG_5_OB_EP_10_ODB_OFFSET = this.ODB_CONFIG_5.OB_EP_10_ODB_OFFSET;
		//this.OB_EP_10_ODB_OFFSET = this.ODB_CONFIG_5.OB_EP_10_ODB_OFFSET;
		//this.ODB_CONFIG_5_OB_EP_10_ODB_SIZE = this.ODB_CONFIG_5.OB_EP_10_ODB_SIZE;
		//this.OB_EP_10_ODB_SIZE = this.ODB_CONFIG_5.OB_EP_10_ODB_SIZE;
		//this.ODB_CONFIG_5_OB_EP_11_ODB_OFFSET = this.ODB_CONFIG_5.OB_EP_11_ODB_OFFSET;
		//this.OB_EP_11_ODB_OFFSET = this.ODB_CONFIG_5.OB_EP_11_ODB_OFFSET;
		//this.ODB_CONFIG_5_OB_EP_11_ODB_SIZE = this.ODB_CONFIG_5.OB_EP_11_ODB_SIZE;
		//this.OB_EP_11_ODB_SIZE = this.ODB_CONFIG_5.OB_EP_11_ODB_SIZE;
    //  this.ODB_CONFIG_6 = ral_reg_TOP_mmio_ODB_CONFIG_6::type_id::create("ODB_CONFIG_6",,get_full_name());
    //  this.ODB_CONFIG_6.configure(this, null, "");
    //  this.ODB_CONFIG_6.build();
    //  this.default_map.add_reg(this.ODB_CONFIG_6, `UVM_REG_ADDR_WIDTH'h24A8, "RW", 0);
		//this.ODB_CONFIG_6_OB_EP_12_ODB_OFFSET = this.ODB_CONFIG_6.OB_EP_12_ODB_OFFSET;
		//this.OB_EP_12_ODB_OFFSET = this.ODB_CONFIG_6.OB_EP_12_ODB_OFFSET;
		//this.ODB_CONFIG_6_OB_EP_12_ODB_SIZE = this.ODB_CONFIG_6.OB_EP_12_ODB_SIZE;
		//this.OB_EP_12_ODB_SIZE = this.ODB_CONFIG_6.OB_EP_12_ODB_SIZE;
		//this.ODB_CONFIG_6_OB_EP_13_ODB_OFFSET = this.ODB_CONFIG_6.OB_EP_13_ODB_OFFSET;
		//this.OB_EP_13_ODB_OFFSET = this.ODB_CONFIG_6.OB_EP_13_ODB_OFFSET;
		//this.ODB_CONFIG_6_OB_EP_13_ODB_SIZE = this.ODB_CONFIG_6.OB_EP_13_ODB_SIZE;
		//this.OB_EP_13_ODB_SIZE = this.ODB_CONFIG_6.OB_EP_13_ODB_SIZE;
    //  this.ODB_CONFIG_7 = ral_reg_TOP_mmio_ODB_CONFIG_7::type_id::create("ODB_CONFIG_7",,get_full_name());
    //  this.ODB_CONFIG_7.configure(this, null, "");
    //  this.ODB_CONFIG_7.build();
    //  this.default_map.add_reg(this.ODB_CONFIG_7, `UVM_REG_ADDR_WIDTH'h24AC, "RW", 0);
		//this.ODB_CONFIG_7_OB_EP_14_ODB_OFFSET = this.ODB_CONFIG_7.OB_EP_14_ODB_OFFSET;
		//this.OB_EP_14_ODB_OFFSET = this.ODB_CONFIG_7.OB_EP_14_ODB_OFFSET;
		//this.ODB_CONFIG_7_OB_EP_14_ODB_SIZE = this.ODB_CONFIG_7.OB_EP_14_ODB_SIZE;
		//this.OB_EP_14_ODB_SIZE = this.ODB_CONFIG_7.OB_EP_14_ODB_SIZE;
		//this.ODB_CONFIG_7_OB_EP_15_ODB_OFFSET = this.ODB_CONFIG_7.OB_EP_15_ODB_OFFSET;
		//this.OB_EP_15_ODB_OFFSET = this.ODB_CONFIG_7.OB_EP_15_ODB_OFFSET;
		//this.ODB_CONFIG_7_OB_EP_15_ODB_SIZE = this.ODB_CONFIG_7.OB_EP_15_ODB_SIZE;
		//this.OB_EP_15_ODB_SIZE = this.ODB_CONFIG_7.OB_EP_15_ODB_SIZE;
      this.DEBUG_0 = ral_reg_TOP_mmio_DEBUG_0::type_id::create("DEBUG_0",,get_full_name());
      this.DEBUG_0.configure(this, null, "");
      this.DEBUG_0.build();
      this.default_map.add_reg(this.DEBUG_0, `UVM_REG_ADDR_WIDTH'h24B0, "RW", 0);
		this.DEBUG_0_DEV_ADDR = this.DEBUG_0.DEV_ADDR;
		this.DEV_ADDR = this.DEBUG_0.DEV_ADDR;
		this.DEBUG_0_NUMP_LIMIT = this.DEBUG_0.NUMP_LIMIT;
		this.NUMP_LIMIT = this.DEBUG_0.NUMP_LIMIT;
      this.DEBUG_1 = ral_reg_TOP_mmio_DEBUG_1::type_id::create("DEBUG_1",,get_full_name());
      this.DEBUG_1.configure(this, null, "");
      this.DEBUG_1.build();
      this.default_map.add_reg(this.DEBUG_1, `UVM_REG_ADDR_WIDTH'h24B4, "RO", 0);
		this.DEBUG_1_USB2_LINESTATE = this.DEBUG_1.USB2_LINESTATE;
		this.USB2_LINESTATE = this.DEBUG_1.USB2_LINESTATE;
    // RYY add
    for (int i=0; i<1; i++) begin
      this.IRS_IMAN[i] = ral_reg_TOP_mmio_IRS_IMAN::type_id::create($sformatf("IRS%0d_IMAN", i),,get_full_name());
      this.IRS_IMAN[i].configure(this, null, "");
      this.IRS_IMAN[i].build();
      this.default_map.add_reg(this.IRS_IMAN[i], `UVM_REG_ADDR_WIDTH'h2500 + i*`UVM_REG_ADDR_WIDTH'h20, "RW", 0);

		  this.IRS_IMAN_IP[i] = this.IRS_IMAN[i].IP;
		  this.IRS_IMAN_IE[i] = this.IRS_IMAN[i].IE;

      this.IRS_IMOD[i] = ral_reg_TOP_mmio_IRS_IMOD::type_id::create($sformatf("IRS%0d_IMOD", i),,get_full_name());
      this.IRS_IMOD[i].configure(this, null, "");
      this.IRS_IMOD[i].build();
      this.default_map.add_reg(this.IRS_IMOD[i], `UVM_REG_ADDR_WIDTH'h2504 + i*`UVM_REG_ADDR_WIDTH'h20, "RW", 0);

		  this.IRS_IMOD_IMODI[i] = this.IRS_IMOD[i].IMODI;
		  this.IRS_IMOD_IMODC[i] = this.IRS_IMOD[i].IMODC;

      this.IRS_ERSTSZ[i] = ral_reg_TOP_mmio_IRS_ERSTSZ::type_id::create($sformatf("IRS%0d_ERSTSZ", i),,get_full_name());
      this.IRS_ERSTSZ[i].configure(this, null, "");
      this.IRS_ERSTSZ[i].build();
      this.default_map.add_reg(this.IRS_ERSTSZ[i], `UVM_REG_ADDR_WIDTH'h2508 + i*`UVM_REG_ADDR_WIDTH'h20, "RW", 0);

		  this.IRS_ERSTSZ_ERSTS[i] = this.IRS_ERSTSZ[i].ERSTS;

      this.IRS_ERSTBALO[i] = ral_reg_TOP_mmio_IRS_ERSTBALO::type_id::create($sformatf("IRS%0d_ERSTBALO", i),,get_full_name());
      this.IRS_ERSTBALO[i].configure(this, null, "");
      this.IRS_ERSTBALO[i].build();
      this.default_map.add_reg(this.IRS_ERSTBALO[i], `UVM_REG_ADDR_WIDTH'h2510 + i*`UVM_REG_ADDR_WIDTH'h20, "RW", 0);

		  this.IRS_ERSTBALO_ERSTBA_LO[i] = this.IRS_ERSTBALO[i].ERSTBA_LO;

      this.IRS_ERSTBAHI[i] = ral_reg_TOP_mmio_IRS_ERSTBAHI::type_id::create($sformatf("IRS%0d_ERSTBAHI", i),,get_full_name());
      this.IRS_ERSTBAHI[i].configure(this, null, "");
      this.IRS_ERSTBAHI[i].build();
      this.default_map.add_reg(this.IRS_ERSTBAHI[i], `UVM_REG_ADDR_WIDTH'h2514 + i*`UVM_REG_ADDR_WIDTH'h20, "RW", 0);

		  this.IRS_ERSTBAHI_ERSTBA_HI[i] = this.IRS_ERSTBAHI[i].ERSTBA_HI;

      this.IRS_ERDPLO[i] = ral_reg_TOP_mmio_IRS_ERDPLO::type_id::create($sformatf("IRS%0d_ERDPLO", i),,get_full_name());
      this.IRS_ERDPLO[i].configure(this, null, "");
      this.IRS_ERDPLO[i].build();
      this.default_map.add_reg(this.IRS_ERDPLO[i], `UVM_REG_ADDR_WIDTH'h2518 + i*`UVM_REG_ADDR_WIDTH'h20, "RW", 0);

		  this.IRS_ERDPLO_DESI[i] = this.IRS_ERDPLO[i].DESI;
		  this.IRS_ERDPLO_EHB[i] = this.IRS_ERDPLO[i].EHB;
		  this.IRS_ERDPLO_ERDP_LO[i] = this.IRS_ERDPLO[i].ERDP_LO;

      this.IRS_ERDPHI[i] = ral_reg_TOP_mmio_IRS_ERDPHI::type_id::create($sformatf("IRS%0d_ERDPHI", i),,get_full_name());
      this.IRS_ERDPHI[i].configure(this, null, "");
      this.IRS_ERDPHI[i].build();
      this.default_map.add_reg(this.IRS_ERDPHI[i], `UVM_REG_ADDR_WIDTH'h251C + i*`UVM_REG_ADDR_WIDTH'h20, "RW", 0);

		  this.IRS_ERDPHI_ERDP_HI[i] = this.IRS_ERDPHI[i].ERDP_HI;
    end

    //  this.IRS0_IMAN = ral_reg_TOP_mmio_IRS0_IMAN::type_id::create("IRS0_IMAN",,get_full_name());
    //  this.IRS0_IMAN.configure(this, null, "");
    //  this.IRS0_IMAN.build();
    //  this.default_map.add_reg(this.IRS0_IMAN, `UVM_REG_ADDR_WIDTH'h2500, "RW", 0);
		//this.IRS0_IMAN_IP = this.IRS0_IMAN.IP;
		//this.IRS0_IMAN_IE = this.IRS0_IMAN.IE;
    //  this.IRS0_IMOD = ral_reg_TOP_mmio_IRS0_IMOD::type_id::create("IRS0_IMOD",,get_full_name());
    //  this.IRS0_IMOD.configure(this, null, "");
    //  this.IRS0_IMOD.build();
    //  this.default_map.add_reg(this.IRS0_IMOD, `UVM_REG_ADDR_WIDTH'h2504, "RW", 0);
		//this.IRS0_IMOD_IMODI = this.IRS0_IMOD.IMODI;
		//this.IRS0_IMOD_IMODC = this.IRS0_IMOD.IMODC;
    //  this.IRS0_ERSTSZ = ral_reg_TOP_mmio_IRS0_ERSTSZ::type_id::create("IRS0_ERSTSZ",,get_full_name());
    //  this.IRS0_ERSTSZ.configure(this, null, "");
    //  this.IRS0_ERSTSZ.build();
    //  this.default_map.add_reg(this.IRS0_ERSTSZ, `UVM_REG_ADDR_WIDTH'h2508, "RW", 0);
		//this.IRS0_ERSTSZ_ERSTS = this.IRS0_ERSTSZ.ERSTS;
    //  this.IRS0_ERSTBALO = ral_reg_TOP_mmio_IRS0_ERSTBALO::type_id::create("IRS0_ERSTBALO",,get_full_name());
    //  this.IRS0_ERSTBALO.configure(this, null, "");
    //  this.IRS0_ERSTBALO.build();
    //  this.default_map.add_reg(this.IRS0_ERSTBALO, `UVM_REG_ADDR_WIDTH'h2510, "RW", 0);
		//this.IRS0_ERSTBALO_ERSTBA_LO = this.IRS0_ERSTBALO.ERSTBA_LO;
    //  this.IRS0_ERSTBAHI = ral_reg_TOP_mmio_IRS0_ERSTBAHI::type_id::create("IRS0_ERSTBAHI",,get_full_name());
    //  this.IRS0_ERSTBAHI.configure(this, null, "");
    //  this.IRS0_ERSTBAHI.build();
    //  this.default_map.add_reg(this.IRS0_ERSTBAHI, `UVM_REG_ADDR_WIDTH'h2514, "RW", 0);
		//this.IRS0_ERSTBAHI_ERSTBA_HI = this.IRS0_ERSTBAHI.ERSTBA_HI;
    //  this.IRS0_ERDPLO = ral_reg_TOP_mmio_IRS0_ERDPLO::type_id::create("IRS0_ERDPLO",,get_full_name());
    //  this.IRS0_ERDPLO.configure(this, null, "");
    //  this.IRS0_ERDPLO.build();
    //  this.default_map.add_reg(this.IRS0_ERDPLO, `UVM_REG_ADDR_WIDTH'h2518, "RW", 0);
		//this.IRS0_ERDPLO_DESI = this.IRS0_ERDPLO.DESI;
		//this.IRS0_ERDPLO_EHB = this.IRS0_ERDPLO.EHB;
		//this.IRS0_ERDPLO_ERDP_LO = this.IRS0_ERDPLO.ERDP_LO;
    //  this.IRS0_ERDPHI = ral_reg_TOP_mmio_IRS0_ERDPHI::type_id::create("IRS0_ERDPHI",,get_full_name());
    //  this.IRS0_ERDPHI.configure(this, null, "");
    //  this.IRS0_ERDPHI.build();
    //  this.default_map.add_reg(this.IRS0_ERDPHI, `UVM_REG_ADDR_WIDTH'h251C, "RW", 0);
		//this.IRS0_ERDPHI_ERDP_HI = this.IRS0_ERDPHI.ERDP_HI;
    //  this.IRS1_IMAN = ral_reg_TOP_mmio_IRS1_IMAN::type_id::create("IRS1_IMAN",,get_full_name());
    //  this.IRS1_IMAN.configure(this, null, "");
    //  this.IRS1_IMAN.build();
    //  this.default_map.add_reg(this.IRS1_IMAN, `UVM_REG_ADDR_WIDTH'h2520, "RW", 0);
		//this.IRS1_IMAN_IP = this.IRS1_IMAN.IP;
		//this.IRS1_IMAN_IE = this.IRS1_IMAN.IE;
    //  this.IRS1_IMOD = ral_reg_TOP_mmio_IRS1_IMOD::type_id::create("IRS1_IMOD",,get_full_name());
    //  this.IRS1_IMOD.configure(this, null, "");
    //  this.IRS1_IMOD.build();
    //  this.default_map.add_reg(this.IRS1_IMOD, `UVM_REG_ADDR_WIDTH'h2524, "RW", 0);
		//this.IRS1_IMOD_IMODI = this.IRS1_IMOD.IMODI;
		//this.IRS1_IMOD_IMODC = this.IRS1_IMOD.IMODC;
    //  this.IRS1_ERSTSZ = ral_reg_TOP_mmio_IRS1_ERSTSZ::type_id::create("IRS1_ERSTSZ",,get_full_name());
    //  this.IRS1_ERSTSZ.configure(this, null, "");
    //  this.IRS1_ERSTSZ.build();
    //  this.default_map.add_reg(this.IRS1_ERSTSZ, `UVM_REG_ADDR_WIDTH'h2528, "RW", 0);
		//this.IRS1_ERSTSZ_ERSTS = this.IRS1_ERSTSZ.ERSTS;
    //  this.IRS1_ERSTBALO = ral_reg_TOP_mmio_IRS1_ERSTBALO::type_id::create("IRS1_ERSTBALO",,get_full_name());
    //  this.IRS1_ERSTBALO.configure(this, null, "");
    //  this.IRS1_ERSTBALO.build();
    //  this.default_map.add_reg(this.IRS1_ERSTBALO, `UVM_REG_ADDR_WIDTH'h2530, "RW", 0);
		//this.IRS1_ERSTBALO_ERSTBA_LO = this.IRS1_ERSTBALO.ERSTBA_LO;
    //  this.IRS1_ERSTBAHI = ral_reg_TOP_mmio_IRS1_ERSTBAHI::type_id::create("IRS1_ERSTBAHI",,get_full_name());
    //  this.IRS1_ERSTBAHI.configure(this, null, "");
    //  this.IRS1_ERSTBAHI.build();
    //  this.default_map.add_reg(this.IRS1_ERSTBAHI, `UVM_REG_ADDR_WIDTH'h2534, "RW", 0);
		//this.IRS1_ERSTBAHI_ERSTBA_HI = this.IRS1_ERSTBAHI.ERSTBA_HI;
    //  this.IRS1_ERDPLO = ral_reg_TOP_mmio_IRS1_ERDPLO::type_id::create("IRS1_ERDPLO",,get_full_name());
    //  this.IRS1_ERDPLO.configure(this, null, "");
    //  this.IRS1_ERDPLO.build();
    //  this.default_map.add_reg(this.IRS1_ERDPLO, `UVM_REG_ADDR_WIDTH'h2538, "RW", 0);
		//this.IRS1_ERDPLO_DESI = this.IRS1_ERDPLO.DESI;
		//this.IRS1_ERDPLO_EHB = this.IRS1_ERDPLO.EHB;
		//this.IRS1_ERDPLO_ERDP_LO = this.IRS1_ERDPLO.ERDP_LO;
    //  this.IRS1_ERDPHI = ral_reg_TOP_mmio_IRS1_ERDPHI::type_id::create("IRS1_ERDPHI",,get_full_name());
    //  this.IRS1_ERDPHI.configure(this, null, "");
    //  this.IRS1_ERDPHI.build();
    //  this.default_map.add_reg(this.IRS1_ERDPHI, `UVM_REG_ADDR_WIDTH'h253C, "RW", 0);
		//this.IRS1_ERDPHI_ERDP_HI = this.IRS1_ERDPHI.ERDP_HI;
    //  this.IRS2_IMAN = ral_reg_TOP_mmio_IRS2_IMAN::type_id::create("IRS2_IMAN",,get_full_name());
    //  this.IRS2_IMAN.configure(this, null, "");
    //  this.IRS2_IMAN.build();
    //  this.default_map.add_reg(this.IRS2_IMAN, `UVM_REG_ADDR_WIDTH'h2540, "RW", 0);
		//this.IRS2_IMAN_IP = this.IRS2_IMAN.IP;
		//this.IRS2_IMAN_IE = this.IRS2_IMAN.IE;
    //  this.IRS2_IMOD = ral_reg_TOP_mmio_IRS2_IMOD::type_id::create("IRS2_IMOD",,get_full_name());
    //  this.IRS2_IMOD.configure(this, null, "");
    //  this.IRS2_IMOD.build();
    //  this.default_map.add_reg(this.IRS2_IMOD, `UVM_REG_ADDR_WIDTH'h2544, "RW", 0);
		//this.IRS2_IMOD_IMODI = this.IRS2_IMOD.IMODI;
		//this.IRS2_IMOD_IMODC = this.IRS2_IMOD.IMODC;
    //  this.IRS2_ERSTSZ = ral_reg_TOP_mmio_IRS2_ERSTSZ::type_id::create("IRS2_ERSTSZ",,get_full_name());
    //  this.IRS2_ERSTSZ.configure(this, null, "");
    //  this.IRS2_ERSTSZ.build();
    //  this.default_map.add_reg(this.IRS2_ERSTSZ, `UVM_REG_ADDR_WIDTH'h2548, "RW", 0);
		//this.IRS2_ERSTSZ_ERSTS = this.IRS2_ERSTSZ.ERSTS;
    //  this.IRS2_ERSTBALO = ral_reg_TOP_mmio_IRS2_ERSTBALO::type_id::create("IRS2_ERSTBALO",,get_full_name());
    //  this.IRS2_ERSTBALO.configure(this, null, "");
    //  this.IRS2_ERSTBALO.build();
    //  this.default_map.add_reg(this.IRS2_ERSTBALO, `UVM_REG_ADDR_WIDTH'h2550, "RW", 0);
		//this.IRS2_ERSTBALO_ERSTBA_LO = this.IRS2_ERSTBALO.ERSTBA_LO;
    //  this.IRS2_ERSTBAHI = ral_reg_TOP_mmio_IRS2_ERSTBAHI::type_id::create("IRS2_ERSTBAHI",,get_full_name());
    //  this.IRS2_ERSTBAHI.configure(this, null, "");
    //  this.IRS2_ERSTBAHI.build();
    //  this.default_map.add_reg(this.IRS2_ERSTBAHI, `UVM_REG_ADDR_WIDTH'h2554, "RW", 0);
		//this.IRS2_ERSTBAHI_ERSTBA_HI = this.IRS2_ERSTBAHI.ERSTBA_HI;
    //  this.IRS2_ERDPLO = ral_reg_TOP_mmio_IRS2_ERDPLO::type_id::create("IRS2_ERDPLO",,get_full_name());
    //  this.IRS2_ERDPLO.configure(this, null, "");
    //  this.IRS2_ERDPLO.build();
    //  this.default_map.add_reg(this.IRS2_ERDPLO, `UVM_REG_ADDR_WIDTH'h2558, "RW", 0);
		//this.IRS2_ERDPLO_DESI = this.IRS2_ERDPLO.DESI;
		//this.IRS2_ERDPLO_EHB = this.IRS2_ERDPLO.EHB;
		//this.IRS2_ERDPLO_ERDP_LO = this.IRS2_ERDPLO.ERDP_LO;
    //  this.IRS2_ERDPHI = ral_reg_TOP_mmio_IRS2_ERDPHI::type_id::create("IRS2_ERDPHI",,get_full_name());
    //  this.IRS2_ERDPHI.configure(this, null, "");
    //  this.IRS2_ERDPHI.build();
    //  this.default_map.add_reg(this.IRS2_ERDPHI, `UVM_REG_ADDR_WIDTH'h255C, "RW", 0);
		//this.IRS2_ERDPHI_ERDP_HI = this.IRS2_ERDPHI.ERDP_HI;
    //  this.IRS3_IMAN = ral_reg_TOP_mmio_IRS3_IMAN::type_id::create("IRS3_IMAN",,get_full_name());
    //  this.IRS3_IMAN.configure(this, null, "");
    //  this.IRS3_IMAN.build();
    //  this.default_map.add_reg(this.IRS3_IMAN, `UVM_REG_ADDR_WIDTH'h2560, "RW", 0);
		//this.IRS3_IMAN_IP = this.IRS3_IMAN.IP;
		//this.IRS3_IMAN_IE = this.IRS3_IMAN.IE;
    //  this.IRS3_IMOD = ral_reg_TOP_mmio_IRS3_IMOD::type_id::create("IRS3_IMOD",,get_full_name());
    //  this.IRS3_IMOD.configure(this, null, "");
    //  this.IRS3_IMOD.build();
    //  this.default_map.add_reg(this.IRS3_IMOD, `UVM_REG_ADDR_WIDTH'h2564, "RW", 0);
		//this.IRS3_IMOD_IMODI = this.IRS3_IMOD.IMODI;
		//this.IRS3_IMOD_IMODC = this.IRS3_IMOD.IMODC;
    //  this.IRS3_ERSTSZ = ral_reg_TOP_mmio_IRS3_ERSTSZ::type_id::create("IRS3_ERSTSZ",,get_full_name());
    //  this.IRS3_ERSTSZ.configure(this, null, "");
    //  this.IRS3_ERSTSZ.build();
    //  this.default_map.add_reg(this.IRS3_ERSTSZ, `UVM_REG_ADDR_WIDTH'h2568, "RW", 0);
		//this.IRS3_ERSTSZ_ERSTS = this.IRS3_ERSTSZ.ERSTS;
    //  this.IRS3_ERSTBALO = ral_reg_TOP_mmio_IRS3_ERSTBALO::type_id::create("IRS3_ERSTBALO",,get_full_name());
    //  this.IRS3_ERSTBALO.configure(this, null, "");
    //  this.IRS3_ERSTBALO.build();
    //  this.default_map.add_reg(this.IRS3_ERSTBALO, `UVM_REG_ADDR_WIDTH'h2570, "RW", 0);
		//this.IRS3_ERSTBALO_ERSTBA_LO = this.IRS3_ERSTBALO.ERSTBA_LO;
    //  this.IRS3_ERSTBAHI = ral_reg_TOP_mmio_IRS3_ERSTBAHI::type_id::create("IRS3_ERSTBAHI",,get_full_name());
    //  this.IRS3_ERSTBAHI.configure(this, null, "");
    //  this.IRS3_ERSTBAHI.build();
    //  this.default_map.add_reg(this.IRS3_ERSTBAHI, `UVM_REG_ADDR_WIDTH'h2574, "RW", 0);
		//this.IRS3_ERSTBAHI_ERSTBA_HI = this.IRS3_ERSTBAHI.ERSTBA_HI;
    //  this.IRS3_ERDPLO = ral_reg_TOP_mmio_IRS3_ERDPLO::type_id::create("IRS3_ERDPLO",,get_full_name());
    //  this.IRS3_ERDPLO.configure(this, null, "");
    //  this.IRS3_ERDPLO.build();
    //  this.default_map.add_reg(this.IRS3_ERDPLO, `UVM_REG_ADDR_WIDTH'h2578, "RW", 0);
		//this.IRS3_ERDPLO_DESI = this.IRS3_ERDPLO.DESI;
		//this.IRS3_ERDPLO_EHB = this.IRS3_ERDPLO.EHB;
		//this.IRS3_ERDPLO_ERDP_LO = this.IRS3_ERDPLO.ERDP_LO;
    //  this.IRS3_ERDPHI = ral_reg_TOP_mmio_IRS3_ERDPHI::type_id::create("IRS3_ERDPHI",,get_full_name());
    //  this.IRS3_ERDPHI.configure(this, null, "");
    //  this.IRS3_ERDPHI.build();
    //  this.default_map.add_reg(this.IRS3_ERDPHI, `UVM_REG_ADDR_WIDTH'h257C, "RW", 0);
		//this.IRS3_ERDPHI_ERDP_HI = this.IRS3_ERDPHI.ERDP_HI;
      this.VSR_CAP = ral_reg_TOP_mmio_VSR_CAP::type_id::create("VSR_CAP",,get_full_name());
      this.VSR_CAP.configure(this, null, "");
      this.VSR_CAP.build();
      this.default_map.add_reg(this.VSR_CAP, `UVM_REG_ADDR_WIDTH'h2080, "RO", 0);
		this.VSR_CAP_CAP_ID = this.VSR_CAP.CAP_ID;
		this.CAP_ID = this.VSR_CAP.CAP_ID;
		this.VSR_CAP_NEXT_PT = this.VSR_CAP.NEXT_PT;
		this.NEXT_PT = this.VSR_CAP.NEXT_PT;
      this.USB2_VSR = ral_reg_TOP_mmio_USB2_VSR::type_id::create("USB2_VSR",,get_full_name());
      this.USB2_VSR.configure(this, null, "");
      this.USB2_VSR.build();
      this.default_map.add_reg(this.USB2_VSR, `UVM_REG_ADDR_WIDTH'h2084, "RW", 0);
		this.USB2_VSR_VD_TDRST = this.USB2_VSR.VD_TDRST;
		this.VD_TDRST = this.USB2_VSR.VD_TDRST;
		this.USB2_VSR_VD_TDCNN = this.USB2_VSR.VD_TDCNN;
		this.VD_TDCNN = this.USB2_VSR.VD_TDCNN;
      this.USB3_VSR1 = ral_reg_TOP_mmio_USB3_VSR1::type_id::create("USB3_VSR1",,get_full_name());
      this.USB3_VSR1.configure(this, null, "");
      this.USB3_VSR1.build();
      this.default_map.add_reg(this.USB3_VSR1, `UVM_REG_ADDR_WIDTH'h2088, "RW", 0);
		this.USB3_VSR1_POL_SEND_TBST = this.USB3_VSR1.POL_SEND_TBST;
		this.POL_SEND_TBST = this.USB3_VSR1.POL_SEND_TBST;
		this.USB3_VSR1_POL_SEND_TRPT = this.USB3_VSR1.POL_SEND_TRPT;
		this.POL_SEND_TRPT = this.USB3_VSR1.POL_SEND_TRPT;
		this.USB3_VSR1_POL_SEND_TBST_MIN = this.USB3_VSR1.POL_SEND_TBST_MIN;
		this.POL_SEND_TBST_MIN = this.USB3_VSR1.POL_SEND_TBST_MIN;
		this.USB3_VSR1_POL_SEND_TRPT_MIN = this.USB3_VSR1.POL_SEND_TRPT_MIN;
		this.POL_SEND_TRPT_MIN = this.USB3_VSR1.POL_SEND_TRPT_MIN;
      this.USB3_VSR2 = ral_reg_TOP_mmio_USB3_VSR2::type_id::create("USB3_VSR2",,get_full_name());
      this.USB3_VSR2.configure(this, null, "");
      this.USB3_VSR2.build();
      this.default_map.add_reg(this.USB3_VSR2, `UVM_REG_ADDR_WIDTH'h208C, "RW", 0);
		this.USB3_VSR2_PIN_SEND_TBIST_GEN1 = this.USB3_VSR2.PIN_SEND_TBIST_GEN1;
		this.PIN_SEND_TBIST_GEN1 = this.USB3_VSR2.PIN_SEND_TBIST_GEN1;
		this.USB3_VSR2_PIN_SEND_TRPT = this.USB3_VSR2.PIN_SEND_TRPT;
		this.PIN_SEND_TRPT = this.USB3_VSR2.PIN_SEND_TRPT;
		this.USB3_VSR2_PIN_RECV_TBST_MIN_GEN1 = this.USB3_VSR2.PIN_RECV_TBST_MIN_GEN1;
		this.PIN_RECV_TBST_MIN_GEN1 = this.USB3_VSR2.PIN_RECV_TBST_MIN_GEN1;
		this.USB3_VSR2_PIN_RECV_TBST_MAX_GEN1 = this.USB3_VSR2.PIN_RECV_TBST_MAX_GEN1;
		this.PIN_RECV_TBST_MAX_GEN1 = this.USB3_VSR2.PIN_RECV_TBST_MAX_GEN1;
      this.USB3_VSR3 = ral_reg_TOP_mmio_USB3_VSR3::type_id::create("USB3_VSR3",,get_full_name());
      this.USB3_VSR3.configure(this, null, "");
      this.USB3_VSR3.build();
      this.default_map.add_reg(this.USB3_VSR3, `UVM_REG_ADDR_WIDTH'h2090, "RW", 0);
		this.USB3_VSR3_REG_TS1_SEND_NUM = this.USB3_VSR3.REG_TS1_SEND_NUM;
		this.REG_TS1_SEND_NUM = this.USB3_VSR3.REG_TS1_SEND_NUM;
		this.USB3_VSR3_REG_TS2_SEND_NUM = this.USB3_VSR3.REG_TS2_SEND_NUM;
		this.REG_TS2_SEND_NUM = this.USB3_VSR3.REG_TS2_SEND_NUM;
		this.USB3_VSR3_WR_SEND_TRESET = this.USB3_VSR3.WR_SEND_TRESET;
		this.WR_SEND_TRESET = this.USB3_VSR3.WR_SEND_TRESET;
		this.USB3_VSR3_RECV_U1_T11_T10 = this.USB3_VSR3.RECV_U1_T11_T10;
		this.RECV_U1_T11_T10 = this.USB3_VSR3.RECV_U1_T11_T10;
      this.USB3_VSR4 = ral_reg_TOP_mmio_USB3_VSR4::type_id::create("USB3_VSR4",,get_full_name());
      this.USB3_VSR4.configure(this, null, "");
      this.USB3_VSR4.build();
      this.default_map.add_reg(this.USB3_VSR4, `UVM_REG_ADDR_WIDTH'h2094, "RW", 0);
        this.USB3_VSR4_RX_TERM_DET_NUM = this.USB3_VSR4.RX_TERM_DET_NUM;
		this.RX_TERM_DET_NUM = this.USB3_VSR4.RX_TERM_DET_NUM;
		this.USB3_VSR4_SEND_U1_T13_T11_TYPE2 = this.USB3_VSR4.SEND_U1_T13_T11_TYPE2;
		this.SEND_U1_T13_T11_TYPE2 = this.USB3_VSR4.SEND_U1_T13_T11_TYPE2;
		this.USB3_VSR4_SEND_U2_T12_T11 = this.USB3_VSR4.SEND_U2_T12_T11;
		this.SEND_U2_T12_T11 = this.USB3_VSR4.SEND_U2_T12_T11;
		this.USB3_VSR4_SEND_U2_T13_T11 = this.USB3_VSR4.SEND_U2_T13_T11;
		this.SEND_U2_T13_T11 = this.USB3_VSR4.SEND_U2_T13_T11;
      this.USB3_VSR5 = ral_reg_TOP_mmio_USB3_VSR5::type_id::create("USB3_VSR5",,get_full_name());
      this.USB3_VSR5.configure(this, null, "");
      this.USB3_VSR5.build();
      this.default_map.add_reg(this.USB3_VSR5, `UVM_REG_ADDR_WIDTH'h2098, "RW", 0);
		this.USB3_VSR5_RECV_U3_T11_T10 = this.USB3_VSR5.RECV_U3_T11_T10;
		this.RECV_U3_T11_T10 = this.USB3_VSR5.RECV_U3_T11_T10;
		this.USB3_VSR5_SEND_U3_T12_T11 = this.USB3_VSR5.SEND_U3_T12_T11;
		this.SEND_U3_T12_T11 = this.USB3_VSR5.SEND_U3_T12_T11;
		this.USB3_VSR5_SEND_U3_T13_T11 = this.USB3_VSR5.SEND_U3_T13_T11;
		this.SEND_U3_T13_T11 = this.USB3_VSR5.SEND_U3_T13_T11;
		this.USB3_VSR5_TIMEOUT_VALUE_U1_U2 = this.USB3_VSR5.TIMEOUT_VALUE_U1_U2;
		this.TIMEOUT_VALUE_U1_U2 = this.USB3_VSR5.TIMEOUT_VALUE_U1_U2;
      this.USB3_VSR6 = ral_reg_TOP_mmio_USB3_VSR6::type_id::create("USB3_VSR6",,get_full_name());
      this.USB3_VSR6.configure(this, null, "");
      this.USB3_VSR6.build();
      this.default_map.add_reg(this.USB3_VSR6, `UVM_REG_ADDR_WIDTH'h209C, "RW", 0);
		this.USB3_VSR6_TIMEOUT_VALUE_U3 = this.USB3_VSR6.TIMEOUT_VALUE_U3;
		this.TIMEOUT_VALUE_U3 = this.USB3_VSR6.TIMEOUT_VALUE_U3;
		this.USB3_VSR6_TIMEOUT_VALUE_UX_EXIT = this.USB3_VSR6.TIMEOUT_VALUE_UX_EXIT;
		this.TIMEOUT_VALUE_UX_EXIT = this.USB3_VSR6.TIMEOUT_VALUE_UX_EXIT;
		this.USB3_VSR6_SEND_SCD_B0_TRPT = this.USB3_VSR6.SEND_SCD_B0_TRPT;
		this.SEND_SCD_B0_TRPT = this.USB3_VSR6.SEND_SCD_B0_TRPT;
		this.USB3_VSR6_RECV_SCD_B0_TRPT_MIN = this.USB3_VSR6.RECV_SCD_B0_TRPT_MIN;
		this.RECV_SCD_B0_TRPT_MIN = this.USB3_VSR6.RECV_SCD_B0_TRPT_MIN;
      this.USB3_VSR7 = ral_reg_TOP_mmio_USB3_VSR7::type_id::create("USB3_VSR7",,get_full_name());
      this.USB3_VSR7.configure(this, null, "");
      this.USB3_VSR7.build();
      this.default_map.add_reg(this.USB3_VSR7, `UVM_REG_ADDR_WIDTH'h20A0, "RW", 0);
		this.USB3_VSR7_RECV_SCD_B1_TRPT_MIN = this.USB3_VSR7.RECV_SCD_B1_TRPT_MIN;
		this.RECV_SCD_B1_TRPT_MIN = this.USB3_VSR7.RECV_SCD_B1_TRPT_MIN;
		this.USB3_VSR7_RECV_SCD_B1_TRPT_MAX = this.USB3_VSR7.RECV_SCD_B1_TRPT_MAX;
		this.RECV_SCD_B1_TRPT_MAX = this.USB3_VSR7.RECV_SCD_B1_TRPT_MAX;
		this.USB3_VSR7_SEND_LBPS_TPWM = this.USB3_VSR7.SEND_LBPS_TPWM;
		this.SEND_LBPS_TPWM = this.USB3_VSR7.SEND_LBPS_TPWM;
		this.USB3_VSR7_RECV_LBPS_TPWM_MIN = this.USB3_VSR7.RECV_LBPS_TPWM_MIN;
		this.RECV_LBPS_TPWM_MIN = this.USB3_VSR7.RECV_LBPS_TPWM_MIN;
      this.USB3_VSR8 = ral_reg_TOP_mmio_USB3_VSR8::type_id::create("USB3_VSR8",,get_full_name());
      this.USB3_VSR8.configure(this, null, "");
      this.USB3_VSR8.build();
      this.default_map.add_reg(this.USB3_VSR8, `UVM_REG_ADDR_WIDTH'h20A4, "RW", 0);
		this.USB3_VSR8_RECV_LBPS_TLFPS0_MAX = this.USB3_VSR8.RECV_LBPS_TLFPS0_MAX;
		this.RECV_LBPS_TLFPS0_MAX = this.USB3_VSR8.RECV_LBPS_TLFPS0_MAX;
		this.USB3_VSR8_RECV_LBPS_TLFPS0_MIN = this.USB3_VSR8.RECV_LBPS_TLFPS0_MIN;
		this.RECV_LBPS_TLFPS0_MIN = this.USB3_VSR8.RECV_LBPS_TLFPS0_MIN;
		this.USB3_VSR8_SEND_LBPS_TLFPS0 = this.USB3_VSR8.SEND_LBPS_TLFPS0;
		this.SEND_LBPS_TLFPS0 = this.USB3_VSR8.SEND_LBPS_TLFPS0;
		this.USB3_VSR8_RECV_LBPS_TPWM_MAX = this.USB3_VSR8.RECV_LBPS_TPWM_MAX;
		this.RECV_LBPS_TPWM_MAX = this.USB3_VSR8.RECV_LBPS_TPWM_MAX;
      this.USB3_VSR9 = ral_reg_TOP_mmio_USB3_VSR9::type_id::create("USB3_VSR9",,get_full_name());
      this.USB3_VSR9.configure(this, null, "");
      this.USB3_VSR9.build();
      this.default_map.add_reg(this.USB3_VSR9, `UVM_REG_ADDR_WIDTH'h20A8, "RW", 0);
		this.USB3_VSR9_SEND_LBPS_TLFPS1 = this.USB3_VSR9.SEND_LBPS_TLFPS1;
		this.SEND_LBPS_TLFPS1 = this.USB3_VSR9.SEND_LBPS_TLFPS1;
		this.USB3_VSR9_RECV_LBPS_TLFPS1_Min = this.USB3_VSR9.RECV_LBPS_TLFPS1_Min;
		this.RECV_LBPS_TLFPS1_Min = this.USB3_VSR9.RECV_LBPS_TLFPS1_Min;
		this.USB3_VSR9_RECV_LBPS_TLFPS1_MAX = this.USB3_VSR9.RECV_LBPS_TLFPS1_MAX;
		this.RECV_LBPS_TLFPS1_MAX = this.USB3_VSR9.RECV_LBPS_TLFPS1_MAX;
		this.USB3_VSR9_TIMEOUT_VALUE_60US = this.USB3_VSR9.TIMEOUT_VALUE_60US;
		this.TIMEOUT_VALUE_60US = this.USB3_VSR9.TIMEOUT_VALUE_60US;
      this.USB3_VSR10 = ral_reg_TOP_mmio_USB3_VSR10::type_id::create("USB3_VSR10",,get_full_name());
      this.USB3_VSR10.configure(this, null, "");
      this.USB3_VSR10.build();
      this.default_map.add_reg(this.USB3_VSR10, `UVM_REG_ADDR_WIDTH'h20AC, "RW", 0);
		this.USB3_VSR10_TIMEOUT_VALUE_2MS = this.USB3_VSR10.TIMEOUT_VALUE_2MS;
		this.TIMEOUT_VALUE_2MS = this.USB3_VSR10.TIMEOUT_VALUE_2MS;
		this.USB3_VSR10_TIMEOUT_VALUE_6MS = this.USB3_VSR10.TIMEOUT_VALUE_6MS;
		this.TIMEOUT_VALUE_6MS = this.USB3_VSR10.TIMEOUT_VALUE_6MS;
		this.USB3_VSR10_TIMEOUT_VALUE_12MS = this.USB3_VSR10.TIMEOUT_VALUE_12MS;
		this.TIMEOUT_VALUE_12MS = this.USB3_VSR10.TIMEOUT_VALUE_12MS;
		this.USB3_VSR10_TIMEOUT_VALUE_100MS = this.USB3_VSR10.TIMEOUT_VALUE_100MS;
		this.TIMEOUT_VALUE_100MS = this.USB3_VSR10.TIMEOUT_VALUE_100MS;
      this.USB3_VSR11 = ral_reg_TOP_mmio_USB3_VSR11::type_id::create("USB3_VSR11",,get_full_name());
      this.USB3_VSR11.configure(this, null, "");
      this.USB3_VSR11.build();
      this.default_map.add_reg(this.USB3_VSR11, `UVM_REG_ADDR_WIDTH'h20B0, "RW", 0);
		this.USB3_VSR11_TIMEOUT_VALUE_300MS = this.USB3_VSR11.TIMEOUT_VALUE_300MS;
		this.TIMEOUT_VALUE_300MS = this.USB3_VSR11.TIMEOUT_VALUE_300MS;
		this.USB3_VSR11_TIMEOUT_VALUE_360MS = this.USB3_VSR11.TIMEOUT_VALUE_360MS;
		this.TIMEOUT_VALUE_360MS = this.USB3_VSR11.TIMEOUT_VALUE_360MS;
		this.USB3_VSR11_REG_DISABLE_SCRAMBLE = this.USB3_VSR11.REG_DISABLE_SCRAMBLE;
		this.REG_DISABLE_SCRAMBLE = this.USB3_VSR11.REG_DISABLE_SCRAMBLE;
		this.USB3_VSR11_REG_CPOLLING_TO_VALUE = this.USB3_VSR11.REG_CPOLLING_TO_VALUE;
		this.REG_CPOLLING_TO_VALUE = this.USB3_VSR11.REG_CPOLLING_TO_VALUE;
		this.USB3_VSR11_REG_TXMARGIN = this.USB3_VSR11.REG_TXMARGIN;
		this.REG_TXMARGIN = this.USB3_VSR11.REG_TXMARGIN;
		this.USB3_VSR11_REG_TXSWING = this.USB3_VSR11.REG_TXSWING;
		this.REG_TXSWING = this.USB3_VSR11.REG_TXSWING;
		this.USB3_VSR11_U3_P2_CTRL = this.USB3_VSR11.U3_P2_CTRL;
		this.U3_P2_CTRL = this.USB3_VSR11.U3_P2_CTRL;
		this.USB3_VSR11_SIM_SPEED_UP = this.USB3_VSR11.SIM_SPEED_UP;
		this.SIM_SPEED_UP = this.USB3_VSR11.SIM_SPEED_UP;
		this.USB3_VSR11_DISABLE_SCRAM_BOTH_PATH = this.USB3_VSR11.DISABLE_SCRAM_BOTH_PATH;
		this.DISABLE_SCRAM_BOTH_PATH = this.USB3_VSR11.DISABLE_SCRAM_BOTH_PATH;
      this.USB3_VSR12 = ral_reg_TOP_mmio_USB3_VSR12::type_id::create("USB3_VSR12",,get_full_name());
      this.USB3_VSR12.configure(this, null, "");
      this.USB3_VSR12.build();
      this.default_map.add_reg(this.USB3_VSR12, `UVM_REG_ADDR_WIDTH'h20B4, "RW", 0);
		this.USB3_VSR12_WR_RECV_TRESET = this.USB3_VSR12.WR_RECV_TRESET;
		this.WR_RECV_TRESET = this.USB3_VSR12.WR_RECV_TRESET;
		this.USB3_VSR12_SEND_U1_T13_T11_TYPE1 = this.USB3_VSR12.SEND_U1_T13_T11_TYPE1;
		this.SEND_U1_T13_T11_TYPE1 = this.USB3_VSR12.SEND_U1_T13_T11_TYPE1;
		this.USB3_VSR12_PIN_RECV_TBST_MIN_GEN2 = this.USB3_VSR12.PIN_RECV_TBST_MIN_GEN2;
		this.PIN_RECV_TBST_MIN_GEN2 = this.USB3_VSR12.PIN_RECV_TBST_MIN_GEN2;
		this.USB3_VSR12_PIN_RECV_TBST_MAX_GEN2 = this.USB3_VSR12.PIN_RECV_TBST_MAX_GEN2;
		this.PIN_RECV_TBST_MAX_GEN2 = this.USB3_VSR12.PIN_RECV_TBST_MAX_GEN2;
      this.USB3_VSR13 = ral_reg_TOP_mmio_USB3_VSR13::type_id::create("USB3_VSR13",,get_full_name());
      this.USB3_VSR13.configure(this, null, "");
      this.USB3_VSR13.build();
      this.default_map.add_reg(this.USB3_VSR13, `UVM_REG_ADDR_WIDTH'h20B8, "RW", 0);
		this.USB3_VSR13_POL_RECV_TBST_MAX = this.USB3_VSR13.POL_RECV_TBST_MAX;
		this.POL_RECV_TBST_MAX = this.USB3_VSR13.POL_RECV_TBST_MAX;
		this.USB3_VSR13_POL_RECV_TRPT_MAX = this.USB3_VSR13.POL_RECV_TRPT_MAX;
		this.POL_RECV_TRPT_MAX = this.USB3_VSR13.POL_RECV_TRPT_MAX;
		this.USB3_VSR13_SEND_U1_T12_T11 = this.USB3_VSR13.SEND_U1_T12_T11;
		this.SEND_U1_T12_T11 = this.USB3_VSR13.SEND_U1_T12_T11;
		this.USB3_VSR13_RECV_U2_T11_T10 = this.USB3_VSR13.RECV_U2_T11_T10;
		this.RECV_U2_T11_T10 = this.USB3_VSR13.RECV_U2_T11_T10;
      this.USB3_VSR14 = ral_reg_TOP_mmio_USB3_VSR14::type_id::create("USB3_VSR14",,get_full_name());
      this.USB3_VSR14.configure(this, null, "");
      this.USB3_VSR14.build();
      this.default_map.add_reg(this.USB3_VSR14, `UVM_REG_ADDR_WIDTH'h20BC, "RW", 0);
		this.USB3_VSR14_RECV_SCD_B0_TRPT_MAX = this.USB3_VSR14.RECV_SCD_B0_TRPT_MAX;
		this.RECV_SCD_B0_TRPT_MAX = this.USB3_VSR14.RECV_SCD_B0_TRPT_MAX;
		this.USB3_VSR14_SEND_SCD_B1_TRPT = this.USB3_VSR14.SEND_SCD_B1_TRPT;
		this.SEND_SCD_B1_TRPT = this.USB3_VSR14.SEND_SCD_B1_TRPT;
		this.USB3_VSR14_TIMEOUT_VALUE_300NS_AON = this.USB3_VSR14.TIMEOUT_VALUE_300NS_AON;
		this.TIMEOUT_VALUE_300NS_AON = this.USB3_VSR14.TIMEOUT_VALUE_300NS_AON;
		this.USB3_VSR14_U2_FILTER_TIME = this.USB3_VSR14.U2_FILTER_TIME;
		this.U2_FILTER_TIME = this.USB3_VSR14.U2_FILTER_TIME;
		this.USB3_VSR14_U1_FILTER_TIME = this.USB3_VSR14.U1_FILTER_TIME;
		this.U1_FILTER_TIME = this.USB3_VSR14.U1_FILTER_TIME;
      this.USB3_VSR15 = ral_reg_TOP_mmio_USB3_VSR15::type_id::create("USB3_VSR15",,get_full_name());
      this.USB3_VSR15.configure(this, null, "");
      this.USB3_VSR15.build();
      this.default_map.add_reg(this.USB3_VSR15, `UVM_REG_ADDR_WIDTH'h20C0, "RW", 0);
		this.USB3_VSR15_LDM_ENABLE = this.USB3_VSR15.LDM_ENABLE;
		this.LDM_ENABLE = this.USB3_VSR15.LDM_ENABLE;
		this.USB3_VSR15_LDM_RESPONSE_DELAY = this.USB3_VSR15.LDM_RESPONSE_DELAY;
		this.LDM_RESPONSE_DELAY = this.USB3_VSR15.LDM_RESPONSE_DELAY;
      this.MISC_VSR1 = ral_reg_TOP_mmio_MISC_VSR1::type_id::create("MISC_VSR1",,get_full_name());
      this.MISC_VSR1.configure(this, null, "");
      this.MISC_VSR1.build();
      this.default_map.add_reg(this.MISC_VSR1, `UVM_REG_ADDR_WIDTH'h20C4, "RW", 0);
		this.MISC_VSR1_PORTN_DR = this.MISC_VSR1.PORTN_DR;
		this.PORTN_DR = this.MISC_VSR1.PORTN_DR;
      this.MISC_VSR2 = ral_reg_TOP_mmio_MISC_VSR2::type_id::create("MISC_VSR2",,get_full_name());
      this.MISC_VSR2.configure(this, null, "");
      this.MISC_VSR2.build();
      this.default_map.add_reg(this.MISC_VSR2, `UVM_REG_ADDR_WIDTH'h20C8, "RW", 0);
		this.MISC_VSR2_U1_DEV_EXIT_LAT = this.MISC_VSR2.U1_DEV_EXIT_LAT;
		this.U1_DEV_EXIT_LAT = this.MISC_VSR2.U1_DEV_EXIT_LAT;
		this.MISC_VSR2_U2_DEV_EXIT_LAT = this.MISC_VSR2.U2_DEV_EXIT_LAT;
		this.U2_DEV_EXIT_LAT = this.MISC_VSR2.U2_DEV_EXIT_LAT;
      this.CMR_BW1 = ral_reg_TOP_mmio_CMR_BW1::type_id::create("CMR_BW1",,get_full_name());
      this.CMR_BW1.configure(this, null, "");
      this.CMR_BW1.build();
      this.default_map.add_reg(this.CMR_BW1, `UVM_REG_ADDR_WIDTH'h20CC, "RW", 0);
		this.CMR_BW1_BI_TOTAL_BW_SSP = this.CMR_BW1.BI_TOTAL_BW_SSP;
		this.BI_TOTAL_BW_SSP = this.CMR_BW1.BI_TOTAL_BW_SSP;
		this.CMR_BW1_BI_TOTAL_BW_SS = this.CMR_BW1.BI_TOTAL_BW_SS;
		this.BI_TOTAL_BW_SS = this.CMR_BW1.BI_TOTAL_BW_SS;
      this.CMR_BW2 = ral_reg_TOP_mmio_CMR_BW2::type_id::create("CMR_BW2",,get_full_name());
      this.CMR_BW2.configure(this, null, "");
      this.CMR_BW2.build();
      this.default_map.add_reg(this.CMR_BW2, `UVM_REG_ADDR_WIDTH'h20D0, "RW", 0);
		this.CMR_BW2_BI_TOTAL_BW_HS = this.CMR_BW2.BI_TOTAL_BW_HS;
		this.BI_TOTAL_BW_HS = this.CMR_BW2.BI_TOTAL_BW_HS;
		this.CMR_BW2_BI_TOTAL_BW_FLS = this.CMR_BW2.BI_TOTAL_BW_FLS;
		this.BI_TOTAL_BW_FLS = this.CMR_BW2.BI_TOTAL_BW_FLS;
      this.CMR_BW3 = ral_reg_TOP_mmio_CMR_BW3::type_id::create("CMR_BW3",,get_full_name());
      this.CMR_BW3.configure(this, null, "");
      this.CMR_BW3.build();
      this.default_map.add_reg(this.CMR_BW3, `UVM_REG_ADDR_WIDTH'h20D4, "RW", 0);
		this.CMR_BW3_BI_LIMIT_BW_SSP = this.CMR_BW3.BI_LIMIT_BW_SSP;
		this.BI_LIMIT_BW_SSP = this.CMR_BW3.BI_LIMIT_BW_SSP;
		this.CMR_BW3_BI_LIMIT_BW_SS = this.CMR_BW3.BI_LIMIT_BW_SS;
		this.BI_LIMIT_BW_SS = this.CMR_BW3.BI_LIMIT_BW_SS;
      this.CMR_BW4 = ral_reg_TOP_mmio_CMR_BW4::type_id::create("CMR_BW4",,get_full_name());
      this.CMR_BW4.configure(this, null, "");
      this.CMR_BW4.build();
      this.default_map.add_reg(this.CMR_BW4, `UVM_REG_ADDR_WIDTH'h20D8, "RW", 0);
		this.CMR_BW4_BI_LIMIT_BW_HS = this.CMR_BW4.BI_LIMIT_BW_HS;
		this.BI_LIMIT_BW_HS = this.CMR_BW4.BI_LIMIT_BW_HS;
		this.CMR_BW4_BI_LIMIT_BW_FLS = this.CMR_BW4.BI_LIMIT_BW_FLS;
		this.BI_LIMIT_BW_FLS = this.CMR_BW4.BI_LIMIT_BW_FLS;
      this.TIMER1 = ral_reg_TOP_mmio_TIMER1::type_id::create("TIMER1",,get_full_name());
      this.TIMER1.configure(this, null, "");
      this.TIMER1.build();
      this.default_map.add_reg(this.TIMER1, `UVM_REG_ADDR_WIDTH'h20DC, "RW", 0);
		this.TIMER1_CLOCK_EN_1US = this.TIMER1.CLOCK_EN_1US;
		this.CLOCK_EN_1US = this.TIMER1.CLOCK_EN_1US;
		this.TIMER1_CLOCK_EN_1MS = this.TIMER1.CLOCK_EN_1MS;
		this.CLOCK_EN_1MS = this.TIMER1.CLOCK_EN_1MS;
		this.TIMER1_CLOCK_EN_10MS = this.TIMER1.CLOCK_EN_10MS;
		this.CLOCK_EN_10MS = this.TIMER1.CLOCK_EN_10MS;
      this.TIMER2 = ral_reg_TOP_mmio_TIMER2::type_id::create("TIMER2",,get_full_name());
      this.TIMER2.configure(this, null, "");
      this.TIMER2.build();
      this.default_map.add_reg(this.TIMER2, `UVM_REG_ADDR_WIDTH'h20E0, "RW", 0);
		this.TIMER2_CLOCK_EN_100US = this.TIMER2.CLOCK_EN_100US;
		this.CLOCK_EN_100US = this.TIMER2.CLOCK_EN_100US;
		this.TIMER2_CLOCK_EN_125US = this.TIMER2.CLOCK_EN_125US;
		this.CLOCK_EN_125US = this.TIMER2.CLOCK_EN_125US;
      this.TRR_VSR1 = ral_reg_TOP_mmio_TRR_VSR1::type_id::create("TRR_VSR1",,get_full_name());
      this.TRR_VSR1.configure(this, null, "");
      this.TRR_VSR1.build();
      this.default_map.add_reg(this.TRR_VSR1, `UVM_REG_ADDR_WIDTH'h20E4, "RW", 0);
		this.TRR_VSR1_PDR_OUT_XACT_TIMEOUT = this.TRR_VSR1.PDR_OUT_XACT_TIMEOUT;
		this.PDR_OUT_XACT_TIMEOUT = this.TRR_VSR1.PDR_OUT_XACT_TIMEOUT;
		this.TRR_VSR1_PDR_IN_XACT_TIMEOUT = this.TRR_VSR1.PDR_IN_XACT_TIMEOUT;
		this.PDR_IN_XACT_TIMEOUT = this.TRR_VSR1.PDR_IN_XACT_TIMEOUT;
      this.TRR_VSR2 = ral_reg_TOP_mmio_TRR_VSR2::type_id::create("TRR_VSR2",,get_full_name());
      this.TRR_VSR2.configure(this, null, "");
      this.TRR_VSR2.build();
      this.default_map.add_reg(this.TRR_VSR2, `UVM_REG_ADDR_WIDTH'h20E8, "RW", 0);
		this.TRR_VSR2_PDR_IN_BURST_SIZE_LIMIT = this.TRR_VSR2.PDR_IN_BURST_SIZE_LIMIT;
		this.PDR_IN_BURST_SIZE_LIMIT = this.TRR_VSR2.PDR_IN_BURST_SIZE_LIMIT;
		this.TRR_VSR2_PDR_IN_ISO_FORCE_FB = this.TRR_VSR2.PDR_IN_ISO_FORCE_FB;
		this.PDR_IN_ISO_FORCE_FB = this.TRR_VSR2.PDR_IN_ISO_FORCE_FB;
		this.TRR_VSR2_PDR_IN_EN_SSP_ISO_SEQ = this.TRR_VSR2.PDR_IN_EN_SSP_ISO_SEQ;
		this.PDR_IN_EN_SSP_ISO_SEQ = this.TRR_VSR2.PDR_IN_EN_SSP_ISO_SEQ;
		this.TRR_VSR2_RELAX_TT_CHECK = this.TRR_VSR2.RELAX_TT_CHECK;
		this.RELAX_TT_CHECK = this.TRR_VSR2.RELAX_TT_CHECK;
		this.TRR_VSR2_HS_PRESCH_BOUNDARY = this.TRR_VSR2.HS_PRESCH_BOUNDARY;
		this.HS_PRESCH_BOUNDARY = this.TRR_VSR2.HS_PRESCH_BOUNDARY;
		this.TRR_VSR2_SSO_PRESCH_BOUNDARY = this.TRR_VSR2.SSO_PRESCH_BOUNDARY;
		this.SSO_PRESCH_BOUNDARY = this.TRR_VSR2.SSO_PRESCH_BOUNDARY;
		this.TRR_VSR2_SSI_PRESCH_BOUNDARY = this.TRR_VSR2.SSI_PRESCH_BOUNDARY;
		this.SSI_PRESCH_BOUNDARY = this.TRR_VSR2.SSI_PRESCH_BOUNDARY;
      this.TRR_VSR3 = ral_reg_TOP_mmio_TRR_VSR3::type_id::create("TRR_VSR3",,get_full_name());
      this.TRR_VSR3.configure(this, null, "");
      this.TRR_VSR3.build();
      this.default_map.add_reg(this.TRR_VSR3, `UVM_REG_ADDR_WIDTH'h20EC, "RW", 0);
		this.TRR_VSR3_M_PULSE_WIDTH = this.TRR_VSR3.M_PULSE_WIDTH;
		this.M_PULSE_WIDTH = this.TRR_VSR3.M_PULSE_WIDTH;
		this.TRR_VSR3_N_PULSE_WIDTH = this.TRR_VSR3.N_PULSE_WIDTH;
		this.N_PULSE_WIDTH = this.TRR_VSR3.N_PULSE_WIDTH;
		this.TRR_VSR3_FIRST_PHASE_M_NUM = this.TRR_VSR3.FIRST_PHASE_M_NUM;
		this.FIRST_PHASE_M_NUM = this.TRR_VSR3.FIRST_PHASE_M_NUM;
		this.TRR_VSR3_FIRST_PHASE_N_NUM = this.TRR_VSR3.FIRST_PHASE_N_NUM;
		this.FIRST_PHASE_N_NUM = this.TRR_VSR3.FIRST_PHASE_N_NUM;
		this.TRR_VSR3_SECOND_PHASE_M_Num = this.TRR_VSR3.SECOND_PHASE_M_Num;
		this.SECOND_PHASE_M_Num = this.TRR_VSR3.SECOND_PHASE_M_Num;
		this.TRR_VSR3_SECOND_PHASE_N_Num = this.TRR_VSR3.SECOND_PHASE_N_Num;
		this.SECOND_PHASE_N_Num = this.TRR_VSR3.SECOND_PHASE_N_Num;
      this.TRR_VSR4 = ral_reg_TOP_mmio_TRR_VSR4::type_id::create("TRR_VSR4",,get_full_name());
      this.TRR_VSR4.configure(this, null, "");
      this.TRR_VSR4.build();
      this.default_map.add_reg(this.TRR_VSR4, `UVM_REG_ADDR_WIDTH'h20F0, "RW", 0);
		this.TRR_VSR4_SSO_SYNC_THRESHOLD = this.TRR_VSR4.SSO_SYNC_THRESHOLD;
		this.SSO_SYNC_THRESHOLD = this.TRR_VSR4.SSO_SYNC_THRESHOLD;
		this.TRR_VSR4_SSI_SYNC_THRESHOLD = this.TRR_VSR4.SSI_SYNC_THRESHOLD;
		this.SSI_SYNC_THRESHOLD = this.TRR_VSR4.SSI_SYNC_THRESHOLD;
      this.USB2_VSR2 = ral_reg_TOP_mmio_USB2_VSR2::type_id::create("USB2_VSR2",,get_full_name());
      this.USB2_VSR2.configure(this, null, "");
      this.USB2_VSR2.build();
      this.default_map.add_reg(this.USB2_VSR2, `UVM_REG_ADDR_WIDTH'h20F4, "RW", 0);
		this.USB2_VSR2_VD_DCHBIT = this.USB2_VSR2.VD_DCHBIT;
		this.VD_DCHBIT = this.USB2_VSR2.VD_DCHBIT;
      this.MISC_VSR3 = ral_reg_TOP_mmio_MISC_VSR3::type_id::create("MISC_VSR3",,get_full_name());
      this.MISC_VSR3.configure(this, null, "");
      this.MISC_VSR3.build();
      this.default_map.add_reg(this.MISC_VSR3, `UVM_REG_ADDR_WIDTH'h20F8, "RW", 0);
		this.MISC_VSR3_MSI_EN = this.MISC_VSR3.MSI_EN;
		this.MSI_EN = this.MISC_VSR3.MSI_EN;
		this.MISC_VSR3_HOST_MAX_SPEED = this.MISC_VSR3.HOST_MAX_SPEED;
		this.HOST_MAX_SPEED = this.MISC_VSR3.HOST_MAX_SPEED;
      this.DEV_VSR1 = ral_reg_TOP_mmio_DEV_VSR1::type_id::create("DEV_VSR1",,get_full_name());
      this.DEV_VSR1.configure(this, null, "");
      this.DEV_VSR1.build();
      this.default_map.add_reg(this.DEV_VSR1, `UVM_REG_ADDR_WIDTH'h20FC, "RW", 0);
		this.DEV_VSR1_DEVICE_MODE_EN = this.DEV_VSR1.DEVICE_MODE_EN;
		this.DEVICE_MODE_EN = this.DEV_VSR1.DEVICE_MODE_EN;
		this.DEV_VSR1_DISABLE_ISO_MSE = this.DEV_VSR1.DISABLE_ISO_MSE;
		this.DISABLE_ISO_MSE = this.DEV_VSR1.DISABLE_ISO_MSE;
      this.PME_VSR1 = ral_reg_TOP_mmio_PME_VSR1::type_id::create("PME_VSR1",,get_full_name());
      this.PME_VSR1.configure(this, null, "");
      this.PME_VSR1.build();
      this.default_map.add_reg(this.PME_VSR1, `UVM_REG_ADDR_WIDTH'h2100, "RW", 0);
		this.PME_VSR1_PME_TIMEOUT_COUNTER = this.PME_VSR1.PME_TIMEOUT_COUNTER;
		this.PME_TIMEOUT_COUNTER = this.PME_VSR1.PME_TIMEOUT_COUNTER;
      this.TRR_VSR5 = ral_reg_TOP_mmio_TRR_VSR5::type_id::create("TRR_VSR5",,get_full_name());
      this.TRR_VSR5.configure(this, null, "");
      this.TRR_VSR5.build();
      this.default_map.add_reg(this.TRR_VSR5, `UVM_REG_ADDR_WIDTH'h2104, "RW", 0);
		this.TRR_VSR5_SS_DELAY_ACK = this.TRR_VSR5.SS_DELAY_ACK;
		this.SS_DELAY_ACK = this.TRR_VSR5.SS_DELAY_ACK;
		this.TRR_VSR5_DIS_MULT_IN_SAME_DEV = this.TRR_VSR5.DIS_MULT_IN_SAME_DEV;
		this.DIS_MULT_IN_SAME_DEV = this.TRR_VSR5.DIS_MULT_IN_SAME_DEV;
		this.TRR_VSR5_DIS_MULT_IN_ALL = this.TRR_VSR5.DIS_MULT_IN_ALL;
		this.DIS_MULT_IN_ALL = this.TRR_VSR5.DIS_MULT_IN_ALL;
      this.USER_PARAM = ral_reg_TOP_mmio_USER_PARAM::type_id::create("USER_PARAM",,get_full_name());
      this.USER_PARAM.configure(this, null, "");
      this.USER_PARAM.build();
      this.default_map.add_reg(this.USER_PARAM, `UVM_REG_ADDR_WIDTH'h210C, "RW", 0);
		this.USER_PARAM_DEVICE_VBUS = this.USER_PARAM.DEVICE_VBUS;
		this.DEVICE_VBUS = this.USER_PARAM.DEVICE_VBUS;
   endfunction : build

	`uvm_object_utils(ral_block_TOP_mmio)

endclass : ral_block_TOP_mmio


class ral_sys_TOP extends uvm_reg_block;

   rand ral_block_TOP_mmio mmio;

   `ifdef ASF_EN
   rand ral_block_TOP_asf asf;
   `endif

	function new(string name = "TOP");
		super.new(name);
	endfunction: new

	function void build();
      this.default_map = create_map("", 0, 4, UVM_LITTLE_ENDIAN, 0);

      this.mmio = ral_block_TOP_mmio::type_id::create("mmio",,get_full_name());
      this.mmio.configure(this, "");
      this.mmio.build();
      this.default_map.add_submap(this.mmio.default_map, `UVM_REG_ADDR_WIDTH'h0);

	`ifdef ASF_EN
      this.asf = ral_block_TOP_asf::type_id::create("asf",,get_full_name());
      this.asf.configure(this, "");
      this.asf.build();
      this.default_map.add_submap(this.asf.default_map, `UVM_REG_ADDR_WIDTH'h1000);
	 `endif

	endfunction : build

	`uvm_object_utils(ral_sys_TOP)
endclass : ral_sys_TOP



`endif
