/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Expert(TM) in wire load mode
// Version   : O-2018.06-SP1
// Date      : Thu Oct  8 06:40:18 2026
/////////////////////////////////////////////////////////////


module CLK_GATE ( CLK, CLK_EN, GATED_CLK );
  input CLK, CLK_EN;
  output GATED_CLK;


  TLATNCAX4M U0 ( .E(CLK_EN), .CK(CLK), .ECK(GATED_CLK) );
endmodule


module RST_SYNC_NUM_STAGES2_0 ( CLK, RST, SYNC_RST );
  input CLK, RST;
  output SYNC_RST;
  wire   \SYNC_FF[0] ;

  DFFRQX2M \SYNC_FF_reg[1]  ( .D(\SYNC_FF[0] ), .CK(CLK), .RN(RST), .Q(
        SYNC_RST) );
  DFFRQX2M \SYNC_FF_reg[0]  ( .D(1'b1), .CK(CLK), .RN(RST), .Q(\SYNC_FF[0] )
         );
endmodule


module RST_SYNC_NUM_STAGES2_1 ( CLK, RST, SYNC_RST );
  input CLK, RST;
  output SYNC_RST;
  wire   \SYNC_FF[0] ;

  DFFRQX2M \SYNC_FF_reg[1]  ( .D(\SYNC_FF[0] ), .CK(CLK), .RN(RST), .Q(
        SYNC_RST) );
  DFFRQX2M \SYNC_FF_reg[0]  ( .D(1'b1), .CK(CLK), .RN(RST), .Q(\SYNC_FF[0] )
         );
endmodule


module CLK_DIV_DIV_WIDTH8_0_DW01_inc_0 ( A, SUM );
  input [7:0] A;
  output [7:0] SUM;

  wire   [7:2] carry;

  ADDHX1M U1_1_6 ( .A(A[6]), .B(carry[6]), .CO(carry[7]), .S(SUM[6]) );
  ADDHX1M U1_1_5 ( .A(A[5]), .B(carry[5]), .CO(carry[6]), .S(SUM[5]) );
  ADDHX1M U1_1_4 ( .A(A[4]), .B(carry[4]), .CO(carry[5]), .S(SUM[4]) );
  ADDHX1M U1_1_3 ( .A(A[3]), .B(carry[3]), .CO(carry[4]), .S(SUM[3]) );
  ADDHX1M U1_1_2 ( .A(A[2]), .B(carry[2]), .CO(carry[3]), .S(SUM[2]) );
  ADDHX1M U1_1_1 ( .A(A[1]), .B(A[0]), .CO(carry[2]), .S(SUM[1]) );
  CLKXOR2X2M U1 ( .A(carry[7]), .B(A[7]), .Y(SUM[7]) );
  CLKINVX1M U2 ( .A(A[0]), .Y(SUM[0]) );
endmodule


module CLK_DIV_DIV_WIDTH8_0_DW01_inc_1 ( A, SUM );
  input [7:0] A;
  output [7:0] SUM;

  wire   [7:2] carry;

  ADDHX1M U1_1_6 ( .A(A[6]), .B(carry[6]), .CO(SUM[7]), .S(SUM[6]) );
  ADDHX1M U1_1_4 ( .A(A[4]), .B(carry[4]), .CO(carry[5]), .S(SUM[4]) );
  ADDHX1M U1_1_5 ( .A(A[5]), .B(carry[5]), .CO(carry[6]), .S(SUM[5]) );
  ADDHX1M U1_1_3 ( .A(A[3]), .B(carry[3]), .CO(carry[4]), .S(SUM[3]) );
  ADDHX1M U1_1_2 ( .A(A[2]), .B(carry[2]), .CO(carry[3]), .S(SUM[2]) );
  ADDHX1M U1_1_1 ( .A(A[1]), .B(A[0]), .CO(carry[2]), .S(SUM[1]) );
  CLKINVX1M U1 ( .A(A[0]), .Y(SUM[0]) );
endmodule


module CLK_DIV_DIV_WIDTH8_0 ( i_ref_clk, i_rst_n, i_clk_en, i_div_ratio, 
        o_div_clk );
  input [7:0] i_div_ratio;
  input i_ref_clk, i_rst_n, i_clk_en;
  output o_div_clk;
  wire   N0, div_clk, flag, N16, N17, N18, N19, N20, N21, N22, N23, n22, n23,
         n24, n25, n26, n27, n28, n30, n31, n1, n3, n4, n5, n6, n7, n8, n9,
         n10, n11, n12, n13, n14, n15, n16, n17, n18, n19, n20, n21, n29, n32,
         n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44, n45, n46,
         n47, n48, n49, n50, n51, n52, n53, n54, n55, n56, n57, n58;
  wire   [7:0] half_p;
  wire   [7:0] counter;

  CLK_DIV_DIV_WIDTH8_0_DW01_inc_0 add_56 ( .A(counter), .SUM({N23, N22, N21, 
        N20, N19, N18, N17, N16}) );
  CLK_DIV_DIV_WIDTH8_0_DW01_inc_1 add_17 ( .A({1'b0, i_div_ratio[7:1]}), .SUM(
        half_p) );
  DFFRQX2M div_clk_reg ( .D(n30), .CK(i_ref_clk), .RN(n1), .Q(div_clk) );
  DFFRQX2M flag_reg ( .D(n31), .CK(i_ref_clk), .RN(n1), .Q(flag) );
  DFFRQX2M \counter_reg[7]  ( .D(n28), .CK(i_ref_clk), .RN(n1), .Q(counter[7])
         );
  DFFRQX2M \counter_reg[0]  ( .D(n58), .CK(i_ref_clk), .RN(n1), .Q(counter[0])
         );
  DFFRQX2M \counter_reg[6]  ( .D(n27), .CK(i_ref_clk), .RN(n1), .Q(counter[6])
         );
  DFFRQX2M \counter_reg[5]  ( .D(n26), .CK(i_ref_clk), .RN(n1), .Q(counter[5])
         );
  DFFRQX2M \counter_reg[4]  ( .D(n25), .CK(i_ref_clk), .RN(n1), .Q(counter[4])
         );
  DFFRQX2M \counter_reg[3]  ( .D(n24), .CK(i_ref_clk), .RN(n1), .Q(counter[3])
         );
  DFFRQX2M \counter_reg[2]  ( .D(n23), .CK(i_ref_clk), .RN(n1), .Q(counter[2])
         );
  DFFRQX2M \counter_reg[1]  ( .D(n22), .CK(i_ref_clk), .RN(n1), .Q(counter[1])
         );
  CLKMX2X12M U3 ( .A(div_clk), .B(i_ref_clk), .S0(N0), .Y(o_div_clk) );
  NOR4BX4M U4 ( .AN(n57), .B(i_div_ratio[2]), .C(i_div_ratio[3]), .D(
        i_div_ratio[1]), .Y(N0) );
  NOR3X12M U5 ( .A(n14), .B(N0), .C(n20), .Y(n6) );
  OAI2BB2XLM U7 ( .B0(i_clk_en), .B1(n35), .A0N(N17), .A1N(n6), .Y(n22) );
  OAI2BB2XLM U8 ( .B0(i_clk_en), .B1(n34), .A0N(N18), .A1N(n6), .Y(n23) );
  OAI2BB2XLM U9 ( .B0(i_clk_en), .B1(n33), .A0N(N19), .A1N(n6), .Y(n24) );
  OAI2BB2XLM U10 ( .B0(i_clk_en), .B1(n32), .A0N(N20), .A1N(n6), .Y(n25) );
  OAI2BB2XLM U11 ( .B0(i_clk_en), .B1(n29), .A0N(N21), .A1N(n6), .Y(n26) );
  OAI2BB2XLM U12 ( .B0(i_clk_en), .B1(n21), .A0N(N22), .A1N(n6), .Y(n27) );
  OAI21XLM U13 ( .A0(i_clk_en), .A1(n4), .B0(n5), .Y(n58) );
  INVX2M U14 ( .A(flag), .Y(n8) );
  AO22XLM U15 ( .A0(n14), .A1(counter[7]), .B0(N23), .B1(n6), .Y(n28) );
  MXI2XLM U16 ( .A(n8), .B(n9), .S0(n10), .Y(n31) );
  NAND2BXLM U17 ( .AN(n13), .B(n8), .Y(n9) );
  INVX4M U18 ( .A(n3), .Y(n1) );
  INVX2M U19 ( .A(i_rst_n), .Y(n3) );
  AOI21X1M U20 ( .A0(N16), .A1(n6), .B0(n7), .Y(n5) );
  AOI31X1M U21 ( .A0(n11), .A1(n12), .A2(n13), .B0(n14), .Y(n10) );
  NAND3X1M U22 ( .A(i_div_ratio[0]), .B(n12), .C(n15), .Y(n13) );
  MXI2X1M U23 ( .A(n16), .B(n17), .S0(n8), .Y(n15) );
  OR2X1M U24 ( .A(n18), .B(n19), .Y(n17) );
  CLKXOR2X2M U25 ( .A(div_clk), .B(n7), .Y(n30) );
  AND3X1M U26 ( .A(n20), .B(n12), .C(i_clk_en), .Y(n7) );
  CLKINVX1M U27 ( .A(N0), .Y(n12) );
  CLKNAND2X2M U28 ( .A(n36), .B(n11), .Y(n20) );
  CLKNAND2X2M U29 ( .A(n37), .B(n38), .Y(n11) );
  MXI2X1M U30 ( .A(n37), .B(n39), .S0(n8), .Y(n36) );
  NOR3X1M U31 ( .A(n38), .B(n19), .C(n18), .Y(n39) );
  NAND4X1M U32 ( .A(n40), .B(n41), .C(n42), .D(n43), .Y(n18) );
  XNOR2X1M U33 ( .A(counter[0]), .B(half_p[0]), .Y(n43) );
  XNOR2X1M U34 ( .A(counter[1]), .B(half_p[1]), .Y(n42) );
  XNOR2X1M U35 ( .A(counter[2]), .B(half_p[2]), .Y(n41) );
  XNOR2X1M U36 ( .A(counter[7]), .B(half_p[7]), .Y(n40) );
  NAND4X1M U37 ( .A(n44), .B(n45), .C(n46), .D(n47), .Y(n19) );
  XNOR2X1M U38 ( .A(counter[3]), .B(half_p[3]), .Y(n47) );
  XNOR2X1M U39 ( .A(counter[4]), .B(half_p[4]), .Y(n46) );
  XNOR2X1M U40 ( .A(counter[5]), .B(half_p[5]), .Y(n45) );
  XNOR2X1M U41 ( .A(counter[6]), .B(half_p[6]), .Y(n44) );
  CLKINVX1M U42 ( .A(i_div_ratio[0]), .Y(n38) );
  CLKINVX1M U43 ( .A(n16), .Y(n37) );
  CLKNAND2X2M U44 ( .A(n48), .B(n49), .Y(n16) );
  NOR4X1M U45 ( .A(counter[7]), .B(n50), .C(n51), .D(n52), .Y(n49) );
  XNOR2X1M U46 ( .A(i_div_ratio[3]), .B(n34), .Y(n52) );
  CLKINVX1M U47 ( .A(counter[2]), .Y(n34) );
  XNOR2X1M U48 ( .A(i_div_ratio[2]), .B(n35), .Y(n51) );
  XNOR2X1M U49 ( .A(i_div_ratio[1]), .B(n4), .Y(n50) );
  CLKINVX1M U50 ( .A(counter[0]), .Y(n4) );
  NOR4X1M U51 ( .A(n53), .B(n54), .C(n55), .D(n56), .Y(n48) );
  XNOR2X1M U52 ( .A(i_div_ratio[7]), .B(n21), .Y(n56) );
  CLKINVX1M U53 ( .A(counter[6]), .Y(n21) );
  XNOR2X1M U54 ( .A(i_div_ratio[6]), .B(n29), .Y(n55) );
  CLKINVX1M U55 ( .A(counter[5]), .Y(n29) );
  XNOR2X1M U56 ( .A(i_div_ratio[5]), .B(n32), .Y(n54) );
  CLKINVX1M U57 ( .A(counter[4]), .Y(n32) );
  XNOR2X1M U58 ( .A(i_div_ratio[4]), .B(n33), .Y(n53) );
  CLKINVX1M U59 ( .A(counter[3]), .Y(n33) );
  CLKINVX1M U60 ( .A(i_clk_en), .Y(n14) );
  CLKINVX1M U61 ( .A(counter[1]), .Y(n35) );
  NOR4X1M U62 ( .A(i_div_ratio[7]), .B(i_div_ratio[6]), .C(i_div_ratio[5]), 
        .D(i_div_ratio[4]), .Y(n57) );
endmodule


module CLK_DIV_DIV_WIDTH8_1_DW01_inc_0 ( A, SUM );
  input [7:0] A;
  output [7:0] SUM;

  wire   [7:2] carry;

  ADDHX1M U1_1_6 ( .A(A[6]), .B(carry[6]), .CO(carry[7]), .S(SUM[6]) );
  ADDHX1M U1_1_5 ( .A(A[5]), .B(carry[5]), .CO(carry[6]), .S(SUM[5]) );
  ADDHX1M U1_1_4 ( .A(A[4]), .B(carry[4]), .CO(carry[5]), .S(SUM[4]) );
  ADDHX1M U1_1_3 ( .A(A[3]), .B(carry[3]), .CO(carry[4]), .S(SUM[3]) );
  ADDHX1M U1_1_2 ( .A(A[2]), .B(carry[2]), .CO(carry[3]), .S(SUM[2]) );
  ADDHX1M U1_1_1 ( .A(A[1]), .B(A[0]), .CO(carry[2]), .S(SUM[1]) );
  CLKXOR2X2M U1 ( .A(carry[7]), .B(A[7]), .Y(SUM[7]) );
  CLKINVX1M U2 ( .A(A[0]), .Y(SUM[0]) );
endmodule


module CLK_DIV_DIV_WIDTH8_1_DW01_inc_1 ( A, SUM );
  input [7:0] A;
  output [7:0] SUM;

  wire   [7:2] carry;

  ADDHX1M U1_1_6 ( .A(A[6]), .B(carry[6]), .CO(SUM[7]), .S(SUM[6]) );
  ADDHX1M U1_1_5 ( .A(A[5]), .B(carry[5]), .CO(carry[6]), .S(SUM[5]) );
  ADDHX1M U1_1_4 ( .A(A[4]), .B(carry[4]), .CO(carry[5]), .S(SUM[4]) );
  ADDHX1M U1_1_2 ( .A(A[2]), .B(carry[2]), .CO(carry[3]), .S(SUM[2]) );
  ADDHX1M U1_1_3 ( .A(A[3]), .B(carry[3]), .CO(carry[4]), .S(SUM[3]) );
  ADDHX1M U1_1_1 ( .A(A[1]), .B(A[0]), .CO(carry[2]), .S(SUM[1]) );
  CLKINVX1M U1 ( .A(A[0]), .Y(SUM[0]) );
endmodule


module CLK_DIV_DIV_WIDTH8_1 ( i_ref_clk, i_rst_n, i_clk_en, i_div_ratio, 
        o_div_clk );
  input [7:0] i_div_ratio;
  input i_ref_clk, i_rst_n, i_clk_en;
  output o_div_clk;
  wire   N0, div_clk, N16, N17, N18, N19, N20, N21, N22, N23, n1, n3, n4, n5,
         n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18, n19, n20,
         n21, n29, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43,
         n44, n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55, n56, n57,
         n58, n59, n60, n61, n62, n63, n64, n65, n66, n67;
  wire   [7:0] half_p;
  wire   [7:0] counter;

  CLK_DIV_DIV_WIDTH8_1_DW01_inc_0 add_56 ( .A(counter), .SUM({N23, N22, N21, 
        N20, N19, N18, N17, N16}) );
  CLK_DIV_DIV_WIDTH8_1_DW01_inc_1 add_17 ( .A({1'b0, i_div_ratio[7:1]}), .SUM(
        half_p) );
  DFFRX1M flag_reg ( .D(n59), .CK(i_ref_clk), .RN(n1), .QN(n8) );
  DFFRX1M \counter_reg[7]  ( .D(n61), .CK(i_ref_clk), .RN(n1), .Q(counter[7])
         );
  DFFRX1M \counter_reg[6]  ( .D(n62), .CK(i_ref_clk), .RN(n1), .Q(counter[6]), 
        .QN(n21) );
  DFFRX1M \counter_reg[5]  ( .D(n63), .CK(i_ref_clk), .RN(n1), .Q(counter[5]), 
        .QN(n29) );
  DFFRX1M \counter_reg[4]  ( .D(n64), .CK(i_ref_clk), .RN(n1), .Q(counter[4]), 
        .QN(n32) );
  DFFRX1M \counter_reg[3]  ( .D(n65), .CK(i_ref_clk), .RN(n1), .Q(counter[3]), 
        .QN(n33) );
  DFFRX1M \counter_reg[2]  ( .D(n66), .CK(i_ref_clk), .RN(n1), .Q(counter[2]), 
        .QN(n34) );
  DFFRX1M \counter_reg[1]  ( .D(n67), .CK(i_ref_clk), .RN(n1), .Q(counter[1]), 
        .QN(n35) );
  DFFRX1M div_clk_reg ( .D(n60), .CK(i_ref_clk), .RN(n1), .Q(div_clk) );
  DFFRX1M \counter_reg[0]  ( .D(n58), .CK(i_ref_clk), .RN(n1), .Q(counter[0]), 
        .QN(n4) );
  MX2X8M U3 ( .A(div_clk), .B(i_ref_clk), .S0(N0), .Y(o_div_clk) );
  MXI2XLM U4 ( .A(n37), .B(n39), .S0(n8), .Y(n36) );
  NOR4BX4M U5 ( .AN(n57), .B(i_div_ratio[2]), .C(i_div_ratio[3]), .D(
        i_div_ratio[1]), .Y(N0) );
  NOR3X12M U7 ( .A(n14), .B(N0), .C(n20), .Y(n6) );
  OAI2BB2XLM U8 ( .B0(i_clk_en), .B1(n35), .A0N(N17), .A1N(n6), .Y(n67) );
  OAI2BB2XLM U9 ( .B0(i_clk_en), .B1(n34), .A0N(N18), .A1N(n6), .Y(n66) );
  OAI2BB2XLM U10 ( .B0(i_clk_en), .B1(n33), .A0N(N19), .A1N(n6), .Y(n65) );
  OAI2BB2XLM U11 ( .B0(i_clk_en), .B1(n32), .A0N(N20), .A1N(n6), .Y(n64) );
  OAI2BB2XLM U12 ( .B0(i_clk_en), .B1(n29), .A0N(N21), .A1N(n6), .Y(n63) );
  OAI2BB2XLM U13 ( .B0(i_clk_en), .B1(n21), .A0N(N22), .A1N(n6), .Y(n62) );
  OAI21XLM U14 ( .A0(i_clk_en), .A1(n4), .B0(n5), .Y(n58) );
  AO22XLM U15 ( .A0(n14), .A1(counter[7]), .B0(N23), .B1(n6), .Y(n61) );
  INVX4M U16 ( .A(n3), .Y(n1) );
  INVX2M U17 ( .A(i_rst_n), .Y(n3) );
  AOI21X1M U18 ( .A0(N16), .A1(n6), .B0(n7), .Y(n5) );
  MXI2X1M U19 ( .A(n8), .B(n9), .S0(n10), .Y(n59) );
  AOI31X1M U20 ( .A0(n11), .A1(n12), .A2(n13), .B0(n14), .Y(n10) );
  NAND2BX1M U21 ( .AN(n13), .B(n8), .Y(n9) );
  NAND3X1M U22 ( .A(i_div_ratio[0]), .B(n12), .C(n15), .Y(n13) );
  MXI2X1M U23 ( .A(n16), .B(n17), .S0(n8), .Y(n15) );
  OR2X1M U24 ( .A(n18), .B(n19), .Y(n17) );
  CLKXOR2X2M U25 ( .A(div_clk), .B(n7), .Y(n60) );
  AND3X1M U26 ( .A(n20), .B(n12), .C(i_clk_en), .Y(n7) );
  CLKINVX1M U27 ( .A(N0), .Y(n12) );
  CLKNAND2X2M U28 ( .A(n36), .B(n11), .Y(n20) );
  CLKNAND2X2M U29 ( .A(n37), .B(n38), .Y(n11) );
  NOR3X1M U30 ( .A(n38), .B(n19), .C(n18), .Y(n39) );
  NAND4X1M U31 ( .A(n40), .B(n41), .C(n42), .D(n43), .Y(n18) );
  XNOR2X1M U32 ( .A(counter[0]), .B(half_p[0]), .Y(n43) );
  XNOR2X1M U33 ( .A(counter[1]), .B(half_p[1]), .Y(n42) );
  XNOR2X1M U34 ( .A(counter[2]), .B(half_p[2]), .Y(n41) );
  XNOR2X1M U35 ( .A(counter[7]), .B(half_p[7]), .Y(n40) );
  NAND4X1M U36 ( .A(n44), .B(n45), .C(n46), .D(n47), .Y(n19) );
  XNOR2X1M U37 ( .A(counter[3]), .B(half_p[3]), .Y(n47) );
  XNOR2X1M U38 ( .A(counter[4]), .B(half_p[4]), .Y(n46) );
  XNOR2X1M U39 ( .A(counter[5]), .B(half_p[5]), .Y(n45) );
  XNOR2X1M U40 ( .A(counter[6]), .B(half_p[6]), .Y(n44) );
  CLKINVX1M U41 ( .A(i_div_ratio[0]), .Y(n38) );
  CLKINVX1M U42 ( .A(n16), .Y(n37) );
  CLKNAND2X2M U43 ( .A(n48), .B(n49), .Y(n16) );
  NOR4X1M U44 ( .A(counter[7]), .B(n50), .C(n51), .D(n52), .Y(n49) );
  XNOR2X1M U45 ( .A(i_div_ratio[3]), .B(n34), .Y(n52) );
  XNOR2X1M U46 ( .A(i_div_ratio[2]), .B(n35), .Y(n51) );
  XNOR2X1M U47 ( .A(i_div_ratio[1]), .B(n4), .Y(n50) );
  NOR4X1M U48 ( .A(n53), .B(n54), .C(n55), .D(n56), .Y(n48) );
  XNOR2X1M U49 ( .A(i_div_ratio[7]), .B(n21), .Y(n56) );
  XNOR2X1M U50 ( .A(i_div_ratio[6]), .B(n29), .Y(n55) );
  XNOR2X1M U51 ( .A(i_div_ratio[5]), .B(n32), .Y(n54) );
  XNOR2X1M U52 ( .A(i_div_ratio[4]), .B(n33), .Y(n53) );
  CLKINVX1M U53 ( .A(i_clk_en), .Y(n14) );
  NOR4X1M U54 ( .A(i_div_ratio[7]), .B(i_div_ratio[6]), .C(i_div_ratio[5]), 
        .D(i_div_ratio[4]), .Y(n57) );
endmodule


module DATA_SYNC_BUS_WIDTH8_NUM_STAGES2 ( CLK, RST, Unsync_bus, Bus_enable, 
        Sync_bus, Enable_pulse );
  input [7:0] Unsync_bus;
  output [7:0] Sync_bus;
  input CLK, RST, Bus_enable;
  output Enable_pulse;
  wire   enable_flop, n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13;
  wire   [1:0] enable_flops;

  DFFRQX2M enable_flop_reg ( .D(enable_flops[1]), .CK(CLK), .RN(n11), .Q(
        enable_flop) );
  DFFRQX2M \enable_flops_reg[1]  ( .D(enable_flops[0]), .CK(CLK), .RN(n11), 
        .Q(enable_flops[1]) );
  DFFRQX2M \Sync_bus_reg[7]  ( .D(n9), .CK(CLK), .RN(n11), .Q(Sync_bus[7]) );
  DFFRQX2M \Sync_bus_reg[4]  ( .D(n6), .CK(CLK), .RN(n11), .Q(Sync_bus[4]) );
  DFFRQX2M \Sync_bus_reg[5]  ( .D(n7), .CK(CLK), .RN(n11), .Q(Sync_bus[5]) );
  DFFRQX2M \Sync_bus_reg[6]  ( .D(n8), .CK(CLK), .RN(n11), .Q(Sync_bus[6]) );
  DFFRQX2M \Sync_bus_reg[3]  ( .D(n5), .CK(CLK), .RN(n11), .Q(Sync_bus[3]) );
  DFFRQX2M \Sync_bus_reg[0]  ( .D(n2), .CK(CLK), .RN(n11), .Q(Sync_bus[0]) );
  DFFRQX2M \Sync_bus_reg[1]  ( .D(n3), .CK(CLK), .RN(n11), .Q(Sync_bus[1]) );
  DFFRQX2M \Sync_bus_reg[2]  ( .D(n4), .CK(CLK), .RN(n11), .Q(Sync_bus[2]) );
  DFFRQX2M Enable_pulse_reg ( .D(n13), .CK(CLK), .RN(n11), .Q(Enable_pulse) );
  DFFRQX2M \enable_flops_reg[0]  ( .D(Bus_enable), .CK(CLK), .RN(n11), .Q(
        enable_flops[0]) );
  INVX4M U3 ( .A(n10), .Y(n13) );
  INVX4M U4 ( .A(n12), .Y(n11) );
  INVX2M U5 ( .A(RST), .Y(n12) );
  BUFX4M U6 ( .A(n1), .Y(n10) );
  NAND2BX2M U7 ( .AN(enable_flop), .B(enable_flops[1]), .Y(n1) );
  AO22X1M U8 ( .A0(Unsync_bus[2]), .A1(n13), .B0(Sync_bus[2]), .B1(n10), .Y(n4) );
  AO22X1M U9 ( .A0(Unsync_bus[6]), .A1(n13), .B0(Sync_bus[6]), .B1(n10), .Y(n8) );
  AO22X1M U10 ( .A0(Unsync_bus[1]), .A1(n13), .B0(Sync_bus[1]), .B1(n10), .Y(
        n3) );
  AO22X1M U11 ( .A0(Unsync_bus[5]), .A1(n13), .B0(Sync_bus[5]), .B1(n10), .Y(
        n7) );
  AO22X1M U12 ( .A0(Unsync_bus[0]), .A1(n13), .B0(Sync_bus[0]), .B1(n10), .Y(
        n2) );
  AO22X1M U13 ( .A0(Unsync_bus[3]), .A1(n13), .B0(Sync_bus[3]), .B1(n10), .Y(
        n5) );
  AO22X1M U14 ( .A0(Unsync_bus[4]), .A1(n13), .B0(Sync_bus[4]), .B1(n10), .Y(
        n6) );
  AO22X1M U15 ( .A0(Unsync_bus[7]), .A1(n13), .B0(Sync_bus[7]), .B1(n10), .Y(
        n9) );
endmodule


module FIFO_MEM ( w_clk, w_rst, w_clk_en, wr_data, w_addr, r_addr, rd_data );
  input [7:0] wr_data;
  input [2:0] w_addr;
  input [2:0] r_addr;
  output [7:0] rd_data;
  input w_clk, w_rst, w_clk_en;
  wire   N10, N11, N12, \memory[7][7] , \memory[7][6] , \memory[7][5] ,
         \memory[7][4] , \memory[7][3] , \memory[7][2] , \memory[7][1] ,
         \memory[7][0] , \memory[6][7] , \memory[6][6] , \memory[6][5] ,
         \memory[6][4] , \memory[6][3] , \memory[6][2] , \memory[6][1] ,
         \memory[6][0] , \memory[5][7] , \memory[5][6] , \memory[5][5] ,
         \memory[5][4] , \memory[5][3] , \memory[5][2] , \memory[5][1] ,
         \memory[5][0] , \memory[4][7] , \memory[4][6] , \memory[4][5] ,
         \memory[4][4] , \memory[4][3] , \memory[4][2] , \memory[4][1] ,
         \memory[4][0] , \memory[3][7] , \memory[3][6] , \memory[3][5] ,
         \memory[3][4] , \memory[3][3] , \memory[3][2] , \memory[3][1] ,
         \memory[3][0] , \memory[2][7] , \memory[2][6] , \memory[2][5] ,
         \memory[2][4] , \memory[2][3] , \memory[2][2] , \memory[2][1] ,
         \memory[2][0] , \memory[1][7] , \memory[1][6] , \memory[1][5] ,
         \memory[1][4] , \memory[1][3] , \memory[1][2] , \memory[1][1] ,
         \memory[1][0] , \memory[0][7] , \memory[0][6] , \memory[0][5] ,
         \memory[0][4] , \memory[0][3] , \memory[0][2] , \memory[0][1] ,
         \memory[0][0] , n11, n12, n13, n14, n15, n16, n17, n18, n19, n20, n21,
         n22, n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34, n35,
         n36, n37, n38, n39, n40, n41, n42, n43, n44, n45, n46, n47, n48, n49,
         n50, n51, n52, n53, n54, n55, n56, n57, n58, n59, n60, n61, n62, n63,
         n64, n65, n66, n67, n68, n69, n70, n71, n72, n73, n74, n75, n76, n77,
         n78, n79, n80, n81, n82, n83, n84, n1, n2, n3, n4, n5, n6, n7, n8, n9,
         n10, n85, n86, n87, n88, n89, n90, n91, n92, n93, n94, n95, n96, n97,
         n98, n99, n100, n101, n102, n103, n104, n105, n106, n107, n108, n109,
         n110, n111, n112, n113, n114, n115, n116, n117, n118, n119, n120,
         n121, n122, n123, n124, n125, n126, n127, n128, n129, n130, n131,
         n132, n133, n134, n135, n136, n137, n138, n139, n140, n141, n142,
         n143, n144, n145;
  assign N10 = r_addr[0];
  assign N11 = r_addr[1];
  assign N12 = r_addr[2];

  DFFRQX2M \memory_reg[1][7]  ( .D(n36), .CK(w_clk), .RN(n133), .Q(
        \memory[1][7] ) );
  DFFRQX2M \memory_reg[1][6]  ( .D(n35), .CK(w_clk), .RN(n130), .Q(
        \memory[1][6] ) );
  DFFRQX2M \memory_reg[1][5]  ( .D(n34), .CK(w_clk), .RN(n131), .Q(
        \memory[1][5] ) );
  DFFRQX2M \memory_reg[1][4]  ( .D(n33), .CK(w_clk), .RN(n133), .Q(
        \memory[1][4] ) );
  DFFRQX2M \memory_reg[1][3]  ( .D(n32), .CK(w_clk), .RN(n130), .Q(
        \memory[1][3] ) );
  DFFRQX2M \memory_reg[1][2]  ( .D(n31), .CK(w_clk), .RN(n131), .Q(
        \memory[1][2] ) );
  DFFRQX2M \memory_reg[1][1]  ( .D(n30), .CK(w_clk), .RN(n133), .Q(
        \memory[1][1] ) );
  DFFRQX2M \memory_reg[1][0]  ( .D(n29), .CK(w_clk), .RN(w_rst), .Q(
        \memory[1][0] ) );
  DFFRQX2M \memory_reg[0][7]  ( .D(n28), .CK(w_clk), .RN(w_rst), .Q(
        \memory[0][7] ) );
  DFFRQX2M \memory_reg[0][6]  ( .D(n27), .CK(w_clk), .RN(n134), .Q(
        \memory[0][6] ) );
  DFFRQX2M \memory_reg[0][5]  ( .D(n26), .CK(w_clk), .RN(n132), .Q(
        \memory[0][5] ) );
  DFFRQX2M \memory_reg[0][4]  ( .D(n25), .CK(w_clk), .RN(n134), .Q(
        \memory[0][4] ) );
  DFFRQX2M \memory_reg[0][3]  ( .D(n24), .CK(w_clk), .RN(n132), .Q(
        \memory[0][3] ) );
  DFFRQX2M \memory_reg[0][2]  ( .D(n23), .CK(w_clk), .RN(n132), .Q(
        \memory[0][2] ) );
  DFFRQX2M \memory_reg[0][1]  ( .D(n22), .CK(w_clk), .RN(n134), .Q(
        \memory[0][1] ) );
  DFFRQX2M \memory_reg[0][0]  ( .D(n21), .CK(w_clk), .RN(n132), .Q(
        \memory[0][0] ) );
  DFFRQX2M \memory_reg[5][7]  ( .D(n68), .CK(w_clk), .RN(n131), .Q(
        \memory[5][7] ) );
  DFFRQX2M \memory_reg[5][6]  ( .D(n67), .CK(w_clk), .RN(n131), .Q(
        \memory[5][6] ) );
  DFFRQX2M \memory_reg[5][5]  ( .D(n66), .CK(w_clk), .RN(n131), .Q(
        \memory[5][5] ) );
  DFFRQX2M \memory_reg[5][4]  ( .D(n65), .CK(w_clk), .RN(n131), .Q(
        \memory[5][4] ) );
  DFFRQX2M \memory_reg[5][3]  ( .D(n64), .CK(w_clk), .RN(n131), .Q(
        \memory[5][3] ) );
  DFFRQX2M \memory_reg[5][2]  ( .D(n63), .CK(w_clk), .RN(n131), .Q(
        \memory[5][2] ) );
  DFFRQX2M \memory_reg[5][1]  ( .D(n62), .CK(w_clk), .RN(n131), .Q(
        \memory[5][1] ) );
  DFFRQX2M \memory_reg[5][0]  ( .D(n61), .CK(w_clk), .RN(n131), .Q(
        \memory[5][0] ) );
  DFFRQX2M \memory_reg[4][7]  ( .D(n60), .CK(w_clk), .RN(n132), .Q(
        \memory[4][7] ) );
  DFFRQX2M \memory_reg[4][6]  ( .D(n59), .CK(w_clk), .RN(n132), .Q(
        \memory[4][6] ) );
  DFFRQX2M \memory_reg[4][5]  ( .D(n58), .CK(w_clk), .RN(n132), .Q(
        \memory[4][5] ) );
  DFFRQX2M \memory_reg[4][4]  ( .D(n57), .CK(w_clk), .RN(n132), .Q(
        \memory[4][4] ) );
  DFFRQX2M \memory_reg[4][3]  ( .D(n56), .CK(w_clk), .RN(n132), .Q(
        \memory[4][3] ) );
  DFFRQX2M \memory_reg[4][2]  ( .D(n55), .CK(w_clk), .RN(n132), .Q(
        \memory[4][2] ) );
  DFFRQX2M \memory_reg[4][1]  ( .D(n54), .CK(w_clk), .RN(n132), .Q(
        \memory[4][1] ) );
  DFFRQX2M \memory_reg[4][0]  ( .D(n53), .CK(w_clk), .RN(n132), .Q(
        \memory[4][0] ) );
  DFFRQX2M \memory_reg[7][7]  ( .D(n84), .CK(w_clk), .RN(n130), .Q(
        \memory[7][7] ) );
  DFFRQX2M \memory_reg[7][6]  ( .D(n83), .CK(w_clk), .RN(n130), .Q(
        \memory[7][6] ) );
  DFFRQX2M \memory_reg[7][5]  ( .D(n82), .CK(w_clk), .RN(n130), .Q(
        \memory[7][5] ) );
  DFFRQX2M \memory_reg[7][4]  ( .D(n81), .CK(w_clk), .RN(n130), .Q(
        \memory[7][4] ) );
  DFFRQX2M \memory_reg[7][3]  ( .D(n80), .CK(w_clk), .RN(n130), .Q(
        \memory[7][3] ) );
  DFFRQX2M \memory_reg[7][2]  ( .D(n79), .CK(w_clk), .RN(n130), .Q(
        \memory[7][2] ) );
  DFFRQX2M \memory_reg[7][1]  ( .D(n78), .CK(w_clk), .RN(n130), .Q(
        \memory[7][1] ) );
  DFFRQX2M \memory_reg[7][0]  ( .D(n77), .CK(w_clk), .RN(n130), .Q(
        \memory[7][0] ) );
  DFFRQX2M \memory_reg[6][7]  ( .D(n76), .CK(w_clk), .RN(n130), .Q(
        \memory[6][7] ) );
  DFFRQX2M \memory_reg[6][6]  ( .D(n75), .CK(w_clk), .RN(n130), .Q(
        \memory[6][6] ) );
  DFFRQX2M \memory_reg[6][5]  ( .D(n74), .CK(w_clk), .RN(n130), .Q(
        \memory[6][5] ) );
  DFFRQX2M \memory_reg[6][4]  ( .D(n73), .CK(w_clk), .RN(n130), .Q(
        \memory[6][4] ) );
  DFFRQX2M \memory_reg[6][3]  ( .D(n72), .CK(w_clk), .RN(n131), .Q(
        \memory[6][3] ) );
  DFFRQX2M \memory_reg[6][2]  ( .D(n71), .CK(w_clk), .RN(n131), .Q(
        \memory[6][2] ) );
  DFFRQX2M \memory_reg[6][1]  ( .D(n70), .CK(w_clk), .RN(n131), .Q(
        \memory[6][1] ) );
  DFFRQX2M \memory_reg[6][0]  ( .D(n69), .CK(w_clk), .RN(n131), .Q(
        \memory[6][0] ) );
  DFFRQX2M \memory_reg[3][7]  ( .D(n52), .CK(w_clk), .RN(n132), .Q(
        \memory[3][7] ) );
  DFFRQX2M \memory_reg[3][6]  ( .D(n51), .CK(w_clk), .RN(n132), .Q(
        \memory[3][6] ) );
  DFFRQX2M \memory_reg[3][5]  ( .D(n50), .CK(w_clk), .RN(n132), .Q(
        \memory[3][5] ) );
  DFFRQX2M \memory_reg[3][4]  ( .D(n49), .CK(w_clk), .RN(n132), .Q(
        \memory[3][4] ) );
  DFFRQX2M \memory_reg[3][3]  ( .D(n48), .CK(w_clk), .RN(n133), .Q(
        \memory[3][3] ) );
  DFFRQX2M \memory_reg[3][2]  ( .D(n47), .CK(w_clk), .RN(n133), .Q(
        \memory[3][2] ) );
  DFFRQX2M \memory_reg[3][1]  ( .D(n46), .CK(w_clk), .RN(n133), .Q(
        \memory[3][1] ) );
  DFFRQX2M \memory_reg[3][0]  ( .D(n45), .CK(w_clk), .RN(n133), .Q(
        \memory[3][0] ) );
  DFFRQX2M \memory_reg[2][7]  ( .D(n44), .CK(w_clk), .RN(n133), .Q(
        \memory[2][7] ) );
  DFFRQX2M \memory_reg[2][6]  ( .D(n43), .CK(w_clk), .RN(n133), .Q(
        \memory[2][6] ) );
  DFFRQX2M \memory_reg[2][5]  ( .D(n42), .CK(w_clk), .RN(n133), .Q(
        \memory[2][5] ) );
  DFFRQX2M \memory_reg[2][4]  ( .D(n41), .CK(w_clk), .RN(n133), .Q(
        \memory[2][4] ) );
  DFFRQX2M \memory_reg[2][3]  ( .D(n40), .CK(w_clk), .RN(n133), .Q(
        \memory[2][3] ) );
  DFFRQX2M \memory_reg[2][2]  ( .D(n39), .CK(w_clk), .RN(n133), .Q(
        \memory[2][2] ) );
  DFFRQX2M \memory_reg[2][1]  ( .D(n38), .CK(w_clk), .RN(n133), .Q(
        \memory[2][1] ) );
  DFFRQX2M \memory_reg[2][0]  ( .D(n37), .CK(w_clk), .RN(n133), .Q(
        \memory[2][0] ) );
  OAI22X2M U2 ( .A0(n113), .A1(n4), .B0(n114), .B1(n3), .Y(rd_data[0]) );
  AOI221X1M U3 ( .A0(\memory[4][0] ), .A1(n116), .B0(\memory[6][0] ), .B1(n117), .C0(n2), .Y(n3) );
  AOI221X1M U4 ( .A0(\memory[5][0] ), .A1(n116), .B0(\memory[7][0] ), .B1(n117), .C0(n1), .Y(n4) );
  OAI22X2M U5 ( .A0(n113), .A1(n8), .B0(n114), .B1(n7), .Y(rd_data[1]) );
  AOI221X1M U6 ( .A0(\memory[4][1] ), .A1(n116), .B0(\memory[6][1] ), .B1(n117), .C0(n6), .Y(n7) );
  AOI221X1M U7 ( .A0(\memory[5][1] ), .A1(n116), .B0(\memory[7][1] ), .B1(n117), .C0(n5), .Y(n8) );
  OAI22X2M U8 ( .A0(n113), .A1(n90), .B0(n114), .B1(n89), .Y(rd_data[3]) );
  AOI221X1M U9 ( .A0(\memory[4][3] ), .A1(n116), .B0(\memory[6][3] ), .B1(n117), .C0(n88), .Y(n89) );
  AOI221X1M U10 ( .A0(\memory[5][3] ), .A1(n116), .B0(\memory[7][3] ), .B1(
        n117), .C0(n87), .Y(n90) );
  OAI22X2M U11 ( .A0(n113), .A1(n86), .B0(n114), .B1(n85), .Y(rd_data[2]) );
  AOI221X1M U12 ( .A0(\memory[4][2] ), .A1(n116), .B0(\memory[6][2] ), .B1(
        n117), .C0(n10), .Y(n85) );
  AOI221X1M U13 ( .A0(\memory[5][2] ), .A1(n116), .B0(\memory[7][2] ), .B1(
        n117), .C0(n9), .Y(n86) );
  OAI22X2M U14 ( .A0(n113), .A1(n94), .B0(n114), .B1(n93), .Y(rd_data[4]) );
  AOI221X1M U15 ( .A0(\memory[4][4] ), .A1(n115), .B0(\memory[6][4] ), .B1(
        n117), .C0(n92), .Y(n93) );
  AOI221X1M U16 ( .A0(\memory[5][4] ), .A1(n115), .B0(\memory[7][4] ), .B1(
        n117), .C0(n91), .Y(n94) );
  OAI22X2M U17 ( .A0(n113), .A1(n98), .B0(n114), .B1(n97), .Y(rd_data[5]) );
  AOI221X1M U18 ( .A0(\memory[4][5] ), .A1(n115), .B0(\memory[6][5] ), .B1(
        n117), .C0(n96), .Y(n97) );
  AOI221X1M U19 ( .A0(\memory[5][5] ), .A1(n115), .B0(\memory[7][5] ), .B1(
        n117), .C0(n95), .Y(n98) );
  OAI22X2M U20 ( .A0(n113), .A1(n102), .B0(n114), .B1(n101), .Y(rd_data[6]) );
  AOI221X1M U21 ( .A0(\memory[4][6] ), .A1(n115), .B0(\memory[6][6] ), .B1(
        n117), .C0(n100), .Y(n101) );
  AOI221X1M U22 ( .A0(\memory[5][6] ), .A1(n115), .B0(\memory[7][6] ), .B1(
        n117), .C0(n99), .Y(n102) );
  OAI22X2M U23 ( .A0(n110), .A1(n113), .B0(n114), .B1(n109), .Y(rd_data[7]) );
  AOI221X1M U24 ( .A0(\memory[4][7] ), .A1(n115), .B0(\memory[6][7] ), .B1(
        n117), .C0(n106), .Y(n109) );
  AOI221X1M U25 ( .A0(\memory[5][7] ), .A1(n115), .B0(\memory[7][7] ), .B1(
        n117), .C0(n103), .Y(n110) );
  CLKINVX4M U26 ( .A(n114), .Y(n113) );
  AND2X2M U27 ( .A(w_addr[2]), .B(w_clk_en), .Y(n17) );
  CLKBUFX6M U28 ( .A(n134), .Y(n133) );
  CLKBUFX6M U29 ( .A(w_rst), .Y(n132) );
  CLKBUFX6M U30 ( .A(n134), .Y(n131) );
  CLKBUFX6M U31 ( .A(n134), .Y(n130) );
  BUFX4M U32 ( .A(n16), .Y(n125) );
  BUFX4M U33 ( .A(n11), .Y(n129) );
  INVX2M U34 ( .A(n135), .Y(n134) );
  INVX2M U35 ( .A(w_rst), .Y(n135) );
  INVX4M U36 ( .A(wr_data[0]), .Y(n138) );
  INVX4M U37 ( .A(wr_data[1]), .Y(n139) );
  INVX4M U38 ( .A(wr_data[2]), .Y(n140) );
  INVX4M U39 ( .A(wr_data[3]), .Y(n141) );
  INVX4M U40 ( .A(wr_data[4]), .Y(n142) );
  INVX4M U41 ( .A(wr_data[5]), .Y(n143) );
  INVX4M U42 ( .A(wr_data[6]), .Y(n144) );
  INVX4M U43 ( .A(wr_data[7]), .Y(n145) );
  NAND3X2M U44 ( .A(n136), .B(n137), .C(n12), .Y(n11) );
  NAND3X2M U45 ( .A(n136), .B(n137), .C(n17), .Y(n16) );
  BUFX4M U46 ( .A(n13), .Y(n128) );
  BUFX4M U47 ( .A(n14), .Y(n127) );
  BUFX4M U48 ( .A(n15), .Y(n126) );
  BUFX4M U49 ( .A(n105), .Y(n118) );
  BUFX4M U50 ( .A(n105), .Y(n119) );
  BUFX4M U51 ( .A(n104), .Y(n120) );
  BUFX4M U52 ( .A(n104), .Y(n121) );
  CLKBUFX6M U53 ( .A(n107), .Y(n117) );
  NOR2X2M U54 ( .A(n111), .B(n112), .Y(n107) );
  BUFX4M U55 ( .A(n108), .Y(n115) );
  BUFX4M U56 ( .A(n108), .Y(n116) );
  NOR2BX4M U57 ( .AN(w_clk_en), .B(w_addr[2]), .Y(n12) );
  CLKBUFX6M U58 ( .A(n18), .Y(n124) );
  NAND3X2M U59 ( .A(w_addr[0]), .B(n137), .C(n17), .Y(n18) );
  CLKBUFX6M U60 ( .A(n19), .Y(n123) );
  NAND3X2M U61 ( .A(w_addr[1]), .B(n136), .C(n17), .Y(n19) );
  CLKBUFX6M U62 ( .A(n20), .Y(n122) );
  NAND3X2M U63 ( .A(w_addr[1]), .B(w_addr[0]), .C(n17), .Y(n20) );
  OAI2BB2X1M U64 ( .B0(n138), .B1(n128), .A0N(\memory[1][0] ), .A1N(n128), .Y(
        n29) );
  OAI2BB2X1M U65 ( .B0(n139), .B1(n128), .A0N(\memory[1][1] ), .A1N(n128), .Y(
        n30) );
  OAI2BB2X1M U66 ( .B0(n140), .B1(n128), .A0N(\memory[1][2] ), .A1N(n128), .Y(
        n31) );
  OAI2BB2X1M U67 ( .B0(n141), .B1(n128), .A0N(\memory[1][3] ), .A1N(n128), .Y(
        n32) );
  OAI2BB2X1M U68 ( .B0(n142), .B1(n128), .A0N(\memory[1][4] ), .A1N(n128), .Y(
        n33) );
  OAI2BB2X1M U69 ( .B0(n143), .B1(n13), .A0N(\memory[1][5] ), .A1N(n128), .Y(
        n34) );
  OAI2BB2X1M U70 ( .B0(n144), .B1(n13), .A0N(\memory[1][6] ), .A1N(n128), .Y(
        n35) );
  OAI2BB2X1M U71 ( .B0(n145), .B1(n13), .A0N(\memory[1][7] ), .A1N(n128), .Y(
        n36) );
  OAI2BB2X1M U72 ( .B0(n138), .B1(n127), .A0N(\memory[2][0] ), .A1N(n127), .Y(
        n37) );
  OAI2BB2X1M U73 ( .B0(n139), .B1(n127), .A0N(\memory[2][1] ), .A1N(n127), .Y(
        n38) );
  OAI2BB2X1M U74 ( .B0(n140), .B1(n127), .A0N(\memory[2][2] ), .A1N(n127), .Y(
        n39) );
  OAI2BB2X1M U75 ( .B0(n141), .B1(n127), .A0N(\memory[2][3] ), .A1N(n127), .Y(
        n40) );
  OAI2BB2X1M U76 ( .B0(n142), .B1(n127), .A0N(\memory[2][4] ), .A1N(n127), .Y(
        n41) );
  OAI2BB2X1M U77 ( .B0(n143), .B1(n14), .A0N(\memory[2][5] ), .A1N(n127), .Y(
        n42) );
  OAI2BB2X1M U78 ( .B0(n144), .B1(n14), .A0N(\memory[2][6] ), .A1N(n127), .Y(
        n43) );
  OAI2BB2X1M U79 ( .B0(n145), .B1(n14), .A0N(\memory[2][7] ), .A1N(n127), .Y(
        n44) );
  OAI2BB2X1M U80 ( .B0(n138), .B1(n126), .A0N(\memory[3][0] ), .A1N(n126), .Y(
        n45) );
  OAI2BB2X1M U81 ( .B0(n139), .B1(n126), .A0N(\memory[3][1] ), .A1N(n126), .Y(
        n46) );
  OAI2BB2X1M U82 ( .B0(n140), .B1(n126), .A0N(\memory[3][2] ), .A1N(n126), .Y(
        n47) );
  OAI2BB2X1M U83 ( .B0(n141), .B1(n126), .A0N(\memory[3][3] ), .A1N(n126), .Y(
        n48) );
  OAI2BB2X1M U84 ( .B0(n142), .B1(n126), .A0N(\memory[3][4] ), .A1N(n126), .Y(
        n49) );
  OAI2BB2X1M U85 ( .B0(n143), .B1(n15), .A0N(\memory[3][5] ), .A1N(n126), .Y(
        n50) );
  OAI2BB2X1M U86 ( .B0(n144), .B1(n15), .A0N(\memory[3][6] ), .A1N(n126), .Y(
        n51) );
  OAI2BB2X1M U87 ( .B0(n145), .B1(n15), .A0N(\memory[3][7] ), .A1N(n126), .Y(
        n52) );
  OAI2BB2X1M U88 ( .B0(n138), .B1(n125), .A0N(\memory[4][0] ), .A1N(n125), .Y(
        n53) );
  OAI2BB2X1M U89 ( .B0(n139), .B1(n125), .A0N(\memory[4][1] ), .A1N(n125), .Y(
        n54) );
  OAI2BB2X1M U90 ( .B0(n140), .B1(n125), .A0N(\memory[4][2] ), .A1N(n125), .Y(
        n55) );
  OAI2BB2X1M U91 ( .B0(n141), .B1(n125), .A0N(\memory[4][3] ), .A1N(n125), .Y(
        n56) );
  OAI2BB2X1M U92 ( .B0(n142), .B1(n125), .A0N(\memory[4][4] ), .A1N(n125), .Y(
        n57) );
  OAI2BB2X1M U93 ( .B0(n143), .B1(n16), .A0N(\memory[4][5] ), .A1N(n125), .Y(
        n58) );
  OAI2BB2X1M U94 ( .B0(n144), .B1(n16), .A0N(\memory[4][6] ), .A1N(n125), .Y(
        n59) );
  OAI2BB2X1M U95 ( .B0(n145), .B1(n16), .A0N(\memory[4][7] ), .A1N(n125), .Y(
        n60) );
  OAI2BB2X1M U96 ( .B0(n138), .B1(n124), .A0N(\memory[5][0] ), .A1N(n124), .Y(
        n61) );
  OAI2BB2X1M U97 ( .B0(n139), .B1(n124), .A0N(\memory[5][1] ), .A1N(n124), .Y(
        n62) );
  OAI2BB2X1M U98 ( .B0(n140), .B1(n124), .A0N(\memory[5][2] ), .A1N(n124), .Y(
        n63) );
  OAI2BB2X1M U99 ( .B0(n141), .B1(n124), .A0N(\memory[5][3] ), .A1N(n124), .Y(
        n64) );
  OAI2BB2X1M U100 ( .B0(n142), .B1(n124), .A0N(\memory[5][4] ), .A1N(n124), 
        .Y(n65) );
  OAI2BB2X1M U101 ( .B0(n143), .B1(n124), .A0N(\memory[5][5] ), .A1N(n124), 
        .Y(n66) );
  OAI2BB2X1M U102 ( .B0(n144), .B1(n124), .A0N(\memory[5][6] ), .A1N(n124), 
        .Y(n67) );
  OAI2BB2X1M U103 ( .B0(n145), .B1(n124), .A0N(\memory[5][7] ), .A1N(n124), 
        .Y(n68) );
  OAI2BB2X1M U104 ( .B0(n138), .B1(n123), .A0N(\memory[6][0] ), .A1N(n123), 
        .Y(n69) );
  OAI2BB2X1M U105 ( .B0(n139), .B1(n123), .A0N(\memory[6][1] ), .A1N(n123), 
        .Y(n70) );
  OAI2BB2X1M U106 ( .B0(n140), .B1(n123), .A0N(\memory[6][2] ), .A1N(n123), 
        .Y(n71) );
  OAI2BB2X1M U107 ( .B0(n141), .B1(n123), .A0N(\memory[6][3] ), .A1N(n123), 
        .Y(n72) );
  OAI2BB2X1M U108 ( .B0(n142), .B1(n123), .A0N(\memory[6][4] ), .A1N(n123), 
        .Y(n73) );
  OAI2BB2X1M U109 ( .B0(n143), .B1(n123), .A0N(\memory[6][5] ), .A1N(n123), 
        .Y(n74) );
  OAI2BB2X1M U110 ( .B0(n144), .B1(n123), .A0N(\memory[6][6] ), .A1N(n123), 
        .Y(n75) );
  OAI2BB2X1M U111 ( .B0(n145), .B1(n123), .A0N(\memory[6][7] ), .A1N(n123), 
        .Y(n76) );
  OAI2BB2X1M U112 ( .B0(n138), .B1(n122), .A0N(\memory[7][0] ), .A1N(n122), 
        .Y(n77) );
  OAI2BB2X1M U113 ( .B0(n139), .B1(n122), .A0N(\memory[7][1] ), .A1N(n122), 
        .Y(n78) );
  OAI2BB2X1M U114 ( .B0(n140), .B1(n122), .A0N(\memory[7][2] ), .A1N(n122), 
        .Y(n79) );
  OAI2BB2X1M U115 ( .B0(n141), .B1(n122), .A0N(\memory[7][3] ), .A1N(n122), 
        .Y(n80) );
  OAI2BB2X1M U116 ( .B0(n142), .B1(n122), .A0N(\memory[7][4] ), .A1N(n122), 
        .Y(n81) );
  OAI2BB2X1M U117 ( .B0(n143), .B1(n122), .A0N(\memory[7][5] ), .A1N(n122), 
        .Y(n82) );
  OAI2BB2X1M U118 ( .B0(n144), .B1(n122), .A0N(\memory[7][6] ), .A1N(n122), 
        .Y(n83) );
  OAI2BB2X1M U119 ( .B0(n145), .B1(n122), .A0N(\memory[7][7] ), .A1N(n122), 
        .Y(n84) );
  OAI2BB2X1M U120 ( .B0(n129), .B1(n138), .A0N(\memory[0][0] ), .A1N(n129), 
        .Y(n21) );
  OAI2BB2X1M U121 ( .B0(n129), .B1(n139), .A0N(\memory[0][1] ), .A1N(n129), 
        .Y(n22) );
  OAI2BB2X1M U122 ( .B0(n129), .B1(n140), .A0N(\memory[0][2] ), .A1N(n129), 
        .Y(n23) );
  OAI2BB2X1M U123 ( .B0(n129), .B1(n141), .A0N(\memory[0][3] ), .A1N(n129), 
        .Y(n24) );
  OAI2BB2X1M U124 ( .B0(n129), .B1(n142), .A0N(\memory[0][4] ), .A1N(n129), 
        .Y(n25) );
  OAI2BB2X1M U125 ( .B0(n11), .B1(n143), .A0N(\memory[0][5] ), .A1N(n129), .Y(
        n26) );
  OAI2BB2X1M U126 ( .B0(n11), .B1(n144), .A0N(\memory[0][6] ), .A1N(n129), .Y(
        n27) );
  OAI2BB2X1M U127 ( .B0(n11), .B1(n145), .A0N(\memory[0][7] ), .A1N(n129), .Y(
        n28) );
  NAND3X2M U128 ( .A(w_addr[0]), .B(n12), .C(w_addr[1]), .Y(n15) );
  NAND3X2M U129 ( .A(n12), .B(n137), .C(w_addr[0]), .Y(n13) );
  NAND3X2M U130 ( .A(n12), .B(n136), .C(w_addr[1]), .Y(n14) );
  INVX2M U131 ( .A(w_addr[1]), .Y(n137) );
  INVX2M U132 ( .A(w_addr[0]), .Y(n136) );
  NOR2X2M U133 ( .A(n112), .B(N12), .Y(n105) );
  NOR2X2M U134 ( .A(N11), .B(N12), .Y(n104) );
  INVX2M U135 ( .A(N11), .Y(n112) );
  NOR2X2M U136 ( .A(n111), .B(N11), .Y(n108) );
  INVX2M U137 ( .A(N12), .Y(n111) );
  BUFX4M U138 ( .A(N10), .Y(n114) );
  AO22X1M U139 ( .A0(\memory[3][0] ), .A1(n119), .B0(\memory[1][0] ), .B1(n121), .Y(n1) );
  AO22X1M U140 ( .A0(\memory[2][0] ), .A1(n119), .B0(\memory[0][0] ), .B1(n121), .Y(n2) );
  AO22X1M U141 ( .A0(\memory[3][1] ), .A1(n119), .B0(\memory[1][1] ), .B1(n121), .Y(n5) );
  AO22X1M U142 ( .A0(\memory[2][1] ), .A1(n119), .B0(\memory[0][1] ), .B1(n121), .Y(n6) );
  AO22X1M U143 ( .A0(\memory[3][2] ), .A1(n119), .B0(\memory[1][2] ), .B1(n121), .Y(n9) );
  AO22X1M U144 ( .A0(\memory[2][2] ), .A1(n119), .B0(\memory[0][2] ), .B1(n121), .Y(n10) );
  AO22X1M U145 ( .A0(\memory[3][3] ), .A1(n119), .B0(\memory[1][3] ), .B1(n121), .Y(n87) );
  AO22X1M U146 ( .A0(\memory[2][3] ), .A1(n119), .B0(\memory[0][3] ), .B1(n121), .Y(n88) );
  AO22X1M U147 ( .A0(\memory[3][4] ), .A1(n118), .B0(\memory[1][4] ), .B1(n120), .Y(n91) );
  AO22X1M U148 ( .A0(\memory[2][4] ), .A1(n118), .B0(\memory[0][4] ), .B1(n120), .Y(n92) );
  AO22X1M U149 ( .A0(\memory[3][5] ), .A1(n118), .B0(\memory[1][5] ), .B1(n120), .Y(n95) );
  AO22X1M U150 ( .A0(\memory[2][5] ), .A1(n118), .B0(\memory[0][5] ), .B1(n120), .Y(n96) );
  AO22X1M U151 ( .A0(\memory[3][6] ), .A1(n118), .B0(\memory[1][6] ), .B1(n120), .Y(n99) );
  AO22X1M U152 ( .A0(\memory[2][6] ), .A1(n118), .B0(\memory[0][6] ), .B1(n120), .Y(n100) );
  AO22X1M U153 ( .A0(\memory[3][7] ), .A1(n118), .B0(\memory[1][7] ), .B1(n120), .Y(n103) );
  AO22X1M U154 ( .A0(\memory[2][7] ), .A1(n118), .B0(\memory[0][7] ), .B1(n120), .Y(n106) );
endmodule


module DF_sync_0 ( clk, rst, ptr_in, ptr_out );
  input [3:0] ptr_in;
  output [3:0] ptr_out;
  input clk, rst;
  wire   n1, n2;
  wire   [3:0] sync_ff;

  DFFRQX2M \ptr_out_reg[1]  ( .D(sync_ff[1]), .CK(clk), .RN(n1), .Q(ptr_out[1]) );
  DFFRQX2M \ptr_out_reg[0]  ( .D(sync_ff[0]), .CK(clk), .RN(n1), .Q(ptr_out[0]) );
  DFFRQX2M \ptr_out_reg[3]  ( .D(sync_ff[3]), .CK(clk), .RN(n1), .Q(ptr_out[3]) );
  DFFRQX2M \ptr_out_reg[2]  ( .D(sync_ff[2]), .CK(clk), .RN(n1), .Q(ptr_out[2]) );
  DFFRQX2M \sync_ff_reg[3]  ( .D(ptr_in[3]), .CK(clk), .RN(n1), .Q(sync_ff[3])
         );
  DFFRQX2M \sync_ff_reg[2]  ( .D(ptr_in[2]), .CK(clk), .RN(n1), .Q(sync_ff[2])
         );
  DFFRQX2M \sync_ff_reg[1]  ( .D(ptr_in[1]), .CK(clk), .RN(n1), .Q(sync_ff[1])
         );
  DFFRQX2M \sync_ff_reg[0]  ( .D(ptr_in[0]), .CK(clk), .RN(n1), .Q(sync_ff[0])
         );
  INVX4M U3 ( .A(n2), .Y(n1) );
  INVX2M U4 ( .A(rst), .Y(n2) );
endmodule


module DF_sync_1 ( clk, rst, ptr_in, ptr_out );
  input [3:0] ptr_in;
  output [3:0] ptr_out;
  input clk, rst;
  wire   n1, n2;
  wire   [3:0] sync_ff;

  DFFRQX1M \ptr_out_reg[3]  ( .D(sync_ff[3]), .CK(clk), .RN(n1), .Q(ptr_out[3]) );
  DFFRQX1M \ptr_out_reg[2]  ( .D(sync_ff[2]), .CK(clk), .RN(n1), .Q(ptr_out[2]) );
  DFFRQX1M \ptr_out_reg[1]  ( .D(sync_ff[1]), .CK(clk), .RN(n1), .Q(ptr_out[1]) );
  DFFRQX1M \ptr_out_reg[0]  ( .D(sync_ff[0]), .CK(clk), .RN(n1), .Q(ptr_out[0]) );
  DFFRQX1M \sync_ff_reg[3]  ( .D(ptr_in[3]), .CK(clk), .RN(n1), .Q(sync_ff[3])
         );
  DFFRQX1M \sync_ff_reg[2]  ( .D(ptr_in[2]), .CK(clk), .RN(n1), .Q(sync_ff[2])
         );
  DFFRQX1M \sync_ff_reg[1]  ( .D(ptr_in[1]), .CK(clk), .RN(n1), .Q(sync_ff[1])
         );
  DFFRQX1M \sync_ff_reg[0]  ( .D(ptr_in[0]), .CK(clk), .RN(n1), .Q(sync_ff[0])
         );
  INVX4M U3 ( .A(n2), .Y(n1) );
  INVX2M U4 ( .A(rst), .Y(n2) );
endmodule


module FIFO_WR ( w_clk, w_rst, w_inc, wq2_rptr, w_addr, w_ptr, full );
  input [3:0] wq2_rptr;
  output [2:0] w_addr;
  output [3:0] w_ptr;
  input w_clk, w_rst, w_inc;
  output full;
  wire   \w_bin_ptr[3] , full_next, n1, n2, n3, n4, n5, n6, n7, n8, n9, n10;
  wire   [3:0] w_ptr_next;
  wire   [2:0] gray_wr_ptr;

  DFFRQX2M \w_bin_ptr_reg[3]  ( .D(w_ptr_next[3]), .CK(w_clk), .RN(n9), .Q(
        \w_bin_ptr[3] ) );
  DFFRQX2M \w_bin_ptr_reg[2]  ( .D(w_ptr_next[2]), .CK(w_clk), .RN(n9), .Q(
        w_addr[2]) );
  DFFRQX4M \w_bin_ptr_reg[0]  ( .D(w_ptr_next[0]), .CK(w_clk), .RN(n9), .Q(
        w_addr[0]) );
  DFFRQX4M \w_bin_ptr_reg[1]  ( .D(w_ptr_next[1]), .CK(w_clk), .RN(n9), .Q(
        w_addr[1]) );
  DFFRQX2M \w_ptr_reg[3]  ( .D(w_ptr_next[3]), .CK(w_clk), .RN(n9), .Q(
        w_ptr[3]) );
  DFFRQX2M full_reg ( .D(full_next), .CK(w_clk), .RN(n9), .Q(full) );
  DFFRQX2M \w_ptr_reg[1]  ( .D(gray_wr_ptr[1]), .CK(w_clk), .RN(n9), .Q(
        w_ptr[1]) );
  DFFRQX2M \w_ptr_reg[2]  ( .D(gray_wr_ptr[2]), .CK(w_clk), .RN(n9), .Q(
        w_ptr[2]) );
  DFFRQX2M \w_ptr_reg[0]  ( .D(gray_wr_ptr[0]), .CK(w_clk), .RN(n9), .Q(
        w_ptr[0]) );
  INVX4M U3 ( .A(n10), .Y(n9) );
  INVX2M U4 ( .A(w_rst), .Y(n10) );
  CLKXOR2X2M U5 ( .A(w_ptr_next[2]), .B(w_ptr_next[1]), .Y(gray_wr_ptr[1]) );
  CLKXOR2X2M U6 ( .A(w_ptr_next[1]), .B(w_ptr_next[0]), .Y(gray_wr_ptr[0]) );
  CLKXOR2X2M U7 ( .A(w_ptr_next[3]), .B(w_ptr_next[2]), .Y(gray_wr_ptr[2]) );
  CLKXOR2X2M U8 ( .A(n7), .B(\w_bin_ptr[3] ), .Y(w_ptr_next[3]) );
  AND3X2M U9 ( .A(w_addr[1]), .B(n6), .C(w_addr[2]), .Y(n7) );
  CLKXOR2X2M U10 ( .A(n6), .B(w_addr[1]), .Y(w_ptr_next[1]) );
  CLKXOR2X2M U11 ( .A(n8), .B(w_addr[2]), .Y(w_ptr_next[2]) );
  AND2X2M U12 ( .A(w_addr[1]), .B(n6), .Y(n8) );
  CLKXOR2X2M U13 ( .A(wq2_rptr[1]), .B(gray_wr_ptr[1]), .Y(n4) );
  NOR4X1M U14 ( .A(n1), .B(n2), .C(n3), .D(n4), .Y(full_next) );
  XNOR2X2M U15 ( .A(w_ptr_next[3]), .B(wq2_rptr[3]), .Y(n1) );
  CLKXOR2X2M U16 ( .A(wq2_rptr[0]), .B(gray_wr_ptr[0]), .Y(n3) );
  XNOR2X2M U17 ( .A(gray_wr_ptr[2]), .B(wq2_rptr[2]), .Y(n2) );
  NOR2BX2M U18 ( .AN(w_inc), .B(full), .Y(n5) );
  AND2X2M U19 ( .A(w_addr[0]), .B(n5), .Y(n6) );
  CLKXOR2X2M U20 ( .A(n5), .B(w_addr[0]), .Y(w_ptr_next[0]) );
endmodule


module FIFO_RD ( r_clk, r_rst, r_inc, rq2_wptr, r_addr, r_ptr, empty );
  input [3:0] rq2_wptr;
  output [2:0] r_addr;
  output [3:0] r_ptr;
  input r_clk, r_rst, r_inc;
  output empty;
  wire   \gray_rd_ptr[3] , n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14,
         n15, n16, n17, n18, n19, n20, n21, n22, n1, n2, n23, n24;

  DFFRQX1M \r_ptr_reg[3]  ( .D(n18), .CK(r_clk), .RN(n2), .Q(r_ptr[3]) );
  DFFRQX1M \r_ptr_reg[2]  ( .D(n17), .CK(r_clk), .RN(n2), .Q(r_ptr[2]) );
  DFFRQX1M \r_ptr_reg[1]  ( .D(n16), .CK(r_clk), .RN(n2), .Q(r_ptr[1]) );
  DFFRQX1M \r_ptr_reg[0]  ( .D(n15), .CK(r_clk), .RN(n2), .Q(r_ptr[0]) );
  DFFRQX4M \r_bin_ptr_reg[1]  ( .D(n21), .CK(r_clk), .RN(n2), .Q(r_addr[1]) );
  DFFRQX4M \r_bin_ptr_reg[2]  ( .D(n20), .CK(r_clk), .RN(n2), .Q(r_addr[2]) );
  DFFRQX1M \r_bin_ptr_reg[3]  ( .D(n19), .CK(r_clk), .RN(n2), .Q(
        \gray_rd_ptr[3] ) );
  DFFRQX1M \r_bin_ptr_reg[0]  ( .D(n22), .CK(r_clk), .RN(n2), .Q(r_addr[0]) );
  XNOR2X1M U3 ( .A(r_addr[0]), .B(n4), .Y(n22) );
  INVX4M U4 ( .A(n23), .Y(n2) );
  INVX2M U5 ( .A(r_rst), .Y(n23) );
  INVX2M U6 ( .A(n10), .Y(empty) );
  BUFX2M U7 ( .A(n4), .Y(n1) );
  XNOR2X2M U8 ( .A(r_addr[1]), .B(r_addr[2]), .Y(n5) );
  XNOR2X2M U9 ( .A(\gray_rd_ptr[3] ), .B(r_addr[2]), .Y(n6) );
  XNOR2X2M U10 ( .A(r_addr[0]), .B(r_addr[1]), .Y(n3) );
  CLKXOR2X2M U11 ( .A(n5), .B(rq2_wptr[1]), .Y(n11) );
  NAND4X2M U12 ( .A(n11), .B(n12), .C(n13), .D(n14), .Y(n10) );
  XNOR2X2M U13 ( .A(\gray_rd_ptr[3] ), .B(rq2_wptr[3]), .Y(n13) );
  CLKXOR2X2M U14 ( .A(n6), .B(rq2_wptr[2]), .Y(n14) );
  CLKXOR2X2M U15 ( .A(n3), .B(rq2_wptr[0]), .Y(n12) );
  NOR2X2M U16 ( .A(n1), .B(n24), .Y(n9) );
  INVX2M U17 ( .A(r_addr[0]), .Y(n24) );
  XNOR2X2M U18 ( .A(r_addr[2]), .B(n8), .Y(n20) );
  XNOR2X2M U19 ( .A(\gray_rd_ptr[3] ), .B(n7), .Y(n19) );
  NAND2BX2M U20 ( .AN(n8), .B(r_addr[2]), .Y(n7) );
  NAND2X2M U21 ( .A(n9), .B(r_addr[1]), .Y(n8) );
  NAND2X2M U22 ( .A(r_inc), .B(n10), .Y(n4) );
  CLKXOR2X2M U23 ( .A(r_addr[1]), .B(n9), .Y(n21) );
  OAI2BB2X1M U24 ( .B0(n5), .B1(n1), .A0N(r_ptr[1]), .A1N(n4), .Y(n16) );
  OAI2BB2X1M U25 ( .B0(n6), .B1(n1), .A0N(r_ptr[2]), .A1N(n4), .Y(n17) );
  OAI2BB2X1M U26 ( .B0(n3), .B1(n4), .A0N(r_ptr[0]), .A1N(n4), .Y(n15) );
  AO2B2X2M U27 ( .B0(r_ptr[3]), .B1(n4), .A0(\gray_rd_ptr[3] ), .A1N(n1), .Y(
        n18) );
endmodule


module Async_FIFO_DATA_BUS8 ( W_CLK, W_RST, W_INC, R_CLK, R_RST, R_INC, 
        WR_DATA, FULL, RD_DATA, EMPTY );
  input [7:0] WR_DATA;
  output [7:0] RD_DATA;
  input W_CLK, W_RST, W_INC, R_CLK, R_RST, R_INC;
  output FULL, EMPTY;
  wire   w_CLK_en, n1, n2, n3, n4;
  wire   [2:0] R_ADDR;
  wire   [2:0] W_ADDR;
  wire   [3:0] r_ptr;
  wire   [3:0] wq2_rptr;
  wire   [3:0] w_ptr;
  wire   [3:0] rq2_wptr;

  FIFO_MEM U0 ( .w_clk(W_CLK), .w_rst(n1), .w_clk_en(w_CLK_en), .wr_data(
        WR_DATA), .w_addr(W_ADDR), .r_addr(R_ADDR), .rd_data(RD_DATA) );
  DF_sync_0 sync_r2w ( .clk(W_CLK), .rst(n1), .ptr_in(r_ptr), .ptr_out(
        wq2_rptr) );
  DF_sync_1 sync_w2r ( .clk(R_CLK), .rst(n3), .ptr_in(w_ptr), .ptr_out(
        rq2_wptr) );
  FIFO_WR U1 ( .w_clk(W_CLK), .w_rst(n1), .w_inc(W_INC), .wq2_rptr(wq2_rptr), 
        .w_addr(W_ADDR), .w_ptr(w_ptr), .full(FULL) );
  FIFO_RD U2 ( .r_clk(R_CLK), .r_rst(n3), .r_inc(R_INC), .rq2_wptr(rq2_wptr), 
        .r_addr(R_ADDR), .r_ptr(r_ptr), .empty(EMPTY) );
  INVX2M U3 ( .A(n2), .Y(n1) );
  INVX2M U4 ( .A(W_RST), .Y(n2) );
  INVX2M U5 ( .A(n4), .Y(n3) );
  INVX2M U6 ( .A(R_RST), .Y(n4) );
  NOR2BX2M U7 ( .AN(W_INC), .B(FULL), .Y(w_CLK_en) );
endmodule


module PULSE_GEN ( CLK, RST, LVL_SIG, PULSE_SIG );
  input CLK, RST, LVL_SIG;
  output PULSE_SIG;
  wire   second_ff, first_ff;

  DFFRQX1M second_ff_reg ( .D(first_ff), .CK(CLK), .RN(RST), .Q(second_ff) );
  DFFRQX1M first_ff_reg ( .D(LVL_SIG), .CK(CLK), .RN(RST), .Q(first_ff) );
  NOR2BX2M U3 ( .AN(first_ff), .B(second_ff), .Y(PULSE_SIG) );
endmodule


module Serializer ( RST, CLK, p_data, ser_en, data_valid, busy, ser_done, 
        ser_data );
  input [7:0] p_data;
  input RST, CLK, ser_en, data_valid, busy;
  output ser_done, ser_data;
  wire   N3, N4, N5, \Counter_nxt[0] , ser_done_nxt, ser_data_nxt, N8, n1, n3,
         n5, n6, n8, n9, n10, n11, n12, n13, n14, n15, n16, n2, n4, n7, n17,
         n18, n19, n20, n21, n22, n23, n24, n25, n26, n27;
  wire   [7:0] loaded_data;

  DFFRQX1M ser_done_reg ( .D(ser_done_nxt), .CK(CLK), .RN(n2), .Q(ser_done) );
  DFFRQX1M \loaded_data_reg[3]  ( .D(n11), .CK(CLK), .RN(n2), .Q(
        loaded_data[3]) );
  DFFRQX1M \loaded_data_reg[6]  ( .D(n14), .CK(CLK), .RN(n2), .Q(
        loaded_data[6]) );
  DFFRQX1M \loaded_data_reg[4]  ( .D(n12), .CK(CLK), .RN(n2), .Q(
        loaded_data[4]) );
  DFFRQX1M \loaded_data_reg[2]  ( .D(n10), .CK(CLK), .RN(n2), .Q(
        loaded_data[2]) );
  DFFRQX1M \Counter_reg[2]  ( .D(n16), .CK(CLK), .RN(n2), .Q(N5) );
  DFFRQX2M \Counter_reg[1]  ( .D(n25), .CK(CLK), .RN(n2), .Q(N4) );
  DFFRQX1M \loaded_data_reg[7]  ( .D(n15), .CK(CLK), .RN(n2), .Q(
        loaded_data[7]) );
  DFFRQX1M \loaded_data_reg[5]  ( .D(n13), .CK(CLK), .RN(n2), .Q(
        loaded_data[5]) );
  DFFRQX1M \loaded_data_reg[1]  ( .D(n9), .CK(CLK), .RN(n2), .Q(loaded_data[1]) );
  DFFRQX1M \loaded_data_reg[0]  ( .D(n8), .CK(CLK), .RN(n2), .Q(loaded_data[0]) );
  DFFRQX4M \Counter_reg[0]  ( .D(\Counter_nxt[0] ), .CK(CLK), .RN(n2), .Q(N3)
         );
  DFFSQX2M ser_data_reg ( .D(ser_data_nxt), .CK(CLK), .SN(n2), .Q(ser_data) );
  INVX4M U3 ( .A(n3), .Y(n24) );
  INVX6M U4 ( .A(n4), .Y(n2) );
  INVX2M U5 ( .A(RST), .Y(n4) );
  NAND2BX4M U6 ( .AN(busy), .B(data_valid), .Y(n3) );
  OAI21X4M U7 ( .A0(n1), .A1(n27), .B0(ser_en), .Y(n5) );
  NOR3BX2M U8 ( .AN(ser_en), .B(n1), .C(n27), .Y(ser_done_nxt) );
  AOI21X2M U9 ( .A0(n27), .A1(n1), .B0(n5), .Y(n16) );
  AO22XLM U10 ( .A0(loaded_data[6]), .A1(n3), .B0(p_data[6]), .B1(n24), .Y(n14) );
  AO22XLM U11 ( .A0(loaded_data[2]), .A1(n3), .B0(p_data[2]), .B1(n24), .Y(n10) );
  AO22XLM U12 ( .A0(loaded_data[7]), .A1(n3), .B0(p_data[7]), .B1(n24), .Y(n15) );
  AO22XLM U13 ( .A0(loaded_data[3]), .A1(n3), .B0(p_data[3]), .B1(n24), .Y(n11) );
  AO22XLM U14 ( .A0(loaded_data[1]), .A1(n3), .B0(p_data[1]), .B1(n24), .Y(n9)
         );
  AO22XLM U15 ( .A0(loaded_data[5]), .A1(n3), .B0(p_data[5]), .B1(n24), .Y(n13) );
  AO22XLM U16 ( .A0(loaded_data[0]), .A1(n3), .B0(p_data[0]), .B1(n24), .Y(n8)
         );
  AO22XLM U17 ( .A0(loaded_data[4]), .A1(n3), .B0(p_data[4]), .B1(n24), .Y(n12) );
  NAND2BX2M U18 ( .AN(N8), .B(ser_en), .Y(ser_data_nxt) );
  INVX2M U19 ( .A(N3), .Y(n23) );
  NAND2X2M U20 ( .A(N4), .B(N3), .Y(n1) );
  INVX2M U21 ( .A(N5), .Y(n27) );
  INVX2M U22 ( .A(N4), .Y(n22) );
  NOR2X2M U23 ( .A(N3), .B(n5), .Y(\Counter_nxt[0] ) );
  INVX2M U24 ( .A(n6), .Y(n25) );
  OAI211X2M U25 ( .A0(N3), .A1(N4), .B0(n26), .C0(n1), .Y(n6) );
  INVX2M U26 ( .A(n5), .Y(n26) );
  AOI22X1M U27 ( .A0(loaded_data[2]), .A1(n23), .B0(loaded_data[3]), .B1(N3), 
        .Y(n17) );
  AOI22X1M U28 ( .A0(loaded_data[0]), .A1(n23), .B0(loaded_data[1]), .B1(N3), 
        .Y(n7) );
  OA22X1M U29 ( .A0(n22), .A1(n17), .B0(N4), .B1(n7), .Y(n21) );
  AOI22X1M U30 ( .A0(loaded_data[6]), .A1(n23), .B0(loaded_data[7]), .B1(N3), 
        .Y(n19) );
  AOI22X1M U31 ( .A0(loaded_data[4]), .A1(n23), .B0(loaded_data[5]), .B1(N3), 
        .Y(n18) );
  OAI22X1M U32 ( .A0(n19), .A1(n22), .B0(N4), .B1(n18), .Y(n20) );
  OAI2BB2X1M U33 ( .B0(n21), .B1(N5), .A0N(N5), .A1N(n20), .Y(N8) );
endmodule


module FSM_TX ( CLK, RST, Data_Valid, ser_done, par_en, ser_en, mux_sel, busy
 );
  output [1:0] mux_sel;
  input CLK, RST, Data_Valid, ser_done, par_en;
  output ser_en, busy;
  wire   n5, n6, n7, n8, n9, n1, n2, n3;
  wire   [2:0] Current_State;
  wire   [2:0] Next_State;

  DFFRQX1M \Current_State_reg[2]  ( .D(Next_State[2]), .CK(CLK), .RN(RST), .Q(
        Current_State[2]) );
  DFFRQX2M \Current_State_reg[1]  ( .D(Next_State[1]), .CK(CLK), .RN(RST), .Q(
        Current_State[1]) );
  DFFRQX1M \Current_State_reg[0]  ( .D(Next_State[0]), .CK(CLK), .RN(RST), .Q(
        Current_State[0]) );
  NAND2X2M U3 ( .A(n8), .B(n1), .Y(busy) );
  INVX2M U4 ( .A(mux_sel[0]), .Y(n1) );
  INVX2M U5 ( .A(n8), .Y(ser_en) );
  NAND2X2M U6 ( .A(n8), .B(n7), .Y(Next_State[1]) );
  INVX2M U7 ( .A(Current_State[2]), .Y(n2) );
  CLKXOR2X2M U8 ( .A(n5), .B(n6), .Y(mux_sel[1]) );
  NOR2BX2M U9 ( .AN(Current_State[1]), .B(n2), .Y(n6) );
  OAI211X2M U10 ( .A0(Current_State[1]), .A1(n2), .B0(n7), .C0(
        Current_State[0]), .Y(n5) );
  NAND2X2M U11 ( .A(Current_State[1]), .B(n2), .Y(n7) );
  NOR2BX2M U12 ( .AN(Current_State[1]), .B(Current_State[0]), .Y(mux_sel[0])
         );
  NAND2X2M U13 ( .A(Current_State[0]), .B(n2), .Y(n8) );
  OAI22X1M U14 ( .A0(ser_done), .A1(n8), .B0(Current_State[1]), .B1(n9), .Y(
        Next_State[0]) );
  AOI21X2M U15 ( .A0(Data_Valid), .A1(n2), .B0(ser_en), .Y(n9) );
  OAI32X1M U16 ( .A0(n3), .A1(par_en), .A2(n7), .B0(Current_State[2]), .B1(n1), 
        .Y(Next_State[2]) );
  INVX2M U17 ( .A(ser_done), .Y(n3) );
endmodule


module Parity_Calc ( clk, rst, p_data, Data_Valid, par_typ, busy, par_bit );
  input [7:0] p_data;
  input clk, rst, Data_Valid, par_typ, busy;
  output par_bit;
  wire   n1, n2, n3, n4, n5, n6, n7;

  DFFRQX1M par_bit_reg ( .D(n7), .CK(clk), .RN(rst), .Q(par_bit) );
  XNOR2XLM U2 ( .A(p_data[3]), .B(p_data[2]), .Y(n5) );
  XOR3XLM U3 ( .A(p_data[5]), .B(p_data[4]), .C(n6), .Y(n3) );
  XOR2XLM U4 ( .A(p_data[7]), .B(p_data[6]), .Y(n6) );
  OAI2BB2X1M U5 ( .B0(n1), .B1(n2), .A0N(par_bit), .A1N(n2), .Y(n7) );
  NAND2BX2M U6 ( .AN(busy), .B(Data_Valid), .Y(n2) );
  XOR3XLM U7 ( .A(n3), .B(par_typ), .C(n4), .Y(n1) );
  XOR3XLM U8 ( .A(p_data[1]), .B(p_data[0]), .C(n5), .Y(n4) );
endmodule


module MUX ( mux_sel, ser_data, par_bit, tx_out );
  input [1:0] mux_sel;
  input ser_data, par_bit;
  output tx_out;
  wire   n5, n2, n3, n4;

  INVX2M U3 ( .A(mux_sel[0]), .Y(n4) );
  NOR2BX2M U4 ( .AN(mux_sel[1]), .B(par_bit), .Y(n2) );
  CLKBUFX8M U5 ( .A(n5), .Y(tx_out) );
  NAND3X2M U6 ( .A(mux_sel[1]), .B(n4), .C(ser_data), .Y(n3) );
  OAI21X2M U7 ( .A0(n2), .A1(n4), .B0(n3), .Y(n5) );
endmodule


module UART_TX_TX_IN_WIDTH8 ( CLK, RST, PAR_EN, PAR_TYP, P_DATA, DATA_VALID, 
        TX_OUT, Busy );
  input [7:0] P_DATA;
  input CLK, RST, PAR_EN, PAR_TYP, DATA_VALID;
  output TX_OUT, Busy;
  wire   SER_data, SER_en, SER_done, PAR_bit, n1, n2;
  wire   [1:0] MUX_sel;

  Serializer SER_block ( .RST(n1), .CLK(CLK), .p_data(P_DATA), .ser_en(SER_en), 
        .data_valid(DATA_VALID), .busy(Busy), .ser_done(SER_done), .ser_data(
        SER_data) );
  FSM_TX FSM_block ( .CLK(CLK), .RST(n1), .Data_Valid(DATA_VALID), .ser_done(
        SER_done), .par_en(PAR_EN), .ser_en(SER_en), .mux_sel(MUX_sel), .busy(
        Busy) );
  Parity_Calc parity_calc_block ( .clk(CLK), .rst(n1), .p_data(P_DATA), 
        .Data_Valid(DATA_VALID), .par_typ(PAR_TYP), .busy(Busy), .par_bit(
        PAR_bit) );
  MUX MUX_block ( .mux_sel(MUX_sel), .ser_data(SER_data), .par_bit(PAR_bit), 
        .tx_out(TX_OUT) );
  INVX2M U1 ( .A(n2), .Y(n1) );
  INVX2M U2 ( .A(RST), .Y(n2) );
endmodule


module FSM ( clk, rst, rx_in, par_en, bit_cnt, strt_glitch, parity_err, 
        stop_err, prescale, edge_cnt, enable, dat_samp_en, strt_chk_en, 
        par_chk_en, stp_chk_en, deser_en, data_valid );
  input [3:0] bit_cnt;
  input [5:0] prescale;
  input [5:0] edge_cnt;
  input clk, rst, rx_in, par_en, strt_glitch, parity_err, stop_err;
  output enable, dat_samp_en, strt_chk_en, par_chk_en, stp_chk_en, deser_en,
         data_valid;
  wire   N48, N49, N50, N51, N52, N53, data_valid_c, N89, N90, N91, N92, N93,
         N94, \r91/carry[4] , \r91/carry[3] , \r91/carry[2] , n2, n3, n4, n5,
         n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18, n19, n20,
         n21, n22, n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34,
         n35, n36, n37, n38, n39, n40, n41, n42, n43, n44, n45, n46, n47;
  wire   [2:0] current_state;
  wire   [2:0] next_state;

  DFFRQX1M \current_state_reg[1]  ( .D(next_state[1]), .CK(clk), .RN(rst), .Q(
        current_state[1]) );
  DFFRQX1M data_valid_r_reg ( .D(data_valid_c), .CK(clk), .RN(rst), .Q(
        data_valid) );
  DFFRX1M \current_state_reg[2]  ( .D(next_state[2]), .CK(clk), .RN(rst), .Q(
        current_state[2]), .QN(n33) );
  DFFRX2M \current_state_reg[0]  ( .D(next_state[0]), .CK(clk), .RN(rst), .Q(
        current_state[0]), .QN(n8) );
  NOR4X1M U3 ( .A(stop_err), .B(parity_err), .C(n10), .D(n31), .Y(data_valid_c) );
  NOR2X4M U4 ( .A(current_state[1]), .B(current_state[2]), .Y(n7) );
  NAND4BX2M U5 ( .AN(bit_cnt[2]), .B(bit_cnt[3]), .C(bit_cnt[1]), .D(n32), .Y(
        n14) );
  NOR3BX2M U6 ( .AN(n7), .B(n8), .C(n9), .Y(strt_chk_en) );
  OAI222X1M U7 ( .A0(n12), .A1(n13), .B0(n11), .B1(n14), .C0(n15), .C1(n10), 
        .Y(next_state[2]) );
  INVX2M U8 ( .A(n29), .Y(n10) );
  MXI2XLM U9 ( .A(n14), .B(n22), .S0(n27), .Y(n30) );
  NAND2XLM U10 ( .A(n16), .B(n14), .Y(n19) );
  NAND4BXLM U11 ( .AN(n20), .B(current_state[0]), .C(n7), .D(n21), .Y(n24) );
  AOI22XLM U12 ( .A0(n7), .A1(n8), .B0(n15), .B1(n29), .Y(n28) );
  NOR3X2M U13 ( .A(current_state[0]), .B(current_state[1]), .C(n33), .Y(n29)
         );
  NAND4X2M U14 ( .A(n34), .B(n35), .C(n36), .D(n37), .Y(n9) );
  NOR3X2M U15 ( .A(bit_cnt[1]), .B(bit_cnt[2]), .C(n32), .Y(n25) );
  NAND2X1M U16 ( .A(n25), .B(bit_cnt[3]), .Y(n22) );
  NAND4XLM U17 ( .A(n20), .B(current_state[0]), .C(n7), .D(n21), .Y(n18) );
  NOR2X2M U18 ( .A(n2), .B(prescale[2]), .Y(n3) );
  OR2X2M U19 ( .A(prescale[1]), .B(prescale[0]), .Y(n2) );
  INVX2M U20 ( .A(prescale[3]), .Y(n6) );
  ADDHX1M U21 ( .A(prescale[2]), .B(prescale[1]), .CO(\r91/carry[2] ), .S(N90)
         );
  ADDHX1M U22 ( .A(prescale[4]), .B(\r91/carry[3] ), .CO(\r91/carry[4] ), .S(
        N92) );
  ADDHX1M U23 ( .A(prescale[3]), .B(\r91/carry[2] ), .CO(\r91/carry[3] ), .S(
        N91) );
  ADDHX1M U24 ( .A(prescale[5]), .B(\r91/carry[4] ), .CO(N94), .S(N93) );
  BUFX2M U25 ( .A(enable), .Y(dat_samp_en) );
  OAI211X4M U26 ( .A0(current_state[2]), .A1(n8), .B0(n10), .C0(n26), .Y(
        enable) );
  CLKINVX1M U27 ( .A(prescale[0]), .Y(N48) );
  OAI2BB1X1M U28 ( .A0N(prescale[0]), .A1N(prescale[1]), .B0(n2), .Y(N49) );
  AO21XLM U29 ( .A0(n2), .A1(prescale[2]), .B0(n3), .Y(N50) );
  CLKNAND2X2M U30 ( .A(n3), .B(n6), .Y(n4) );
  OAI21X1M U31 ( .A0(n3), .A1(n6), .B0(n4), .Y(N51) );
  XNOR2X1M U32 ( .A(prescale[4]), .B(n4), .Y(N52) );
  NOR2X1M U33 ( .A(prescale[4]), .B(n4), .Y(n5) );
  CLKXOR2X2M U34 ( .A(prescale[5]), .B(n5), .Y(N53) );
  CLKINVX1M U35 ( .A(prescale[1]), .Y(N89) );
  NOR2X1M U36 ( .A(n9), .B(n10), .Y(stp_chk_en) );
  NOR2X1M U37 ( .A(n9), .B(n11), .Y(par_chk_en) );
  CLKINVX1M U38 ( .A(n16), .Y(n11) );
  CLKINVX1M U39 ( .A(n17), .Y(n12) );
  OAI211X1M U40 ( .A0(n17), .A1(n13), .B0(n18), .C0(n19), .Y(next_state[1]) );
  NOR2X1M U41 ( .A(n22), .B(par_en), .Y(n17) );
  NAND3BX1M U42 ( .AN(n23), .B(n19), .C(n24), .Y(next_state[0]) );
  CLKINVX1M U43 ( .A(strt_glitch), .Y(n21) );
  NOR2BX1M U44 ( .AN(n25), .B(bit_cnt[3]), .Y(n20) );
  NOR2X1M U45 ( .A(n26), .B(n8), .Y(n16) );
  OAI32X1M U46 ( .A0(n27), .A1(n22), .A2(n13), .B0(rx_in), .B1(n28), .Y(n23)
         );
  NOR2BX1M U47 ( .AN(n30), .B(n31), .Y(n15) );
  CLKINVX1M U48 ( .A(bit_cnt[0]), .Y(n32) );
  CLKINVX1M U49 ( .A(par_en), .Y(n27) );
  NOR2X1M U50 ( .A(n9), .B(n13), .Y(deser_en) );
  NAND2BX1M U51 ( .AN(n26), .B(n8), .Y(n13) );
  CLKNAND2X2M U52 ( .A(current_state[1]), .B(n33), .Y(n26) );
  NOR3X1M U53 ( .A(n38), .B(n39), .C(n40), .Y(n37) );
  CLKXOR2X2M U54 ( .A(edge_cnt[4]), .B(N93), .Y(n40) );
  CLKXOR2X2M U55 ( .A(edge_cnt[1]), .B(N90), .Y(n39) );
  CLKXOR2X2M U56 ( .A(edge_cnt[0]), .B(N89), .Y(n38) );
  XNOR2X1M U57 ( .A(edge_cnt[2]), .B(N91), .Y(n36) );
  XNOR2X1M U58 ( .A(edge_cnt[3]), .B(N92), .Y(n35) );
  XNOR2X1M U59 ( .A(edge_cnt[5]), .B(N94), .Y(n34) );
  NAND4X1M U60 ( .A(n41), .B(n42), .C(n43), .D(n44), .Y(n31) );
  NOR3X1M U61 ( .A(n45), .B(n46), .C(n47), .Y(n44) );
  CLKXOR2X2M U62 ( .A(edge_cnt[4]), .B(N52), .Y(n47) );
  CLKXOR2X2M U63 ( .A(edge_cnt[1]), .B(N49), .Y(n46) );
  CLKXOR2X2M U64 ( .A(edge_cnt[0]), .B(N48), .Y(n45) );
  XNOR2X1M U65 ( .A(edge_cnt[2]), .B(N50), .Y(n43) );
  XNOR2X1M U66 ( .A(edge_cnt[3]), .B(N51), .Y(n42) );
  XNOR2X1M U67 ( .A(edge_cnt[5]), .B(N53), .Y(n41) );
endmodule


module DATA_SAMPLING ( clk, rst, prescale, rx_in, dat_samp_en, edge_cnt, 
        sampled_bit );
  input [5:0] prescale;
  input [5:0] edge_cnt;
  input clk, rst, rx_in, dat_samp_en;
  output sampled_bit;
  wire   sample_1, sample_2, N6, N7, N8, N9, N10, N12, N13, N14, N15, N16, N17,
         N18, N19, N20, n12, n13, n14, n15, n16, n17, n18, n19, n20,
         \sub_20/carry[4] , \sub_20/carry[3] , n1, n2, n3, n4, n5, n6, n7, n8,
         n9, n10, n11, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30, n31,
         n32, n33, n34, n35, n36, n37, n38;
  assign N6 = prescale[1];

  DFFRQX1M sample_2_reg ( .D(n19), .CK(clk), .RN(rst), .Q(sample_2) );
  DFFRQX1M sample_1_reg ( .D(n20), .CK(clk), .RN(rst), .Q(sample_1) );
  DFFRX2M sampled_bit_reg ( .D(n18), .CK(clk), .RN(rst), .Q(sampled_bit) );
  NOR2X2M U3 ( .A(prescale[5]), .B(\sub_20/carry[4] ), .Y(n1) );
  NOR4X2M U4 ( .A(n29), .B(n28), .C(n27), .D(n26), .Y(N19) );
  NOR4X2M U5 ( .A(n21), .B(n11), .C(n10), .D(n9), .Y(N12) );
  NOR3X2M U6 ( .A(prescale[4]), .B(prescale[5]), .C(n3), .Y(N18) );
  INVX2M U7 ( .A(rx_in), .Y(n38) );
  NOR2BX1M U8 ( .AN(dat_samp_en), .B(N12), .Y(n14) );
  OAI2BB2X1M U9 ( .B0(n38), .B1(n17), .A0N(n17), .A1N(sample_1), .Y(n20) );
  NAND2XLM U10 ( .A(N12), .B(dat_samp_en), .Y(n17) );
  OAI2BB2X1M U11 ( .B0(n38), .B1(n16), .A0N(n16), .A1N(sample_2), .Y(n19) );
  NAND2XLM U12 ( .A(N19), .B(n14), .Y(n16) );
  OAI2BB2X1M U13 ( .B0(n12), .B1(n13), .A0N(sampled_bit), .A1N(n13), .Y(n18)
         );
  NAND3BX1M U14 ( .AN(N19), .B(n14), .C(N20), .Y(n13) );
  AOI21X2M U15 ( .A0(sample_1), .A1(rx_in), .B0(n15), .Y(n12) );
  OA21X2M U16 ( .A0(sample_1), .A1(rx_in), .B0(sample_2), .Y(n15) );
  OR2X2M U17 ( .A(prescale[2]), .B(N6), .Y(n2) );
  INVX2M U18 ( .A(prescale[2]), .Y(N7) );
  XNOR2X1M U19 ( .A(\sub_20/carry[4] ), .B(prescale[5]), .Y(N10) );
  OR2X1M U20 ( .A(prescale[4]), .B(\sub_20/carry[3] ), .Y(\sub_20/carry[4] )
         );
  XNOR2X1M U21 ( .A(\sub_20/carry[3] ), .B(prescale[4]), .Y(N9) );
  OR2X1M U22 ( .A(prescale[3]), .B(prescale[2]), .Y(\sub_20/carry[3] ) );
  XNOR2X1M U23 ( .A(prescale[2]), .B(prescale[3]), .Y(N8) );
  CLKINVX1M U24 ( .A(N6), .Y(N13) );
  OAI2BB1X1M U25 ( .A0N(N6), .A1N(prescale[2]), .B0(n2), .Y(N14) );
  OR2X1M U26 ( .A(n2), .B(prescale[3]), .Y(n3) );
  OAI2BB1X1M U27 ( .A0N(n2), .A1N(prescale[3]), .B0(n3), .Y(N15) );
  XNOR2X1M U28 ( .A(prescale[4]), .B(n3), .Y(N16) );
  OAI21X1M U29 ( .A0(prescale[4]), .A1(n3), .B0(prescale[5]), .Y(n4) );
  NAND2BX1M U30 ( .AN(N18), .B(n4), .Y(N17) );
  NOR2BX1M U31 ( .AN(edge_cnt[0]), .B(N6), .Y(n5) );
  OAI2B2X1M U32 ( .A1N(N7), .A0(n5), .B0(edge_cnt[1]), .B1(n5), .Y(n8) );
  NOR2BX1M U33 ( .AN(N6), .B(edge_cnt[0]), .Y(n6) );
  OAI2B2X1M U34 ( .A1N(edge_cnt[1]), .A0(n6), .B0(N7), .B1(n6), .Y(n7) );
  NAND4BBX1M U35 ( .AN(n1), .BN(edge_cnt[5]), .C(n8), .D(n7), .Y(n21) );
  CLKXOR2X2M U36 ( .A(N10), .B(edge_cnt[4]), .Y(n11) );
  CLKXOR2X2M U37 ( .A(N8), .B(edge_cnt[2]), .Y(n10) );
  CLKXOR2X2M U38 ( .A(N9), .B(edge_cnt[3]), .Y(n9) );
  NOR2BX1M U39 ( .AN(edge_cnt[0]), .B(N13), .Y(n22) );
  OAI2B2X1M U40 ( .A1N(N14), .A0(n22), .B0(edge_cnt[1]), .B1(n22), .Y(n25) );
  NOR2BX1M U41 ( .AN(N13), .B(edge_cnt[0]), .Y(n23) );
  OAI2B2X1M U42 ( .A1N(edge_cnt[1]), .A0(n23), .B0(N14), .B1(n23), .Y(n24) );
  NAND4BBX1M U43 ( .AN(N18), .BN(edge_cnt[5]), .C(n25), .D(n24), .Y(n29) );
  CLKXOR2X2M U44 ( .A(N17), .B(edge_cnt[4]), .Y(n28) );
  CLKXOR2X2M U45 ( .A(N15), .B(edge_cnt[2]), .Y(n27) );
  CLKXOR2X2M U46 ( .A(N16), .B(edge_cnt[3]), .Y(n26) );
  NOR2BX1M U47 ( .AN(edge_cnt[0]), .B(N6), .Y(n30) );
  OAI2B2X1M U48 ( .A1N(prescale[2]), .A0(n30), .B0(edge_cnt[1]), .B1(n30), .Y(
        n33) );
  NOR2BX1M U49 ( .AN(N6), .B(edge_cnt[0]), .Y(n31) );
  OAI2B2X1M U50 ( .A1N(edge_cnt[1]), .A0(n31), .B0(prescale[2]), .B1(n31), .Y(
        n32) );
  NAND3BX1M U51 ( .AN(edge_cnt[5]), .B(n33), .C(n32), .Y(n37) );
  CLKXOR2X2M U52 ( .A(prescale[5]), .B(edge_cnt[4]), .Y(n36) );
  CLKXOR2X2M U53 ( .A(prescale[3]), .B(edge_cnt[2]), .Y(n35) );
  CLKXOR2X2M U54 ( .A(prescale[4]), .B(edge_cnt[3]), .Y(n34) );
  NOR4X1M U55 ( .A(n37), .B(n36), .C(n35), .D(n34), .Y(N20) );
endmodule


module EDGE_BIT_counter ( clk, rst, enable, prescale, par_en, edge_cnt, 
        bit_cnt );
  input [5:0] prescale;
  output [5:0] edge_cnt;
  output [3:0] bit_cnt;
  input clk, rst, enable, par_en;
  wire   N9, N10, N11, N12, N13, N14, N15, N30, N31, N32, N33, N34, N35, N47,
         N48, N49, N50, N51, N52, n9, n10, n11, n12, n13, n14, n15, n16, n17,
         n18, n19, n20, n21, n22, n23, n24, \add_27/carry[5] ,
         \add_27/carry[4] , \add_27/carry[3] , \add_27/carry[2] , n1, n2, n3,
         n4, n5, n6, n7, n8, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34,
         n35, n36, n37, n38, n39;

  DFFRQX4M \edge_cnt_reg[5]  ( .D(N52), .CK(clk), .RN(n2), .Q(edge_cnt[5]) );
  DFFRQX4M \edge_cnt_reg[3]  ( .D(N50), .CK(clk), .RN(n2), .Q(edge_cnt[3]) );
  DFFRQX4M \edge_cnt_reg[2]  ( .D(N49), .CK(clk), .RN(n2), .Q(edge_cnt[2]) );
  DFFRQX4M \edge_cnt_reg[4]  ( .D(N51), .CK(clk), .RN(n2), .Q(edge_cnt[4]) );
  DFFRQX4M \edge_cnt_reg[0]  ( .D(N47), .CK(clk), .RN(n2), .Q(edge_cnt[0]) );
  DFFRQX4M \edge_cnt_reg[1]  ( .D(N48), .CK(clk), .RN(n2), .Q(edge_cnt[1]) );
  DFFRQX4M \bit_cnt_reg[0]  ( .D(n24), .CK(clk), .RN(n2), .Q(bit_cnt[0]) );
  DFFRQX1M \bit_cnt_reg[2]  ( .D(n22), .CK(clk), .RN(n2), .Q(bit_cnt[2]) );
  DFFRX1M \bit_cnt_reg[1]  ( .D(n23), .CK(clk), .RN(n2), .Q(bit_cnt[1]), .QN(
        n36) );
  DFFRX2M \bit_cnt_reg[3]  ( .D(n21), .CK(clk), .RN(n2), .Q(bit_cnt[3]), .QN(
        n38) );
  NOR2X1M U3 ( .A(n36), .B(bit_cnt[0]), .Y(n17) );
  NOR4X2M U4 ( .A(n33), .B(n32), .C(n31), .D(n30), .Y(N15) );
  NOR2X2M U5 ( .A(n4), .B(prescale[2]), .Y(n5) );
  INVX4M U6 ( .A(n3), .Y(n2) );
  INVX2M U7 ( .A(rst), .Y(n3) );
  INVX2M U8 ( .A(n1), .Y(n34) );
  INVX2M U9 ( .A(enable), .Y(n39) );
  BUFX4M U10 ( .A(n13), .Y(n1) );
  NOR2XLM U11 ( .A(n39), .B(N15), .Y(n13) );
  AND2X2M U12 ( .A(N31), .B(n1), .Y(N48) );
  AND2X2M U13 ( .A(N32), .B(n1), .Y(N49) );
  AND2X2M U14 ( .A(N33), .B(n1), .Y(N50) );
  AND2X2M U15 ( .A(N34), .B(n1), .Y(N51) );
  OAI211X4M U16 ( .A0(n18), .A1(n19), .B0(n20), .C0(enable), .Y(n11) );
  NAND3BX2M U17 ( .AN(par_en), .B(n37), .C(n36), .Y(n18) );
  NAND2X2M U18 ( .A(bit_cnt[0]), .B(bit_cnt[3]), .Y(n19) );
  NAND4X2M U19 ( .A(par_en), .B(bit_cnt[3]), .C(n17), .D(n37), .Y(n20) );
  OAI32X1M U20 ( .A0(n9), .A1(n10), .A2(n11), .B0(n12), .B1(n38), .Y(n21) );
  AOI2B1X1M U21 ( .A1N(n11), .A0(n10), .B0(n1), .Y(n12) );
  NAND2X2M U22 ( .A(n34), .B(n38), .Y(n9) );
  NAND3X2M U23 ( .A(bit_cnt[0]), .B(bit_cnt[1]), .C(bit_cnt[2]), .Y(n10) );
  OAI32X1M U24 ( .A0(n11), .A1(bit_cnt[0]), .A2(n1), .B0(n35), .B1(n34), .Y(
        n24) );
  INVX2M U25 ( .A(bit_cnt[0]), .Y(n35) );
  OAI22X1M U26 ( .A0(n36), .A1(n34), .B0(n16), .B1(n11), .Y(n23) );
  AOI31X2M U27 ( .A0(n34), .A1(n36), .A2(bit_cnt[0]), .B0(n17), .Y(n16) );
  AND2X2M U28 ( .A(N30), .B(n1), .Y(N47) );
  AND2X2M U29 ( .A(N35), .B(n1), .Y(N52) );
  NOR2X2M U30 ( .A(n14), .B(n39), .Y(n22) );
  XNOR2X2M U31 ( .A(n15), .B(n37), .Y(n14) );
  NAND3XLM U32 ( .A(bit_cnt[0]), .B(bit_cnt[1]), .C(N15), .Y(n15) );
  ADDHX1M U33 ( .A(edge_cnt[1]), .B(edge_cnt[0]), .CO(\add_27/carry[2] ), .S(
        N31) );
  ADDHX1M U34 ( .A(edge_cnt[2]), .B(\add_27/carry[2] ), .CO(\add_27/carry[3] ), 
        .S(N32) );
  ADDHX1M U35 ( .A(edge_cnt[3]), .B(\add_27/carry[3] ), .CO(\add_27/carry[4] ), 
        .S(N33) );
  ADDHX1M U36 ( .A(edge_cnt[4]), .B(\add_27/carry[4] ), .CO(\add_27/carry[5] ), 
        .S(N34) );
  INVX2M U37 ( .A(bit_cnt[2]), .Y(n37) );
  OR2X2M U38 ( .A(prescale[1]), .B(prescale[0]), .Y(n4) );
  INVX2M U39 ( .A(prescale[3]), .Y(n8) );
  CLKINVX1M U40 ( .A(prescale[0]), .Y(N9) );
  OAI2BB1X1M U41 ( .A0N(prescale[0]), .A1N(prescale[1]), .B0(n4), .Y(N10) );
  AO21XLM U42 ( .A0(n4), .A1(prescale[2]), .B0(n5), .Y(N11) );
  CLKNAND2X2M U43 ( .A(n5), .B(n8), .Y(n6) );
  OAI21X1M U44 ( .A0(n5), .A1(n8), .B0(n6), .Y(N12) );
  XNOR2X1M U45 ( .A(prescale[4]), .B(n6), .Y(N13) );
  NOR2X1M U46 ( .A(prescale[4]), .B(n6), .Y(n7) );
  CLKXOR2X2M U47 ( .A(prescale[5]), .B(n7), .Y(N14) );
  CLKINVX1M U48 ( .A(edge_cnt[0]), .Y(N30) );
  CLKXOR2X2M U49 ( .A(\add_27/carry[5] ), .B(edge_cnt[5]), .Y(N35) );
  NOR2BX1M U50 ( .AN(edge_cnt[0]), .B(N9), .Y(n25) );
  OAI2B2X1M U51 ( .A1N(N10), .A0(n25), .B0(edge_cnt[1]), .B1(n25), .Y(n29) );
  NOR2BX1M U52 ( .AN(N9), .B(edge_cnt[0]), .Y(n26) );
  OAI2B2X1M U53 ( .A1N(edge_cnt[1]), .A0(n26), .B0(N10), .B1(n26), .Y(n28) );
  XNOR2X1M U54 ( .A(N14), .B(edge_cnt[5]), .Y(n27) );
  NAND3X1M U55 ( .A(n29), .B(n28), .C(n27), .Y(n33) );
  CLKXOR2X2M U56 ( .A(N13), .B(edge_cnt[4]), .Y(n32) );
  CLKXOR2X2M U57 ( .A(N11), .B(edge_cnt[2]), .Y(n31) );
  CLKXOR2X2M U58 ( .A(N12), .B(edge_cnt[3]), .Y(n30) );
endmodule


module DESERIALIZER ( clk, rst, deser_en, sampled_bit, p_data );
  output [7:0] p_data;
  input clk, rst, deser_en, sampled_bit;
  wire   n9, n10, n11, n12, n13, n14, n15, n16, n1, n2, n3, n4, n5, n6, n7, n8,
         n17, n18, n19;

  DFFRQX1M \p_data_reg[0]  ( .D(n9), .CK(clk), .RN(n2), .Q(p_data[0]) );
  DFFRQX1M \p_data_reg[5]  ( .D(n14), .CK(clk), .RN(n2), .Q(p_data[5]) );
  DFFRQX1M \p_data_reg[6]  ( .D(n15), .CK(clk), .RN(n2), .Q(p_data[6]) );
  DFFRQX1M \p_data_reg[2]  ( .D(n11), .CK(clk), .RN(n2), .Q(p_data[2]) );
  DFFRQX1M \p_data_reg[4]  ( .D(n13), .CK(clk), .RN(n2), .Q(p_data[4]) );
  DFFRQX1M \p_data_reg[7]  ( .D(n16), .CK(clk), .RN(n2), .Q(p_data[7]) );
  DFFRQX1M \p_data_reg[3]  ( .D(n12), .CK(clk), .RN(n2), .Q(p_data[3]) );
  DFFRQX1M \p_data_reg[1]  ( .D(n10), .CK(clk), .RN(n2), .Q(p_data[1]) );
  INVX4M U2 ( .A(n3), .Y(n2) );
  INVX2M U3 ( .A(rst), .Y(n3) );
  INVX4M U4 ( .A(n1), .Y(n19) );
  OAI22X1M U5 ( .A0(n19), .A1(n17), .B0(n1), .B1(n18), .Y(n10) );
  OAI22X1M U6 ( .A0(n19), .A1(n8), .B0(n1), .B1(n17), .Y(n11) );
  OAI22X1M U7 ( .A0(n19), .A1(n7), .B0(n1), .B1(n8), .Y(n12) );
  OAI22X1M U8 ( .A0(n19), .A1(n6), .B0(n1), .B1(n7), .Y(n13) );
  OAI22X1M U9 ( .A0(n19), .A1(n5), .B0(n1), .B1(n6), .Y(n14) );
  OAI22X1M U10 ( .A0(n19), .A1(n4), .B0(n1), .B1(n5), .Y(n15) );
  BUFX4M U11 ( .A(deser_en), .Y(n1) );
  OAI2BB2X1M U12 ( .B0(n19), .B1(n18), .A0N(p_data[0]), .A1N(n19), .Y(n9) );
  OAI2BB2X1M U13 ( .B0(n1), .B1(n4), .A0N(sampled_bit), .A1N(n1), .Y(n16) );
  INVX2M U14 ( .A(p_data[1]), .Y(n18) );
  INVX2M U15 ( .A(p_data[3]), .Y(n8) );
  INVX2M U16 ( .A(p_data[4]), .Y(n7) );
  INVX2M U17 ( .A(p_data[7]), .Y(n4) );
  INVX2M U18 ( .A(p_data[2]), .Y(n17) );
  INVX2M U19 ( .A(p_data[6]), .Y(n5) );
  INVX2M U20 ( .A(p_data[5]), .Y(n6) );
endmodule


module PARITY_CHECK ( clk, rst, p_data, par_chk_en, par_typ, sampled_bit, 
        parity_err );
  input [7:0] p_data;
  input clk, rst, par_chk_en, par_typ, sampled_bit;
  output parity_err;
  wire   n11, n1, n3, n4, n5, n6, n7, n8, n2, n10;

  DFFRQX2M parity_err_reg ( .D(n8), .CK(clk), .RN(rst), .Q(n11) );
  INVXLM U2 ( .A(n11), .Y(n2) );
  INVX8M U3 ( .A(n2), .Y(parity_err) );
  OAI2BB2XLM U4 ( .B0(n1), .B1(n10), .A0N(parity_err), .A1N(n10), .Y(n8) );
  XOR3XLM U5 ( .A(n3), .B(n4), .C(n5), .Y(n1) );
  INVX2M U6 ( .A(par_chk_en), .Y(n10) );
  XNOR2X2M U7 ( .A(par_typ), .B(p_data[1]), .Y(n5) );
  XOR3XLM U8 ( .A(p_data[2]), .B(p_data[0]), .C(n7), .Y(n3) );
  XNOR2X2M U9 ( .A(p_data[4]), .B(p_data[3]), .Y(n7) );
  XOR3XLM U10 ( .A(p_data[6]), .B(p_data[5]), .C(n6), .Y(n4) );
  XNOR2X2M U11 ( .A(sampled_bit), .B(p_data[7]), .Y(n6) );
endmodule


module STRT_CHECK ( clk, rst, strt_chk_en, sampled_bit, strt_glitch );
  input clk, rst, strt_chk_en, sampled_bit;
  output strt_glitch;
  wire   n1;

  DFFRQX1M strt_glitch_reg ( .D(n1), .CK(clk), .RN(rst), .Q(strt_glitch) );
  AO2B2XLM U2 ( .B0(strt_chk_en), .B1(sampled_bit), .A0(strt_glitch), .A1N(
        strt_chk_en), .Y(n1) );
endmodule


module STOP_CHECK ( clk, rst, stp_chk_en, sampled_bit, stop_err );
  input clk, rst, stp_chk_en, sampled_bit;
  output stop_err;
  wire   n5, n2, n1, n4;

  DFFRQX2M stop_err_reg ( .D(n2), .CK(clk), .RN(rst), .Q(n5) );
  INVXLM U2 ( .A(n5), .Y(n1) );
  INVX8M U3 ( .A(n1), .Y(stop_err) );
  OAI2BB2XLM U4 ( .B0(sampled_bit), .B1(n4), .A0N(stop_err), .A1N(n4), .Y(n2)
         );
  INVX2M U5 ( .A(stp_chk_en), .Y(n4) );
endmodule


module UART_RX_RX_OUT_WIDTH8_PRESCALE_WIDTH6 ( CLK, RST, PAR_TYP, PAR_EN, 
        PRESCALE, RX_IN, P_DATA, DATA_VALID, PARITY_ERR, STOP_ERR );
  input [5:0] PRESCALE;
  output [7:0] P_DATA;
  input CLK, RST, PAR_TYP, PAR_EN, RX_IN;
  output DATA_VALID, PARITY_ERR, STOP_ERR;
  wire   PAR_CHK_EN, STRT_CHK_EN, STP_CHK_EN, DESER_EN, DAT_SAMP_EN, ENABLE,
         STRT_GLITCH, SAMPLED_BIT, n1, n2;
  wire   [5:0] EDGE_CNT;
  wire   [3:0] BIT_CNT;

  FSM FSM_U0 ( .clk(CLK), .rst(n1), .rx_in(RX_IN), .par_en(PAR_EN), .bit_cnt(
        BIT_CNT), .strt_glitch(STRT_GLITCH), .parity_err(PARITY_ERR), 
        .stop_err(STOP_ERR), .prescale(PRESCALE), .edge_cnt(EDGE_CNT), 
        .enable(ENABLE), .dat_samp_en(DAT_SAMP_EN), .strt_chk_en(STRT_CHK_EN), 
        .par_chk_en(PAR_CHK_EN), .stp_chk_en(STP_CHK_EN), .deser_en(DESER_EN), 
        .data_valid(DATA_VALID) );
  DATA_SAMPLING DATA_SAMPLING_U0 ( .clk(CLK), .rst(n1), .prescale(PRESCALE), 
        .rx_in(RX_IN), .dat_samp_en(DAT_SAMP_EN), .edge_cnt(EDGE_CNT), 
        .sampled_bit(SAMPLED_BIT) );
  EDGE_BIT_counter EDGE_BIT_counter_U0 ( .clk(CLK), .rst(n1), .enable(ENABLE), 
        .prescale(PRESCALE), .par_en(PAR_EN), .edge_cnt(EDGE_CNT), .bit_cnt(
        BIT_CNT) );
  DESERIALIZER DESERIALIZER_U0 ( .clk(CLK), .rst(n1), .deser_en(DESER_EN), 
        .sampled_bit(SAMPLED_BIT), .p_data(P_DATA) );
  PARITY_CHECK PARITY_CHECK_U0 ( .clk(CLK), .rst(n1), .p_data(P_DATA), 
        .par_chk_en(PAR_CHK_EN), .par_typ(PAR_TYP), .sampled_bit(SAMPLED_BIT), 
        .parity_err(PARITY_ERR) );
  STRT_CHECK STRT_CHECK_U0 ( .clk(CLK), .rst(n1), .strt_chk_en(STRT_CHK_EN), 
        .sampled_bit(SAMPLED_BIT), .strt_glitch(STRT_GLITCH) );
  STOP_CHECK STOP_CHECK_U0 ( .clk(CLK), .rst(n1), .stp_chk_en(STP_CHK_EN), 
        .sampled_bit(SAMPLED_BIT), .stop_err(STOP_ERR) );
  INVX4M U1 ( .A(n2), .Y(n1) );
  INVX2M U2 ( .A(RST), .Y(n2) );
endmodule


module UART_TOP_PRESCALE_WIDTH6_DATA_WIDTH8 ( TX_CLK, RX_CLK, RST, PAR_TYP, 
        PAR_EN, PRESCALE, TX_IN_P, RX_IN_S, TX_IN_V, TX_OUT_S, TX_OUT_V, 
        RX_OUT_P, RX_OUT_V, PARITY_ERR, STOP_ERR );
  input [5:0] PRESCALE;
  input [7:0] TX_IN_P;
  output [7:0] RX_OUT_P;
  input TX_CLK, RX_CLK, RST, PAR_TYP, PAR_EN, RX_IN_S, TX_IN_V;
  output TX_OUT_S, TX_OUT_V, RX_OUT_V, PARITY_ERR, STOP_ERR;
  wire   n1, n2;

  UART_TX_TX_IN_WIDTH8 UART_TX_block ( .CLK(TX_CLK), .RST(n1), .PAR_EN(PAR_EN), 
        .PAR_TYP(PAR_TYP), .P_DATA(TX_IN_P), .DATA_VALID(TX_IN_V), .TX_OUT(
        TX_OUT_S), .Busy(TX_OUT_V) );
  UART_RX_RX_OUT_WIDTH8_PRESCALE_WIDTH6 UART_RX_block ( .CLK(RX_CLK), .RST(n1), 
        .PAR_TYP(PAR_TYP), .PAR_EN(PAR_EN), .PRESCALE(PRESCALE), .RX_IN(
        RX_IN_S), .P_DATA(RX_OUT_P), .DATA_VALID(RX_OUT_V), .PARITY_ERR(
        PARITY_ERR), .STOP_ERR(STOP_ERR) );
  INVX2M U1 ( .A(n2), .Y(n1) );
  INVX2M U2 ( .A(RST), .Y(n2) );
endmodule


module REG_File_WIDTH8_DEPTH8_ADDR4 ( CLK, RST, WrData, Address, WrEn, RdEn, 
        RdData, REG0, REG1, REG2, REG3, RdData_Valid );
  input [7:0] WrData;
  input [3:0] Address;
  output [7:0] RdData;
  output [7:0] REG0;
  output [7:0] REG1;
  output [7:0] REG2;
  output [7:0] REG3;
  input CLK, RST, WrEn, RdEn;
  output RdData_Valid;
  wire   N11, N12, N13, n156, \Reg_File[7][7] , \Reg_File[7][6] ,
         \Reg_File[7][5] , \Reg_File[7][4] , \Reg_File[7][3] ,
         \Reg_File[7][2] , \Reg_File[7][1] , \Reg_File[7][0] ,
         \Reg_File[6][7] , \Reg_File[6][6] , \Reg_File[6][5] ,
         \Reg_File[6][4] , \Reg_File[6][3] , \Reg_File[6][2] ,
         \Reg_File[6][1] , \Reg_File[6][0] , \Reg_File[5][7] ,
         \Reg_File[5][6] , \Reg_File[5][5] , \Reg_File[5][4] ,
         \Reg_File[5][3] , \Reg_File[5][2] , \Reg_File[5][1] ,
         \Reg_File[5][0] , \Reg_File[4][7] , \Reg_File[4][6] ,
         \Reg_File[4][5] , \Reg_File[4][4] , \Reg_File[4][3] ,
         \Reg_File[4][2] , \Reg_File[4][1] , \Reg_File[4][0] , N27, N28, N29,
         N30, N31, N32, N33, N34, n2, n3, n14, n15, n16, n17, n18, n19, n20,
         n21, n22, n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34,
         n35, n36, n37, n38, n39, n40, n41, n42, n43, n44, n45, n46, n47, n48,
         n49, n50, n51, n52, n53, n54, n55, n56, n57, n58, n59, n60, n61, n62,
         n63, n64, n65, n66, n67, n68, n69, n70, n71, n72, n73, n74, n75, n76,
         n77, n78, n79, n80, n81, n82, n83, n84, n85, n86, n87, n88, n89, n90,
         n91, n92, n93, n94, n95, n96, n4, n5, n6, n7, n8, n9, n10, n11, n12,
         n13, n97, n98, n99, n100, n101, n102, n103, n104, n105, n106, n107,
         n108, n109, n110, n111, n112, n113, n114, n115, n116, n117, n118,
         n119, n120, n121, n122, n123, n124, n125, n126, n127, n128, n129,
         n130, n131, n132, n133, n134, n135, n136, n137, n138, n139, n140,
         n141, n142, n143, n144, n145, n146, n147, n148, n149, n150, n151,
         n152, n153, n154, n155;
  assign N11 = Address[0];
  assign N12 = Address[1];
  assign N13 = Address[2];

  DFFRHQX8M \Reg_File_reg[2][6]  ( .D(n55), .CK(CLK), .RN(n142), .Q(REG2[6])
         );
  DFFRHQX8M \Reg_File_reg[2][4]  ( .D(n53), .CK(CLK), .RN(n142), .Q(REG2[4])
         );
  DFFRHQX8M \Reg_File_reg[2][3]  ( .D(n52), .CK(CLK), .RN(n142), .Q(REG2[3])
         );
  DFFRHQX8M \Reg_File_reg[1][7]  ( .D(n48), .CK(CLK), .RN(n141), .Q(REG1[7])
         );
  NOR3BX4M U97 ( .AN(WrEn), .B(Address[3]), .C(RdEn), .Y(n18) );
  DFFRQX2M \RdData_reg[7]  ( .D(n32), .CK(CLK), .RN(n140), .Q(RdData[7]) );
  DFFRQX2M \RdData_reg[6]  ( .D(n31), .CK(CLK), .RN(n140), .Q(RdData[6]) );
  DFFRQX2M \RdData_reg[5]  ( .D(n30), .CK(CLK), .RN(n140), .Q(RdData[5]) );
  DFFRQX2M \RdData_reg[4]  ( .D(n29), .CK(CLK), .RN(n140), .Q(RdData[4]) );
  DFFRQX2M \RdData_reg[3]  ( .D(n28), .CK(CLK), .RN(n140), .Q(RdData[3]) );
  DFFRQX2M \RdData_reg[2]  ( .D(n27), .CK(CLK), .RN(n140), .Q(RdData[2]) );
  DFFRQX2M \RdData_reg[1]  ( .D(n26), .CK(CLK), .RN(n140), .Q(RdData[1]) );
  DFFRQX2M \RdData_reg[0]  ( .D(n25), .CK(CLK), .RN(n142), .Q(RdData[0]) );
  DFFRQX2M RdData_Valid_reg ( .D(n24), .CK(CLK), .RN(n140), .Q(RdData_Valid)
         );
  DFFRQX2M \Reg_File_reg[5][7]  ( .D(n80), .CK(CLK), .RN(n144), .Q(
        \Reg_File[5][7] ) );
  DFFRQX2M \Reg_File_reg[5][6]  ( .D(n79), .CK(CLK), .RN(n144), .Q(
        \Reg_File[5][6] ) );
  DFFRQX2M \Reg_File_reg[5][5]  ( .D(n78), .CK(CLK), .RN(n144), .Q(
        \Reg_File[5][5] ) );
  DFFRQX2M \Reg_File_reg[5][4]  ( .D(n77), .CK(CLK), .RN(n144), .Q(
        \Reg_File[5][4] ) );
  DFFRQX2M \Reg_File_reg[5][3]  ( .D(n76), .CK(CLK), .RN(n144), .Q(
        \Reg_File[5][3] ) );
  DFFRQX2M \Reg_File_reg[5][2]  ( .D(n75), .CK(CLK), .RN(n143), .Q(
        \Reg_File[5][2] ) );
  DFFRQX2M \Reg_File_reg[5][1]  ( .D(n74), .CK(CLK), .RN(n143), .Q(
        \Reg_File[5][1] ) );
  DFFRQX2M \Reg_File_reg[5][0]  ( .D(n73), .CK(CLK), .RN(n143), .Q(
        \Reg_File[5][0] ) );
  DFFRQX2M \Reg_File_reg[4][7]  ( .D(n72), .CK(CLK), .RN(n143), .Q(
        \Reg_File[4][7] ) );
  DFFRQX2M \Reg_File_reg[4][6]  ( .D(n71), .CK(CLK), .RN(n143), .Q(
        \Reg_File[4][6] ) );
  DFFRQX2M \Reg_File_reg[4][5]  ( .D(n70), .CK(CLK), .RN(n143), .Q(
        \Reg_File[4][5] ) );
  DFFRQX2M \Reg_File_reg[4][4]  ( .D(n69), .CK(CLK), .RN(n143), .Q(
        \Reg_File[4][4] ) );
  DFFRQX2M \Reg_File_reg[4][3]  ( .D(n68), .CK(CLK), .RN(n143), .Q(
        \Reg_File[4][3] ) );
  DFFRQX2M \Reg_File_reg[4][2]  ( .D(n67), .CK(CLK), .RN(n143), .Q(
        \Reg_File[4][2] ) );
  DFFRQX2M \Reg_File_reg[4][1]  ( .D(n66), .CK(CLK), .RN(n143), .Q(
        \Reg_File[4][1] ) );
  DFFRQX2M \Reg_File_reg[4][0]  ( .D(n65), .CK(CLK), .RN(n143), .Q(
        \Reg_File[4][0] ) );
  DFFRQX2M \Reg_File_reg[6][7]  ( .D(n88), .CK(CLK), .RN(n144), .Q(
        \Reg_File[6][7] ) );
  DFFRQX2M \Reg_File_reg[6][6]  ( .D(n87), .CK(CLK), .RN(n144), .Q(
        \Reg_File[6][6] ) );
  DFFRQX2M \Reg_File_reg[6][5]  ( .D(n86), .CK(CLK), .RN(n144), .Q(
        \Reg_File[6][5] ) );
  DFFRQX2M \Reg_File_reg[6][4]  ( .D(n85), .CK(CLK), .RN(n144), .Q(
        \Reg_File[6][4] ) );
  DFFRQX2M \Reg_File_reg[6][3]  ( .D(n84), .CK(CLK), .RN(n144), .Q(
        \Reg_File[6][3] ) );
  DFFRQX2M \Reg_File_reg[6][2]  ( .D(n83), .CK(CLK), .RN(n144), .Q(
        \Reg_File[6][2] ) );
  DFFRQX2M \Reg_File_reg[6][1]  ( .D(n82), .CK(CLK), .RN(n144), .Q(
        \Reg_File[6][1] ) );
  DFFRQX2M \Reg_File_reg[6][0]  ( .D(n81), .CK(CLK), .RN(n144), .Q(
        \Reg_File[6][0] ) );
  DFFRQX2M \Reg_File_reg[7][7]  ( .D(n96), .CK(CLK), .RN(n140), .Q(
        \Reg_File[7][7] ) );
  DFFRQX2M \Reg_File_reg[7][6]  ( .D(n95), .CK(CLK), .RN(n142), .Q(
        \Reg_File[7][6] ) );
  DFFRQX2M \Reg_File_reg[7][5]  ( .D(n94), .CK(CLK), .RN(n144), .Q(
        \Reg_File[7][5] ) );
  DFFRQX2M \Reg_File_reg[7][4]  ( .D(n93), .CK(CLK), .RN(n143), .Q(
        \Reg_File[7][4] ) );
  DFFRQX2M \Reg_File_reg[7][3]  ( .D(n92), .CK(CLK), .RN(n141), .Q(
        \Reg_File[7][3] ) );
  DFFRQX2M \Reg_File_reg[7][2]  ( .D(n91), .CK(CLK), .RN(n140), .Q(
        \Reg_File[7][2] ) );
  DFFRQX2M \Reg_File_reg[7][1]  ( .D(n90), .CK(CLK), .RN(n142), .Q(
        \Reg_File[7][1] ) );
  DFFRQX2M \Reg_File_reg[7][0]  ( .D(n89), .CK(CLK), .RN(n145), .Q(
        \Reg_File[7][0] ) );
  DFFRQX2M \Reg_File_reg[3][0]  ( .D(n57), .CK(CLK), .RN(n142), .Q(REG3[0]) );
  DFFRQX2M \Reg_File_reg[2][1]  ( .D(n50), .CK(CLK), .RN(n142), .Q(REG2[1]) );
  DFFSQX2M \Reg_File_reg[3][5]  ( .D(n62), .CK(CLK), .SN(n140), .Q(REG3[5]) );
  DFFRQX2M \Reg_File_reg[3][1]  ( .D(n58), .CK(CLK), .RN(n142), .Q(REG3[1]) );
  DFFRQX2M \Reg_File_reg[3][4]  ( .D(n61), .CK(CLK), .RN(n142), .Q(REG3[4]) );
  DFFRQX2M \Reg_File_reg[3][6]  ( .D(n63), .CK(CLK), .RN(n143), .Q(REG3[6]) );
  DFFRQX2M \Reg_File_reg[3][3]  ( .D(n60), .CK(CLK), .RN(n142), .Q(REG3[3]) );
  DFFRQX2M \Reg_File_reg[3][2]  ( .D(n59), .CK(CLK), .RN(n142), .Q(REG3[2]) );
  DFFRQX2M \Reg_File_reg[3][7]  ( .D(n64), .CK(CLK), .RN(n143), .Q(REG3[7]) );
  DFFRQX4M \Reg_File_reg[2][2]  ( .D(n51), .CK(CLK), .RN(n142), .Q(REG2[2]) );
  DFFRQX2M \Reg_File_reg[0][2]  ( .D(n35), .CK(CLK), .RN(n140), .Q(REG0[2]) );
  DFFRQX2M \Reg_File_reg[0][1]  ( .D(n34), .CK(CLK), .RN(n141), .Q(REG0[1]) );
  DFFRQX2M \Reg_File_reg[0][3]  ( .D(n36), .CK(CLK), .RN(n141), .Q(REG0[3]) );
  DFFRQX2M \Reg_File_reg[0][0]  ( .D(n33), .CK(CLK), .RN(n140), .Q(REG0[0]) );
  DFFRQX4M \Reg_File_reg[1][3]  ( .D(n44), .CK(CLK), .RN(n141), .Q(REG1[3]) );
  DFFRQX4M \Reg_File_reg[1][2]  ( .D(n43), .CK(CLK), .RN(n141), .Q(REG1[2]) );
  DFFRQX4M \Reg_File_reg[1][1]  ( .D(n42), .CK(CLK), .RN(n141), .Q(REG1[1]) );
  DFFSQX2M \Reg_File_reg[2][0]  ( .D(n49), .CK(CLK), .SN(n140), .Q(REG2[0]) );
  DFFRQX2M \Reg_File_reg[0][4]  ( .D(n37), .CK(CLK), .RN(n141), .Q(REG0[4]) );
  DFFRQX2M \Reg_File_reg[1][0]  ( .D(n41), .CK(CLK), .RN(n141), .Q(n156) );
  DFFRQX2M \Reg_File_reg[0][5]  ( .D(n38), .CK(CLK), .RN(n141), .Q(REG0[5]) );
  DFFRHQX8M \Reg_File_reg[1][4]  ( .D(n45), .CK(CLK), .RN(n141), .Q(REG1[4])
         );
  DFFRQX2M \Reg_File_reg[0][6]  ( .D(n39), .CK(CLK), .RN(n141), .Q(REG0[6]) );
  DFFSQX4M \Reg_File_reg[2][7]  ( .D(n56), .CK(CLK), .SN(n140), .Q(REG2[7]) );
  DFFRHQX4M \Reg_File_reg[1][6]  ( .D(n47), .CK(CLK), .RN(n141), .Q(REG1[6])
         );
  DFFRQX4M \Reg_File_reg[2][5]  ( .D(n54), .CK(CLK), .RN(n142), .Q(REG2[5]) );
  DFFRHQX8M \Reg_File_reg[1][5]  ( .D(n46), .CK(CLK), .RN(n142), .Q(REG1[5])
         );
  DFFRQX4M \Reg_File_reg[0][7]  ( .D(n40), .CK(CLK), .RN(n141), .Q(REG0[7]) );
  BUFX14M U3 ( .A(n156), .Y(REG1[0]) );
  OAI2BB2XLM U4 ( .B0(n155), .B1(n137), .A0N(REG1[7]), .A1N(n137), .Y(n48) );
  OAI22XLM U5 ( .A0(n125), .A1(n114), .B0(n126), .B1(n113), .Y(N28) );
  AOI221X1M U6 ( .A0(\Reg_File[4][6] ), .A1(n127), .B0(\Reg_File[6][6] ), .B1(
        n128), .C0(n112), .Y(n113) );
  AOI221X1M U7 ( .A0(\Reg_File[5][6] ), .A1(n127), .B0(\Reg_File[7][6] ), .B1(
        n128), .C0(n111), .Y(n114) );
  OAI22XLM U8 ( .A0(n125), .A1(n110), .B0(n126), .B1(n109), .Y(N29) );
  AOI221X1M U9 ( .A0(\Reg_File[4][5] ), .A1(n127), .B0(\Reg_File[6][5] ), .B1(
        n128), .C0(n108), .Y(n109) );
  AOI221X1M U10 ( .A0(\Reg_File[5][5] ), .A1(n127), .B0(\Reg_File[7][5] ), 
        .B1(n128), .C0(n107), .Y(n110) );
  AO22XLM U11 ( .A0(REG3[5]), .A1(n129), .B0(REG1[5]), .B1(n130), .Y(n107) );
  OAI22XLM U12 ( .A0(n125), .A1(n106), .B0(n126), .B1(n105), .Y(N30) );
  AOI221X1M U13 ( .A0(\Reg_File[4][4] ), .A1(n127), .B0(\Reg_File[6][4] ), 
        .B1(n128), .C0(n104), .Y(n105) );
  AOI221X1M U14 ( .A0(\Reg_File[5][4] ), .A1(n127), .B0(\Reg_File[7][4] ), 
        .B1(n128), .C0(n103), .Y(n106) );
  OAI22XLM U15 ( .A0(n125), .A1(n102), .B0(n126), .B1(n101), .Y(N31) );
  AOI221X1M U16 ( .A0(\Reg_File[4][3] ), .A1(n127), .B0(\Reg_File[6][3] ), 
        .B1(n128), .C0(n100), .Y(n101) );
  AOI221X1M U17 ( .A0(\Reg_File[5][3] ), .A1(n127), .B0(\Reg_File[7][3] ), 
        .B1(n128), .C0(n99), .Y(n102) );
  OAI22XLM U18 ( .A0(n125), .A1(n98), .B0(n126), .B1(n97), .Y(N32) );
  AOI221X1M U19 ( .A0(\Reg_File[4][2] ), .A1(n127), .B0(\Reg_File[6][2] ), 
        .B1(n128), .C0(n13), .Y(n97) );
  AOI221X1M U20 ( .A0(\Reg_File[5][2] ), .A1(n127), .B0(\Reg_File[7][2] ), 
        .B1(n128), .C0(n12), .Y(n98) );
  OAI22XLM U21 ( .A0(n125), .A1(n11), .B0(n126), .B1(n10), .Y(N33) );
  AOI221X1M U22 ( .A0(\Reg_File[4][1] ), .A1(n127), .B0(\Reg_File[6][1] ), 
        .B1(n128), .C0(n9), .Y(n10) );
  AOI221X1M U23 ( .A0(\Reg_File[5][1] ), .A1(n127), .B0(\Reg_File[7][1] ), 
        .B1(n128), .C0(n8), .Y(n11) );
  OAI22XLM U24 ( .A0(n125), .A1(n7), .B0(n126), .B1(n6), .Y(N34) );
  AOI221X1M U25 ( .A0(\Reg_File[4][0] ), .A1(n127), .B0(\Reg_File[6][0] ), 
        .B1(n128), .C0(n5), .Y(n6) );
  AOI221X1M U26 ( .A0(\Reg_File[5][0] ), .A1(n127), .B0(\Reg_File[7][0] ), 
        .B1(n128), .C0(n4), .Y(n7) );
  OAI22XLM U27 ( .A0(n122), .A1(n125), .B0(n126), .B1(n121), .Y(N27) );
  AOI221X1M U28 ( .A0(\Reg_File[4][7] ), .A1(n127), .B0(\Reg_File[6][7] ), 
        .B1(n128), .C0(n118), .Y(n121) );
  AOI221X1M U29 ( .A0(\Reg_File[5][7] ), .A1(n127), .B0(\Reg_File[7][7] ), 
        .B1(n128), .C0(n115), .Y(n122) );
  AO22XLM U30 ( .A0(REG3[7]), .A1(n129), .B0(REG1[7]), .B1(n130), .Y(n115) );
  NOR2BX4M U31 ( .AN(n18), .B(N13), .Y(n14) );
  AND2X2M U32 ( .A(N13), .B(n18), .Y(n20) );
  AO22XLM U33 ( .A0(REG3[0]), .A1(n129), .B0(REG1[0]), .B1(n130), .Y(n4) );
  AO22XLM U34 ( .A0(REG3[1]), .A1(n129), .B0(REG1[1]), .B1(n130), .Y(n8) );
  AO22XLM U35 ( .A0(REG3[2]), .A1(n129), .B0(REG1[2]), .B1(n130), .Y(n12) );
  AO22XLM U36 ( .A0(REG3[3]), .A1(n129), .B0(REG1[3]), .B1(n130), .Y(n99) );
  AO22XLM U37 ( .A0(REG3[4]), .A1(n129), .B0(REG1[4]), .B1(n130), .Y(n103) );
  AO22XLM U38 ( .A0(REG2[4]), .A1(n129), .B0(REG0[4]), .B1(n130), .Y(n104) );
  AO22XLM U39 ( .A0(REG2[5]), .A1(n129), .B0(REG0[5]), .B1(n130), .Y(n108) );
  AO22XLM U40 ( .A0(REG3[6]), .A1(n129), .B0(REG1[6]), .B1(n130), .Y(n111) );
  AO22XLM U41 ( .A0(REG2[6]), .A1(n129), .B0(REG0[6]), .B1(n130), .Y(n112) );
  AO22XLM U42 ( .A0(REG2[7]), .A1(n129), .B0(REG0[7]), .B1(n130), .Y(n118) );
  OAI2BB2XLM U43 ( .B0(n148), .B1(n137), .A0N(REG1[0]), .A1N(n137), .Y(n41) );
  OAI2BB2XLM U44 ( .B0(n149), .B1(n137), .A0N(REG1[1]), .A1N(n137), .Y(n42) );
  OAI2BB2XLM U45 ( .B0(n150), .B1(n137), .A0N(REG1[2]), .A1N(n137), .Y(n43) );
  OAI2BB2XLM U46 ( .B0(n151), .B1(n137), .A0N(REG1[3]), .A1N(n137), .Y(n44) );
  OAI2BB2XLM U47 ( .B0(n152), .B1(n137), .A0N(REG1[4]), .A1N(n137), .Y(n45) );
  OAI2BB2XLM U48 ( .B0(n154), .B1(n137), .A0N(REG1[6]), .A1N(n137), .Y(n47) );
  OAI2BB2XLM U49 ( .B0(n3), .B1(n152), .A0N(REG0[4]), .A1N(n138), .Y(n37) );
  OAI2BB2XLM U50 ( .B0(n3), .B1(n153), .A0N(REG0[5]), .A1N(n138), .Y(n38) );
  OAI2BB2XLM U51 ( .B0(n3), .B1(n154), .A0N(REG0[6]), .A1N(n138), .Y(n39) );
  OAI2BB2XLM U52 ( .B0(n138), .B1(n155), .A0N(REG0[7]), .A1N(n138), .Y(n40) );
  BUFX4M U53 ( .A(n19), .Y(n134) );
  BUFX4M U54 ( .A(n3), .Y(n138) );
  CLKBUFX6M U55 ( .A(n119), .Y(n128) );
  NOR2X2M U56 ( .A(n124), .B(n123), .Y(n119) );
  INVX4M U57 ( .A(n126), .Y(n125) );
  NAND3X2M U58 ( .A(n125), .B(n123), .C(n14), .Y(n3) );
  NAND3X2M U59 ( .A(n125), .B(n123), .C(n20), .Y(n19) );
  INVX4M U60 ( .A(n139), .Y(n147) );
  CLKBUFX6M U61 ( .A(n145), .Y(n140) );
  CLKBUFX6M U62 ( .A(n145), .Y(n141) );
  CLKBUFX6M U63 ( .A(n145), .Y(n142) );
  CLKBUFX6M U64 ( .A(n145), .Y(n143) );
  CLKBUFX6M U65 ( .A(n145), .Y(n144) );
  INVX2M U66 ( .A(N12), .Y(n123) );
  CLKBUFX6M U67 ( .A(n117), .Y(n129) );
  NOR2X2M U68 ( .A(n123), .B(N13), .Y(n117) );
  CLKBUFX6M U69 ( .A(n120), .Y(n127) );
  NOR2X2M U70 ( .A(n124), .B(N12), .Y(n120) );
  CLKBUFX6M U71 ( .A(n116), .Y(n130) );
  NOR2X2M U72 ( .A(N12), .B(N13), .Y(n116) );
  INVX2M U73 ( .A(N13), .Y(n124) );
  CLKBUFX6M U74 ( .A(n15), .Y(n137) );
  NAND3XLM U75 ( .A(n14), .B(n123), .C(N11), .Y(n15) );
  CLKBUFX6M U76 ( .A(n17), .Y(n135) );
  NAND3XLM U77 ( .A(N11), .B(n14), .C(N12), .Y(n17) );
  CLKBUFX6M U78 ( .A(n21), .Y(n133) );
  NAND3XLM U79 ( .A(N11), .B(n123), .C(n20), .Y(n21) );
  CLKBUFX6M U80 ( .A(n16), .Y(n136) );
  NAND3XLM U81 ( .A(n14), .B(n125), .C(N12), .Y(n16) );
  CLKBUFX6M U82 ( .A(n22), .Y(n132) );
  NAND3XLM U83 ( .A(N12), .B(n125), .C(n20), .Y(n22) );
  CLKBUFX3M U84 ( .A(N11), .Y(n126) );
  CLKBUFX6M U85 ( .A(n23), .Y(n131) );
  NAND3XLM U86 ( .A(N12), .B(N11), .C(n20), .Y(n23) );
  BUFX4M U87 ( .A(n2), .Y(n139) );
  NOR2BX2M U88 ( .AN(RdEn), .B(WrEn), .Y(n2) );
  INVX4M U89 ( .A(WrData[1]), .Y(n149) );
  INVX4M U90 ( .A(WrData[2]), .Y(n150) );
  INVX4M U91 ( .A(WrData[3]), .Y(n151) );
  INVX4M U92 ( .A(WrData[4]), .Y(n152) );
  INVX4M U93 ( .A(WrData[0]), .Y(n148) );
  INVX4M U94 ( .A(WrData[5]), .Y(n153) );
  INVX4M U95 ( .A(WrData[6]), .Y(n154) );
  INVX4M U96 ( .A(WrData[7]), .Y(n155) );
  INVX2M U98 ( .A(n146), .Y(n145) );
  INVX2M U99 ( .A(RST), .Y(n146) );
  AO22X1M U100 ( .A0(N34), .A1(n139), .B0(RdData[0]), .B1(n147), .Y(n25) );
  AO22X1M U101 ( .A0(N33), .A1(n139), .B0(RdData[1]), .B1(n147), .Y(n26) );
  AO22X1M U102 ( .A0(N32), .A1(n139), .B0(RdData[2]), .B1(n147), .Y(n27) );
  AO22X1M U103 ( .A0(N31), .A1(n139), .B0(RdData[3]), .B1(n147), .Y(n28) );
  AO22X1M U104 ( .A0(N30), .A1(n139), .B0(RdData[4]), .B1(n147), .Y(n29) );
  AO22X1M U105 ( .A0(N29), .A1(n139), .B0(RdData[5]), .B1(n147), .Y(n30) );
  AO22X1M U106 ( .A0(N28), .A1(n139), .B0(RdData[6]), .B1(n147), .Y(n31) );
  AO22X1M U107 ( .A0(N27), .A1(n139), .B0(RdData[7]), .B1(n147), .Y(n32) );
  OAI2BB2X1M U108 ( .B0(n149), .B1(n136), .A0N(REG2[1]), .A1N(n136), .Y(n50)
         );
  OAI2BB2X1M U109 ( .B0(n150), .B1(n136), .A0N(REG2[2]), .A1N(n136), .Y(n51)
         );
  OAI2BB2X1M U110 ( .B0(n151), .B1(n136), .A0N(REG2[3]), .A1N(n136), .Y(n52)
         );
  OAI2BB2X1M U111 ( .B0(n152), .B1(n136), .A0N(REG2[4]), .A1N(n136), .Y(n53)
         );
  OAI2BB2X1M U112 ( .B0(n148), .B1(n135), .A0N(REG3[0]), .A1N(n135), .Y(n57)
         );
  OAI2BB2X1M U113 ( .B0(n149), .B1(n135), .A0N(REG3[1]), .A1N(n135), .Y(n58)
         );
  OAI2BB2X1M U114 ( .B0(n150), .B1(n135), .A0N(REG3[2]), .A1N(n135), .Y(n59)
         );
  OAI2BB2X1M U115 ( .B0(n151), .B1(n135), .A0N(REG3[3]), .A1N(n135), .Y(n60)
         );
  OAI2BB2X1M U116 ( .B0(n152), .B1(n135), .A0N(REG3[4]), .A1N(n135), .Y(n61)
         );
  OAI2BB2X1M U117 ( .B0(n148), .B1(n134), .A0N(\Reg_File[4][0] ), .A1N(n134), 
        .Y(n65) );
  OAI2BB2X1M U118 ( .B0(n149), .B1(n134), .A0N(\Reg_File[4][1] ), .A1N(n134), 
        .Y(n66) );
  OAI2BB2X1M U119 ( .B0(n150), .B1(n134), .A0N(\Reg_File[4][2] ), .A1N(n134), 
        .Y(n67) );
  OAI2BB2X1M U120 ( .B0(n151), .B1(n134), .A0N(\Reg_File[4][3] ), .A1N(n134), 
        .Y(n68) );
  OAI2BB2X1M U121 ( .B0(n152), .B1(n19), .A0N(\Reg_File[4][4] ), .A1N(n134), 
        .Y(n69) );
  OAI2BB2X1M U122 ( .B0(n148), .B1(n133), .A0N(\Reg_File[5][0] ), .A1N(n133), 
        .Y(n73) );
  OAI2BB2X1M U123 ( .B0(n149), .B1(n133), .A0N(\Reg_File[5][1] ), .A1N(n133), 
        .Y(n74) );
  OAI2BB2X1M U124 ( .B0(n150), .B1(n133), .A0N(\Reg_File[5][2] ), .A1N(n133), 
        .Y(n75) );
  OAI2BB2X1M U125 ( .B0(n151), .B1(n133), .A0N(\Reg_File[5][3] ), .A1N(n133), 
        .Y(n76) );
  OAI2BB2X1M U126 ( .B0(n152), .B1(n133), .A0N(\Reg_File[5][4] ), .A1N(n133), 
        .Y(n77) );
  OAI2BB2X1M U127 ( .B0(n148), .B1(n132), .A0N(\Reg_File[6][0] ), .A1N(n132), 
        .Y(n81) );
  OAI2BB2X1M U128 ( .B0(n149), .B1(n132), .A0N(\Reg_File[6][1] ), .A1N(n132), 
        .Y(n82) );
  OAI2BB2X1M U129 ( .B0(n150), .B1(n132), .A0N(\Reg_File[6][2] ), .A1N(n132), 
        .Y(n83) );
  OAI2BB2X1M U130 ( .B0(n151), .B1(n132), .A0N(\Reg_File[6][3] ), .A1N(n132), 
        .Y(n84) );
  OAI2BB2X1M U131 ( .B0(n152), .B1(n132), .A0N(\Reg_File[6][4] ), .A1N(n132), 
        .Y(n85) );
  OAI2BB2X1M U132 ( .B0(n153), .B1(n137), .A0N(REG1[5]), .A1N(n137), .Y(n46)
         );
  OAI2BB2X1M U133 ( .B0(n153), .B1(n136), .A0N(REG2[5]), .A1N(n136), .Y(n54)
         );
  OAI2BB2X1M U134 ( .B0(n154), .B1(n136), .A0N(REG2[6]), .A1N(n136), .Y(n55)
         );
  OAI2BB2X1M U135 ( .B0(n154), .B1(n135), .A0N(REG3[6]), .A1N(n135), .Y(n63)
         );
  OAI2BB2X1M U136 ( .B0(n153), .B1(n19), .A0N(\Reg_File[4][5] ), .A1N(n134), 
        .Y(n70) );
  OAI2BB2X1M U137 ( .B0(n154), .B1(n19), .A0N(\Reg_File[4][6] ), .A1N(n134), 
        .Y(n71) );
  OAI2BB2X1M U138 ( .B0(n153), .B1(n133), .A0N(\Reg_File[5][5] ), .A1N(n133), 
        .Y(n78) );
  OAI2BB2X1M U139 ( .B0(n153), .B1(n132), .A0N(\Reg_File[6][5] ), .A1N(n132), 
        .Y(n86) );
  OAI2BB2X1M U140 ( .B0(n155), .B1(n135), .A0N(REG3[7]), .A1N(n135), .Y(n64)
         );
  OAI2BB2X1M U141 ( .B0(n155), .B1(n134), .A0N(\Reg_File[4][7] ), .A1N(n134), 
        .Y(n72) );
  OAI2BB2X1M U142 ( .B0(n154), .B1(n133), .A0N(\Reg_File[5][6] ), .A1N(n133), 
        .Y(n79) );
  OAI2BB2X1M U143 ( .B0(n155), .B1(n133), .A0N(\Reg_File[5][7] ), .A1N(n133), 
        .Y(n80) );
  OAI2BB2X1M U144 ( .B0(n154), .B1(n132), .A0N(\Reg_File[6][6] ), .A1N(n132), 
        .Y(n87) );
  OAI2BB2X1M U145 ( .B0(n155), .B1(n132), .A0N(\Reg_File[6][7] ), .A1N(n132), 
        .Y(n88) );
  OAI2BB2X1M U146 ( .B0(n148), .B1(n136), .A0N(REG2[0]), .A1N(n136), .Y(n49)
         );
  OAI2BB2X1M U147 ( .B0(n153), .B1(n135), .A0N(REG3[5]), .A1N(n135), .Y(n62)
         );
  OAI2BB2X1M U148 ( .B0(n155), .B1(n136), .A0N(REG2[7]), .A1N(n136), .Y(n56)
         );
  OAI2BB2X1M U149 ( .B0(n138), .B1(n148), .A0N(REG0[0]), .A1N(n138), .Y(n33)
         );
  OAI2BB2X1M U150 ( .B0(n3), .B1(n149), .A0N(REG0[1]), .A1N(n138), .Y(n34) );
  OAI2BB2X1M U151 ( .B0(n138), .B1(n150), .A0N(REG0[2]), .A1N(n138), .Y(n35)
         );
  OAI2BB2X1M U152 ( .B0(n138), .B1(n151), .A0N(REG0[3]), .A1N(n138), .Y(n36)
         );
  OAI2BB2X1M U153 ( .B0(n148), .B1(n131), .A0N(\Reg_File[7][0] ), .A1N(n131), 
        .Y(n89) );
  OAI2BB2X1M U154 ( .B0(n149), .B1(n131), .A0N(\Reg_File[7][1] ), .A1N(n131), 
        .Y(n90) );
  OAI2BB2X1M U155 ( .B0(n150), .B1(n131), .A0N(\Reg_File[7][2] ), .A1N(n131), 
        .Y(n91) );
  OAI2BB2X1M U156 ( .B0(n151), .B1(n131), .A0N(\Reg_File[7][3] ), .A1N(n131), 
        .Y(n92) );
  OAI2BB2X1M U157 ( .B0(n152), .B1(n131), .A0N(\Reg_File[7][4] ), .A1N(n131), 
        .Y(n93) );
  OAI2BB2X1M U158 ( .B0(n153), .B1(n131), .A0N(\Reg_File[7][5] ), .A1N(n131), 
        .Y(n94) );
  OAI2BB2X1M U159 ( .B0(n154), .B1(n131), .A0N(\Reg_File[7][6] ), .A1N(n131), 
        .Y(n95) );
  OAI2BB2X1M U160 ( .B0(n155), .B1(n131), .A0N(\Reg_File[7][7] ), .A1N(n131), 
        .Y(n96) );
  NAND2BX2M U161 ( .AN(RdData_Valid), .B(n147), .Y(n24) );
  AO22X1M U162 ( .A0(REG2[0]), .A1(n129), .B0(REG0[0]), .B1(n130), .Y(n5) );
  AO22X1M U163 ( .A0(REG2[1]), .A1(n129), .B0(REG0[1]), .B1(n130), .Y(n9) );
  AO22X1M U164 ( .A0(REG2[2]), .A1(n129), .B0(REG0[2]), .B1(n130), .Y(n13) );
  AO22X1M U165 ( .A0(REG2[3]), .A1(n129), .B0(REG0[3]), .B1(n130), .Y(n100) );
endmodule


module SYS_CTRL_BUS_WIDTH8_ADDR_WIDTH4_ALU_WIDTH16 ( CLK, RST, RX_P_DATA, 
        RX_D_Vld, Rd_D_REG_file, Rd_D_Vld_REG_file, ALU_OUT, ALU_OUT_Vld, 
        FIFO_FULL, ALU_FUN, ALU_EN, GATE_EN, CLK_DIV_EN, Address_REG_file, 
        WrEn_REG_file, RdEn_REG_file, Wr_D_REG_file, TX_P_DATA, wr_inc );
  input [7:0] RX_P_DATA;
  input [7:0] Rd_D_REG_file;
  input [15:0] ALU_OUT;
  output [3:0] ALU_FUN;
  output [3:0] Address_REG_file;
  output [7:0] Wr_D_REG_file;
  output [7:0] TX_P_DATA;
  input CLK, RST, RX_D_Vld, Rd_D_Vld_REG_file, ALU_OUT_Vld, FIFO_FULL;
  output ALU_EN, GATE_EN, CLK_DIV_EN, WrEn_REG_file, RdEn_REG_file, wr_inc;
  wire   n127, n1, n2, n3, n4, n5, n6, n7, n9, n12, n13, n14, n15, n16, n20,
         n21, n23, n24, n25, n26, n27, n28, n29, n30, n31, n34, n35, n38, n39,
         n40, n41, n42, n43, n45, n46, n47, n79, n80, n81, n84, n85, n86, n87,
         n88, n89, n90, n91, n92, n93, n94, n95, n96, n97, n98, n99, n100,
         n101, n102, n103, n104, n105, n106, n107, n108, n109, n110, n111, n18,
         n19, n22, n32, n33, n36, n37, n44, n48, n49, n50, n51, n52, n53, n54,
         n55, n56, n57, n58, n59, n60, n61, n62, n63, n64, n65, n66, n67, n68,
         n69, n70, n71, n72, n73, n74, n75, n76, n77, n78, n82, n83, n112,
         n113, n114, n115, n116, n117, n118, n119, n120, n121, n122, n123,
         n124, n125, n126;
  wire   [3:0] current_state;
  wire   [3:0] next_state;
  wire   [3:0] WR_addr_reg;
  wire   [7:0] RD_data_reg;
  wire   [15:0] ALU_OUT_reg;

  OAI22X8M U121 ( .A0(n125), .A1(n54), .B0(n61), .B1(n80), .Y(
        Address_REG_file[1]) );
  DFFRQX2M \WR_addr_reg_reg[3]  ( .D(n111), .CK(CLK), .RN(n44), .Q(
        WR_addr_reg[3]) );
  DFFRQX2M \RD_data_reg_reg[7]  ( .D(n107), .CK(CLK), .RN(n44), .Q(
        RD_data_reg[7]) );
  DFFRQX2M \RD_data_reg_reg[6]  ( .D(n106), .CK(CLK), .RN(n44), .Q(
        RD_data_reg[6]) );
  DFFRQX2M \RD_data_reg_reg[5]  ( .D(n105), .CK(CLK), .RN(n44), .Q(
        RD_data_reg[5]) );
  DFFRQX2M \RD_data_reg_reg[4]  ( .D(n104), .CK(CLK), .RN(n44), .Q(
        RD_data_reg[4]) );
  DFFRQX2M \RD_data_reg_reg[3]  ( .D(n103), .CK(CLK), .RN(n48), .Q(
        RD_data_reg[3]) );
  DFFRQX2M \RD_data_reg_reg[2]  ( .D(n102), .CK(CLK), .RN(n48), .Q(
        RD_data_reg[2]) );
  DFFRQX2M \RD_data_reg_reg[1]  ( .D(n101), .CK(CLK), .RN(n48), .Q(
        RD_data_reg[1]) );
  DFFRQX2M \RD_data_reg_reg[0]  ( .D(n100), .CK(CLK), .RN(n48), .Q(
        RD_data_reg[0]) );
  DFFRQX2M \ALU_OUT_reg_reg[15]  ( .D(n99), .CK(CLK), .RN(n48), .Q(
        ALU_OUT_reg[15]) );
  DFFRQX2M \ALU_OUT_reg_reg[14]  ( .D(n98), .CK(CLK), .RN(n48), .Q(
        ALU_OUT_reg[14]) );
  DFFRQX2M \ALU_OUT_reg_reg[13]  ( .D(n97), .CK(CLK), .RN(n48), .Q(
        ALU_OUT_reg[13]) );
  DFFRQX2M \ALU_OUT_reg_reg[12]  ( .D(n96), .CK(CLK), .RN(n48), .Q(
        ALU_OUT_reg[12]) );
  DFFRQX2M \ALU_OUT_reg_reg[11]  ( .D(n95), .CK(CLK), .RN(n48), .Q(
        ALU_OUT_reg[11]) );
  DFFRQX2M \ALU_OUT_reg_reg[10]  ( .D(n94), .CK(CLK), .RN(n48), .Q(
        ALU_OUT_reg[10]) );
  DFFRQX2M \ALU_OUT_reg_reg[9]  ( .D(n93), .CK(CLK), .RN(n48), .Q(
        ALU_OUT_reg[9]) );
  DFFRQX2M \ALU_OUT_reg_reg[8]  ( .D(n92), .CK(CLK), .RN(n48), .Q(
        ALU_OUT_reg[8]) );
  DFFRQX2M \ALU_OUT_reg_reg[7]  ( .D(n91), .CK(CLK), .RN(n48), .Q(
        ALU_OUT_reg[7]) );
  DFFRQX2M \ALU_OUT_reg_reg[6]  ( .D(n90), .CK(CLK), .RN(n44), .Q(
        ALU_OUT_reg[6]) );
  DFFRQX2M \ALU_OUT_reg_reg[5]  ( .D(n89), .CK(CLK), .RN(n48), .Q(
        ALU_OUT_reg[5]) );
  DFFRQX2M \ALU_OUT_reg_reg[4]  ( .D(n88), .CK(CLK), .RN(RST), .Q(
        ALU_OUT_reg[4]) );
  DFFRQX2M \ALU_OUT_reg_reg[3]  ( .D(n87), .CK(CLK), .RN(n49), .Q(
        ALU_OUT_reg[3]) );
  DFFRQX2M \ALU_OUT_reg_reg[2]  ( .D(n86), .CK(CLK), .RN(n49), .Q(
        ALU_OUT_reg[2]) );
  DFFRQX2M \ALU_OUT_reg_reg[1]  ( .D(n85), .CK(CLK), .RN(n49), .Q(
        ALU_OUT_reg[1]) );
  DFFRQX2M \ALU_OUT_reg_reg[0]  ( .D(n84), .CK(CLK), .RN(n49), .Q(
        ALU_OUT_reg[0]) );
  DFFRQX2M \WR_addr_reg_reg[2]  ( .D(n110), .CK(CLK), .RN(n44), .Q(
        WR_addr_reg[2]) );
  DFFRQX2M \WR_addr_reg_reg[0]  ( .D(n108), .CK(CLK), .RN(n44), .Q(
        WR_addr_reg[0]) );
  DFFRQX2M \WR_addr_reg_reg[1]  ( .D(n109), .CK(CLK), .RN(n44), .Q(
        WR_addr_reg[1]) );
  DFFRQX2M \current_state_reg[3]  ( .D(next_state[3]), .CK(CLK), .RN(n44), .Q(
        current_state[3]) );
  DFFRQX2M \current_state_reg[1]  ( .D(next_state[1]), .CK(CLK), .RN(n44), .Q(
        current_state[1]) );
  DFFRQX2M \current_state_reg[2]  ( .D(next_state[2]), .CK(CLK), .RN(n44), .Q(
        current_state[2]) );
  DFFRQX2M \current_state_reg[0]  ( .D(next_state[0]), .CK(CLK), .RN(n44), .Q(
        current_state[0]) );
  INVX2M U3 ( .A(1'b0), .Y(CLK_DIV_EN) );
  OAI22X4M U5 ( .A0(n124), .A1(n54), .B0(n60), .B1(n80), .Y(
        Address_REG_file[2]) );
  INVX2M U6 ( .A(current_state[2]), .Y(n58) );
  NOR2X8M U7 ( .A(n27), .B(n118), .Y(ALU_EN) );
  INVXLM U8 ( .A(Rd_D_Vld_REG_file), .Y(n32) );
  BUFX2M U9 ( .A(n127), .Y(Address_REG_file[0]) );
  OAI221X1M U10 ( .A0(n62), .A1(n80), .B0(n126), .B1(n54), .C0(n9), .Y(n127)
         );
  NOR2X4M U11 ( .A(n123), .B(n27), .Y(ALU_FUN[3]) );
  NOR2X2M U12 ( .A(n124), .B(n27), .Y(ALU_FUN[2]) );
  NOR2X4M U13 ( .A(n27), .B(n125), .Y(ALU_FUN[1]) );
  NOR2BX2M U14 ( .AN(n46), .B(n58), .Y(n7) );
  NAND2X4M U15 ( .A(n43), .B(current_state[0]), .Y(n3) );
  INVX2M U16 ( .A(RX_P_DATA[2]), .Y(n124) );
  INVX2M U17 ( .A(RX_P_DATA[3]), .Y(n123) );
  INVX2M U18 ( .A(RX_P_DATA[1]), .Y(n125) );
  NOR2X2M U19 ( .A(n12), .B(current_state[2]), .Y(n35) );
  INVX2M U20 ( .A(RX_P_DATA[4]), .Y(n122) );
  INVX2M U21 ( .A(RdEn_REG_file), .Y(n54) );
  BUFX2M U22 ( .A(n79), .Y(n22) );
  INVX2M U23 ( .A(n26), .Y(n52) );
  CLKBUFX6M U24 ( .A(n49), .Y(n48) );
  CLKBUFX6M U25 ( .A(n49), .Y(n44) );
  NOR3X6M U26 ( .A(n12), .B(n58), .C(n118), .Y(RdEn_REG_file) );
  NAND3X2M U27 ( .A(n56), .B(n57), .C(n55), .Y(n12) );
  NOR2X2M U28 ( .A(n126), .B(n27), .Y(ALU_FUN[0]) );
  OAI22X1M U29 ( .A0(n123), .A1(n54), .B0(n59), .B1(n80), .Y(
        Address_REG_file[3]) );
  NOR3X4M U30 ( .A(n56), .B(n57), .C(n58), .Y(n43) );
  NAND3X2M U31 ( .A(n55), .B(n57), .C(n23), .Y(n9) );
  NOR2X2M U32 ( .A(n22), .B(n118), .Y(WrEn_REG_file) );
  NAND3X2M U33 ( .A(n18), .B(n19), .C(n3), .Y(wr_inc) );
  BUFX4M U34 ( .A(n2), .Y(n19) );
  NAND2X2M U35 ( .A(n81), .B(n55), .Y(n2) );
  AND3X2M U36 ( .A(n9), .B(n80), .C(n20), .Y(n79) );
  OAI222X1M U37 ( .A0(n18), .A1(n78), .B0(n117), .B1(n3), .C0(n70), .C1(n19), 
        .Y(TX_P_DATA[0]) );
  OAI222X1M U38 ( .A0(n18), .A1(n77), .B0(n116), .B1(n3), .C0(n69), .C1(n19), 
        .Y(TX_P_DATA[1]) );
  OAI222X1M U39 ( .A0(n18), .A1(n76), .B0(n115), .B1(n3), .C0(n68), .C1(n19), 
        .Y(TX_P_DATA[2]) );
  OAI222X1M U40 ( .A0(n18), .A1(n75), .B0(n114), .B1(n3), .C0(n67), .C1(n19), 
        .Y(TX_P_DATA[3]) );
  OAI222X1M U41 ( .A0(n18), .A1(n74), .B0(n113), .B1(n3), .C0(n66), .C1(n19), 
        .Y(TX_P_DATA[4]) );
  OAI222X1M U42 ( .A0(n18), .A1(n73), .B0(n112), .B1(n3), .C0(n65), .C1(n19), 
        .Y(TX_P_DATA[5]) );
  OAI222X1M U43 ( .A0(n18), .A1(n72), .B0(n83), .B1(n3), .C0(n64), .C1(n19), 
        .Y(TX_P_DATA[6]) );
  OAI222X1M U44 ( .A0(n18), .A1(n71), .B0(n82), .B1(n3), .C0(n63), .C1(n19), 
        .Y(TX_P_DATA[7]) );
  NOR3X4M U45 ( .A(n123), .B(n118), .C(n119), .Y(n34) );
  NOR2X2M U46 ( .A(n22), .B(n125), .Y(Wr_D_REG_file[1]) );
  NOR2X2M U47 ( .A(n22), .B(n124), .Y(Wr_D_REG_file[2]) );
  NOR2X2M U48 ( .A(n22), .B(n123), .Y(Wr_D_REG_file[3]) );
  NOR2X2M U49 ( .A(n79), .B(n122), .Y(Wr_D_REG_file[4]) );
  NOR2X2M U50 ( .A(n22), .B(n126), .Y(Wr_D_REG_file[0]) );
  NOR2X2M U51 ( .A(n79), .B(n121), .Y(Wr_D_REG_file[5]) );
  NOR2X2M U52 ( .A(n79), .B(n120), .Y(Wr_D_REG_file[6]) );
  NOR2X2M U53 ( .A(n79), .B(n119), .Y(Wr_D_REG_file[7]) );
  INVX2M U54 ( .A(n25), .Y(n53) );
  OAI22X1M U55 ( .A0(n53), .A1(n62), .B0(n126), .B1(n25), .Y(n108) );
  OAI22X1M U56 ( .A0(n53), .A1(n61), .B0(n125), .B1(n25), .Y(n109) );
  OAI22X1M U57 ( .A0(n53), .A1(n60), .B0(n124), .B1(n25), .Y(n110) );
  OAI22X1M U58 ( .A0(n53), .A1(n59), .B0(n123), .B1(n25), .Y(n111) );
  AND3X2M U59 ( .A(n26), .B(n27), .C(n28), .Y(n5) );
  AOI21X2M U60 ( .A0(n29), .A1(n30), .B0(n31), .Y(n28) );
  NOR4X1M U61 ( .A(n124), .B(n120), .C(n126), .D(n122), .Y(n29) );
  AND4X2M U62 ( .A(n121), .B(n125), .C(n34), .D(n35), .Y(n30) );
  NAND3BX2M U63 ( .AN(n4), .B(n5), .C(n6), .Y(next_state[3]) );
  AOI2BB2XLM U64 ( .B0(n7), .B1(n51), .A0N(n9), .A1N(n118), .Y(n6) );
  OAI21X2M U65 ( .A0(n18), .A1(n51), .B0(n3), .Y(n31) );
  OAI211X2M U66 ( .A0(n118), .A1(n20), .B0(n5), .C0(n21), .Y(next_state[1]) );
  AOI31X2M U67 ( .A0(n118), .A1(n57), .A2(n23), .B0(n24), .Y(n21) );
  NAND2X2M U68 ( .A(n25), .B(n9), .Y(n24) );
  NAND2X2M U69 ( .A(n43), .B(n55), .Y(n26) );
  CLKBUFX6M U70 ( .A(ALU_OUT_Vld), .Y(n37) );
  BUFX4M U71 ( .A(ALU_OUT_Vld), .Y(n36) );
  INVX4M U72 ( .A(n32), .Y(n33) );
  INVX2M U73 ( .A(n50), .Y(n49) );
  INVX2M U74 ( .A(RST), .Y(n50) );
  NAND3X4M U75 ( .A(current_state[3]), .B(n55), .C(n23), .Y(n27) );
  NAND3X4M U76 ( .A(n23), .B(n57), .C(current_state[0]), .Y(n80) );
  INVX4M U77 ( .A(RX_D_Vld), .Y(n118) );
  INVX4M U78 ( .A(current_state[0]), .Y(n55) );
  NOR2X4M U79 ( .A(n56), .B(current_state[2]), .Y(n23) );
  INVX4M U80 ( .A(current_state[3]), .Y(n57) );
  INVX2M U81 ( .A(current_state[1]), .Y(n56) );
  INVX2M U82 ( .A(WR_addr_reg[1]), .Y(n61) );
  INVX4M U83 ( .A(RX_P_DATA[0]), .Y(n126) );
  NOR3X4M U84 ( .A(current_state[1]), .B(current_state[2]), .C(n57), .Y(n81)
         );
  NAND2X2M U85 ( .A(current_state[0]), .B(n81), .Y(n20) );
  INVX2M U86 ( .A(WR_addr_reg[2]), .Y(n60) );
  INVX2M U87 ( .A(WR_addr_reg[0]), .Y(n62) );
  NAND3X4M U88 ( .A(RX_D_Vld), .B(n58), .C(n46), .Y(n25) );
  NOR3X4M U89 ( .A(current_state[1]), .B(current_state[3]), .C(n55), .Y(n46)
         );
  OAI22X2M U90 ( .A0(RX_D_Vld), .A1(n20), .B0(n41), .B1(n42), .Y(n4) );
  NAND4X2M U91 ( .A(n126), .B(n125), .C(n122), .D(n121), .Y(n41) );
  NAND4X2M U92 ( .A(RX_P_DATA[6]), .B(RX_P_DATA[2]), .C(n35), .D(n34), .Y(n42)
         );
  OAI211X2M U93 ( .A0(n58), .A1(n12), .B0(n13), .C0(n14), .Y(next_state[2]) );
  OAI2B1X2M U94 ( .A1N(n3), .A0(n7), .B0(FIFO_FULL), .Y(n13) );
  AOI211X2M U95 ( .A0(n15), .A1(n16), .B0(ALU_EN), .C0(n52), .Y(n14) );
  NOR2X2M U96 ( .A(n126), .B(n122), .Y(n15) );
  NAND3X2M U97 ( .A(n38), .B(n39), .C(n40), .Y(next_state[0]) );
  AOI31X2M U98 ( .A0(n58), .A1(n57), .A2(n45), .B0(RdEn_REG_file), .Y(n39) );
  AOI211X2M U99 ( .A0(ALU_OUT_Vld), .A1(n52), .B0(n4), .C0(n31), .Y(n40) );
  AOI32X1M U100 ( .A0(n126), .A1(n122), .A2(n16), .B0(n7), .B1(FIFO_FULL), .Y(
        n38) );
  BUFX4M U101 ( .A(n1), .Y(n18) );
  NAND3X2M U102 ( .A(n23), .B(current_state[3]), .C(current_state[0]), .Y(n1)
         );
  AND4X2M U103 ( .A(RX_P_DATA[1]), .B(n35), .C(RX_P_DATA[5]), .D(n47), .Y(n16)
         );
  NOR3BX2M U104 ( .AN(n34), .B(RX_P_DATA[6]), .C(RX_P_DATA[2]), .Y(n47) );
  AOI21X2M U105 ( .A0(RX_D_Vld), .A1(current_state[1]), .B0(n55), .Y(n45) );
  INVX2M U106 ( .A(RX_P_DATA[5]), .Y(n121) );
  INVX2M U107 ( .A(RX_P_DATA[6]), .Y(n120) );
  INVX2M U108 ( .A(FIFO_FULL), .Y(n51) );
  INVX2M U109 ( .A(RX_P_DATA[7]), .Y(n119) );
  INVX2M U110 ( .A(WR_addr_reg[3]), .Y(n59) );
  INVX2M U111 ( .A(RD_data_reg[0]), .Y(n70) );
  INVX2M U112 ( .A(RD_data_reg[1]), .Y(n69) );
  INVX2M U113 ( .A(RD_data_reg[2]), .Y(n68) );
  INVX2M U114 ( .A(RD_data_reg[3]), .Y(n67) );
  INVX2M U115 ( .A(RD_data_reg[4]), .Y(n66) );
  INVX2M U116 ( .A(RD_data_reg[5]), .Y(n65) );
  INVX2M U117 ( .A(RD_data_reg[6]), .Y(n64) );
  INVX2M U118 ( .A(RD_data_reg[7]), .Y(n63) );
  INVX2M U119 ( .A(ALU_OUT_reg[0]), .Y(n117) );
  INVX2M U120 ( .A(ALU_OUT_reg[1]), .Y(n116) );
  INVX2M U122 ( .A(ALU_OUT_reg[2]), .Y(n115) );
  INVX2M U123 ( .A(ALU_OUT_reg[3]), .Y(n114) );
  INVX2M U124 ( .A(ALU_OUT_reg[4]), .Y(n113) );
  INVX2M U125 ( .A(ALU_OUT_reg[5]), .Y(n112) );
  INVX2M U126 ( .A(ALU_OUT_reg[6]), .Y(n83) );
  INVX2M U127 ( .A(ALU_OUT_reg[7]), .Y(n82) );
  INVX2M U128 ( .A(ALU_OUT_reg[8]), .Y(n78) );
  INVX2M U129 ( .A(ALU_OUT_reg[9]), .Y(n77) );
  INVX2M U130 ( .A(ALU_OUT_reg[10]), .Y(n76) );
  INVX2M U131 ( .A(ALU_OUT_reg[11]), .Y(n75) );
  INVX2M U132 ( .A(ALU_OUT_reg[12]), .Y(n74) );
  INVX2M U133 ( .A(ALU_OUT_reg[13]), .Y(n73) );
  INVX2M U134 ( .A(ALU_OUT_reg[14]), .Y(n72) );
  INVX2M U135 ( .A(ALU_OUT_reg[15]), .Y(n71) );
  OAI2BB2X1M U136 ( .B0(n37), .B1(n117), .A0N(ALU_OUT[0]), .A1N(ALU_OUT_Vld), 
        .Y(n84) );
  OAI2BB2X1M U137 ( .B0(n37), .B1(n116), .A0N(ALU_OUT[1]), .A1N(ALU_OUT_Vld), 
        .Y(n85) );
  OAI2BB2X1M U138 ( .B0(n37), .B1(n115), .A0N(ALU_OUT[2]), .A1N(n37), .Y(n86)
         );
  OAI2BB2X1M U139 ( .B0(n37), .B1(n114), .A0N(ALU_OUT[3]), .A1N(n37), .Y(n87)
         );
  OAI2BB2X1M U140 ( .B0(n36), .B1(n113), .A0N(ALU_OUT[4]), .A1N(n37), .Y(n88)
         );
  OAI2BB2X1M U141 ( .B0(n36), .B1(n112), .A0N(ALU_OUT[5]), .A1N(n37), .Y(n89)
         );
  OAI2BB2X1M U142 ( .B0(n36), .B1(n83), .A0N(ALU_OUT[6]), .A1N(n37), .Y(n90)
         );
  OAI2BB2X1M U143 ( .B0(n36), .B1(n82), .A0N(ALU_OUT[7]), .A1N(n37), .Y(n91)
         );
  OAI2BB2X1M U144 ( .B0(n36), .B1(n78), .A0N(ALU_OUT[8]), .A1N(n37), .Y(n92)
         );
  OAI2BB2X1M U145 ( .B0(n36), .B1(n77), .A0N(ALU_OUT[9]), .A1N(n37), .Y(n93)
         );
  OAI2BB2X1M U146 ( .B0(n36), .B1(n76), .A0N(ALU_OUT[10]), .A1N(n37), .Y(n94)
         );
  OAI2BB2X1M U147 ( .B0(n36), .B1(n75), .A0N(ALU_OUT[11]), .A1N(n37), .Y(n95)
         );
  OAI2BB2X1M U148 ( .B0(n36), .B1(n74), .A0N(ALU_OUT[12]), .A1N(ALU_OUT_Vld), 
        .Y(n96) );
  OAI2BB2X1M U149 ( .B0(n36), .B1(n73), .A0N(ALU_OUT[13]), .A1N(n37), .Y(n97)
         );
  OAI2BB2X1M U150 ( .B0(n36), .B1(n72), .A0N(ALU_OUT[14]), .A1N(n37), .Y(n98)
         );
  OAI2BB2X1M U151 ( .B0(n36), .B1(n71), .A0N(ALU_OUT[15]), .A1N(n37), .Y(n99)
         );
  OAI2BB2X1M U152 ( .B0(n33), .B1(n70), .A0N(n33), .A1N(Rd_D_REG_file[0]), .Y(
        n100) );
  OAI2BB2X1M U153 ( .B0(n33), .B1(n69), .A0N(Rd_D_REG_file[1]), .A1N(n33), .Y(
        n101) );
  OAI2BB2X1M U154 ( .B0(n33), .B1(n68), .A0N(Rd_D_REG_file[2]), .A1N(
        Rd_D_Vld_REG_file), .Y(n102) );
  OAI2BB2X1M U155 ( .B0(Rd_D_Vld_REG_file), .B1(n67), .A0N(Rd_D_REG_file[3]), 
        .A1N(n33), .Y(n103) );
  OAI2BB2X1M U156 ( .B0(n33), .B1(n66), .A0N(Rd_D_REG_file[4]), .A1N(
        Rd_D_Vld_REG_file), .Y(n104) );
  OAI2BB2X1M U157 ( .B0(Rd_D_Vld_REG_file), .B1(n65), .A0N(Rd_D_REG_file[5]), 
        .A1N(n33), .Y(n105) );
  OAI2BB2X1M U158 ( .B0(n33), .B1(n64), .A0N(Rd_D_REG_file[6]), .A1N(n33), .Y(
        n106) );
  OAI2BB2X1M U159 ( .B0(Rd_D_Vld_REG_file), .B1(n63), .A0N(Rd_D_REG_file[7]), 
        .A1N(n33), .Y(n107) );
  BUFX2M U160 ( .A(ALU_EN), .Y(GATE_EN) );
endmodule


module ALU_ALU_FUN_WIDTH4_ALU_OUT_WIDTH16_ALU_IN_WIDTH8_DW_div_uns_0 ( a, b, 
        quotient, remainder, divide_by_0 );
  input [7:0] a;
  input [7:0] b;
  output [7:0] quotient;
  output [7:0] remainder;
  output divide_by_0;
  wire   n21, \u_div/SumTmp[1][0] , \u_div/SumTmp[1][1] , \u_div/SumTmp[1][2] ,
         \u_div/SumTmp[1][3] , \u_div/SumTmp[1][4] , \u_div/SumTmp[1][5] ,
         \u_div/SumTmp[1][6] , \u_div/SumTmp[2][0] , \u_div/SumTmp[2][1] ,
         \u_div/SumTmp[2][2] , \u_div/SumTmp[2][3] , \u_div/SumTmp[2][4] ,
         \u_div/SumTmp[2][5] , \u_div/SumTmp[3][0] , \u_div/SumTmp[3][1] ,
         \u_div/SumTmp[3][2] , \u_div/SumTmp[3][3] , \u_div/SumTmp[3][4] ,
         \u_div/SumTmp[4][0] , \u_div/SumTmp[4][1] , \u_div/SumTmp[4][2] ,
         \u_div/SumTmp[4][3] , \u_div/SumTmp[5][0] , \u_div/SumTmp[5][1] ,
         \u_div/SumTmp[5][2] , \u_div/SumTmp[6][0] , \u_div/SumTmp[6][1] ,
         \u_div/SumTmp[7][0] , \u_div/CryTmp[0][1] , \u_div/CryTmp[0][2] ,
         \u_div/CryTmp[0][3] , \u_div/CryTmp[0][4] , \u_div/CryTmp[0][5] ,
         \u_div/CryTmp[0][6] , \u_div/CryTmp[0][7] , \u_div/CryTmp[1][1] ,
         \u_div/CryTmp[1][2] , \u_div/CryTmp[1][3] , \u_div/CryTmp[1][4] ,
         \u_div/CryTmp[1][5] , \u_div/CryTmp[1][6] , \u_div/CryTmp[1][7] ,
         \u_div/CryTmp[2][1] , \u_div/CryTmp[2][2] , \u_div/CryTmp[2][3] ,
         \u_div/CryTmp[2][4] , \u_div/CryTmp[2][5] , \u_div/CryTmp[2][6] ,
         \u_div/CryTmp[3][1] , \u_div/CryTmp[3][2] , \u_div/CryTmp[3][3] ,
         \u_div/CryTmp[3][4] , \u_div/CryTmp[3][5] , \u_div/CryTmp[4][1] ,
         \u_div/CryTmp[4][2] , \u_div/CryTmp[4][3] , \u_div/CryTmp[4][4] ,
         \u_div/CryTmp[5][1] , \u_div/CryTmp[5][2] , \u_div/CryTmp[5][3] ,
         \u_div/CryTmp[6][1] , \u_div/CryTmp[6][2] , \u_div/CryTmp[7][1] ,
         \u_div/PartRem[1][1] , \u_div/PartRem[1][2] , \u_div/PartRem[1][3] ,
         \u_div/PartRem[1][4] , \u_div/PartRem[1][5] , \u_div/PartRem[1][6] ,
         \u_div/PartRem[1][7] , \u_div/PartRem[2][1] , \u_div/PartRem[2][2] ,
         \u_div/PartRem[2][3] , \u_div/PartRem[2][4] , \u_div/PartRem[2][5] ,
         \u_div/PartRem[2][6] , \u_div/PartRem[3][1] , \u_div/PartRem[3][2] ,
         \u_div/PartRem[3][3] , \u_div/PartRem[3][4] , \u_div/PartRem[3][5] ,
         \u_div/PartRem[4][1] , \u_div/PartRem[4][2] , \u_div/PartRem[4][3] ,
         \u_div/PartRem[4][4] , \u_div/PartRem[5][1] , \u_div/PartRem[5][2] ,
         \u_div/PartRem[5][3] , \u_div/PartRem[6][1] , \u_div/PartRem[6][2] ,
         \u_div/PartRem[7][1] , n1, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12,
         n13, n14, n15, n16, n17, n18, n19, n20;

  ADDFX2M \u_div/u_fa_PartRem_0_3_4  ( .A(\u_div/PartRem[4][4] ), .B(n13), 
        .CI(\u_div/CryTmp[3][4] ), .CO(\u_div/CryTmp[3][5] ), .S(
        \u_div/SumTmp[3][4] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_3  ( .A(\u_div/PartRem[1][3] ), .B(n14), 
        .CI(\u_div/CryTmp[0][3] ), .CO(\u_div/CryTmp[0][4] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_4  ( .A(\u_div/PartRem[1][4] ), .B(n13), 
        .CI(\u_div/CryTmp[0][4] ), .CO(\u_div/CryTmp[0][5] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_2_4  ( .A(\u_div/PartRem[3][4] ), .B(n13), 
        .CI(\u_div/CryTmp[2][4] ), .CO(\u_div/CryTmp[2][5] ), .S(
        \u_div/SumTmp[2][4] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_1_3  ( .A(\u_div/PartRem[2][3] ), .B(n14), 
        .CI(\u_div/CryTmp[1][3] ), .CO(\u_div/CryTmp[1][4] ), .S(
        \u_div/SumTmp[1][3] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_3_3  ( .A(\u_div/PartRem[4][3] ), .B(n14), 
        .CI(\u_div/CryTmp[3][3] ), .CO(\u_div/CryTmp[3][4] ), .S(
        \u_div/SumTmp[3][3] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_2_2  ( .A(\u_div/PartRem[3][2] ), .B(n15), 
        .CI(\u_div/CryTmp[2][2] ), .CO(\u_div/CryTmp[2][3] ), .S(
        \u_div/SumTmp[2][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_2_5  ( .A(\u_div/PartRem[3][5] ), .B(n12), 
        .CI(\u_div/CryTmp[2][5] ), .CO(\u_div/CryTmp[2][6] ), .S(
        \u_div/SumTmp[2][5] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_5  ( .A(\u_div/PartRem[1][5] ), .B(n12), 
        .CI(\u_div/CryTmp[0][5] ), .CO(\u_div/CryTmp[0][6] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_6  ( .A(\u_div/PartRem[1][6] ), .B(n11), 
        .CI(\u_div/CryTmp[0][6] ), .CO(\u_div/CryTmp[0][7] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_5_2  ( .A(\u_div/PartRem[6][2] ), .B(n15), 
        .CI(\u_div/CryTmp[5][2] ), .CO(\u_div/CryTmp[5][3] ), .S(
        \u_div/SumTmp[5][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_1_4  ( .A(\u_div/PartRem[2][4] ), .B(n13), 
        .CI(\u_div/CryTmp[1][4] ), .CO(\u_div/CryTmp[1][5] ), .S(
        \u_div/SumTmp[1][4] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_2  ( .A(\u_div/PartRem[1][2] ), .B(n15), 
        .CI(\u_div/CryTmp[0][2] ), .CO(\u_div/CryTmp[0][3] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_1  ( .A(\u_div/PartRem[1][1] ), .B(n16), 
        .CI(\u_div/CryTmp[0][1] ), .CO(\u_div/CryTmp[0][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_4_1  ( .A(\u_div/PartRem[5][1] ), .B(n16), 
        .CI(\u_div/CryTmp[4][1] ), .CO(\u_div/CryTmp[4][2] ), .S(
        \u_div/SumTmp[4][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_1_2  ( .A(\u_div/PartRem[2][2] ), .B(n15), 
        .CI(\u_div/CryTmp[1][2] ), .CO(\u_div/CryTmp[1][3] ), .S(
        \u_div/SumTmp[1][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_2_3  ( .A(\u_div/PartRem[3][3] ), .B(n14), 
        .CI(\u_div/CryTmp[2][3] ), .CO(\u_div/CryTmp[2][4] ), .S(
        \u_div/SumTmp[2][3] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_4_3  ( .A(\u_div/PartRem[5][3] ), .B(n14), 
        .CI(\u_div/CryTmp[4][3] ), .CO(\u_div/CryTmp[4][4] ), .S(
        \u_div/SumTmp[4][3] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_1_5  ( .A(\u_div/PartRem[2][5] ), .B(n12), 
        .CI(\u_div/CryTmp[1][5] ), .CO(\u_div/CryTmp[1][6] ), .S(
        \u_div/SumTmp[1][5] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_6_1  ( .A(\u_div/PartRem[7][1] ), .B(n16), 
        .CI(\u_div/CryTmp[6][1] ), .CO(\u_div/CryTmp[6][2] ), .S(
        \u_div/SumTmp[6][1] ) );
  ADDFHX8M \u_div/u_fa_PartRem_0_1_6  ( .A(\u_div/PartRem[2][6] ), .B(n11), 
        .CI(\u_div/CryTmp[1][6] ), .CO(\u_div/CryTmp[1][7] ), .S(
        \u_div/SumTmp[1][6] ) );
  ADDFHX4M \u_div/u_fa_PartRem_0_0_7  ( .A(\u_div/PartRem[1][7] ), .B(n10), 
        .CI(\u_div/CryTmp[0][7] ), .CO(quotient[0]) );
  ADDFHX1M \u_div/u_fa_PartRem_0_3_2  ( .A(\u_div/PartRem[4][2] ), .B(n15), 
        .CI(\u_div/CryTmp[3][2] ), .CO(\u_div/CryTmp[3][3] ), .S(
        \u_div/SumTmp[3][2] ) );
  ADDFHX2M \u_div/u_fa_PartRem_0_4_2  ( .A(\u_div/PartRem[5][2] ), .B(n15), 
        .CI(\u_div/CryTmp[4][2] ), .CO(\u_div/CryTmp[4][3] ), .S(
        \u_div/SumTmp[4][2] ) );
  ADDFHX4M \u_div/u_fa_PartRem_0_5_1  ( .A(\u_div/PartRem[6][1] ), .B(n16), 
        .CI(\u_div/CryTmp[5][1] ), .CO(\u_div/CryTmp[5][2] ), .S(
        \u_div/SumTmp[5][1] ) );
  ADDFHX4M \u_div/u_fa_PartRem_0_2_1  ( .A(\u_div/PartRem[3][1] ), .B(n16), 
        .CI(\u_div/CryTmp[2][1] ), .CO(\u_div/CryTmp[2][2] ), .S(
        \u_div/SumTmp[2][1] ) );
  ADDFHX4M \u_div/u_fa_PartRem_0_3_1  ( .A(\u_div/PartRem[4][1] ), .B(n16), 
        .CI(\u_div/CryTmp[3][1] ), .CO(\u_div/CryTmp[3][2] ), .S(
        \u_div/SumTmp[3][1] ) );
  ADDFHX4M \u_div/u_fa_PartRem_0_1_1  ( .A(\u_div/PartRem[2][1] ), .B(n16), 
        .CI(\u_div/CryTmp[1][1] ), .CO(\u_div/CryTmp[1][2] ), .S(
        \u_div/SumTmp[1][1] ) );
  INVX10M U1 ( .A(b[1]), .Y(n16) );
  INVX4M U2 ( .A(b[5]), .Y(n12) );
  MX2X3M U3 ( .A(a[4]), .B(\u_div/SumTmp[4][0] ), .S0(quotient[4]), .Y(
        \u_div/PartRem[4][1] ) );
  MX2X4M U4 ( .A(a[6]), .B(\u_div/SumTmp[6][0] ), .S0(quotient[6]), .Y(
        \u_div/PartRem[6][1] ) );
  INVX4M U5 ( .A(b[3]), .Y(n14) );
  INVX6M U6 ( .A(b[2]), .Y(n15) );
  MX2X2M U7 ( .A(\u_div/PartRem[2][1] ), .B(\u_div/SumTmp[1][1] ), .S0(
        quotient[1]), .Y(\u_div/PartRem[1][2] ) );
  INVX4M U8 ( .A(b[4]), .Y(n13) );
  NOR2X8M U9 ( .A(b[6]), .B(b[7]), .Y(n20) );
  AND2X8M U10 ( .A(\u_div/CryTmp[6][2] ), .B(n6), .Y(quotient[6]) );
  AND2X8M U11 ( .A(n18), .B(n1), .Y(quotient[7]) );
  AND3X4M U12 ( .A(n16), .B(n15), .C(\u_div/CryTmp[7][1] ), .Y(n1) );
  MX2X2M U13 ( .A(\u_div/PartRem[5][1] ), .B(\u_div/SumTmp[4][1] ), .S0(
        quotient[4]), .Y(\u_div/PartRem[4][2] ) );
  MX2X2M U14 ( .A(\u_div/PartRem[4][1] ), .B(\u_div/SumTmp[3][1] ), .S0(
        quotient[3]), .Y(\u_div/PartRem[3][2] ) );
  INVX2M U15 ( .A(b[7]), .Y(n10) );
  MX2X2M U16 ( .A(\u_div/PartRem[4][2] ), .B(\u_div/SumTmp[3][2] ), .S0(
        quotient[3]), .Y(\u_div/PartRem[3][3] ) );
  MX2X2M U17 ( .A(\u_div/PartRem[6][1] ), .B(\u_div/SumTmp[5][1] ), .S0(
        quotient[5]), .Y(\u_div/PartRem[5][2] ) );
  MX2X1M U18 ( .A(\u_div/PartRem[5][2] ), .B(\u_div/SumTmp[4][2] ), .S0(
        quotient[4]), .Y(\u_div/PartRem[4][3] ) );
  MX2X1M U19 ( .A(\u_div/PartRem[3][1] ), .B(\u_div/SumTmp[2][1] ), .S0(
        quotient[2]), .Y(\u_div/PartRem[2][2] ) );
  MX2X4M U20 ( .A(a[3]), .B(\u_div/SumTmp[3][0] ), .S0(quotient[3]), .Y(
        \u_div/PartRem[3][1] ) );
  AND2X12M U21 ( .A(\u_div/CryTmp[3][5] ), .B(n7), .Y(quotient[3]) );
  OR2X1M U22 ( .A(a[7]), .B(n17), .Y(\u_div/CryTmp[7][1] ) );
  AND2X12M U23 ( .A(n19), .B(n14), .Y(n18) );
  MX2X8M U24 ( .A(a[7]), .B(\u_div/SumTmp[7][0] ), .S0(quotient[7]), .Y(
        \u_div/PartRem[7][1] ) );
  MX2X4M U25 ( .A(a[2]), .B(\u_div/SumTmp[2][0] ), .S0(quotient[2]), .Y(
        \u_div/PartRem[2][1] ) );
  CLKAND2X6M U26 ( .A(\u_div/CryTmp[1][7] ), .B(n10), .Y(quotient[1]) );
  CLKAND2X16M U27 ( .A(\u_div/CryTmp[1][7] ), .B(n10), .Y(n21) );
  AND2X12M U28 ( .A(\u_div/CryTmp[2][6] ), .B(n20), .Y(quotient[2]) );
  MX2X2M U29 ( .A(\u_div/PartRem[3][3] ), .B(\u_div/SumTmp[2][3] ), .S0(
        quotient[2]), .Y(\u_div/PartRem[2][4] ) );
  NAND2XLM U30 ( .A(n17), .B(a[7]), .Y(n4) );
  NAND2X2M U31 ( .A(b[0]), .B(n3), .Y(n5) );
  NAND2X2M U32 ( .A(n4), .B(n5), .Y(\u_div/SumTmp[7][0] ) );
  INVX2M U33 ( .A(a[7]), .Y(n3) );
  INVX32M U34 ( .A(b[0]), .Y(n17) );
  CLKAND2X6M U35 ( .A(\u_div/CryTmp[5][3] ), .B(n18), .Y(quotient[5]) );
  AND2X1M U36 ( .A(n18), .B(n15), .Y(n6) );
  AND2X8M U37 ( .A(\u_div/CryTmp[4][4] ), .B(n19), .Y(quotient[4]) );
  MX2X8M U38 ( .A(\u_div/PartRem[7][1] ), .B(\u_div/SumTmp[6][1] ), .S0(
        quotient[6]), .Y(\u_div/PartRem[6][2] ) );
  AND3X2M U39 ( .A(n20), .B(n13), .C(n12), .Y(n19) );
  MX2XLM U40 ( .A(\u_div/PartRem[3][2] ), .B(\u_div/SumTmp[2][2] ), .S0(
        quotient[2]), .Y(\u_div/PartRem[2][3] ) );
  MX2XLM U41 ( .A(\u_div/PartRem[6][2] ), .B(\u_div/SumTmp[5][2] ), .S0(
        quotient[5]), .Y(\u_div/PartRem[5][3] ) );
  MX2XLM U42 ( .A(\u_div/PartRem[5][3] ), .B(\u_div/SumTmp[4][3] ), .S0(
        quotient[4]), .Y(\u_div/PartRem[4][4] ) );
  MX2XLM U43 ( .A(\u_div/PartRem[3][4] ), .B(\u_div/SumTmp[2][4] ), .S0(
        quotient[2]), .Y(\u_div/PartRem[2][5] ) );
  MX2XLM U44 ( .A(\u_div/PartRem[4][4] ), .B(\u_div/SumTmp[3][4] ), .S0(
        quotient[3]), .Y(\u_div/PartRem[3][5] ) );
  MX2XLM U45 ( .A(\u_div/PartRem[4][3] ), .B(\u_div/SumTmp[3][3] ), .S0(
        quotient[3]), .Y(\u_div/PartRem[3][4] ) );
  XNOR2XLM U46 ( .A(n17), .B(a[4]), .Y(\u_div/SumTmp[4][0] ) );
  XNOR2XLM U47 ( .A(n17), .B(a[2]), .Y(\u_div/SumTmp[2][0] ) );
  XNOR2XLM U48 ( .A(n17), .B(a[5]), .Y(\u_div/SumTmp[5][0] ) );
  XNOR2XLM U49 ( .A(n17), .B(a[6]), .Y(\u_div/SumTmp[6][0] ) );
  XNOR2XLM U50 ( .A(n17), .B(a[1]), .Y(\u_div/SumTmp[1][0] ) );
  OR2X1M U51 ( .A(a[4]), .B(n17), .Y(\u_div/CryTmp[4][1] ) );
  OR2X1M U52 ( .A(a[3]), .B(n17), .Y(\u_div/CryTmp[3][1] ) );
  OR2X1M U53 ( .A(a[2]), .B(n17), .Y(\u_div/CryTmp[2][1] ) );
  OR2X1M U54 ( .A(a[6]), .B(n17), .Y(\u_div/CryTmp[6][1] ) );
  XNOR2XLM U55 ( .A(n17), .B(a[3]), .Y(\u_div/SumTmp[3][0] ) );
  INVXLM U56 ( .A(n17), .Y(n8) );
  AND2X1M U57 ( .A(n20), .B(n12), .Y(n7) );
  OR2X2M U58 ( .A(a[5]), .B(n17), .Y(\u_div/CryTmp[5][1] ) );
  OR2X2M U59 ( .A(a[1]), .B(n17), .Y(\u_div/CryTmp[1][1] ) );
  NAND2X2M U60 ( .A(n8), .B(n9), .Y(\u_div/CryTmp[0][1] ) );
  INVX2M U61 ( .A(b[6]), .Y(n11) );
  INVX2M U62 ( .A(a[0]), .Y(n9) );
  CLKMX2X2M U63 ( .A(\u_div/PartRem[2][6] ), .B(\u_div/SumTmp[1][6] ), .S0(
        quotient[1]), .Y(\u_div/PartRem[1][7] ) );
  CLKMX2X2M U64 ( .A(\u_div/PartRem[3][5] ), .B(\u_div/SumTmp[2][5] ), .S0(
        quotient[2]), .Y(\u_div/PartRem[2][6] ) );
  CLKMX2X2M U65 ( .A(\u_div/PartRem[2][5] ), .B(\u_div/SumTmp[1][5] ), .S0(
        quotient[1]), .Y(\u_div/PartRem[1][6] ) );
  CLKMX2X2M U66 ( .A(\u_div/PartRem[2][4] ), .B(\u_div/SumTmp[1][4] ), .S0(
        quotient[1]), .Y(\u_div/PartRem[1][5] ) );
  CLKMX2X2M U67 ( .A(a[5]), .B(\u_div/SumTmp[5][0] ), .S0(quotient[5]), .Y(
        \u_div/PartRem[5][1] ) );
  CLKMX2X2M U68 ( .A(\u_div/PartRem[2][3] ), .B(\u_div/SumTmp[1][3] ), .S0(
        quotient[1]), .Y(\u_div/PartRem[1][4] ) );
  CLKMX2X2M U69 ( .A(\u_div/PartRem[2][2] ), .B(\u_div/SumTmp[1][2] ), .S0(
        quotient[1]), .Y(\u_div/PartRem[1][3] ) );
  CLKMX2X2M U70 ( .A(a[1]), .B(\u_div/SumTmp[1][0] ), .S0(n21), .Y(
        \u_div/PartRem[1][1] ) );
endmodule


module ALU_ALU_FUN_WIDTH4_ALU_OUT_WIDTH16_ALU_IN_WIDTH8_DW01_sub_0 ( A, B, CI, 
        DIFF, CO );
  input [8:0] A;
  input [8:0] B;
  output [8:0] DIFF;
  input CI;
  output CO;
  wire   n1, n2, n3, n4, n5, n6, n7, n8;
  wire   [9:0] carry;

  ADDFX2M U2_7 ( .A(A[7]), .B(n1), .CI(carry[7]), .CO(carry[8]), .S(DIFF[7])
         );
  ADDFX2M U2_5 ( .A(A[5]), .B(n3), .CI(carry[5]), .CO(carry[6]), .S(DIFF[5])
         );
  ADDFX2M U2_4 ( .A(A[4]), .B(n4), .CI(carry[4]), .CO(carry[5]), .S(DIFF[4])
         );
  ADDFX2M U2_3 ( .A(A[3]), .B(n5), .CI(carry[3]), .CO(carry[4]), .S(DIFF[3])
         );
  ADDFX2M U2_2 ( .A(A[2]), .B(n6), .CI(carry[2]), .CO(carry[3]), .S(DIFF[2])
         );
  ADDFX2M U2_1 ( .A(A[1]), .B(n7), .CI(carry[1]), .CO(carry[2]), .S(DIFF[1])
         );
  ADDFX2M U2_6 ( .A(A[6]), .B(n2), .CI(carry[6]), .CO(carry[7]), .S(DIFF[6])
         );
  INVXLM U1 ( .A(B[7]), .Y(n1) );
  INVXLM U2 ( .A(B[0]), .Y(n8) );
  INVXLM U3 ( .A(B[1]), .Y(n7) );
  INVXLM U4 ( .A(B[4]), .Y(n4) );
  INVXLM U5 ( .A(B[2]), .Y(n6) );
  INVXLM U6 ( .A(B[3]), .Y(n5) );
  XNOR2X2M U7 ( .A(n8), .B(A[0]), .Y(DIFF[0]) );
  INVX2M U8 ( .A(B[6]), .Y(n2) );
  OR2X2M U9 ( .A(A[0]), .B(n8), .Y(carry[1]) );
  INVX2M U10 ( .A(B[5]), .Y(n3) );
  CLKINVX1M U11 ( .A(carry[8]), .Y(DIFF[8]) );
endmodule


module ALU_ALU_FUN_WIDTH4_ALU_OUT_WIDTH16_ALU_IN_WIDTH8_DW01_add_0 ( A, B, CI, 
        SUM, CO );
  input [8:0] A;
  input [8:0] B;
  output [8:0] SUM;
  input CI;
  output CO;
  wire   n1;
  wire   [8:1] carry;

  ADDFX2M U1_3 ( .A(A[3]), .B(B[3]), .CI(carry[3]), .CO(carry[4]), .S(SUM[3])
         );
  ADDFX2M U1_2 ( .A(A[2]), .B(B[2]), .CI(carry[2]), .CO(carry[3]), .S(SUM[2])
         );
  ADDFX2M U1_5 ( .A(A[5]), .B(B[5]), .CI(carry[5]), .CO(carry[6]), .S(SUM[5])
         );
  ADDFX2M U1_4 ( .A(A[4]), .B(B[4]), .CI(carry[4]), .CO(carry[5]), .S(SUM[4])
         );
  ADDFX2M U1_1 ( .A(A[1]), .B(B[1]), .CI(n1), .CO(carry[2]), .S(SUM[1]) );
  ADDFX2M U1_7 ( .A(A[7]), .B(B[7]), .CI(carry[7]), .CO(SUM[8]), .S(SUM[7]) );
  ADDFX2M U1_6 ( .A(A[6]), .B(B[6]), .CI(carry[6]), .CO(carry[7]), .S(SUM[6])
         );
  AND2X2M U1 ( .A(B[0]), .B(A[0]), .Y(n1) );
  XOR2X1M U2 ( .A(B[0]), .B(A[0]), .Y(SUM[0]) );
endmodule


module ALU_ALU_FUN_WIDTH4_ALU_OUT_WIDTH16_ALU_IN_WIDTH8_DW01_add_1 ( A, B, CI, 
        SUM, CO );
  input [13:0] A;
  input [13:0] B;
  output [13:0] SUM;
  input CI;
  output CO;
  wire   n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18, n19, n20,
         n21, n22, n23, n24, n25, n26;

  OAI21BX2M U2 ( .A0(n19), .A1(n20), .B0N(n21), .Y(n17) );
  OAI2BB1XLM U3 ( .A0N(n17), .A1N(A[12]), .B0(n18), .Y(n16) );
  OAI21XLM U4 ( .A0(A[12]), .A1(n17), .B0(B[12]), .Y(n18) );
  NAND2X2M U5 ( .A(A[7]), .B(B[7]), .Y(n13) );
  INVX2M U6 ( .A(A[6]), .Y(n7) );
  CLKXOR2X2M U7 ( .A(B[13]), .B(n16), .Y(SUM[13]) );
  INVX2M U8 ( .A(n7), .Y(SUM[6]) );
  CLKXOR2X2M U9 ( .A(A[7]), .B(B[7]), .Y(SUM[7]) );
  BUFX2M U10 ( .A(A[0]), .Y(SUM[0]) );
  BUFX2M U11 ( .A(A[1]), .Y(SUM[1]) );
  BUFX2M U12 ( .A(A[2]), .Y(SUM[2]) );
  BUFX2M U13 ( .A(A[3]), .Y(SUM[3]) );
  BUFX2M U14 ( .A(A[4]), .Y(SUM[4]) );
  BUFX2M U15 ( .A(A[5]), .Y(SUM[5]) );
  XNOR2X1M U16 ( .A(n8), .B(n9), .Y(SUM[9]) );
  NOR2X1M U17 ( .A(n10), .B(n11), .Y(n9) );
  CLKXOR2X2M U18 ( .A(n12), .B(n13), .Y(SUM[8]) );
  NAND2BX1M U19 ( .AN(n14), .B(n15), .Y(n12) );
  XOR3XLM U20 ( .A(B[12]), .B(A[12]), .C(n17), .Y(SUM[12]) );
  XNOR2X1M U21 ( .A(n20), .B(n22), .Y(SUM[11]) );
  NOR2X1M U22 ( .A(n21), .B(n19), .Y(n22) );
  NOR2X1M U23 ( .A(B[11]), .B(A[11]), .Y(n19) );
  AND2X1M U24 ( .A(B[11]), .B(A[11]), .Y(n21) );
  OA21X1M U25 ( .A0(n23), .A1(n24), .B0(n25), .Y(n20) );
  CLKXOR2X2M U26 ( .A(n26), .B(n24), .Y(SUM[10]) );
  AOI2BB1X1M U27 ( .A0N(n8), .A1N(n11), .B0(n10), .Y(n24) );
  AND2X1M U28 ( .A(B[9]), .B(A[9]), .Y(n10) );
  NOR2X1M U29 ( .A(B[9]), .B(A[9]), .Y(n11) );
  OA21X1M U30 ( .A0(n13), .A1(n14), .B0(n15), .Y(n8) );
  CLKNAND2X2M U31 ( .A(B[8]), .B(A[8]), .Y(n15) );
  NOR2X1M U32 ( .A(B[8]), .B(A[8]), .Y(n14) );
  NAND2BX1M U33 ( .AN(n23), .B(n25), .Y(n26) );
  CLKNAND2X2M U34 ( .A(B[10]), .B(A[10]), .Y(n25) );
  NOR2X1M U35 ( .A(B[10]), .B(A[10]), .Y(n23) );
endmodule


module ALU_ALU_FUN_WIDTH4_ALU_OUT_WIDTH16_ALU_IN_WIDTH8_DW02_mult_0 ( A, B, TC, 
        PRODUCT );
  input [7:0] A;
  input [7:0] B;
  output [15:0] PRODUCT;
  input TC;
  wire   \ab[7][7] , \ab[7][6] , \ab[7][5] , \ab[7][4] , \ab[7][3] ,
         \ab[7][2] , \ab[7][1] , \ab[7][0] , \ab[6][7] , \ab[6][6] ,
         \ab[6][5] , \ab[6][4] , \ab[6][3] , \ab[6][2] , \ab[6][1] ,
         \ab[6][0] , \ab[5][7] , \ab[5][6] , \ab[5][5] , \ab[5][4] ,
         \ab[5][3] , \ab[5][2] , \ab[5][1] , \ab[5][0] , \ab[4][7] ,
         \ab[4][6] , \ab[4][5] , \ab[4][4] , \ab[4][3] , \ab[4][2] ,
         \ab[4][1] , \ab[4][0] , \ab[3][7] , \ab[3][6] , \ab[3][5] ,
         \ab[3][4] , \ab[3][3] , \ab[3][2] , \ab[3][1] , \ab[3][0] ,
         \ab[2][7] , \ab[2][6] , \ab[2][5] , \ab[2][4] , \ab[2][3] ,
         \ab[2][2] , \ab[2][1] , \ab[2][0] , \ab[1][7] , \ab[1][6] ,
         \ab[1][5] , \ab[1][4] , \ab[1][3] , \ab[1][2] , \ab[1][1] ,
         \ab[1][0] , \ab[0][7] , \ab[0][6] , \ab[0][5] , \ab[0][4] ,
         \ab[0][3] , \ab[0][2] , \ab[0][1] , \CARRYB[7][6] , \CARRYB[7][5] ,
         \CARRYB[7][4] , \CARRYB[7][3] , \CARRYB[7][2] , \CARRYB[7][1] ,
         \CARRYB[7][0] , \CARRYB[6][6] , \CARRYB[6][5] , \CARRYB[6][4] ,
         \CARRYB[6][3] , \CARRYB[6][2] , \CARRYB[6][1] , \CARRYB[6][0] ,
         \CARRYB[5][6] , \CARRYB[5][5] , \CARRYB[5][4] , \CARRYB[5][3] ,
         \CARRYB[5][2] , \CARRYB[5][1] , \CARRYB[5][0] , \CARRYB[4][6] ,
         \CARRYB[4][5] , \CARRYB[4][4] , \CARRYB[4][3] , \CARRYB[4][2] ,
         \CARRYB[4][1] , \CARRYB[4][0] , \CARRYB[3][6] , \CARRYB[3][5] ,
         \CARRYB[3][4] , \CARRYB[3][3] , \CARRYB[3][2] , \CARRYB[3][1] ,
         \CARRYB[3][0] , \CARRYB[2][6] , \CARRYB[2][5] , \CARRYB[2][4] ,
         \CARRYB[2][3] , \CARRYB[2][2] , \CARRYB[2][1] , \CARRYB[2][0] ,
         \SUMB[7][6] , \SUMB[7][5] , \SUMB[7][4] , \SUMB[7][3] , \SUMB[7][2] ,
         \SUMB[7][1] , \SUMB[7][0] , \SUMB[6][6] , \SUMB[6][5] , \SUMB[6][4] ,
         \SUMB[6][3] , \SUMB[6][2] , \SUMB[6][1] , \SUMB[5][6] , \SUMB[5][5] ,
         \SUMB[5][4] , \SUMB[5][3] , \SUMB[5][2] , \SUMB[5][1] , \SUMB[4][6] ,
         \SUMB[4][5] , \SUMB[4][4] , \SUMB[4][3] , \SUMB[4][2] , \SUMB[4][1] ,
         \SUMB[3][6] , \SUMB[3][5] , \SUMB[3][4] , \SUMB[3][3] , \SUMB[3][2] ,
         \SUMB[3][1] , \SUMB[2][6] , \SUMB[2][5] , \SUMB[2][4] , \SUMB[2][3] ,
         \SUMB[2][2] , \SUMB[2][1] , \SUMB[1][6] , \SUMB[1][5] , \SUMB[1][4] ,
         \SUMB[1][3] , \SUMB[1][2] , \SUMB[1][1] , \A1[12] , \A1[11] ,
         \A1[10] , \A1[9] , \A1[8] , \A1[7] , \A1[6] , \A1[4] , \A1[3] ,
         \A1[2] , \A1[1] , \A1[0] , n3, n4, n5, n6, n7, n8, n9, n10, n11, n12,
         n13, n14, n15, n16, n17, n18, n19, n20, n21, n22, n23, n24, n25, n26,
         n27, n28, n29, n30, n31, n32;

  ALU_ALU_FUN_WIDTH4_ALU_OUT_WIDTH16_ALU_IN_WIDTH8_DW01_add_1 FS_1 ( .A({1'b0, 
        \A1[12] , \A1[11] , \A1[10] , \A1[9] , \A1[8] , \A1[7] , \A1[6] , 
        \SUMB[7][0] , \A1[4] , \A1[3] , \A1[2] , \A1[1] , \A1[0] }), .B({n10, 
        n16, n15, n14, n13, n11, n12, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0}), .CI(1'b0), .SUM(PRODUCT[15:2]) );
  ADDFX2M S3_6_6 ( .A(\ab[6][6] ), .B(\CARRYB[5][6] ), .CI(\ab[5][7] ), .CO(
        \CARRYB[6][6] ), .S(\SUMB[6][6] ) );
  ADDFX2M S5_6 ( .A(\ab[7][6] ), .B(\CARRYB[6][6] ), .CI(\ab[6][7] ), .CO(
        \CARRYB[7][6] ), .S(\SUMB[7][6] ) );
  ADDFX2M S4_5 ( .A(\ab[7][5] ), .B(\CARRYB[6][5] ), .CI(\SUMB[6][6] ), .CO(
        \CARRYB[7][5] ), .S(\SUMB[7][5] ) );
  ADDFX2M S1_6_0 ( .A(\ab[6][0] ), .B(\CARRYB[5][0] ), .CI(\SUMB[5][1] ), .CO(
        \CARRYB[6][0] ), .S(\A1[4] ) );
  ADDFX2M S1_5_0 ( .A(\ab[5][0] ), .B(\CARRYB[4][0] ), .CI(\SUMB[4][1] ), .CO(
        \CARRYB[5][0] ), .S(\A1[3] ) );
  ADDFX2M S1_4_0 ( .A(\ab[4][0] ), .B(\CARRYB[3][0] ), .CI(\SUMB[3][1] ), .CO(
        \CARRYB[4][0] ), .S(\A1[2] ) );
  ADDFX2M S1_3_0 ( .A(\ab[3][0] ), .B(\CARRYB[2][0] ), .CI(\SUMB[2][1] ), .CO(
        \CARRYB[3][0] ), .S(\A1[1] ) );
  ADDFX2M S2_2_1 ( .A(\ab[2][1] ), .B(n9), .CI(\SUMB[1][2] ), .CO(
        \CARRYB[2][1] ), .S(\SUMB[2][1] ) );
  ADDFX2M S1_2_0 ( .A(\ab[2][0] ), .B(n8), .CI(\SUMB[1][1] ), .CO(
        \CARRYB[2][0] ), .S(\A1[0] ) );
  ADDFX2M S2_6_5 ( .A(\ab[6][5] ), .B(\CARRYB[5][5] ), .CI(\SUMB[5][6] ), .CO(
        \CARRYB[6][5] ), .S(\SUMB[6][5] ) );
  ADDFX2M S3_5_6 ( .A(\ab[5][6] ), .B(\CARRYB[4][6] ), .CI(\ab[4][7] ), .CO(
        \CARRYB[5][6] ), .S(\SUMB[5][6] ) );
  ADDFX2M S4_0 ( .A(\ab[7][0] ), .B(\CARRYB[6][0] ), .CI(\SUMB[6][1] ), .CO(
        \CARRYB[7][0] ), .S(\SUMB[7][0] ) );
  ADDFX2M S4_4 ( .A(\ab[7][4] ), .B(\CARRYB[6][4] ), .CI(\SUMB[6][5] ), .CO(
        \CARRYB[7][4] ), .S(\SUMB[7][4] ) );
  ADDFX2M S2_6_1 ( .A(\ab[6][1] ), .B(\CARRYB[5][1] ), .CI(\SUMB[5][2] ), .CO(
        \CARRYB[6][1] ), .S(\SUMB[6][1] ) );
  ADDFX2M S2_6_3 ( .A(\ab[6][3] ), .B(\CARRYB[5][3] ), .CI(\SUMB[5][4] ), .CO(
        \CARRYB[6][3] ), .S(\SUMB[6][3] ) );
  ADDFX2M S2_6_2 ( .A(\ab[6][2] ), .B(\CARRYB[5][2] ), .CI(\SUMB[5][3] ), .CO(
        \CARRYB[6][2] ), .S(\SUMB[6][2] ) );
  ADDFX2M S2_5_1 ( .A(\ab[5][1] ), .B(\CARRYB[4][1] ), .CI(\SUMB[4][2] ), .CO(
        \CARRYB[5][1] ), .S(\SUMB[5][1] ) );
  ADDFX2M S2_5_3 ( .A(\ab[5][3] ), .B(\CARRYB[4][3] ), .CI(\SUMB[4][4] ), .CO(
        \CARRYB[5][3] ), .S(\SUMB[5][3] ) );
  ADDFX2M S2_5_2 ( .A(\ab[5][2] ), .B(\CARRYB[4][2] ), .CI(\SUMB[4][3] ), .CO(
        \CARRYB[5][2] ), .S(\SUMB[5][2] ) );
  ADDFX2M S2_4_1 ( .A(\ab[4][1] ), .B(\CARRYB[3][1] ), .CI(\SUMB[3][2] ), .CO(
        \CARRYB[4][1] ), .S(\SUMB[4][1] ) );
  ADDFX2M S2_4_5 ( .A(\ab[4][5] ), .B(\CARRYB[3][5] ), .CI(\SUMB[3][6] ), .CO(
        \CARRYB[4][5] ), .S(\SUMB[4][5] ) );
  ADDFX2M S2_4_3 ( .A(\ab[4][3] ), .B(\CARRYB[3][3] ), .CI(\SUMB[3][4] ), .CO(
        \CARRYB[4][3] ), .S(\SUMB[4][3] ) );
  ADDFX2M S2_4_2 ( .A(\ab[4][2] ), .B(\CARRYB[3][2] ), .CI(\SUMB[3][3] ), .CO(
        \CARRYB[4][2] ), .S(\SUMB[4][2] ) );
  ADDFX2M S2_3_1 ( .A(\ab[3][1] ), .B(\CARRYB[2][1] ), .CI(\SUMB[2][2] ), .CO(
        \CARRYB[3][1] ), .S(\SUMB[3][1] ) );
  ADDFX2M S2_3_5 ( .A(\ab[3][5] ), .B(\CARRYB[2][5] ), .CI(\SUMB[2][6] ), .CO(
        \CARRYB[3][5] ), .S(\SUMB[3][5] ) );
  ADDFX2M S2_3_3 ( .A(\ab[3][3] ), .B(\CARRYB[2][3] ), .CI(\SUMB[2][4] ), .CO(
        \CARRYB[3][3] ), .S(\SUMB[3][3] ) );
  ADDFX2M S2_3_2 ( .A(\ab[3][2] ), .B(\CARRYB[2][2] ), .CI(\SUMB[2][3] ), .CO(
        \CARRYB[3][2] ), .S(\SUMB[3][2] ) );
  ADDFX2M S2_6_4 ( .A(\ab[6][4] ), .B(\CARRYB[5][4] ), .CI(\SUMB[5][5] ), .CO(
        \CARRYB[6][4] ), .S(\SUMB[6][4] ) );
  ADDFX2M S2_5_5 ( .A(\ab[5][5] ), .B(\CARRYB[4][5] ), .CI(\SUMB[4][6] ), .CO(
        \CARRYB[5][5] ), .S(\SUMB[5][5] ) );
  ADDFX2M S2_5_4 ( .A(\ab[5][4] ), .B(\CARRYB[4][4] ), .CI(\SUMB[4][5] ), .CO(
        \CARRYB[5][4] ), .S(\SUMB[5][4] ) );
  ADDFX2M S2_4_4 ( .A(\ab[4][4] ), .B(\CARRYB[3][4] ), .CI(\SUMB[3][5] ), .CO(
        \CARRYB[4][4] ), .S(\SUMB[4][4] ) );
  ADDFX2M S2_3_4 ( .A(\ab[3][4] ), .B(\CARRYB[2][4] ), .CI(\SUMB[2][5] ), .CO(
        \CARRYB[3][4] ), .S(\SUMB[3][4] ) );
  ADDFX2M S3_4_6 ( .A(\ab[4][6] ), .B(\CARRYB[3][6] ), .CI(\ab[3][7] ), .CO(
        \CARRYB[4][6] ), .S(\SUMB[4][6] ) );
  ADDFX2M S3_3_6 ( .A(\ab[3][6] ), .B(\CARRYB[2][6] ), .CI(\ab[2][7] ), .CO(
        \CARRYB[3][6] ), .S(\SUMB[3][6] ) );
  ADDFX2M S3_2_6 ( .A(\ab[2][6] ), .B(n7), .CI(\ab[1][7] ), .CO(\CARRYB[2][6] ), .S(\SUMB[2][6] ) );
  ADDFX2M S2_2_5 ( .A(\ab[2][5] ), .B(n6), .CI(\SUMB[1][6] ), .CO(
        \CARRYB[2][5] ), .S(\SUMB[2][5] ) );
  ADDFX2M S2_2_4 ( .A(\ab[2][4] ), .B(n5), .CI(\SUMB[1][5] ), .CO(
        \CARRYB[2][4] ), .S(\SUMB[2][4] ) );
  ADDFX2M S2_2_3 ( .A(\ab[2][3] ), .B(n4), .CI(\SUMB[1][4] ), .CO(
        \CARRYB[2][3] ), .S(\SUMB[2][3] ) );
  ADDFX2M S2_2_2 ( .A(\ab[2][2] ), .B(n3), .CI(\SUMB[1][3] ), .CO(
        \CARRYB[2][2] ), .S(\SUMB[2][2] ) );
  ADDFX2M S4_1 ( .A(\ab[7][1] ), .B(\CARRYB[6][1] ), .CI(\SUMB[6][2] ), .CO(
        \CARRYB[7][1] ), .S(\SUMB[7][1] ) );
  ADDFX2M S4_3 ( .A(\ab[7][3] ), .B(\CARRYB[6][3] ), .CI(\SUMB[6][4] ), .CO(
        \CARRYB[7][3] ), .S(\SUMB[7][3] ) );
  ADDFX2M S4_2 ( .A(\ab[7][2] ), .B(\CARRYB[6][2] ), .CI(\SUMB[6][3] ), .CO(
        \CARRYB[7][2] ), .S(\SUMB[7][2] ) );
  AND2X2M U2 ( .A(\ab[0][3] ), .B(\ab[1][2] ), .Y(n3) );
  AND2X2M U3 ( .A(\ab[0][4] ), .B(\ab[1][3] ), .Y(n4) );
  AND2X2M U4 ( .A(\ab[0][5] ), .B(\ab[1][4] ), .Y(n5) );
  AND2X2M U5 ( .A(\ab[0][6] ), .B(\ab[1][5] ), .Y(n6) );
  AND2X2M U6 ( .A(\ab[0][7] ), .B(\ab[1][6] ), .Y(n7) );
  AND2X2M U7 ( .A(\ab[0][1] ), .B(\ab[1][0] ), .Y(n8) );
  AND2X2M U8 ( .A(\ab[0][2] ), .B(\ab[1][1] ), .Y(n9) );
  AND2X2M U9 ( .A(\CARRYB[7][6] ), .B(\ab[7][7] ), .Y(n10) );
  INVX4M U10 ( .A(B[7]), .Y(n17) );
  CLKINVX3M U11 ( .A(A[0]), .Y(n32) );
  CLKINVX3M U12 ( .A(B[0]), .Y(n24) );
  CLKINVX3M U13 ( .A(B[4]), .Y(n20) );
  CLKINVX3M U14 ( .A(B[1]), .Y(n23) );
  CLKINVX3M U15 ( .A(B[2]), .Y(n22) );
  CLKINVX3M U16 ( .A(B[3]), .Y(n21) );
  CLKXOR2X2M U17 ( .A(\CARRYB[7][2] ), .B(\SUMB[7][3] ), .Y(\A1[8] ) );
  AND2X2M U18 ( .A(\CARRYB[7][1] ), .B(\SUMB[7][2] ), .Y(n11) );
  CLKXOR2X2M U19 ( .A(\CARRYB[7][1] ), .B(\SUMB[7][2] ), .Y(\A1[7] ) );
  CLKXOR2X2M U20 ( .A(\CARRYB[7][3] ), .B(\SUMB[7][4] ), .Y(\A1[9] ) );
  AND2X2M U21 ( .A(\CARRYB[7][0] ), .B(\SUMB[7][1] ), .Y(n12) );
  AND2X2M U22 ( .A(\CARRYB[7][2] ), .B(\SUMB[7][3] ), .Y(n13) );
  CLKXOR2X2M U23 ( .A(\CARRYB[7][4] ), .B(\SUMB[7][5] ), .Y(\A1[10] ) );
  CLKXOR2X2M U24 ( .A(\CARRYB[7][5] ), .B(\SUMB[7][6] ), .Y(\A1[11] ) );
  AND2X2M U25 ( .A(\CARRYB[7][3] ), .B(\SUMB[7][4] ), .Y(n14) );
  AND2X2M U26 ( .A(\CARRYB[7][4] ), .B(\SUMB[7][5] ), .Y(n15) );
  CLKXOR2X2M U27 ( .A(\CARRYB[7][6] ), .B(\ab[7][7] ), .Y(\A1[12] ) );
  AND2X2M U28 ( .A(\CARRYB[7][5] ), .B(\SUMB[7][6] ), .Y(n16) );
  CLKXOR2X2M U29 ( .A(\CARRYB[7][0] ), .B(\SUMB[7][1] ), .Y(\A1[6] ) );
  XOR2XLM U30 ( .A(\ab[1][0] ), .B(\ab[0][1] ), .Y(PRODUCT[1]) );
  INVX4M U31 ( .A(B[6]), .Y(n18) );
  XOR2XLM U32 ( .A(\ab[1][3] ), .B(\ab[0][4] ), .Y(\SUMB[1][3] ) );
  XOR2XLM U33 ( .A(\ab[1][4] ), .B(\ab[0][5] ), .Y(\SUMB[1][4] ) );
  XOR2XLM U34 ( .A(\ab[1][5] ), .B(\ab[0][6] ), .Y(\SUMB[1][5] ) );
  XOR2XLM U35 ( .A(\ab[1][6] ), .B(\ab[0][7] ), .Y(\SUMB[1][6] ) );
  INVX4M U36 ( .A(A[1]), .Y(n31) );
  INVX4M U37 ( .A(A[2]), .Y(n30) );
  XOR2XLM U38 ( .A(\ab[1][1] ), .B(\ab[0][2] ), .Y(\SUMB[1][1] ) );
  XOR2XLM U39 ( .A(\ab[1][2] ), .B(\ab[0][3] ), .Y(\SUMB[1][2] ) );
  INVX4M U40 ( .A(A[3]), .Y(n29) );
  INVX4M U41 ( .A(A[4]), .Y(n28) );
  INVX4M U42 ( .A(A[5]), .Y(n27) );
  INVX4M U43 ( .A(A[7]), .Y(n25) );
  INVX4M U44 ( .A(A[6]), .Y(n26) );
  INVX4M U45 ( .A(B[5]), .Y(n19) );
  NOR2X1M U47 ( .A(n25), .B(n17), .Y(\ab[7][7] ) );
  NOR2X1M U48 ( .A(n25), .B(n18), .Y(\ab[7][6] ) );
  NOR2X1M U49 ( .A(n25), .B(n19), .Y(\ab[7][5] ) );
  NOR2X1M U50 ( .A(n25), .B(n20), .Y(\ab[7][4] ) );
  NOR2X1M U51 ( .A(n25), .B(n21), .Y(\ab[7][3] ) );
  NOR2X1M U52 ( .A(n25), .B(n22), .Y(\ab[7][2] ) );
  NOR2X1M U53 ( .A(n25), .B(n23), .Y(\ab[7][1] ) );
  NOR2X1M U54 ( .A(n25), .B(n24), .Y(\ab[7][0] ) );
  NOR2X1M U55 ( .A(n17), .B(n26), .Y(\ab[6][7] ) );
  NOR2X1M U56 ( .A(n18), .B(n26), .Y(\ab[6][6] ) );
  NOR2X1M U57 ( .A(n19), .B(n26), .Y(\ab[6][5] ) );
  NOR2X1M U58 ( .A(n20), .B(n26), .Y(\ab[6][4] ) );
  NOR2X1M U59 ( .A(n21), .B(n26), .Y(\ab[6][3] ) );
  NOR2X1M U60 ( .A(n22), .B(n26), .Y(\ab[6][2] ) );
  NOR2X1M U61 ( .A(n23), .B(n26), .Y(\ab[6][1] ) );
  NOR2X1M U62 ( .A(n24), .B(n26), .Y(\ab[6][0] ) );
  NOR2X1M U63 ( .A(n17), .B(n27), .Y(\ab[5][7] ) );
  NOR2X1M U64 ( .A(n18), .B(n27), .Y(\ab[5][6] ) );
  NOR2X1M U65 ( .A(n19), .B(n27), .Y(\ab[5][5] ) );
  NOR2X1M U66 ( .A(n20), .B(n27), .Y(\ab[5][4] ) );
  NOR2X1M U67 ( .A(n21), .B(n27), .Y(\ab[5][3] ) );
  NOR2X1M U68 ( .A(n22), .B(n27), .Y(\ab[5][2] ) );
  NOR2X1M U69 ( .A(n23), .B(n27), .Y(\ab[5][1] ) );
  NOR2X1M U70 ( .A(n24), .B(n27), .Y(\ab[5][0] ) );
  NOR2X1M U71 ( .A(n17), .B(n28), .Y(\ab[4][7] ) );
  NOR2X1M U72 ( .A(n18), .B(n28), .Y(\ab[4][6] ) );
  NOR2X1M U73 ( .A(n19), .B(n28), .Y(\ab[4][5] ) );
  NOR2X1M U74 ( .A(n20), .B(n28), .Y(\ab[4][4] ) );
  NOR2X1M U75 ( .A(n21), .B(n28), .Y(\ab[4][3] ) );
  NOR2X1M U76 ( .A(n22), .B(n28), .Y(\ab[4][2] ) );
  NOR2X1M U77 ( .A(n23), .B(n28), .Y(\ab[4][1] ) );
  NOR2X1M U78 ( .A(n24), .B(n28), .Y(\ab[4][0] ) );
  NOR2X1M U79 ( .A(n17), .B(n29), .Y(\ab[3][7] ) );
  NOR2X1M U80 ( .A(n18), .B(n29), .Y(\ab[3][6] ) );
  NOR2X1M U81 ( .A(n19), .B(n29), .Y(\ab[3][5] ) );
  NOR2X1M U82 ( .A(n20), .B(n29), .Y(\ab[3][4] ) );
  NOR2X1M U83 ( .A(n21), .B(n29), .Y(\ab[3][3] ) );
  NOR2X1M U84 ( .A(n22), .B(n29), .Y(\ab[3][2] ) );
  NOR2X1M U85 ( .A(n23), .B(n29), .Y(\ab[3][1] ) );
  NOR2X1M U86 ( .A(n24), .B(n29), .Y(\ab[3][0] ) );
  NOR2X1M U87 ( .A(n17), .B(n30), .Y(\ab[2][7] ) );
  NOR2X1M U88 ( .A(n18), .B(n30), .Y(\ab[2][6] ) );
  NOR2X1M U89 ( .A(n19), .B(n30), .Y(\ab[2][5] ) );
  NOR2X1M U90 ( .A(n20), .B(n30), .Y(\ab[2][4] ) );
  NOR2X1M U91 ( .A(n21), .B(n30), .Y(\ab[2][3] ) );
  NOR2X1M U92 ( .A(n22), .B(n30), .Y(\ab[2][2] ) );
  NOR2X1M U93 ( .A(n23), .B(n30), .Y(\ab[2][1] ) );
  NOR2X1M U94 ( .A(n24), .B(n30), .Y(\ab[2][0] ) );
  NOR2X1M U95 ( .A(n17), .B(n31), .Y(\ab[1][7] ) );
  NOR2X1M U96 ( .A(n18), .B(n31), .Y(\ab[1][6] ) );
  NOR2X1M U97 ( .A(n19), .B(n31), .Y(\ab[1][5] ) );
  NOR2X1M U98 ( .A(n20), .B(n31), .Y(\ab[1][4] ) );
  NOR2X1M U99 ( .A(n21), .B(n31), .Y(\ab[1][3] ) );
  NOR2X1M U100 ( .A(n22), .B(n31), .Y(\ab[1][2] ) );
  NOR2X1M U101 ( .A(n23), .B(n31), .Y(\ab[1][1] ) );
  NOR2X1M U102 ( .A(n24), .B(n31), .Y(\ab[1][0] ) );
  NOR2X1M U103 ( .A(n17), .B(n32), .Y(\ab[0][7] ) );
  NOR2X1M U104 ( .A(n18), .B(n32), .Y(\ab[0][6] ) );
  NOR2X1M U105 ( .A(n19), .B(n32), .Y(\ab[0][5] ) );
  NOR2X1M U106 ( .A(n20), .B(n32), .Y(\ab[0][4] ) );
  NOR2X1M U107 ( .A(n21), .B(n32), .Y(\ab[0][3] ) );
  NOR2X1M U108 ( .A(n22), .B(n32), .Y(\ab[0][2] ) );
  NOR2X1M U109 ( .A(n23), .B(n32), .Y(\ab[0][1] ) );
  NOR2X1M U110 ( .A(n24), .B(n32), .Y(PRODUCT[0]) );
endmodule


module ALU_ALU_FUN_WIDTH4_ALU_OUT_WIDTH16_ALU_IN_WIDTH8 ( CLK, RST, ALU_EN, A, 
        B, ALU_FUN, ALU_OUT, OUT_VALID );
  input [7:0] A;
  input [7:0] B;
  input [3:0] ALU_FUN;
  output [15:0] ALU_OUT;
  input CLK, RST, ALU_EN;
  output OUT_VALID;
  wire   N89, N90, N91, N92, N93, N94, N95, N96, N97, N98, N99, N100, N101,
         N102, N103, N104, N105, N106, N107, N108, N109, N110, N111, N112,
         N113, N114, N115, N116, N117, N118, N119, N120, N121, N122, N123,
         N124, N125, N126, N127, N128, N129, N130, N155, N156, N157, n10, n12,
         n15, n16, n17, n20, n21, n23, n24, n29, n30, n31, n32, n33, n35, n37,
         n38, n39, n40, n41, n43, n44, n45, n46, n47, n48, n49, n50, n51, n52,
         n53, n55, n56, n58, n59, n60, n61, n62, n63, n64, n65, n67, n68, n69,
         n70, n71, n72, n73, n74, n76, n77, n78, n79, n80, n81, n82, n83, n85,
         n86, n87, n88, n89, n90, n91, n92, n94, n95, n96, n97, n98, n99, n100,
         n101, n102, n103, n104, n105, n106, n107, n108, n109, n110, n112,
         n113, n114, n115, n116, n118, n119, n120, n121, n122, n123, n124,
         n125, n127, n128, n129, n130, n131, n132, n133, n134, n135, n136,
         n137, n138, n139, n140, n141, n142, n143, n3, n4, n5, n6, n7, n8, n9,
         n11, n13, n14, n18, n19, n22, n25, n26, n27, n28, n34, n36, n42, n54,
         n57, n66, n75, n84, n93, n111, n117, n126, n144, n145, n146, n147,
         n148, n149, n150, n151, n152, n153, n154, n155, n156, n157, n158,
         n159, n160, n161, n162, n163, n164, n165, n166, n167, n168, n169,
         n170, n171, n172, n173, n174, n175, n176, n177, n178, n179, n180,
         n181, n182, n183, n184, n185, n186, n187, n188, n189, n190, n191,
         n192, n193;

  NOR3BX4M U27 ( .AN(N157), .B(n48), .C(n19), .Y(n31) );
  ALU_ALU_FUN_WIDTH4_ALU_OUT_WIDTH16_ALU_IN_WIDTH8_DW_div_uns_0 div_60 ( .a({
        n3, n42, n36, n34, n28, n27, n26, n25}), .b({B[7], n22, B[5:0]}), 
        .quotient({N130, N129, N128, N127, N126, N125, N124, N123}) );
  ALU_ALU_FUN_WIDTH4_ALU_OUT_WIDTH16_ALU_IN_WIDTH8_DW01_sub_0 sub_44 ( .A({
        1'b0, n4, n42, n36, n34, n28, n27, n26, n25}), .B({1'b0, B[7], n6, 
        B[5:0]}), .CI(1'b0), .DIFF({N106, N105, N104, N103, N102, N101, N100, 
        N99, N98}) );
  ALU_ALU_FUN_WIDTH4_ALU_OUT_WIDTH16_ALU_IN_WIDTH8_DW01_add_0 add_36 ( .A({
        1'b0, n4, n42, n36, n34, n28, n27, n26, n25}), .B({1'b0, B[7], n6, 
        B[5:0]}), .CI(1'b0), .SUM({N97, N96, N95, N94, N93, N92, N91, N90, N89}) );
  ALU_ALU_FUN_WIDTH4_ALU_OUT_WIDTH16_ALU_IN_WIDTH8_DW02_mult_0 mult_52 ( .A({
        n4, n42, n36, n34, n28, n27, n26, n25}), .B({B[7], n6, B[5:0]}), .TC(
        1'b0), .PRODUCT({N122, N121, N120, N119, N118, N117, N116, N115, N114, 
        N113, N112, N111, N110, N109, N108, N107}) );
  DFFRQX2M \ALU_OUT_reg[7]  ( .D(n135), .CK(CLK), .RN(n57), .Q(ALU_OUT[7]) );
  DFFRQX2M \ALU_OUT_reg[6]  ( .D(n134), .CK(CLK), .RN(n57), .Q(ALU_OUT[6]) );
  DFFRQX2M \ALU_OUT_reg[5]  ( .D(n133), .CK(CLK), .RN(n57), .Q(ALU_OUT[5]) );
  DFFRQX2M \ALU_OUT_reg[4]  ( .D(n132), .CK(CLK), .RN(n57), .Q(ALU_OUT[4]) );
  DFFRQX2M \ALU_OUT_reg[3]  ( .D(n131), .CK(CLK), .RN(n66), .Q(ALU_OUT[3]) );
  DFFRQX2M \ALU_OUT_reg[2]  ( .D(n130), .CK(CLK), .RN(n66), .Q(ALU_OUT[2]) );
  DFFRQX2M \ALU_OUT_reg[15]  ( .D(n143), .CK(CLK), .RN(n57), .Q(ALU_OUT[15])
         );
  DFFRQX2M \ALU_OUT_reg[14]  ( .D(n142), .CK(CLK), .RN(n57), .Q(ALU_OUT[14])
         );
  DFFRQX2M \ALU_OUT_reg[13]  ( .D(n141), .CK(CLK), .RN(n57), .Q(ALU_OUT[13])
         );
  DFFRQX2M \ALU_OUT_reg[12]  ( .D(n140), .CK(CLK), .RN(n57), .Q(ALU_OUT[12])
         );
  DFFRQX2M \ALU_OUT_reg[11]  ( .D(n139), .CK(CLK), .RN(n57), .Q(ALU_OUT[11])
         );
  DFFRQX2M \ALU_OUT_reg[10]  ( .D(n138), .CK(CLK), .RN(n57), .Q(ALU_OUT[10])
         );
  DFFRQX2M \ALU_OUT_reg[9]  ( .D(n137), .CK(CLK), .RN(n57), .Q(ALU_OUT[9]) );
  DFFRQX2M \ALU_OUT_reg[8]  ( .D(n136), .CK(CLK), .RN(n57), .Q(ALU_OUT[8]) );
  DFFRQX2M OUT_VALID_reg ( .D(n127), .CK(CLK), .RN(n66), .Q(OUT_VALID) );
  DFFRQX1M \ALU_OUT_reg[1]  ( .D(n129), .CK(CLK), .RN(n66), .Q(ALU_OUT[1]) );
  DFFRQX1M \ALU_OUT_reg[0]  ( .D(n128), .CK(CLK), .RN(n66), .Q(ALU_OUT[0]) );
  BUFX4M U3 ( .A(A[7]), .Y(n54) );
  CLKBUFX40M U4 ( .A(B[6]), .Y(n22) );
  BUFX18M U7 ( .A(n54), .Y(n3) );
  CLKBUFX3M U8 ( .A(n54), .Y(n4) );
  BUFX4M U9 ( .A(A[5]), .Y(n36) );
  BUFX4M U10 ( .A(A[6]), .Y(n42) );
  OR4X1M U11 ( .A(n33), .B(n14), .C(n19), .D(ALU_FUN[1]), .Y(n5) );
  INVX2M U12 ( .A(B[0]), .Y(n168) );
  NAND3X4M U13 ( .A(n15), .B(n16), .C(n17), .Y(n128) );
  NOR2X2M U14 ( .A(n167), .B(B[7]), .Y(n161) );
  CLKINVX2M U15 ( .A(n4), .Y(n167) );
  OAI2B2XLM U16 ( .A1N(B[7]), .A0(n104), .B0(B[7]), .B1(n105), .Y(n97) );
  NAND2XLM U17 ( .A(B[7]), .B(n167), .Y(n162) );
  AOI2BB2X8M U18 ( .B0(N89), .B1(n175), .A0N(n35), .A1N(n182), .Y(n15) );
  AOI222X4M U19 ( .A0(n26), .A1(n177), .B0(N123), .B1(n13), .C0(N98), .C1(n7), 
        .Y(n35) );
  BUFX4M U20 ( .A(A[4]), .Y(n34) );
  AOI22XLM U21 ( .A0(N129), .A1(n13), .B0(N104), .B1(n7), .Y(n94) );
  OAI2B2XLM U22 ( .A1N(B[1]), .A0(n49), .B0(B[1]), .B1(n50), .Y(n39) );
  OAI2B2XLM U23 ( .A1N(B[2]), .A0(n59), .B0(B[2]), .B1(n60), .Y(n51) );
  BUFX2M U24 ( .A(B[6]), .Y(n6) );
  NOR3X2M U25 ( .A(ALU_FUN[2]), .B(ALU_FUN[3]), .C(n14), .Y(n102) );
  NOR2X2M U26 ( .A(n184), .B(ALU_FUN[3]), .Y(n108) );
  INVX2M U28 ( .A(n19), .Y(n182) );
  AOI22XLM U29 ( .A0(N125), .A1(n13), .B0(N100), .B1(n7), .Y(n58) );
  AOI22XLM U30 ( .A0(N127), .A1(n13), .B0(N102), .B1(n7), .Y(n76) );
  AOI22XLM U31 ( .A0(N128), .A1(n13), .B0(N103), .B1(n7), .Y(n85) );
  CLKBUFX6M U32 ( .A(ALU_FUN[0]), .Y(n19) );
  XNOR2X2M U33 ( .A(n42), .B(n6), .Y(n158) );
  AO22XLM U34 ( .A0(N105), .A1(n7), .B0(N130), .B1(n13), .Y(n101) );
  INVX2M U35 ( .A(n28), .Y(n190) );
  INVX2M U36 ( .A(n34), .Y(n189) );
  INVX2M U37 ( .A(n36), .Y(n188) );
  INVX2M U38 ( .A(n42), .Y(n187) );
  BUFX4M U39 ( .A(A[3]), .Y(n28) );
  OAI2B2XLM U40 ( .A1N(B[3]), .A0(n68), .B0(B[3]), .B1(n69), .Y(n61) );
  BUFX4M U41 ( .A(A[2]), .Y(n27) );
  BUFX4M U42 ( .A(A[1]), .Y(n26) );
  OAI2B2XLM U43 ( .A1N(B[4]), .A0(n77), .B0(B[4]), .B1(n78), .Y(n70) );
  AOI32XLM U44 ( .A0(n32), .A1(ALU_FUN[2]), .A2(n4), .B0(N115), .B1(n115), .Y(
        n112) );
  INVXLM U45 ( .A(B[2]), .Y(n170) );
  AOI21XLM U46 ( .A0(n84), .A1(n165), .B0(B[1]), .Y(n93) );
  NAND2BXLM U47 ( .AN(n34), .B(B[4]), .Y(n126) );
  INVXLM U48 ( .A(B[3]), .Y(n172) );
  NAND2BXLM U49 ( .AN(B[5]), .B(n36), .Y(n155) );
  AOI22XLM U50 ( .A0(N126), .A1(n13), .B0(N101), .B1(n7), .Y(n67) );
  INVX4M U51 ( .A(n103), .Y(n175) );
  INVX2M U52 ( .A(n48), .Y(n177) );
  NAND2X4M U53 ( .A(n32), .B(n12), .Y(n44) );
  INVX4M U54 ( .A(n107), .Y(n181) );
  INVX4M U55 ( .A(n11), .Y(n178) );
  NOR2X4M U56 ( .A(n185), .B(n184), .Y(n12) );
  INVX6M U57 ( .A(n106), .Y(n180) );
  BUFX4M U58 ( .A(n37), .Y(n13) );
  NOR2BX2M U59 ( .AN(n102), .B(n183), .Y(n37) );
  NAND2X2M U60 ( .A(n7), .B(n182), .Y(n103) );
  BUFX4M U61 ( .A(n176), .Y(n14) );
  INVX4M U62 ( .A(n5), .Y(n8) );
  INVX4M U63 ( .A(n5), .Y(n9) );
  BUFX4M U64 ( .A(n176), .Y(n18) );
  NOR2BX2M U65 ( .AN(n32), .B(n33), .Y(n30) );
  NAND3X4M U66 ( .A(n12), .B(n183), .C(ALU_EN), .Y(n48) );
  INVX4M U67 ( .A(ALU_FUN[1]), .Y(n183) );
  OAI21X2M U68 ( .A0(n48), .A1(n186), .B0(n94), .Y(n92) );
  NOR3X6M U69 ( .A(n183), .B(n19), .C(n14), .Y(n32) );
  NOR2BX8M U70 ( .AN(n13), .B(n19), .Y(n29) );
  NOR2BX8M U71 ( .AN(n32), .B(ALU_FUN[3]), .Y(n115) );
  INVX4M U72 ( .A(n114), .Y(n174) );
  INVX4M U73 ( .A(n109), .Y(n179) );
  OAI211X2M U74 ( .A0(n108), .A1(n110), .B0(n183), .C0(ALU_EN), .Y(n109) );
  NOR2X2M U75 ( .A(n182), .B(n33), .Y(n110) );
  NAND2X2M U76 ( .A(ALU_FUN[3]), .B(n184), .Y(n33) );
  NAND4X2M U77 ( .A(n108), .B(ALU_EN), .C(ALU_FUN[1]), .D(n182), .Y(n106) );
  NAND3X2M U78 ( .A(ALU_EN), .B(n19), .C(n125), .Y(n107) );
  AOI221X1M U79 ( .A0(ALU_FUN[1]), .A1(n184), .B0(n183), .B1(n185), .C0(n12), 
        .Y(n125) );
  OAI22X1M U80 ( .A0(n11), .A1(n189), .B0(n44), .B1(n190), .Y(n73) );
  OAI22X1M U81 ( .A0(n11), .A1(n188), .B0(n44), .B1(n189), .Y(n82) );
  OAI22X1M U82 ( .A0(n11), .A1(n187), .B0(n44), .B1(n188), .Y(n91) );
  OAI22X1M U83 ( .A0(n11), .A1(n186), .B0(n44), .B1(n187), .Y(n100) );
  OAI22X1M U84 ( .A0(n11), .A1(n191), .B0(n192), .B1(n44), .Y(n55) );
  OAI22X1M U85 ( .A0(n11), .A1(n190), .B0(n191), .B1(n44), .Y(n64) );
  INVX2M U86 ( .A(ALU_FUN[2]), .Y(n184) );
  INVX2M U87 ( .A(ALU_FUN[3]), .Y(n185) );
  BUFX4M U88 ( .A(n24), .Y(n11) );
  NAND4X2M U89 ( .A(n108), .B(ALU_EN), .C(n19), .D(n183), .Y(n24) );
  BUFX4M U90 ( .A(n38), .Y(n7) );
  NOR2BX2M U91 ( .AN(n102), .B(ALU_FUN[1]), .Y(n38) );
  INVX2M U92 ( .A(ALU_EN), .Y(n176) );
  INVX4M U93 ( .A(n75), .Y(n57) );
  INVX2M U94 ( .A(n75), .Y(n66) );
  OAI222X1M U95 ( .A0(n193), .A1(n44), .B0(n45), .B1(n182), .C0(n192), .C1(n11), .Y(n43) );
  AOI221X1M U96 ( .A0(N99), .A1(n7), .B0(n27), .B1(n177), .C0(n46), .Y(n45) );
  OAI2BB1X2M U97 ( .A0N(N124), .A1N(n13), .B0(n47), .Y(n46) );
  NAND4BX1M U98 ( .AN(n33), .B(N156), .C(ALU_EN), .D(ALU_FUN[1]), .Y(n47) );
  OAI21X2M U99 ( .A0(n48), .A1(n190), .B0(n58), .Y(n56) );
  OAI21X2M U100 ( .A0(n48), .A1(n189), .B0(n67), .Y(n65) );
  OAI21X2M U101 ( .A0(n48), .A1(n188), .B0(n76), .Y(n74) );
  INVX2M U102 ( .A(n6), .Y(n173) );
  INVX2M U103 ( .A(n42), .Y(n166) );
  OAI21X2M U104 ( .A0(n48), .A1(n187), .B0(n85), .Y(n83) );
  INVX2M U105 ( .A(n26), .Y(n165) );
  AOI221X1M U106 ( .A0(n28), .A1(n8), .B0(n181), .B1(n190), .C0(n180), .Y(n69)
         );
  AOI221X1M U107 ( .A0(n34), .A1(n9), .B0(n181), .B1(n189), .C0(n180), .Y(n78)
         );
  AOI221X1M U108 ( .A0(n36), .A1(n8), .B0(n181), .B1(n188), .C0(n180), .Y(n87)
         );
  AOI221X1M U109 ( .A0(n42), .A1(n9), .B0(n181), .B1(n187), .C0(n180), .Y(n96)
         );
  AOI221X1M U110 ( .A0(n27), .A1(n9), .B0(n181), .B1(n191), .C0(n180), .Y(n60)
         );
  AOI221X1M U111 ( .A0(n4), .A1(n8), .B0(n181), .B1(n186), .C0(n180), .Y(n105)
         );
  AOI221X1M U112 ( .A0(n8), .A1(n26), .B0(n181), .B1(n192), .C0(n180), .Y(n50)
         );
  AOI221X1M U113 ( .A0(n8), .A1(n191), .B0(n27), .B1(n179), .C0(n178), .Y(n59)
         );
  AOI221X1M U114 ( .A0(n9), .A1(n190), .B0(n28), .B1(n179), .C0(n178), .Y(n68)
         );
  AOI221X1M U115 ( .A0(n8), .A1(n189), .B0(n34), .B1(n179), .C0(n178), .Y(n77)
         );
  AOI221X1M U116 ( .A0(n9), .A1(n188), .B0(n36), .B1(n179), .C0(n178), .Y(n86)
         );
  AOI221X1M U117 ( .A0(n8), .A1(n187), .B0(n42), .B1(n179), .C0(n178), .Y(n95)
         );
  AOI221X1M U118 ( .A0(n9), .A1(n186), .B0(n4), .B1(n179), .C0(n178), .Y(n104)
         );
  AOI221X1M U119 ( .A0(n9), .A1(n192), .B0(n179), .B1(n26), .C0(n178), .Y(n49)
         );
  NAND3X2M U120 ( .A(n107), .B(n106), .C(n124), .Y(n114) );
  NAND3X2M U121 ( .A(n7), .B(n19), .C(N106), .Y(n124) );
  INVX2M U122 ( .A(n27), .Y(n191) );
  INVX2M U123 ( .A(n4), .Y(n186) );
  INVX2M U124 ( .A(n26), .Y(n192) );
  INVX2M U125 ( .A(n25), .Y(n193) );
  INVX2M U126 ( .A(RST), .Y(n75) );
  AOI221X1M U127 ( .A0(n180), .A1(n193), .B0(ALU_OUT[0]), .B1(n14), .C0(n20), 
        .Y(n17) );
  AOI221X1M U128 ( .A0(N107), .A1(n29), .B0(n30), .B1(N155), .C0(n31), .Y(n16)
         );
  NAND3BX2M U129 ( .AN(n39), .B(n40), .C(n41), .Y(n129) );
  AOI221X1M U130 ( .A0(N90), .A1(n175), .B0(N108), .B1(n29), .C0(n31), .Y(n40)
         );
  AOI221X1M U131 ( .A0(n180), .A1(n192), .B0(ALU_OUT[1]), .B1(n14), .C0(n43), 
        .Y(n41) );
  NAND3BX2M U132 ( .AN(n51), .B(n52), .C(n53), .Y(n130) );
  AOI221X1M U133 ( .A0(n180), .A1(n191), .B0(ALU_OUT[2]), .B1(n14), .C0(n55), 
        .Y(n53) );
  AOI222X1M U134 ( .A0(n19), .A1(n56), .B0(N109), .B1(n29), .C0(N91), .C1(n175), .Y(n52) );
  NAND3BX2M U135 ( .AN(n61), .B(n62), .C(n63), .Y(n131) );
  AOI221X1M U136 ( .A0(n180), .A1(n190), .B0(ALU_OUT[3]), .B1(n18), .C0(n64), 
        .Y(n63) );
  AOI222X1M U137 ( .A0(n19), .A1(n65), .B0(N110), .B1(n29), .C0(N92), .C1(n175), .Y(n62) );
  BUFX4M U138 ( .A(A[0]), .Y(n25) );
  NAND2X2M U139 ( .A(n123), .B(n174), .Y(n143) );
  AOI22X1M U140 ( .A0(N122), .A1(n115), .B0(ALU_OUT[15]), .B1(n18), .Y(n123)
         );
  NAND2X2M U141 ( .A(n122), .B(n174), .Y(n142) );
  AOI22X1M U142 ( .A0(N121), .A1(n115), .B0(ALU_OUT[14]), .B1(n18), .Y(n122)
         );
  NAND2X2M U143 ( .A(n120), .B(n174), .Y(n140) );
  AOI22X1M U144 ( .A0(N119), .A1(n115), .B0(ALU_OUT[12]), .B1(n18), .Y(n120)
         );
  NAND3BX2M U145 ( .AN(n70), .B(n71), .C(n72), .Y(n132) );
  AOI221X1M U146 ( .A0(n180), .A1(n189), .B0(ALU_OUT[4]), .B1(n18), .C0(n73), 
        .Y(n72) );
  AOI222X1M U147 ( .A0(n19), .A1(n74), .B0(N111), .B1(n29), .C0(N93), .C1(n175), .Y(n71) );
  NAND2X2M U148 ( .A(n121), .B(n174), .Y(n141) );
  AOI22X1M U149 ( .A0(N120), .A1(n115), .B0(ALU_OUT[13]), .B1(n18), .Y(n121)
         );
  INVX2M U150 ( .A(n150), .Y(n171) );
  NAND2X2M U151 ( .A(n119), .B(n174), .Y(n139) );
  AOI22X1M U152 ( .A0(N118), .A1(n115), .B0(ALU_OUT[11]), .B1(n18), .Y(n119)
         );
  INVX2M U153 ( .A(n84), .Y(n169) );
  NAND3BX2M U154 ( .AN(n79), .B(n80), .C(n81), .Y(n133) );
  AOI221X1M U155 ( .A0(n180), .A1(n188), .B0(ALU_OUT[5]), .B1(n18), .C0(n82), 
        .Y(n81) );
  OAI2B2X1M U156 ( .A1N(B[5]), .A0(n86), .B0(B[5]), .B1(n87), .Y(n79) );
  AOI222X1M U157 ( .A0(n19), .A1(n83), .B0(N112), .B1(n29), .C0(N94), .C1(n175), .Y(n80) );
  NAND2X2M U158 ( .A(n118), .B(n174), .Y(n138) );
  AOI22X1M U159 ( .A0(N117), .A1(n115), .B0(ALU_OUT[10]), .B1(n18), .Y(n118)
         );
  OAI2B11X2M U160 ( .A1N(N97), .A0(n103), .B0(n112), .C0(n113), .Y(n136) );
  AOI21X2M U161 ( .A0(ALU_OUT[8]), .A1(n14), .B0(n114), .Y(n113) );
  NAND3BX2M U162 ( .AN(n88), .B(n89), .C(n90), .Y(n134) );
  AOI221X1M U163 ( .A0(n180), .A1(n187), .B0(ALU_OUT[6]), .B1(n18), .C0(n91), 
        .Y(n90) );
  OAI2B2X1M U164 ( .A1N(n6), .A0(n95), .B0(B[6]), .B1(n96), .Y(n88) );
  AOI222X1M U165 ( .A0(n19), .A1(n92), .B0(N113), .B1(n29), .C0(N95), .C1(n175), .Y(n89) );
  NAND3BX2M U166 ( .AN(n97), .B(n98), .C(n99), .Y(n135) );
  AOI221X1M U167 ( .A0(n180), .A1(n186), .B0(ALU_OUT[7]), .B1(n18), .C0(n100), 
        .Y(n99) );
  AOI222X1M U168 ( .A0(N96), .A1(n175), .B0(n19), .B1(n101), .C0(N114), .C1(
        n29), .Y(n98) );
  NAND2X2M U169 ( .A(n116), .B(n174), .Y(n137) );
  AOI22X1M U170 ( .A0(N116), .A1(n115), .B0(ALU_OUT[9]), .B1(n18), .Y(n116) );
  OAI222X1M U171 ( .A0(n21), .A1(n168), .B0(B[0]), .B1(n23), .C0(n193), .C1(
        n11), .Y(n20) );
  AOI221X1M U172 ( .A0(n25), .A1(n8), .B0(n181), .B1(n193), .C0(n180), .Y(n23)
         );
  AOI221X1M U173 ( .A0(n9), .A1(n193), .B0(n179), .B1(n25), .C0(n178), .Y(n21)
         );
  OAI2BB2X1M U174 ( .B0(n10), .B1(n14), .A0N(OUT_VALID), .A1N(n14), .Y(n127)
         );
  NOR3BX2M U175 ( .AN(n12), .B(n183), .C(n182), .Y(n10) );
  NAND2BX1M U176 ( .AN(B[4]), .B(n34), .Y(n154) );
  CLKNAND2X2M U177 ( .A(n154), .B(n126), .Y(n156) );
  NOR2X1M U178 ( .A(n172), .B(n28), .Y(n151) );
  NOR2X1M U179 ( .A(n170), .B(n27), .Y(n117) );
  NOR2X1M U180 ( .A(n168), .B(n25), .Y(n84) );
  CLKNAND2X2M U181 ( .A(n27), .B(n170), .Y(n153) );
  NAND2BX1M U182 ( .AN(n117), .B(n153), .Y(n148) );
  AOI211X1M U183 ( .A0(n26), .A1(n169), .B0(n148), .C0(n93), .Y(n111) );
  CLKNAND2X2M U184 ( .A(n28), .B(n172), .Y(n152) );
  OAI31X1M U185 ( .A0(n151), .A1(n117), .A2(n111), .B0(n152), .Y(n144) );
  NAND2BX1M U186 ( .AN(n36), .B(B[5]), .Y(n159) );
  OAI211X1M U187 ( .A0(n156), .A1(n144), .B0(n126), .C0(n159), .Y(n145) );
  AOI32X1M U188 ( .A0(n145), .A1(n155), .A2(n158), .B0(n22), .B1(n166), .Y(
        n146) );
  OAI21X1M U189 ( .A0(n161), .A1(n146), .B0(n162), .Y(N157) );
  CLKNAND2X2M U190 ( .A(n25), .B(n168), .Y(n149) );
  OA21X1M U191 ( .A0(n149), .A1(n165), .B0(B[1]), .Y(n147) );
  AOI211X1M U192 ( .A0(n149), .A1(n165), .B0(n148), .C0(n147), .Y(n150) );
  AOI31X1M U193 ( .A0(n171), .A1(n153), .A2(n152), .B0(n151), .Y(n157) );
  OAI2B11X1M U194 ( .A1N(n157), .A0(n156), .B0(n155), .C0(n154), .Y(n160) );
  AOI32X1M U195 ( .A0(n160), .A1(n159), .A2(n158), .B0(n42), .B1(n173), .Y(
        n163) );
  AOI2B1X1M U196 ( .A1N(n163), .A0(n162), .B0(n161), .Y(n164) );
  CLKINVX1M U197 ( .A(n164), .Y(N156) );
  NOR2X1M U198 ( .A(N157), .B(N156), .Y(N155) );
endmodule


module MUX_CLKDIV ( in_prescale, OUT_DIV );
  input [5:0] in_prescale;
  output [7:0] OUT_DIV;
  wire   n1, n2, n3;

  NOR3BX4M U7 ( .AN(in_prescale[4]), .B(in_prescale[3]), .C(in_prescale[5]), 
        .Y(n3) );
  NOR3BX4M U8 ( .AN(in_prescale[3]), .B(in_prescale[4]), .C(in_prescale[5]), 
        .Y(n1) );
  INVX2M U3 ( .A(1'b1), .Y(OUT_DIV[7]) );
  INVX2M U5 ( .A(1'b1), .Y(OUT_DIV[6]) );
  INVX2M U9 ( .A(1'b1), .Y(OUT_DIV[5]) );
  INVX2M U11 ( .A(1'b1), .Y(OUT_DIV[4]) );
  INVX2M U13 ( .A(1'b1), .Y(OUT_DIV[3]) );
  NOR3X4M U15 ( .A(in_prescale[2]), .B(in_prescale[1]), .C(in_prescale[0]), 
        .Y(n2) );
  OAI21X2M U16 ( .A0(n1), .A1(n3), .B0(n2), .Y(OUT_DIV[0]) );
  AND2X2M U17 ( .A(n1), .B(n2), .Y(OUT_DIV[2]) );
  AND2X2M U18 ( .A(n2), .B(n3), .Y(OUT_DIV[1]) );
endmodule


module SYSTEM_TOP ( REF_CLK, UART_CLK, RST, RX_IN, TX_OUT, PAR_ERR, STOP_ERR
 );
  input REF_CLK, UART_CLK, RST, RX_IN;
  output TX_OUT, PAR_ERR, STOP_ERR;
  wire   SYNC_UART_RST, SYNC_SYS_RST, UART_TX_CLK, UART_RX_CLK, RX_D_Vld,
         SYNC_RX_D_Vld, WR_INC_FIFO, UART_TX_R_INC, FIFO_FULL, UART_TX_V,
         TX_OUT_busy, WR_EN_RF_SYS_CTRL, RD_EN_RF_SYS_CTRL,
         RD_DATA_V_RF_SYS_CTRL, ALU_OUT_Vld, ALU_EN, GATE_EN, ALU_CLK, n1, n2,
         n3, n4, n5, n6, n7;
  wire   [7:0] DIV_RATIO_TX;
  wire   [7:0] DIV_RATIO_RX;
  wire   [7:0] RX_P_DATA;
  wire   [7:0] SYNC_RX_P_DATA;
  wire   [7:0] WR_DATA_FIFO;
  wire   [7:0] RD_DATA_FIFO;
  wire   [7:0] UART_Config;
  wire   [7:0] WR_DATA_RF_SYS_CTRL;
  wire   [3:0] ADDR_RF_SYS_CTRL;
  wire   [7:0] RD_DATA_RF_SYS_CTRL;
  wire   [7:0] OPERAND_A;
  wire   [7:0] OPERAND_B;
  wire   [15:0] ALU_OUT;
  wire   [3:0] ALU_FUN;
  wire   SYNOPSYS_UNCONNECTED__0, SYNOPSYS_UNCONNECTED__1, 
        SYNOPSYS_UNCONNECTED__2, SYNOPSYS_UNCONNECTED__3, 
        SYNOPSYS_UNCONNECTED__4;

  CLK_GATE U_CLK_GATE ( .CLK(REF_CLK), .CLK_EN(GATE_EN), .GATED_CLK(ALU_CLK)
         );
  RST_SYNC_NUM_STAGES2_0 UART_RST_SYNC ( .CLK(UART_CLK), .RST(RST), .SYNC_RST(
        SYNC_UART_RST) );
  RST_SYNC_NUM_STAGES2_1 SYS_RST_SYNC ( .CLK(REF_CLK), .RST(RST), .SYNC_RST(
        SYNC_SYS_RST) );
  CLK_DIV_DIV_WIDTH8_0 UART_TX_CLK_DIV ( .i_ref_clk(UART_CLK), .i_rst_n(n6), 
        .i_clk_en(1'b1), .i_div_ratio(DIV_RATIO_TX), .o_div_clk(UART_TX_CLK)
         );
  CLK_DIV_DIV_WIDTH8_1 UART_RX_CLK_DIV ( .i_ref_clk(UART_CLK), .i_rst_n(n6), 
        .i_clk_en(1'b1), .i_div_ratio({1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        DIV_RATIO_RX[2:0]}), .o_div_clk(UART_RX_CLK) );
  DATA_SYNC_BUS_WIDTH8_NUM_STAGES2 UART_RX_DATA_SYNC ( .CLK(REF_CLK), .RST(n4), 
        .Unsync_bus(RX_P_DATA), .Bus_enable(RX_D_Vld), .Sync_bus(
        SYNC_RX_P_DATA), .Enable_pulse(SYNC_RX_D_Vld) );
  Async_FIFO_DATA_BUS8 U_ASYNC_FIFO ( .W_CLK(REF_CLK), .W_RST(n4), .W_INC(
        WR_INC_FIFO), .R_CLK(UART_TX_CLK), .R_RST(n6), .R_INC(UART_TX_R_INC), 
        .WR_DATA(WR_DATA_FIFO), .FULL(FIFO_FULL), .RD_DATA(RD_DATA_FIFO), 
        .EMPTY(UART_TX_V) );
  PULSE_GEN U_PULSE_GEN ( .CLK(UART_TX_CLK), .RST(n6), .LVL_SIG(TX_OUT_busy), 
        .PULSE_SIG(UART_TX_R_INC) );
  UART_TOP_PRESCALE_WIDTH6_DATA_WIDTH8 U_UART_TOP ( .TX_CLK(UART_TX_CLK), 
        .RX_CLK(UART_RX_CLK), .RST(n6), .PAR_TYP(UART_Config[1]), .PAR_EN(
        UART_Config[0]), .PRESCALE(UART_Config[7:2]), .TX_IN_P(RD_DATA_FIFO), 
        .RX_IN_S(n2), .TX_IN_V(n1), .TX_OUT_S(TX_OUT), .TX_OUT_V(TX_OUT_busy), 
        .RX_OUT_P(RX_P_DATA), .RX_OUT_V(RX_D_Vld), .PARITY_ERR(PAR_ERR), 
        .STOP_ERR(STOP_ERR) );
  REG_File_WIDTH8_DEPTH8_ADDR4 U_REG_File ( .CLK(REF_CLK), .RST(n4), .WrData(
        WR_DATA_RF_SYS_CTRL), .Address(ADDR_RF_SYS_CTRL), .WrEn(
        WR_EN_RF_SYS_CTRL), .RdEn(RD_EN_RF_SYS_CTRL), .RdData(
        RD_DATA_RF_SYS_CTRL), .REG0(OPERAND_A), .REG1(OPERAND_B), .REG2(
        UART_Config), .REG3(DIV_RATIO_TX), .RdData_Valid(RD_DATA_V_RF_SYS_CTRL) );
  SYS_CTRL_BUS_WIDTH8_ADDR_WIDTH4_ALU_WIDTH16 U_SYS_CTRL ( .CLK(REF_CLK), 
        .RST(n4), .RX_P_DATA(SYNC_RX_P_DATA), .RX_D_Vld(SYNC_RX_D_Vld), 
        .Rd_D_REG_file(RD_DATA_RF_SYS_CTRL), .Rd_D_Vld_REG_file(
        RD_DATA_V_RF_SYS_CTRL), .ALU_OUT(ALU_OUT), .ALU_OUT_Vld(n3), 
        .FIFO_FULL(FIFO_FULL), .ALU_FUN(ALU_FUN), .ALU_EN(ALU_EN), .GATE_EN(
        GATE_EN), .Address_REG_file(ADDR_RF_SYS_CTRL), .WrEn_REG_file(
        WR_EN_RF_SYS_CTRL), .RdEn_REG_file(RD_EN_RF_SYS_CTRL), .Wr_D_REG_file(
        WR_DATA_RF_SYS_CTRL), .TX_P_DATA(WR_DATA_FIFO), .wr_inc(WR_INC_FIFO)
         );
  ALU_ALU_FUN_WIDTH4_ALU_OUT_WIDTH16_ALU_IN_WIDTH8 U_ALU ( .CLK(ALU_CLK), 
        .RST(n4), .ALU_EN(ALU_EN), .A(OPERAND_A), .B(OPERAND_B), .ALU_FUN(
        ALU_FUN), .ALU_OUT(ALU_OUT), .OUT_VALID(ALU_OUT_Vld) );
  MUX_CLKDIV U_MUX_CLKDIV ( .in_prescale(UART_Config[7:2]), .OUT_DIV({
        SYNOPSYS_UNCONNECTED__0, SYNOPSYS_UNCONNECTED__1, 
        SYNOPSYS_UNCONNECTED__2, SYNOPSYS_UNCONNECTED__3, 
        SYNOPSYS_UNCONNECTED__4, DIV_RATIO_RX[2:0]}) );
  INVX2M U2 ( .A(n7), .Y(n6) );
  INVX2M U3 ( .A(n5), .Y(n4) );
  INVX2M U4 ( .A(UART_TX_V), .Y(n1) );
  BUFX2M U5 ( .A(ALU_OUT_Vld), .Y(n3) );
  BUFX2M U6 ( .A(RX_IN), .Y(n2) );
  INVX2M U7 ( .A(SYNC_SYS_RST), .Y(n5) );
  INVX2M U8 ( .A(SYNC_UART_RST), .Y(n7) );
endmodule

