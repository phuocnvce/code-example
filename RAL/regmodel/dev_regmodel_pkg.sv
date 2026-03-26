//***********************************************************************
//    Copyright (c) 2016 Corigine, Inc.
//    All Rights Reserved.
//***********************************************************************
//-----------------------------------------------------------------------
// File:        dev_regmodel_pkg.sv
// Auther:      Yangyang Ren (yangyang.ren@corigine.com)
// Created:     16:45:08, Jan 29, 2021
//-----------------------------------------------------------------------
// Abstract:    ADD DESCRIPTION HERE
//
//-----------------------------------------------------------------------
`ifndef DEV_REGMODEL_PKG_SV
`define DEV_REGMODEL_PKG_SV

`timescale 1ps/1ps

package dev_regmodel_pkg;

  `include "uvm_macros.svh"
  import uvm_pkg::*;
    
  import ausb_pkg::*;
  import ausb_pkg_xactor::*;
  import ausb_pkg_test::*;

  import ausb2_pkg_xactor::*;
  import ausb2_phy_pkg::*;
  import ausb2_pkg_test::*;

//  import aapb_pkg::*;
//  import aahb_pkg::*;
//  //import aahb_pkg_xactor::*;
//  //import aahb_pkg_test::*;

  import aaxi_pkg::*;
  import aaxi_pkg_xactor::*;
  import aaxi_pkg_test::*;

  `include "cor_uvm_debug_macro.svh"

  `include "ral_TOP.sv"
//  `include "reg_model_asf.sv"

endpackage

`endif //DEV_REGMODEL_PKG_SV


