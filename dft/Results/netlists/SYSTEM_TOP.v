/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Expert(TM) in wire load mode
// Version   : O-2018.06-SP1
// Date      : Fri Oct  9 01:18:37 2026
/////////////////////////////////////////////////////////////


module RST_SYNC_NUM_STAGES2_test_0 ( CLK, RST, SYNC_RST, test_si, test_se );
  input CLK, RST, test_si, test_se;
  output SYNC_RST;
  wire   \SYNC_FF[0] ;

  SDFFRQX1M \SYNC_FF_reg[1]  ( .D(\SYNC_FF[0] ), .SI(\SYNC_FF[0] ), .SE(
        test_se), .CK(CLK), .RN(RST), .Q(SYNC_RST) );
  SDFFRQX1M \SYNC_FF_reg[0]  ( .D(1'b1), .SI(test_si), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(\SYNC_FF[0] ) );
endmodule


module RST_SYNC_NUM_STAGES2_test_1 ( CLK, RST, SYNC_RST, test_si, test_se );
  input CLK, RST, test_si, test_se;
  output SYNC_RST;
  wire   \SYNC_FF[0] , n7;

  SDFFRQX2M \SYNC_FF_reg[1]  ( .D(\SYNC_FF[0] ), .SI(\SYNC_FF[0] ), .SE(n7), 
        .CK(CLK), .RN(RST), .Q(SYNC_RST) );
  SDFFRQX2M \SYNC_FF_reg[0]  ( .D(1'b1), .SI(test_si), .SE(n7), .CK(CLK), .RN(
        RST), .Q(\SYNC_FF[0] ) );
  DLY1X1M U5 ( .A(test_se), .Y(n7) );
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
  ADDHX1M U1_1_3 ( .A(A[3]), .B(carry[3]), .CO(carry[4]), .S(SUM[3]) );
  ADDHX1M U1_1_2 ( .A(A[2]), .B(carry[2]), .CO(carry[3]), .S(SUM[2]) );
  ADDHX1M U1_1_5 ( .A(A[5]), .B(carry[5]), .CO(carry[6]), .S(SUM[5]) );
  ADDHX1M U1_1_1 ( .A(A[1]), .B(A[0]), .CO(carry[2]), .S(SUM[1]) );
  CLKINVX1M U1 ( .A(A[0]), .Y(SUM[0]) );
endmodule


module CLK_DIV_DIV_WIDTH8_test_1 ( i_ref_clk, i_rst_n, i_clk_en, i_div_ratio, 
        o_div_clk, test_si, test_so, test_se );
  input [7:0] i_div_ratio;
  input i_ref_clk, i_rst_n, i_clk_en, test_si, test_se;
  output o_div_clk, test_so;
  wire   N0, div_clk, flag, N16, N17, N18, N19, N20, N21, N22, N23, n25, n27,
         n29, n31, n33, n35, n37, n40, n41, n1, n3, n4, n5, n6, n7, n8, n9,
         n10, n11, n12, n13, n14, n15, n16, n17, n18, n19, n20, n21, n39, n42,
         n43, n44, n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55, n56,
         n57, n58, n59, n60, n61, n62, n63, n64, n65, n66, n67, n68, n71, n72,
         n73, n74, n75, n76, n77, n78, n79, n80, n81, n82, n83, n84, n85, n86;
  wire   [7:0] half_p;
  wire   [7:0] counter;
  assign test_so = flag;

  NOR4BX4M U3 ( .AN(n67), .B(i_div_ratio[2]), .C(i_div_ratio[3]), .D(
        i_div_ratio[1]), .Y(N0) );
  NOR3X12M U4 ( .A(n14), .B(N0), .C(n20), .Y(n6) );
  OAI21XLM U5 ( .A0(i_clk_en), .A1(n4), .B0(n5), .Y(n68) );
  AO22XLM U7 ( .A0(n14), .A1(n83), .B0(N23), .B1(n6), .Y(n37) );
  INVX2M U8 ( .A(flag), .Y(n8) );
  MXI2XLM U9 ( .A(n8), .B(n9), .S0(n10), .Y(n41) );
  NAND2BXLM U10 ( .AN(n13), .B(n8), .Y(n9) );
  INVX4M U11 ( .A(n3), .Y(n1) );
  INVX2M U12 ( .A(i_rst_n), .Y(n3) );
  MX2XLM U13 ( .A(div_clk), .B(i_ref_clk), .S0(N0), .Y(o_div_clk) );
  AOI21X1M U14 ( .A0(N16), .A1(n6), .B0(n7), .Y(n5) );
  AOI31X1M U15 ( .A0(n11), .A1(n12), .A2(n13), .B0(n14), .Y(n10) );
  NAND3X1M U16 ( .A(i_div_ratio[0]), .B(n12), .C(n15), .Y(n13) );
  MXI2X1M U17 ( .A(n16), .B(n17), .S0(n8), .Y(n15) );
  OR2X1M U18 ( .A(n18), .B(n19), .Y(n17) );
  CLKXOR2X2M U19 ( .A(div_clk), .B(n7), .Y(n40) );
  AND3X1M U20 ( .A(n20), .B(n12), .C(i_clk_en), .Y(n7) );
  CLKINVX1M U21 ( .A(N0), .Y(n12) );
  OAI2BB2X1M U22 ( .B0(i_clk_en), .B1(n21), .A0N(N22), .A1N(n6), .Y(n35) );
  OAI2BB2X1M U23 ( .B0(i_clk_en), .B1(n39), .A0N(N21), .A1N(n6), .Y(n33) );
  OAI2BB2X1M U24 ( .B0(i_clk_en), .B1(n42), .A0N(N20), .A1N(n6), .Y(n31) );
  OAI2BB2X1M U25 ( .B0(i_clk_en), .B1(n43), .A0N(N19), .A1N(n6), .Y(n29) );
  OAI2BB2X1M U26 ( .B0(i_clk_en), .B1(n44), .A0N(N18), .A1N(n6), .Y(n27) );
  OAI2BB2X1M U27 ( .B0(i_clk_en), .B1(n45), .A0N(N17), .A1N(n6), .Y(n25) );
  CLKNAND2X2M U28 ( .A(n46), .B(n11), .Y(n20) );
  CLKNAND2X2M U29 ( .A(n47), .B(n48), .Y(n11) );
  MXI2X1M U30 ( .A(n47), .B(n49), .S0(n8), .Y(n46) );
  NOR3X1M U31 ( .A(n48), .B(n19), .C(n18), .Y(n49) );
  NAND4X1M U42 ( .A(n50), .B(n51), .C(n52), .D(n53), .Y(n18) );
  XNOR2X1M U43 ( .A(n85), .B(half_p[0]), .Y(n53) );
  XNOR2X1M U44 ( .A(counter[1]), .B(half_p[1]), .Y(n52) );
  XNOR2X1M U45 ( .A(counter[2]), .B(half_p[2]), .Y(n51) );
  XNOR2X1M U46 ( .A(n76), .B(half_p[7]), .Y(n50) );
  NAND4X1M U47 ( .A(n54), .B(n55), .C(n56), .D(n57), .Y(n19) );
  XNOR2X1M U48 ( .A(counter[3]), .B(half_p[3]), .Y(n57) );
  XNOR2X1M U49 ( .A(counter[4]), .B(half_p[4]), .Y(n56) );
  XNOR2X1M U50 ( .A(counter[5]), .B(half_p[5]), .Y(n55) );
  XNOR2X1M U51 ( .A(counter[6]), .B(half_p[6]), .Y(n54) );
  CLKINVX1M U52 ( .A(i_div_ratio[0]), .Y(n48) );
  CLKINVX1M U53 ( .A(n16), .Y(n47) );
  CLKNAND2X2M U54 ( .A(n58), .B(n59), .Y(n16) );
  NOR4X1M U55 ( .A(n83), .B(n60), .C(n61), .D(n62), .Y(n59) );
  XNOR2X1M U56 ( .A(i_div_ratio[3]), .B(n44), .Y(n62) );
  CLKINVX1M U57 ( .A(counter[2]), .Y(n44) );
  XNOR2X1M U58 ( .A(i_div_ratio[2]), .B(n45), .Y(n61) );
  XNOR2X1M U59 ( .A(i_div_ratio[1]), .B(n4), .Y(n60) );
  CLKINVX1M U60 ( .A(n85), .Y(n4) );
  NOR4X1M U61 ( .A(n63), .B(n64), .C(n65), .D(n66), .Y(n58) );
  XNOR2X1M U62 ( .A(i_div_ratio[7]), .B(n21), .Y(n66) );
  CLKINVX1M U63 ( .A(counter[6]), .Y(n21) );
  XNOR2X1M U64 ( .A(i_div_ratio[6]), .B(n39), .Y(n65) );
  CLKINVX1M U65 ( .A(counter[5]), .Y(n39) );
  XNOR2X1M U66 ( .A(i_div_ratio[5]), .B(n42), .Y(n64) );
  CLKINVX1M U67 ( .A(counter[4]), .Y(n42) );
  XNOR2X1M U68 ( .A(i_div_ratio[4]), .B(n43), .Y(n63) );
  CLKINVX1M U69 ( .A(counter[3]), .Y(n43) );
  CLKINVX1M U70 ( .A(i_clk_en), .Y(n14) );
  CLKINVX1M U71 ( .A(counter[1]), .Y(n45) );
  NOR4X1M U72 ( .A(i_div_ratio[7]), .B(i_div_ratio[6]), .C(i_div_ratio[5]), 
        .D(i_div_ratio[4]), .Y(n67) );
  DLY1X1M U73 ( .A(test_se), .Y(n71) );
  DLY1X1M U74 ( .A(test_se), .Y(n72) );
  DLY1X1M U75 ( .A(test_se), .Y(n73) );
  DLY1X1M U76 ( .A(test_se), .Y(n74) );
  INVXLM U77 ( .A(n82), .Y(n75) );
  INVXLM U78 ( .A(n75), .Y(n76) );
  INVXLM U79 ( .A(n75), .Y(n77) );
  INVXLM U80 ( .A(n86), .Y(n78) );
  INVXLM U81 ( .A(n78), .Y(n79) );
  INVXLM U82 ( .A(n78), .Y(n80) );
  INVXLM U83 ( .A(counter[7]), .Y(n81) );
  INVXLM U84 ( .A(n81), .Y(n82) );
  INVXLM U85 ( .A(n81), .Y(n83) );
  INVXLM U86 ( .A(counter[0]), .Y(n84) );
  INVXLM U87 ( .A(n84), .Y(n85) );
  INVXLM U88 ( .A(n84), .Y(n86) );
  CLK_DIV_DIV_WIDTH8_0_DW01_inc_0 add_56 ( .A({n77, counter[6:1], n79}), .SUM(
        {N23, N22, N21, N20, N19, N18, N17, N16}) );
  CLK_DIV_DIV_WIDTH8_0_DW01_inc_1 add_17 ( .A({1'b0, i_div_ratio[7:1]}), .SUM(
        half_p) );
  SDFFRQX2M \counter_reg[7]  ( .D(n37), .SI(counter[6]), .SE(n74), .CK(
        i_ref_clk), .RN(n1), .Q(counter[7]) );
  SDFFRQX2M \counter_reg[6]  ( .D(n35), .SI(counter[5]), .SE(n73), .CK(
        i_ref_clk), .RN(n1), .Q(counter[6]) );
  SDFFRQX2M \counter_reg[3]  ( .D(n29), .SI(counter[2]), .SE(n74), .CK(
        i_ref_clk), .RN(n1), .Q(counter[3]) );
  SDFFRQX2M \counter_reg[2]  ( .D(n27), .SI(counter[1]), .SE(n73), .CK(
        i_ref_clk), .RN(n1), .Q(counter[2]) );
  SDFFRQX2M flag_reg ( .D(n41), .SI(div_clk), .SE(n71), .CK(i_ref_clk), .RN(n1), .Q(flag) );
  SDFFRQX2M div_clk_reg ( .D(n40), .SI(n76), .SE(n72), .CK(i_ref_clk), .RN(n1), 
        .Q(div_clk) );
  SDFFRQX2M \counter_reg[5]  ( .D(n33), .SI(counter[4]), .SE(n72), .CK(
        i_ref_clk), .RN(n1), .Q(counter[5]) );
  SDFFRQX2M \counter_reg[4]  ( .D(n31), .SI(counter[3]), .SE(n71), .CK(
        i_ref_clk), .RN(n1), .Q(counter[4]) );
  SDFFRQX2M \counter_reg[1]  ( .D(n25), .SI(n80), .SE(n72), .CK(i_ref_clk), 
        .RN(n1), .Q(counter[1]) );
  SDFFRQX2M \counter_reg[0]  ( .D(n68), .SI(test_si), .SE(n71), .CK(i_ref_clk), 
        .RN(n1), .Q(counter[0]) );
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
  ADDHX1M U1_1_3 ( .A(A[3]), .B(carry[3]), .CO(carry[4]), .S(SUM[3]) );
  ADDHX1M U1_1_4 ( .A(A[4]), .B(carry[4]), .CO(carry[5]), .S(SUM[4]) );
  ADDHX1M U1_1_2 ( .A(A[2]), .B(carry[2]), .CO(carry[3]), .S(SUM[2]) );
  ADDHX1M U1_1_1 ( .A(A[1]), .B(A[0]), .CO(carry[2]), .S(SUM[1]) );
  CLKINVX1M U1 ( .A(A[0]), .Y(SUM[0]) );
endmodule


module CLK_DIV_DIV_WIDTH8_test_0 ( i_ref_clk, i_rst_n, i_clk_en, i_div_ratio, 
        o_div_clk, test_si, test_so, test_se );
  input [7:0] i_div_ratio;
  input i_ref_clk, i_rst_n, i_clk_en, test_si, test_se;
  output o_div_clk, test_so;
  wire   N0, div_clk, flag, N16, N17, N18, N19, N20, N21, N22, N23, n1, n3, n4,
         n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18, n19,
         n20, n21, n39, n42, n43, n44, n45, n46, n47, n48, n49, n50, n51, n52,
         n53, n54, n55, n56, n57, n58, n59, n60, n61, n62, n63, n64, n65, n66,
         n67, n68, n69, n70, n72, n74, n76, n78, n80, n82, n84, n91, n92, n93,
         n94, n95, n96, n97, n98, n99, n100, n101, n102, n103, n104, n105,
         n106;
  wire   [7:0] half_p;
  wire   [7:0] counter;
  assign test_so = flag;

  SDFFRQX1M div_clk_reg ( .D(n70), .SI(n96), .SE(n92), .CK(i_ref_clk), .RN(n1), 
        .Q(div_clk) );
  SDFFRQX1M flag_reg ( .D(n69), .SI(div_clk), .SE(n94), .CK(i_ref_clk), .RN(n1), .Q(flag) );
  SDFFRQX1M \counter_reg[7]  ( .D(n72), .SI(counter[6]), .SE(n93), .CK(
        i_ref_clk), .RN(n1), .Q(counter[7]) );
  SDFFRQX1M \counter_reg[6]  ( .D(n74), .SI(counter[5]), .SE(n92), .CK(
        i_ref_clk), .RN(n1), .Q(counter[6]) );
  SDFFRQX1M \counter_reg[5]  ( .D(n76), .SI(counter[4]), .SE(n94), .CK(
        i_ref_clk), .RN(n1), .Q(counter[5]) );
  SDFFRQX1M \counter_reg[4]  ( .D(n78), .SI(counter[3]), .SE(n93), .CK(
        i_ref_clk), .RN(n1), .Q(counter[4]) );
  SDFFRQX1M \counter_reg[3]  ( .D(n80), .SI(counter[2]), .SE(n92), .CK(
        i_ref_clk), .RN(n1), .Q(counter[3]) );
  SDFFRQX1M \counter_reg[2]  ( .D(n82), .SI(counter[1]), .SE(n94), .CK(
        i_ref_clk), .RN(n1), .Q(counter[2]) );
  SDFFRQX1M \counter_reg[1]  ( .D(n84), .SI(n100), .SE(n93), .CK(i_ref_clk), 
        .RN(n1), .Q(counter[1]) );
  SDFFRQX1M \counter_reg[0]  ( .D(n68), .SI(test_si), .SE(test_se), .CK(
        i_ref_clk), .RN(n1), .Q(counter[0]) );
  NOR4BX4M U3 ( .AN(n67), .B(i_div_ratio[2]), .C(i_div_ratio[3]), .D(
        i_div_ratio[1]), .Y(N0) );
  NOR3X12M U4 ( .A(n14), .B(N0), .C(n20), .Y(n6) );
  OAI21XLM U5 ( .A0(i_clk_en), .A1(n4), .B0(n5), .Y(n68) );
  AO22XLM U7 ( .A0(n14), .A1(n103), .B0(N23), .B1(n6), .Y(n72) );
  INVX2M U8 ( .A(flag), .Y(n8) );
  INVX4M U9 ( .A(n3), .Y(n1) );
  INVX2M U10 ( .A(i_rst_n), .Y(n3) );
  MX2XLM U11 ( .A(div_clk), .B(i_ref_clk), .S0(N0), .Y(o_div_clk) );
  AOI21X1M U12 ( .A0(N16), .A1(n6), .B0(n7), .Y(n5) );
  MXI2X1M U13 ( .A(n8), .B(n9), .S0(n10), .Y(n69) );
  AOI31X1M U14 ( .A0(n11), .A1(n12), .A2(n13), .B0(n14), .Y(n10) );
  NAND2BX1M U15 ( .AN(n13), .B(n8), .Y(n9) );
  NAND3X1M U16 ( .A(i_div_ratio[0]), .B(n12), .C(n15), .Y(n13) );
  MXI2X1M U17 ( .A(n16), .B(n17), .S0(n8), .Y(n15) );
  OR2X1M U18 ( .A(n18), .B(n19), .Y(n17) );
  CLKXOR2X2M U19 ( .A(div_clk), .B(n7), .Y(n70) );
  AND3X1M U20 ( .A(n20), .B(n12), .C(i_clk_en), .Y(n7) );
  CLKINVX1M U21 ( .A(N0), .Y(n12) );
  OAI2BB2X1M U22 ( .B0(i_clk_en), .B1(n21), .A0N(N22), .A1N(n6), .Y(n74) );
  OAI2BB2X1M U23 ( .B0(i_clk_en), .B1(n39), .A0N(N21), .A1N(n6), .Y(n76) );
  OAI2BB2X1M U24 ( .B0(i_clk_en), .B1(n42), .A0N(N20), .A1N(n6), .Y(n78) );
  OAI2BB2X1M U25 ( .B0(i_clk_en), .B1(n43), .A0N(N19), .A1N(n6), .Y(n80) );
  OAI2BB2X1M U26 ( .B0(i_clk_en), .B1(n44), .A0N(N18), .A1N(n6), .Y(n82) );
  OAI2BB2X1M U27 ( .B0(i_clk_en), .B1(n45), .A0N(N17), .A1N(n6), .Y(n84) );
  CLKNAND2X2M U28 ( .A(n46), .B(n11), .Y(n20) );
  CLKNAND2X2M U29 ( .A(n47), .B(n48), .Y(n11) );
  MXI2X1M U30 ( .A(n47), .B(n49), .S0(n8), .Y(n46) );
  NOR3X1M U31 ( .A(n48), .B(n19), .C(n18), .Y(n49) );
  NAND4X1M U42 ( .A(n50), .B(n51), .C(n52), .D(n53), .Y(n18) );
  XNOR2X1M U43 ( .A(n105), .B(half_p[0]), .Y(n53) );
  XNOR2X1M U44 ( .A(counter[1]), .B(half_p[1]), .Y(n52) );
  XNOR2X1M U45 ( .A(counter[2]), .B(half_p[2]), .Y(n51) );
  XNOR2X1M U46 ( .A(n96), .B(half_p[7]), .Y(n50) );
  NAND4X1M U47 ( .A(n54), .B(n55), .C(n56), .D(n57), .Y(n19) );
  XNOR2X1M U48 ( .A(counter[3]), .B(half_p[3]), .Y(n57) );
  XNOR2X1M U49 ( .A(counter[4]), .B(half_p[4]), .Y(n56) );
  XNOR2X1M U50 ( .A(counter[5]), .B(half_p[5]), .Y(n55) );
  XNOR2X1M U51 ( .A(counter[6]), .B(half_p[6]), .Y(n54) );
  CLKINVX1M U52 ( .A(i_div_ratio[0]), .Y(n48) );
  CLKINVX1M U53 ( .A(n16), .Y(n47) );
  CLKNAND2X2M U54 ( .A(n58), .B(n59), .Y(n16) );
  NOR4X1M U55 ( .A(n103), .B(n60), .C(n61), .D(n62), .Y(n59) );
  XNOR2X1M U56 ( .A(i_div_ratio[3]), .B(n44), .Y(n62) );
  CLKINVX1M U57 ( .A(counter[2]), .Y(n44) );
  XNOR2X1M U58 ( .A(i_div_ratio[2]), .B(n45), .Y(n61) );
  XNOR2X1M U59 ( .A(i_div_ratio[1]), .B(n4), .Y(n60) );
  CLKINVX1M U60 ( .A(n105), .Y(n4) );
  NOR4X1M U61 ( .A(n63), .B(n64), .C(n65), .D(n66), .Y(n58) );
  XNOR2X1M U62 ( .A(i_div_ratio[7]), .B(n21), .Y(n66) );
  CLKINVX1M U63 ( .A(counter[6]), .Y(n21) );
  XNOR2X1M U64 ( .A(i_div_ratio[6]), .B(n39), .Y(n65) );
  CLKINVX1M U65 ( .A(counter[5]), .Y(n39) );
  XNOR2X1M U66 ( .A(i_div_ratio[5]), .B(n42), .Y(n64) );
  CLKINVX1M U67 ( .A(counter[4]), .Y(n42) );
  XNOR2X1M U68 ( .A(i_div_ratio[4]), .B(n43), .Y(n63) );
  CLKINVX1M U69 ( .A(counter[3]), .Y(n43) );
  CLKINVX1M U70 ( .A(i_clk_en), .Y(n14) );
  CLKINVX1M U71 ( .A(counter[1]), .Y(n45) );
  NOR4X1M U72 ( .A(i_div_ratio[7]), .B(i_div_ratio[6]), .C(i_div_ratio[5]), 
        .D(i_div_ratio[4]), .Y(n67) );
  DLY1X1M U73 ( .A(test_se), .Y(n91) );
  DLY1X1M U74 ( .A(n91), .Y(n92) );
  DLY1X1M U75 ( .A(n91), .Y(n93) );
  DLY1X1M U76 ( .A(n91), .Y(n94) );
  INVXLM U77 ( .A(n102), .Y(n95) );
  INVXLM U78 ( .A(n95), .Y(n96) );
  INVXLM U79 ( .A(n95), .Y(n97) );
  INVXLM U80 ( .A(n106), .Y(n98) );
  INVXLM U81 ( .A(n98), .Y(n99) );
  INVXLM U82 ( .A(n98), .Y(n100) );
  INVXLM U83 ( .A(counter[7]), .Y(n101) );
  INVXLM U84 ( .A(n101), .Y(n102) );
  INVXLM U85 ( .A(n101), .Y(n103) );
  INVXLM U86 ( .A(counter[0]), .Y(n104) );
  INVXLM U87 ( .A(n104), .Y(n105) );
  INVXLM U88 ( .A(n104), .Y(n106) );
  CLK_DIV_DIV_WIDTH8_1_DW01_inc_0 add_56 ( .A({n97, counter[6:1], n99}), .SUM(
        {N23, N22, N21, N20, N19, N18, N17, N16}) );
  CLK_DIV_DIV_WIDTH8_1_DW01_inc_1 add_17 ( .A({1'b0, i_div_ratio[7:1]}), .SUM(
        half_p) );
endmodule


module DATA_SYNC_BUS_WIDTH8_test_1 ( CLK, RST, Unsync_bus, Bus_enable, 
        Sync_bus, Enable_pulse, test_si, test_so, test_se );
  input [7:0] Unsync_bus;
  output [7:0] Sync_bus;
  input CLK, RST, Bus_enable, test_si, test_se;
  output Enable_pulse, test_so;
  wire   enable_flop, n1, n3, n5, n7, n9, n11, n13, n15, n17, n22, n23, n24,
         n25, n28, n29, n30, n31, n32;
  wire   [1:0] enable_flops;
  assign test_so = enable_flops[1];

  SDFFRQX2M enable_flop_reg ( .D(enable_flops[1]), .SI(Sync_bus[7]), .SE(n28), 
        .CK(CLK), .RN(n23), .Q(enable_flop) );
  SDFFRQX2M \enable_flops_reg[1]  ( .D(enable_flops[0]), .SI(enable_flops[0]), 
        .SE(n32), .CK(CLK), .RN(n23), .Q(enable_flops[1]) );
  SDFFRQX2M \Sync_bus_reg[6]  ( .D(n15), .SI(Sync_bus[5]), .SE(n30), .CK(CLK), 
        .RN(n23), .Q(Sync_bus[6]) );
  SDFFRQX2M \Sync_bus_reg[7]  ( .D(n17), .SI(Sync_bus[6]), .SE(n32), .CK(CLK), 
        .RN(n23), .Q(Sync_bus[7]) );
  SDFFRQX2M \Sync_bus_reg[4]  ( .D(n11), .SI(Sync_bus[3]), .SE(n28), .CK(CLK), 
        .RN(n23), .Q(Sync_bus[4]) );
  SDFFRQX2M \Sync_bus_reg[5]  ( .D(n13), .SI(Sync_bus[4]), .SE(n31), .CK(CLK), 
        .RN(n23), .Q(Sync_bus[5]) );
  SDFFRQX2M \Sync_bus_reg[3]  ( .D(n9), .SI(Sync_bus[2]), .SE(n30), .CK(CLK), 
        .RN(n23), .Q(Sync_bus[3]) );
  SDFFRQX2M \Sync_bus_reg[0]  ( .D(n3), .SI(Enable_pulse), .SE(n32), .CK(CLK), 
        .RN(n23), .Q(Sync_bus[0]) );
  SDFFRQX2M \Sync_bus_reg[1]  ( .D(n5), .SI(Sync_bus[0]), .SE(n31), .CK(CLK), 
        .RN(n23), .Q(Sync_bus[1]) );
  SDFFRQX2M \Sync_bus_reg[2]  ( .D(n7), .SI(Sync_bus[1]), .SE(n31), .CK(CLK), 
        .RN(n23), .Q(Sync_bus[2]) );
  SDFFRQX2M Enable_pulse_reg ( .D(n25), .SI(test_si), .SE(n30), .CK(CLK), .RN(
        n23), .Q(Enable_pulse) );
  SDFFRQX2M \enable_flops_reg[0]  ( .D(Bus_enable), .SI(enable_flop), .SE(n28), 
        .CK(CLK), .RN(n23), .Q(enable_flops[0]) );
  INVX4M U3 ( .A(n22), .Y(n25) );
  INVX4M U4 ( .A(n24), .Y(n23) );
  INVX2M U5 ( .A(RST), .Y(n24) );
  BUFX4M U6 ( .A(n1), .Y(n22) );
  NAND2BX2M U7 ( .AN(enable_flop), .B(enable_flops[1]), .Y(n1) );
  AO22X1M U8 ( .A0(Unsync_bus[2]), .A1(n25), .B0(Sync_bus[2]), .B1(n22), .Y(n7) );
  AO22X1M U9 ( .A0(Unsync_bus[6]), .A1(n25), .B0(Sync_bus[6]), .B1(n22), .Y(
        n15) );
  AO22X1M U10 ( .A0(Unsync_bus[1]), .A1(n25), .B0(Sync_bus[1]), .B1(n22), .Y(
        n5) );
  AO22X1M U11 ( .A0(Unsync_bus[5]), .A1(n25), .B0(Sync_bus[5]), .B1(n22), .Y(
        n13) );
  AO22X1M U12 ( .A0(Unsync_bus[0]), .A1(n25), .B0(Sync_bus[0]), .B1(n22), .Y(
        n3) );
  AO22X1M U25 ( .A0(Unsync_bus[3]), .A1(n25), .B0(Sync_bus[3]), .B1(n22), .Y(
        n9) );
  AO22X1M U26 ( .A0(Unsync_bus[4]), .A1(n25), .B0(Sync_bus[4]), .B1(n22), .Y(
        n11) );
  AO22X1M U27 ( .A0(Unsync_bus[7]), .A1(n25), .B0(Sync_bus[7]), .B1(n22), .Y(
        n17) );
  DLY1X1M U28 ( .A(n29), .Y(n28) );
  DLY1X1M U29 ( .A(test_se), .Y(n29) );
  DLY1X1M U30 ( .A(n29), .Y(n30) );
  DLY1X1M U31 ( .A(n29), .Y(n31) );
  DLY1X1M U32 ( .A(n29), .Y(n32) );
endmodule


module FIFO_MEM_test_1 ( w_clk, w_rst, w_clk_en, wr_data, w_addr, r_addr, 
        rd_data, test_si2, test_si1, test_so2, test_so1, test_se );
  input [7:0] wr_data;
  input [2:0] w_addr;
  input [2:0] r_addr;
  output [7:0] rd_data;
  input w_clk, w_rst, w_clk_en, test_si2, test_si1, test_se;
  output test_so2, test_so1;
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
         \memory[0][0] , n75, n76, n77, n78, n79, n80, n81, n82, n83, n84, n85,
         n86, n87, n88, n89, n90, n91, n92, n93, n94, n95, n96, n97, n98, n99,
         n100, n101, n102, n103, n104, n105, n106, n107, n108, n109, n110,
         n111, n112, n113, n114, n115, n116, n117, n118, n119, n120, n121,
         n122, n123, n124, n125, n126, n127, n128, n129, n130, n131, n132,
         n133, n134, n135, n136, n137, n138, n139, n140, n141, n142, n143,
         n144, n145, n146, n147, n148, n65, n66, n67, n68, n69, n70, n71, n72,
         n73, n74, n149, n150, n151, n152, n153, n154, n155, n156, n157, n158,
         n159, n160, n161, n162, n163, n164, n165, n166, n167, n168, n169,
         n170, n171, n172, n173, n174, n175, n176, n177, n178, n179, n180,
         n181, n182, n183, n184, n185, n186, n187, n188, n189, n190, n191,
         n192, n193, n194, n195, n196, n197, n198, n199, n200, n201, n202,
         n203, n204, n205, n206, n207, n208, n209, n213, n214, n215, n216,
         n217, n218, n219, n220, n221, n222, n223, n224, n225, n226, n227,
         n228, n229, n230, n231, n232, n233, n234, n235, n236, n237, n238,
         n239, n240, n241, n242, n243, n244, n245, n246, n247;
  assign N10 = r_addr[0];
  assign N11 = r_addr[1];
  assign N12 = r_addr[2];
  assign test_so2 = \memory[7][7] ;
  assign test_so1 = \memory[2][6] ;

  SDFFRQX2M \memory_reg[4][1]  ( .D(n118), .SI(\memory[4][0] ), .SE(n240), 
        .CK(w_clk), .RN(n196), .Q(\memory[4][1] ) );
  SDFFRQX2M \memory_reg[4][0]  ( .D(n117), .SI(\memory[3][7] ), .SE(n240), 
        .CK(w_clk), .RN(n196), .Q(\memory[4][0] ) );
  SDFFRQX2M \memory_reg[1][7]  ( .D(n100), .SI(\memory[1][6] ), .SE(n240), 
        .CK(w_clk), .RN(n195), .Q(\memory[1][7] ) );
  SDFFRQX2M \memory_reg[1][6]  ( .D(n99), .SI(\memory[1][5] ), .SE(n246), .CK(
        w_clk), .RN(n197), .Q(\memory[1][6] ) );
  SDFFRQX2M \memory_reg[1][5]  ( .D(n98), .SI(\memory[1][4] ), .SE(n246), .CK(
        w_clk), .RN(n196), .Q(\memory[1][5] ) );
  SDFFRQX2M \memory_reg[1][4]  ( .D(n97), .SI(\memory[1][3] ), .SE(n241), .CK(
        w_clk), .RN(n194), .Q(\memory[1][4] ) );
  SDFFRQX2M \memory_reg[1][3]  ( .D(n96), .SI(\memory[1][2] ), .SE(test_se), 
        .CK(w_clk), .RN(n195), .Q(\memory[1][3] ) );
  SDFFRQX2M \memory_reg[1][2]  ( .D(n95), .SI(\memory[1][1] ), .SE(n222), .CK(
        w_clk), .RN(n197), .Q(\memory[1][2] ) );
  SDFFRQX2M \memory_reg[1][1]  ( .D(n94), .SI(\memory[1][0] ), .SE(n243), .CK(
        w_clk), .RN(n196), .Q(\memory[1][1] ) );
  SDFFRQX2M \memory_reg[1][0]  ( .D(n93), .SI(\memory[0][7] ), .SE(n239), .CK(
        w_clk), .RN(n194), .Q(\memory[1][0] ) );
  SDFFRQX2M \memory_reg[0][7]  ( .D(n92), .SI(\memory[0][6] ), .SE(n239), .CK(
        w_clk), .RN(n195), .Q(\memory[0][7] ) );
  SDFFRQX2M \memory_reg[0][6]  ( .D(n91), .SI(\memory[0][5] ), .SE(n239), .CK(
        w_clk), .RN(n197), .Q(\memory[0][6] ) );
  SDFFRQX2M \memory_reg[0][5]  ( .D(n90), .SI(\memory[0][4] ), .SE(n244), .CK(
        w_clk), .RN(n196), .Q(\memory[0][5] ) );
  SDFFRQX2M \memory_reg[0][4]  ( .D(n89), .SI(\memory[0][3] ), .SE(n244), .CK(
        w_clk), .RN(n198), .Q(\memory[0][4] ) );
  SDFFRQX2M \memory_reg[0][3]  ( .D(n88), .SI(\memory[0][2] ), .SE(n216), .CK(
        w_clk), .RN(w_rst), .Q(\memory[0][3] ) );
  SDFFRQX2M \memory_reg[0][2]  ( .D(n87), .SI(\memory[0][1] ), .SE(n217), .CK(
        w_clk), .RN(n198), .Q(\memory[0][2] ) );
  SDFFRQX2M \memory_reg[0][1]  ( .D(n86), .SI(\memory[0][0] ), .SE(n219), .CK(
        w_clk), .RN(w_rst), .Q(\memory[0][1] ) );
  SDFFRQX2M \memory_reg[0][0]  ( .D(n85), .SI(test_si1), .SE(n227), .CK(w_clk), 
        .RN(n198), .Q(\memory[0][0] ) );
  SDFFRQX2M \memory_reg[5][7]  ( .D(n132), .SI(\memory[5][6] ), .SE(n238), 
        .CK(w_clk), .RN(n195), .Q(\memory[5][7] ) );
  SDFFRQX2M \memory_reg[5][6]  ( .D(n131), .SI(\memory[5][5] ), .SE(n238), 
        .CK(w_clk), .RN(n195), .Q(\memory[5][6] ) );
  SDFFRQX2M \memory_reg[5][5]  ( .D(n130), .SI(\memory[5][4] ), .SE(n238), 
        .CK(w_clk), .RN(n195), .Q(\memory[5][5] ) );
  SDFFRQX2M \memory_reg[5][4]  ( .D(n129), .SI(\memory[5][3] ), .SE(n242), 
        .CK(w_clk), .RN(n195), .Q(\memory[5][4] ) );
  SDFFRQX2M \memory_reg[5][3]  ( .D(n128), .SI(\memory[5][2] ), .SE(n242), 
        .CK(w_clk), .RN(n195), .Q(\memory[5][3] ) );
  SDFFRQX2M \memory_reg[5][2]  ( .D(n127), .SI(\memory[5][1] ), .SE(n220), 
        .CK(w_clk), .RN(n195), .Q(\memory[5][2] ) );
  SDFFRQX2M \memory_reg[5][1]  ( .D(n126), .SI(\memory[5][0] ), .SE(n215), 
        .CK(w_clk), .RN(n195), .Q(\memory[5][1] ) );
  SDFFRQX2M \memory_reg[5][0]  ( .D(n125), .SI(\memory[4][7] ), .SE(n243), 
        .CK(w_clk), .RN(n195), .Q(\memory[5][0] ) );
  SDFFRQX2M \memory_reg[4][7]  ( .D(n124), .SI(\memory[4][6] ), .SE(n245), 
        .CK(w_clk), .RN(n196), .Q(\memory[4][7] ) );
  SDFFRQX2M \memory_reg[4][6]  ( .D(n123), .SI(\memory[4][5] ), .SE(n243), 
        .CK(w_clk), .RN(n196), .Q(\memory[4][6] ) );
  SDFFRQX2M \memory_reg[4][5]  ( .D(n122), .SI(\memory[4][4] ), .SE(n216), 
        .CK(w_clk), .RN(n196), .Q(\memory[4][5] ) );
  SDFFRQX2M \memory_reg[4][4]  ( .D(n121), .SI(\memory[4][3] ), .SE(n217), 
        .CK(w_clk), .RN(n196), .Q(\memory[4][4] ) );
  SDFFRQX2M \memory_reg[4][3]  ( .D(n120), .SI(\memory[4][2] ), .SE(n214), 
        .CK(w_clk), .RN(n196), .Q(\memory[4][3] ) );
  SDFFRQX2M \memory_reg[4][2]  ( .D(n119), .SI(\memory[4][1] ), .SE(n230), 
        .CK(w_clk), .RN(n196), .Q(\memory[4][2] ) );
  SDFFRQX2M \memory_reg[7][7]  ( .D(n148), .SI(\memory[7][6] ), .SE(n223), 
        .CK(w_clk), .RN(n194), .Q(\memory[7][7] ) );
  SDFFRQX2M \memory_reg[7][6]  ( .D(n147), .SI(\memory[7][5] ), .SE(n235), 
        .CK(w_clk), .RN(n194), .Q(\memory[7][6] ) );
  SDFFRQX2M \memory_reg[7][5]  ( .D(n146), .SI(\memory[7][4] ), .SE(n223), 
        .CK(w_clk), .RN(n194), .Q(\memory[7][5] ) );
  SDFFRQX2M \memory_reg[7][4]  ( .D(n145), .SI(\memory[7][3] ), .SE(n224), 
        .CK(w_clk), .RN(n194), .Q(\memory[7][4] ) );
  SDFFRQX2M \memory_reg[7][3]  ( .D(n144), .SI(\memory[7][2] ), .SE(n217), 
        .CK(w_clk), .RN(n194), .Q(\memory[7][3] ) );
  SDFFRQX2M \memory_reg[7][2]  ( .D(n143), .SI(\memory[7][1] ), .SE(n234), 
        .CK(w_clk), .RN(n194), .Q(\memory[7][2] ) );
  SDFFRQX2M \memory_reg[7][1]  ( .D(n142), .SI(\memory[7][0] ), .SE(n232), 
        .CK(w_clk), .RN(n194), .Q(\memory[7][1] ) );
  SDFFRQX2M \memory_reg[7][0]  ( .D(n141), .SI(\memory[6][7] ), .SE(n231), 
        .CK(w_clk), .RN(n194), .Q(\memory[7][0] ) );
  SDFFRQX2M \memory_reg[6][7]  ( .D(n140), .SI(\memory[6][6] ), .SE(n232), 
        .CK(w_clk), .RN(n194), .Q(\memory[6][7] ) );
  SDFFRQX2M \memory_reg[6][6]  ( .D(n139), .SI(\memory[6][5] ), .SE(n223), 
        .CK(w_clk), .RN(n194), .Q(\memory[6][6] ) );
  SDFFRQX2M \memory_reg[6][5]  ( .D(n138), .SI(\memory[6][4] ), .SE(n233), 
        .CK(w_clk), .RN(n194), .Q(\memory[6][5] ) );
  SDFFRQX2M \memory_reg[6][4]  ( .D(n137), .SI(\memory[6][3] ), .SE(n218), 
        .CK(w_clk), .RN(n194), .Q(\memory[6][4] ) );
  SDFFRQX2M \memory_reg[6][3]  ( .D(n136), .SI(\memory[6][2] ), .SE(n224), 
        .CK(w_clk), .RN(n195), .Q(\memory[6][3] ) );
  SDFFRQX2M \memory_reg[6][2]  ( .D(n135), .SI(\memory[6][1] ), .SE(n233), 
        .CK(w_clk), .RN(n195), .Q(\memory[6][2] ) );
  SDFFRQX2M \memory_reg[6][1]  ( .D(n134), .SI(\memory[6][0] ), .SE(n224), 
        .CK(w_clk), .RN(n195), .Q(\memory[6][1] ) );
  SDFFRQX2M \memory_reg[6][0]  ( .D(n133), .SI(\memory[5][7] ), .SE(n218), 
        .CK(w_clk), .RN(n195), .Q(\memory[6][0] ) );
  SDFFRQX2M \memory_reg[3][7]  ( .D(n116), .SI(\memory[3][6] ), .SE(n234), 
        .CK(w_clk), .RN(n196), .Q(\memory[3][7] ) );
  SDFFRQX2M \memory_reg[3][6]  ( .D(n115), .SI(\memory[3][5] ), .SE(n231), 
        .CK(w_clk), .RN(n196), .Q(\memory[3][6] ) );
  SDFFRQX2M \memory_reg[3][5]  ( .D(n114), .SI(\memory[3][4] ), .SE(n231), 
        .CK(w_clk), .RN(n196), .Q(\memory[3][5] ) );
  SDFFRQX2M \memory_reg[3][4]  ( .D(n113), .SI(\memory[3][3] ), .SE(n233), 
        .CK(w_clk), .RN(n196), .Q(\memory[3][4] ) );
  SDFFRQX2M \memory_reg[3][3]  ( .D(n112), .SI(\memory[3][2] ), .SE(n216), 
        .CK(w_clk), .RN(n197), .Q(\memory[3][3] ) );
  SDFFRQX2M \memory_reg[3][2]  ( .D(n111), .SI(\memory[3][1] ), .SE(n225), 
        .CK(w_clk), .RN(n197), .Q(\memory[3][2] ) );
  SDFFRQX2M \memory_reg[3][1]  ( .D(n110), .SI(\memory[3][0] ), .SE(n226), 
        .CK(w_clk), .RN(n197), .Q(\memory[3][1] ) );
  SDFFRQX2M \memory_reg[3][0]  ( .D(n109), .SI(\memory[2][7] ), .SE(n227), 
        .CK(w_clk), .RN(n197), .Q(\memory[3][0] ) );
  SDFFRQX2M \memory_reg[2][7]  ( .D(n108), .SI(test_si2), .SE(n225), .CK(w_clk), .RN(n197), .Q(\memory[2][7] ) );
  SDFFRQX2M \memory_reg[2][6]  ( .D(n107), .SI(\memory[2][5] ), .SE(n226), 
        .CK(w_clk), .RN(n197), .Q(\memory[2][6] ) );
  SDFFRQX2M \memory_reg[2][5]  ( .D(n106), .SI(\memory[2][4] ), .SE(n228), 
        .CK(w_clk), .RN(n197), .Q(\memory[2][5] ) );
  SDFFRQX2M \memory_reg[2][4]  ( .D(n105), .SI(\memory[2][3] ), .SE(n229), 
        .CK(w_clk), .RN(n197), .Q(\memory[2][4] ) );
  SDFFRQX2M \memory_reg[2][3]  ( .D(n104), .SI(\memory[2][2] ), .SE(n230), 
        .CK(w_clk), .RN(n197), .Q(\memory[2][3] ) );
  SDFFRQX2M \memory_reg[2][2]  ( .D(n103), .SI(\memory[2][1] ), .SE(n228), 
        .CK(w_clk), .RN(n197), .Q(\memory[2][2] ) );
  SDFFRQX2M \memory_reg[2][1]  ( .D(n102), .SI(\memory[2][0] ), .SE(n229), 
        .CK(w_clk), .RN(n197), .Q(\memory[2][1] ) );
  SDFFRQX2M \memory_reg[2][0]  ( .D(n101), .SI(\memory[1][7] ), .SE(n232), 
        .CK(w_clk), .RN(n197), .Q(\memory[2][0] ) );
  OAI22X2M U66 ( .A0(n177), .A1(n68), .B0(n178), .B1(n67), .Y(rd_data[0]) );
  AOI221X1M U67 ( .A0(\memory[4][0] ), .A1(n180), .B0(\memory[6][0] ), .B1(
        n181), .C0(n66), .Y(n67) );
  AOI221X1M U68 ( .A0(\memory[5][0] ), .A1(n180), .B0(\memory[7][0] ), .B1(
        n181), .C0(n65), .Y(n68) );
  OAI22X2M U69 ( .A0(n177), .A1(n72), .B0(n178), .B1(n71), .Y(rd_data[1]) );
  AOI221X1M U70 ( .A0(\memory[4][1] ), .A1(n180), .B0(\memory[6][1] ), .B1(
        n181), .C0(n70), .Y(n71) );
  AOI221X1M U71 ( .A0(\memory[5][1] ), .A1(n180), .B0(\memory[7][1] ), .B1(
        n181), .C0(n69), .Y(n72) );
  OAI22X2M U72 ( .A0(n177), .A1(n154), .B0(n178), .B1(n153), .Y(rd_data[3]) );
  AOI221X1M U73 ( .A0(\memory[4][3] ), .A1(n180), .B0(\memory[6][3] ), .B1(
        n181), .C0(n152), .Y(n153) );
  AOI221X1M U74 ( .A0(\memory[5][3] ), .A1(n180), .B0(\memory[7][3] ), .B1(
        n181), .C0(n151), .Y(n154) );
  OAI22X2M U75 ( .A0(n177), .A1(n150), .B0(n178), .B1(n149), .Y(rd_data[2]) );
  AOI221X1M U76 ( .A0(\memory[4][2] ), .A1(n180), .B0(\memory[6][2] ), .B1(
        n181), .C0(n74), .Y(n149) );
  AOI221X1M U77 ( .A0(\memory[5][2] ), .A1(n180), .B0(\memory[7][2] ), .B1(
        n181), .C0(n73), .Y(n150) );
  OAI22X2M U78 ( .A0(n177), .A1(n158), .B0(n178), .B1(n157), .Y(rd_data[4]) );
  AOI221X1M U79 ( .A0(\memory[4][4] ), .A1(n179), .B0(\memory[6][4] ), .B1(
        n181), .C0(n156), .Y(n157) );
  AOI221X1M U80 ( .A0(\memory[5][4] ), .A1(n179), .B0(\memory[7][4] ), .B1(
        n181), .C0(n155), .Y(n158) );
  OAI22X2M U81 ( .A0(n177), .A1(n162), .B0(n178), .B1(n161), .Y(rd_data[5]) );
  AOI221X1M U82 ( .A0(\memory[4][5] ), .A1(n179), .B0(\memory[6][5] ), .B1(
        n181), .C0(n160), .Y(n161) );
  AOI221X1M U83 ( .A0(\memory[5][5] ), .A1(n179), .B0(\memory[7][5] ), .B1(
        n181), .C0(n159), .Y(n162) );
  OAI22X2M U84 ( .A0(n177), .A1(n166), .B0(n178), .B1(n165), .Y(rd_data[6]) );
  AOI221X1M U85 ( .A0(\memory[4][6] ), .A1(n179), .B0(\memory[6][6] ), .B1(
        n181), .C0(n164), .Y(n165) );
  AOI221X1M U86 ( .A0(\memory[5][6] ), .A1(n179), .B0(\memory[7][6] ), .B1(
        n181), .C0(n163), .Y(n166) );
  OAI22X2M U87 ( .A0(n174), .A1(n177), .B0(n178), .B1(n173), .Y(rd_data[7]) );
  AOI221X1M U88 ( .A0(\memory[4][7] ), .A1(n179), .B0(\memory[6][7] ), .B1(
        n181), .C0(n170), .Y(n173) );
  AOI221X1M U89 ( .A0(\memory[5][7] ), .A1(n179), .B0(\memory[7][7] ), .B1(
        n181), .C0(n167), .Y(n174) );
  CLKINVX4M U90 ( .A(n178), .Y(n177) );
  CLKBUFX6M U91 ( .A(n83), .Y(n187) );
  CLKBUFX6M U92 ( .A(n84), .Y(n186) );
  CLKBUFX6M U93 ( .A(n198), .Y(n197) );
  CLKBUFX6M U94 ( .A(w_rst), .Y(n196) );
  CLKBUFX6M U95 ( .A(n198), .Y(n195) );
  CLKBUFX6M U96 ( .A(n198), .Y(n194) );
  BUFX4M U97 ( .A(n80), .Y(n189) );
  BUFX4M U98 ( .A(n75), .Y(n193) );
  INVX2M U99 ( .A(n199), .Y(n198) );
  INVX2M U100 ( .A(w_rst), .Y(n199) );
  CLKBUFX6M U101 ( .A(n171), .Y(n181) );
  NOR2X2M U102 ( .A(n175), .B(n176), .Y(n171) );
  BUFX4M U103 ( .A(n169), .Y(n182) );
  BUFX4M U104 ( .A(n169), .Y(n183) );
  BUFX4M U105 ( .A(n172), .Y(n179) );
  BUFX4M U106 ( .A(n168), .Y(n184) );
  BUFX4M U107 ( .A(n168), .Y(n185) );
  BUFX4M U108 ( .A(n172), .Y(n180) );
  INVX4M U109 ( .A(wr_data[0]), .Y(n202) );
  INVX4M U110 ( .A(wr_data[1]), .Y(n203) );
  INVX4M U111 ( .A(wr_data[2]), .Y(n204) );
  INVX4M U112 ( .A(wr_data[3]), .Y(n205) );
  INVX4M U113 ( .A(wr_data[4]), .Y(n206) );
  INVX4M U114 ( .A(wr_data[5]), .Y(n207) );
  INVX4M U115 ( .A(wr_data[6]), .Y(n208) );
  INVX4M U116 ( .A(wr_data[7]), .Y(n209) );
  NAND3X2M U117 ( .A(n200), .B(n201), .C(n76), .Y(n75) );
  NAND3X2M U118 ( .A(n200), .B(n201), .C(n81), .Y(n80) );
  BUFX4M U119 ( .A(n77), .Y(n192) );
  BUFX4M U120 ( .A(n78), .Y(n191) );
  BUFX4M U121 ( .A(n79), .Y(n190) );
  NOR2X2M U122 ( .A(N11), .B(N12), .Y(n168) );
  NOR2X2M U123 ( .A(n176), .B(N12), .Y(n169) );
  NOR2X2M U124 ( .A(n175), .B(N11), .Y(n172) );
  INVX2M U125 ( .A(N12), .Y(n175) );
  INVX2M U126 ( .A(N11), .Y(n176) );
  BUFX4M U127 ( .A(N10), .Y(n178) );
  NOR2BX4M U128 ( .AN(w_clk_en), .B(w_addr[2]), .Y(n76) );
  CLKBUFX6M U129 ( .A(n82), .Y(n188) );
  NAND3X2M U130 ( .A(w_addr[0]), .B(n201), .C(n81), .Y(n82) );
  OAI2BB2X1M U131 ( .B0(n202), .B1(n192), .A0N(\memory[1][0] ), .A1N(n192), 
        .Y(n93) );
  OAI2BB2X1M U132 ( .B0(n203), .B1(n192), .A0N(\memory[1][1] ), .A1N(n192), 
        .Y(n94) );
  OAI2BB2X1M U133 ( .B0(n204), .B1(n192), .A0N(\memory[1][2] ), .A1N(n192), 
        .Y(n95) );
  OAI2BB2X1M U134 ( .B0(n205), .B1(n192), .A0N(\memory[1][3] ), .A1N(n192), 
        .Y(n96) );
  OAI2BB2X1M U135 ( .B0(n206), .B1(n192), .A0N(\memory[1][4] ), .A1N(n192), 
        .Y(n97) );
  OAI2BB2X1M U136 ( .B0(n207), .B1(n77), .A0N(\memory[1][5] ), .A1N(n192), .Y(
        n98) );
  OAI2BB2X1M U137 ( .B0(n208), .B1(n77), .A0N(\memory[1][6] ), .A1N(n192), .Y(
        n99) );
  OAI2BB2X1M U138 ( .B0(n209), .B1(n77), .A0N(\memory[1][7] ), .A1N(n192), .Y(
        n100) );
  OAI2BB2X1M U139 ( .B0(n202), .B1(n191), .A0N(\memory[2][0] ), .A1N(n191), 
        .Y(n101) );
  OAI2BB2X1M U140 ( .B0(n203), .B1(n191), .A0N(\memory[2][1] ), .A1N(n191), 
        .Y(n102) );
  OAI2BB2X1M U141 ( .B0(n204), .B1(n191), .A0N(\memory[2][2] ), .A1N(n191), 
        .Y(n103) );
  OAI2BB2X1M U142 ( .B0(n205), .B1(n191), .A0N(\memory[2][3] ), .A1N(n191), 
        .Y(n104) );
  OAI2BB2X1M U143 ( .B0(n206), .B1(n191), .A0N(\memory[2][4] ), .A1N(n191), 
        .Y(n105) );
  OAI2BB2X1M U144 ( .B0(n207), .B1(n78), .A0N(\memory[2][5] ), .A1N(n191), .Y(
        n106) );
  OAI2BB2X1M U145 ( .B0(n208), .B1(n78), .A0N(n247), .A1N(n191), .Y(n107) );
  OAI2BB2X1M U146 ( .B0(n209), .B1(n78), .A0N(\memory[2][7] ), .A1N(n191), .Y(
        n108) );
  OAI2BB2X1M U147 ( .B0(n202), .B1(n190), .A0N(\memory[3][0] ), .A1N(n190), 
        .Y(n109) );
  OAI2BB2X1M U148 ( .B0(n203), .B1(n190), .A0N(\memory[3][1] ), .A1N(n190), 
        .Y(n110) );
  OAI2BB2X1M U149 ( .B0(n204), .B1(n190), .A0N(\memory[3][2] ), .A1N(n190), 
        .Y(n111) );
  OAI2BB2X1M U150 ( .B0(n205), .B1(n190), .A0N(\memory[3][3] ), .A1N(n190), 
        .Y(n112) );
  OAI2BB2X1M U151 ( .B0(n206), .B1(n190), .A0N(\memory[3][4] ), .A1N(n190), 
        .Y(n113) );
  OAI2BB2X1M U152 ( .B0(n207), .B1(n79), .A0N(\memory[3][5] ), .A1N(n190), .Y(
        n114) );
  OAI2BB2X1M U153 ( .B0(n208), .B1(n79), .A0N(\memory[3][6] ), .A1N(n190), .Y(
        n115) );
  OAI2BB2X1M U154 ( .B0(n209), .B1(n79), .A0N(\memory[3][7] ), .A1N(n190), .Y(
        n116) );
  OAI2BB2X1M U155 ( .B0(n202), .B1(n189), .A0N(\memory[4][0] ), .A1N(n189), 
        .Y(n117) );
  OAI2BB2X1M U156 ( .B0(n203), .B1(n189), .A0N(\memory[4][1] ), .A1N(n189), 
        .Y(n118) );
  OAI2BB2X1M U157 ( .B0(n204), .B1(n189), .A0N(\memory[4][2] ), .A1N(n189), 
        .Y(n119) );
  OAI2BB2X1M U158 ( .B0(n205), .B1(n189), .A0N(\memory[4][3] ), .A1N(n189), 
        .Y(n120) );
  OAI2BB2X1M U159 ( .B0(n206), .B1(n189), .A0N(\memory[4][4] ), .A1N(n189), 
        .Y(n121) );
  OAI2BB2X1M U160 ( .B0(n207), .B1(n80), .A0N(\memory[4][5] ), .A1N(n189), .Y(
        n122) );
  OAI2BB2X1M U161 ( .B0(n208), .B1(n80), .A0N(\memory[4][6] ), .A1N(n189), .Y(
        n123) );
  OAI2BB2X1M U162 ( .B0(n209), .B1(n80), .A0N(\memory[4][7] ), .A1N(n189), .Y(
        n124) );
  OAI2BB2X1M U163 ( .B0(n202), .B1(n188), .A0N(\memory[5][0] ), .A1N(n188), 
        .Y(n125) );
  OAI2BB2X1M U164 ( .B0(n203), .B1(n188), .A0N(\memory[5][1] ), .A1N(n188), 
        .Y(n126) );
  OAI2BB2X1M U165 ( .B0(n204), .B1(n188), .A0N(\memory[5][2] ), .A1N(n188), 
        .Y(n127) );
  OAI2BB2X1M U166 ( .B0(n205), .B1(n188), .A0N(\memory[5][3] ), .A1N(n188), 
        .Y(n128) );
  OAI2BB2X1M U167 ( .B0(n206), .B1(n188), .A0N(\memory[5][4] ), .A1N(n188), 
        .Y(n129) );
  OAI2BB2X1M U168 ( .B0(n207), .B1(n188), .A0N(\memory[5][5] ), .A1N(n188), 
        .Y(n130) );
  OAI2BB2X1M U169 ( .B0(n208), .B1(n188), .A0N(\memory[5][6] ), .A1N(n188), 
        .Y(n131) );
  OAI2BB2X1M U170 ( .B0(n209), .B1(n188), .A0N(\memory[5][7] ), .A1N(n188), 
        .Y(n132) );
  OAI2BB2X1M U171 ( .B0(n202), .B1(n187), .A0N(\memory[6][0] ), .A1N(n187), 
        .Y(n133) );
  OAI2BB2X1M U172 ( .B0(n203), .B1(n187), .A0N(\memory[6][1] ), .A1N(n187), 
        .Y(n134) );
  OAI2BB2X1M U173 ( .B0(n204), .B1(n187), .A0N(\memory[6][2] ), .A1N(n187), 
        .Y(n135) );
  OAI2BB2X1M U174 ( .B0(n205), .B1(n187), .A0N(\memory[6][3] ), .A1N(n187), 
        .Y(n136) );
  OAI2BB2X1M U175 ( .B0(n206), .B1(n187), .A0N(\memory[6][4] ), .A1N(n187), 
        .Y(n137) );
  OAI2BB2X1M U176 ( .B0(n207), .B1(n187), .A0N(\memory[6][5] ), .A1N(n187), 
        .Y(n138) );
  OAI2BB2X1M U177 ( .B0(n208), .B1(n187), .A0N(\memory[6][6] ), .A1N(n187), 
        .Y(n139) );
  OAI2BB2X1M U178 ( .B0(n209), .B1(n187), .A0N(\memory[6][7] ), .A1N(n187), 
        .Y(n140) );
  OAI2BB2X1M U179 ( .B0(n202), .B1(n186), .A0N(\memory[7][0] ), .A1N(n186), 
        .Y(n141) );
  OAI2BB2X1M U180 ( .B0(n203), .B1(n186), .A0N(\memory[7][1] ), .A1N(n186), 
        .Y(n142) );
  OAI2BB2X1M U181 ( .B0(n204), .B1(n186), .A0N(\memory[7][2] ), .A1N(n186), 
        .Y(n143) );
  OAI2BB2X1M U182 ( .B0(n205), .B1(n186), .A0N(\memory[7][3] ), .A1N(n186), 
        .Y(n144) );
  OAI2BB2X1M U183 ( .B0(n206), .B1(n186), .A0N(\memory[7][4] ), .A1N(n186), 
        .Y(n145) );
  OAI2BB2X1M U184 ( .B0(n207), .B1(n186), .A0N(\memory[7][5] ), .A1N(n186), 
        .Y(n146) );
  OAI2BB2X1M U185 ( .B0(n208), .B1(n186), .A0N(\memory[7][6] ), .A1N(n186), 
        .Y(n147) );
  OAI2BB2X1M U186 ( .B0(n209), .B1(n186), .A0N(\memory[7][7] ), .A1N(n186), 
        .Y(n148) );
  OAI2BB2X1M U187 ( .B0(n193), .B1(n202), .A0N(\memory[0][0] ), .A1N(n193), 
        .Y(n85) );
  OAI2BB2X1M U188 ( .B0(n193), .B1(n203), .A0N(\memory[0][1] ), .A1N(n193), 
        .Y(n86) );
  OAI2BB2X1M U189 ( .B0(n193), .B1(n204), .A0N(\memory[0][2] ), .A1N(n193), 
        .Y(n87) );
  OAI2BB2X1M U190 ( .B0(n193), .B1(n205), .A0N(\memory[0][3] ), .A1N(n193), 
        .Y(n88) );
  OAI2BB2X1M U191 ( .B0(n193), .B1(n206), .A0N(\memory[0][4] ), .A1N(n193), 
        .Y(n89) );
  OAI2BB2X1M U192 ( .B0(n75), .B1(n207), .A0N(\memory[0][5] ), .A1N(n193), .Y(
        n90) );
  OAI2BB2X1M U193 ( .B0(n75), .B1(n208), .A0N(\memory[0][6] ), .A1N(n193), .Y(
        n91) );
  OAI2BB2X1M U194 ( .B0(n75), .B1(n209), .A0N(\memory[0][7] ), .A1N(n193), .Y(
        n92) );
  NAND3X2M U195 ( .A(w_addr[0]), .B(n76), .C(w_addr[1]), .Y(n79) );
  NAND3X2M U196 ( .A(n76), .B(n201), .C(w_addr[0]), .Y(n77) );
  NAND3X2M U197 ( .A(n76), .B(n200), .C(w_addr[1]), .Y(n78) );
  AND2X2M U198 ( .A(w_addr[2]), .B(w_clk_en), .Y(n81) );
  NAND3X2M U199 ( .A(w_addr[1]), .B(n200), .C(n81), .Y(n83) );
  NAND3X2M U200 ( .A(w_addr[1]), .B(w_addr[0]), .C(n81), .Y(n84) );
  INVX2M U201 ( .A(w_addr[1]), .Y(n201) );
  INVX2M U202 ( .A(w_addr[0]), .Y(n200) );
  AO22X1M U203 ( .A0(\memory[3][0] ), .A1(n183), .B0(\memory[1][0] ), .B1(n185), .Y(n65) );
  AO22X1M U204 ( .A0(\memory[2][0] ), .A1(n183), .B0(\memory[0][0] ), .B1(n185), .Y(n66) );
  AO22X1M U205 ( .A0(\memory[3][1] ), .A1(n183), .B0(\memory[1][1] ), .B1(n185), .Y(n69) );
  AO22X1M U206 ( .A0(\memory[2][1] ), .A1(n183), .B0(\memory[0][1] ), .B1(n185), .Y(n70) );
  AO22X1M U207 ( .A0(\memory[3][2] ), .A1(n183), .B0(\memory[1][2] ), .B1(n185), .Y(n73) );
  AO22X1M U208 ( .A0(\memory[2][2] ), .A1(n183), .B0(\memory[0][2] ), .B1(n185), .Y(n74) );
  AO22X1M U209 ( .A0(\memory[3][3] ), .A1(n183), .B0(\memory[1][3] ), .B1(n185), .Y(n151) );
  AO22X1M U210 ( .A0(\memory[2][3] ), .A1(n183), .B0(\memory[0][3] ), .B1(n185), .Y(n152) );
  AO22X1M U211 ( .A0(\memory[3][4] ), .A1(n182), .B0(\memory[1][4] ), .B1(n184), .Y(n155) );
  AO22X1M U212 ( .A0(\memory[2][4] ), .A1(n182), .B0(\memory[0][4] ), .B1(n184), .Y(n156) );
  AO22X1M U213 ( .A0(\memory[3][5] ), .A1(n182), .B0(\memory[1][5] ), .B1(n184), .Y(n159) );
  AO22X1M U214 ( .A0(\memory[2][5] ), .A1(n182), .B0(\memory[0][5] ), .B1(n184), .Y(n160) );
  AO22X1M U215 ( .A0(\memory[3][6] ), .A1(n182), .B0(\memory[1][6] ), .B1(n184), .Y(n163) );
  AO22X1M U216 ( .A0(n247), .A1(n182), .B0(\memory[0][6] ), .B1(n184), .Y(n164) );
  AO22X1M U217 ( .A0(\memory[3][7] ), .A1(n182), .B0(\memory[1][7] ), .B1(n184), .Y(n167) );
  AO22X1M U218 ( .A0(\memory[2][7] ), .A1(n182), .B0(\memory[0][7] ), .B1(n184), .Y(n170) );
  INVXLM U219 ( .A(n220), .Y(n213) );
  INVXLM U220 ( .A(test_se), .Y(n221) );
  INVXLM U221 ( .A(n221), .Y(n214) );
  INVXLM U222 ( .A(n221), .Y(n215) );
  DLY1X1M U223 ( .A(n245), .Y(n216) );
  DLY1X1M U224 ( .A(n241), .Y(n217) );
  DLY1X1M U225 ( .A(n219), .Y(n218) );
  DLY1X1M U226 ( .A(test_se), .Y(n219) );
  DLY1X1M U227 ( .A(test_se), .Y(n220) );
  DLY1X1M U228 ( .A(test_se), .Y(n222) );
  DLY1X1M U229 ( .A(n215), .Y(n223) );
  DLY1X1M U230 ( .A(n220), .Y(n224) );
  INVXLM U231 ( .A(n235), .Y(n236) );
  INVXLM U232 ( .A(n236), .Y(n225) );
  INVXLM U233 ( .A(n236), .Y(n226) );
  INVXLM U234 ( .A(n213), .Y(n227) );
  INVXLM U235 ( .A(n220), .Y(n237) );
  INVXLM U236 ( .A(n237), .Y(n228) );
  INVXLM U237 ( .A(n213), .Y(n229) );
  INVXLM U238 ( .A(n237), .Y(n230) );
  DLY1X1M U239 ( .A(n214), .Y(n231) );
  DLY1X1M U240 ( .A(n222), .Y(n232) );
  DLY1X1M U241 ( .A(n222), .Y(n233) );
  DLY1X1M U242 ( .A(n219), .Y(n234) );
  DLY1X1M U243 ( .A(n219), .Y(n235) );
  DLY1X1M U244 ( .A(n242), .Y(n238) );
  DLY1X1M U245 ( .A(n244), .Y(n239) );
  DLY1X1M U246 ( .A(n246), .Y(n240) );
  DLY1X1M U247 ( .A(n235), .Y(n241) );
  DLY1X1M U248 ( .A(n241), .Y(n242) );
  DLY1X1M U249 ( .A(n234), .Y(n243) );
  DLY1X1M U250 ( .A(n222), .Y(n244) );
  DLY1X1M U251 ( .A(n218), .Y(n245) );
  DLY1X1M U252 ( .A(n245), .Y(n246) );
  DLY1X1M U253 ( .A(\memory[2][6] ), .Y(n247) );
endmodule


module DF_sync_test_0 ( clk, rst, ptr_in, ptr_out, test_so, test_se );
  input [3:0] ptr_in;
  output [3:0] ptr_out;
  input clk, rst, test_se;
  output test_so;
  wire   n9, n10, n12, n13, n14;
  wire   [3:0] sync_ff;
  assign test_so = sync_ff[3];

  SDFFRQX2M \ptr_out_reg[1]  ( .D(sync_ff[1]), .SI(ptr_out[0]), .SE(n14), .CK(
        clk), .RN(n9), .Q(ptr_out[1]) );
  SDFFRQX2M \ptr_out_reg[0]  ( .D(sync_ff[0]), .SI(ptr_in[3]), .SE(n13), .CK(
        clk), .RN(n9), .Q(ptr_out[0]) );
  SDFFRQX2M \ptr_out_reg[3]  ( .D(sync_ff[3]), .SI(ptr_out[2]), .SE(n12), .CK(
        clk), .RN(n9), .Q(ptr_out[3]) );
  SDFFRQX2M \ptr_out_reg[2]  ( .D(sync_ff[2]), .SI(ptr_out[1]), .SE(n14), .CK(
        clk), .RN(n9), .Q(ptr_out[2]) );
  SDFFRQX2M \sync_ff_reg[3]  ( .D(ptr_in[3]), .SI(sync_ff[2]), .SE(n13), .CK(
        clk), .RN(n9), .Q(sync_ff[3]) );
  SDFFRQX2M \sync_ff_reg[2]  ( .D(ptr_in[2]), .SI(sync_ff[1]), .SE(n12), .CK(
        clk), .RN(n9), .Q(sync_ff[2]) );
  SDFFRQX2M \sync_ff_reg[1]  ( .D(ptr_in[1]), .SI(sync_ff[0]), .SE(n14), .CK(
        clk), .RN(n9), .Q(sync_ff[1]) );
  SDFFRQX2M \sync_ff_reg[0]  ( .D(ptr_in[0]), .SI(ptr_out[3]), .SE(n13), .CK(
        clk), .RN(n9), .Q(sync_ff[0]) );
  INVX4M U11 ( .A(n10), .Y(n9) );
  INVX2M U12 ( .A(rst), .Y(n10) );
  DLY1X1M U13 ( .A(test_se), .Y(n12) );
  DLY1X1M U14 ( .A(test_se), .Y(n13) );
  DLY1X1M U15 ( .A(test_se), .Y(n14) );
endmodule


module DF_sync_test_1 ( clk, rst, ptr_in, ptr_out, test_si, test_so, test_se
 );
  input [3:0] ptr_in;
  output [3:0] ptr_out;
  input clk, rst, test_si, test_se;
  output test_so;
  wire   n9, n10, n21, n22, n23;
  wire   [3:0] sync_ff;
  assign test_so = sync_ff[3];

  SDFFRQX1M \ptr_out_reg[3]  ( .D(sync_ff[3]), .SI(ptr_out[2]), .SE(n23), .CK(
        clk), .RN(n9), .Q(ptr_out[3]) );
  SDFFRQX1M \ptr_out_reg[2]  ( .D(sync_ff[2]), .SI(ptr_out[1]), .SE(n22), .CK(
        clk), .RN(n9), .Q(ptr_out[2]) );
  SDFFRQX1M \ptr_out_reg[1]  ( .D(sync_ff[1]), .SI(ptr_out[0]), .SE(n21), .CK(
        clk), .RN(n9), .Q(ptr_out[1]) );
  SDFFRQX1M \ptr_out_reg[0]  ( .D(sync_ff[0]), .SI(test_si), .SE(n23), .CK(clk), .RN(n9), .Q(ptr_out[0]) );
  SDFFRQX1M \sync_ff_reg[3]  ( .D(ptr_in[3]), .SI(sync_ff[2]), .SE(n22), .CK(
        clk), .RN(n9), .Q(sync_ff[3]) );
  SDFFRQX1M \sync_ff_reg[2]  ( .D(ptr_in[2]), .SI(sync_ff[1]), .SE(n21), .CK(
        clk), .RN(n9), .Q(sync_ff[2]) );
  SDFFRQX1M \sync_ff_reg[1]  ( .D(ptr_in[1]), .SI(sync_ff[0]), .SE(n23), .CK(
        clk), .RN(n9), .Q(sync_ff[1]) );
  SDFFRQX1M \sync_ff_reg[0]  ( .D(ptr_in[0]), .SI(ptr_out[3]), .SE(n22), .CK(
        clk), .RN(n9), .Q(sync_ff[0]) );
  INVX4M U11 ( .A(n10), .Y(n9) );
  INVX2M U12 ( .A(rst), .Y(n10) );
  DLY1X1M U13 ( .A(test_se), .Y(n21) );
  DLY1X1M U14 ( .A(test_se), .Y(n22) );
  DLY1X1M U15 ( .A(test_se), .Y(n23) );
endmodule


module FIFO_WR_test_1 ( w_clk, w_rst, w_inc, wq2_rptr, w_addr, w_ptr, full, 
        test_si, test_se );
  input [3:0] wq2_rptr;
  output [2:0] w_addr;
  output [3:0] w_ptr;
  input w_clk, w_rst, w_inc, test_si, test_se;
  output full;
  wire   \w_bin_ptr[3] , full_next, n10, n11, n12, n13, n14, n15, n16, n17,
         n18, n19, n22, n23, n24;
  wire   [3:0] w_ptr_next;
  wire   [2:0] gray_wr_ptr;

  SDFFRQX2M \w_bin_ptr_reg[3]  ( .D(w_ptr_next[3]), .SI(w_addr[2]), .SE(n23), 
        .CK(w_clk), .RN(n18), .Q(\w_bin_ptr[3] ) );
  SDFFRQX2M \w_bin_ptr_reg[2]  ( .D(w_ptr_next[2]), .SI(w_addr[1]), .SE(n24), 
        .CK(w_clk), .RN(n18), .Q(w_addr[2]) );
  SDFFRQX2M \w_ptr_reg[1]  ( .D(gray_wr_ptr[1]), .SI(w_ptr[0]), .SE(n22), .CK(
        w_clk), .RN(n18), .Q(w_ptr[1]) );
  SDFFRQX2M \w_ptr_reg[3]  ( .D(w_ptr_next[3]), .SI(w_ptr[2]), .SE(n22), .CK(
        w_clk), .RN(n18), .Q(w_ptr[3]) );
  SDFFRQX2M \w_ptr_reg[2]  ( .D(gray_wr_ptr[2]), .SI(w_ptr[1]), .SE(n24), .CK(
        w_clk), .RN(n18), .Q(w_ptr[2]) );
  SDFFRQX2M \w_ptr_reg[0]  ( .D(gray_wr_ptr[0]), .SI(\w_bin_ptr[3] ), .SE(n23), 
        .CK(w_clk), .RN(n18), .Q(w_ptr[0]) );
  SDFFRQX2M full_reg ( .D(full_next), .SI(test_si), .SE(n23), .CK(w_clk), .RN(
        n18), .Q(full) );
  INVX4M U12 ( .A(n19), .Y(n18) );
  INVX2M U13 ( .A(w_rst), .Y(n19) );
  CLKXOR2X2M U14 ( .A(w_ptr_next[2]), .B(w_ptr_next[1]), .Y(gray_wr_ptr[1]) );
  CLKXOR2X2M U15 ( .A(w_ptr_next[1]), .B(w_ptr_next[0]), .Y(gray_wr_ptr[0]) );
  CLKXOR2X2M U16 ( .A(w_ptr_next[3]), .B(w_ptr_next[2]), .Y(gray_wr_ptr[2]) );
  CLKXOR2X2M U17 ( .A(n16), .B(\w_bin_ptr[3] ), .Y(w_ptr_next[3]) );
  AND3X2M U18 ( .A(w_addr[1]), .B(n15), .C(w_addr[2]), .Y(n16) );
  CLKXOR2X2M U19 ( .A(n15), .B(w_addr[1]), .Y(w_ptr_next[1]) );
  CLKXOR2X2M U20 ( .A(n17), .B(w_addr[2]), .Y(w_ptr_next[2]) );
  AND2X2M U21 ( .A(w_addr[1]), .B(n15), .Y(n17) );
  CLKXOR2X2M U22 ( .A(wq2_rptr[1]), .B(gray_wr_ptr[1]), .Y(n13) );
  NOR4X1M U23 ( .A(n10), .B(n11), .C(n12), .D(n13), .Y(full_next) );
  XNOR2X2M U24 ( .A(w_ptr_next[3]), .B(wq2_rptr[3]), .Y(n10) );
  CLKXOR2X2M U25 ( .A(wq2_rptr[0]), .B(gray_wr_ptr[0]), .Y(n12) );
  XNOR2X2M U26 ( .A(gray_wr_ptr[2]), .B(wq2_rptr[2]), .Y(n11) );
  NOR2BX2M U27 ( .AN(w_inc), .B(full), .Y(n14) );
  AND2X2M U28 ( .A(w_addr[0]), .B(n14), .Y(n15) );
  CLKXOR2X2M U29 ( .A(n14), .B(w_addr[0]), .Y(w_ptr_next[0]) );
  DLY1X1M U30 ( .A(test_se), .Y(n22) );
  DLY1X1M U31 ( .A(test_se), .Y(n23) );
  DLY1X1M U32 ( .A(test_se), .Y(n24) );
  SDFFRQX4M \w_bin_ptr_reg[1]  ( .D(w_ptr_next[1]), .SI(w_addr[0]), .SE(n22), 
        .CK(w_clk), .RN(n18), .Q(w_addr[1]) );
  SDFFRQX4M \w_bin_ptr_reg[0]  ( .D(w_ptr_next[0]), .SI(full), .SE(n24), .CK(
        w_clk), .RN(n18), .Q(w_addr[0]) );
endmodule


module FIFO_RD_test_1 ( r_clk, r_rst, r_inc, rq2_wptr, r_addr, r_ptr, empty, 
        test_si, test_se );
  input [3:0] rq2_wptr;
  output [2:0] r_addr;
  output [3:0] r_ptr;
  input r_clk, r_rst, r_inc, test_si, test_se;
  output empty;
  wire   n5, n6, \gray_rd_ptr[3] , n11, n12, n13, n14, n15, n16, n17, n18, n19,
         n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30, n9, n10, n31,
         n32, n35, n36, n37, n38, n39, n40, n41, n42, n43, n1, n3;

  SDFFRQX2M \r_bin_ptr_reg[0]  ( .D(n30), .SI(test_si), .SE(n35), .CK(r_clk), 
        .RN(n10), .Q(r_addr[0]) );
  INVX4M U11 ( .A(n31), .Y(n10) );
  INVX2M U12 ( .A(r_rst), .Y(n31) );
  INVX2M U13 ( .A(n18), .Y(empty) );
  BUFX2M U14 ( .A(n12), .Y(n9) );
  XNOR2X2M U15 ( .A(r_addr[1]), .B(r_addr[2]), .Y(n13) );
  XNOR2X2M U16 ( .A(n39), .B(r_addr[2]), .Y(n14) );
  XNOR2X2M U17 ( .A(r_addr[0]), .B(r_addr[1]), .Y(n11) );
  CLKXOR2X2M U18 ( .A(n13), .B(rq2_wptr[1]), .Y(n19) );
  NAND4X2M U19 ( .A(n19), .B(n20), .C(n21), .D(n22), .Y(n18) );
  XNOR2X2M U20 ( .A(n43), .B(rq2_wptr[3]), .Y(n21) );
  CLKXOR2X2M U21 ( .A(n14), .B(rq2_wptr[2]), .Y(n22) );
  CLKXOR2X2M U22 ( .A(n11), .B(rq2_wptr[0]), .Y(n20) );
  CLKXOR2X2M U23 ( .A(r_addr[1]), .B(n17), .Y(n29) );
  NOR2X2M U24 ( .A(n9), .B(n32), .Y(n17) );
  INVX2M U25 ( .A(r_addr[0]), .Y(n32) );
  XNOR2X2M U26 ( .A(r_addr[2]), .B(n16), .Y(n28) );
  XNOR2X2M U27 ( .A(n43), .B(n15), .Y(n27) );
  NAND2BX2M U28 ( .AN(n16), .B(r_addr[2]), .Y(n15) );
  XNOR2X2M U29 ( .A(r_addr[0]), .B(n12), .Y(n30) );
  NAND2X2M U30 ( .A(n17), .B(r_addr[1]), .Y(n16) );
  OAI2BB2X1M U31 ( .B0(n13), .B1(n9), .A0N(r_ptr[1]), .A1N(n12), .Y(n24) );
  OAI2BB2X1M U32 ( .B0(n14), .B1(n9), .A0N(r_ptr[2]), .A1N(n12), .Y(n25) );
  OAI2BB2X1M U33 ( .B0(n11), .B1(n12), .A0N(r_ptr[0]), .A1N(n9), .Y(n23) );
  AO2B2X2M U34 ( .B0(r_ptr[3]), .B1(n12), .A0(n40), .A1N(n9), .Y(n26) );
  NAND2X2M U35 ( .A(r_inc), .B(n18), .Y(n12) );
  DLY1X1M U36 ( .A(test_se), .Y(n35) );
  DLY1X1M U37 ( .A(test_se), .Y(n36) );
  DLY1X1M U38 ( .A(test_se), .Y(n37) );
  INVXLM U39 ( .A(n42), .Y(n38) );
  INVXLM U40 ( .A(n38), .Y(n39) );
  INVXLM U41 ( .A(n38), .Y(n40) );
  INVXLM U42 ( .A(\gray_rd_ptr[3] ), .Y(n41) );
  INVXLM U43 ( .A(n41), .Y(n42) );
  INVXLM U44 ( .A(n41), .Y(n43) );
  SDFFRQX2M \r_ptr_reg[1]  ( .D(n24), .SI(r_ptr[0]), .SE(n35), .CK(r_clk), 
        .RN(n10), .Q(r_ptr[1]) );
  SDFFRQX2M \r_ptr_reg[3]  ( .D(n26), .SI(r_ptr[2]), .SE(n37), .CK(r_clk), 
        .RN(n10), .Q(r_ptr[3]) );
  SDFFRQX2M \r_ptr_reg[2]  ( .D(n25), .SI(r_ptr[1]), .SE(n37), .CK(r_clk), 
        .RN(n10), .Q(r_ptr[2]) );
  SDFFRQX2M \r_ptr_reg[0]  ( .D(n23), .SI(n39), .SE(n36), .CK(r_clk), .RN(n10), 
        .Q(r_ptr[0]) );
  SDFFRQX2M \r_bin_ptr_reg[3]  ( .D(n27), .SI(r_addr[2]), .SE(n36), .CK(r_clk), 
        .RN(n10), .Q(\gray_rd_ptr[3] ) );
  SDFFRQX1M \r_bin_ptr_reg[1]  ( .D(n29), .SI(r_addr[0]), .SE(n36), .CK(r_clk), 
        .RN(n10), .Q(n6) );
  SDFFRQX1M \r_bin_ptr_reg[2]  ( .D(n28), .SI(r_addr[1]), .SE(n37), .CK(r_clk), 
        .RN(n10), .Q(n5) );
  INVXLM U3 ( .A(n5), .Y(n1) );
  INVX4M U4 ( .A(n1), .Y(r_addr[2]) );
  INVXLM U5 ( .A(n6), .Y(n3) );
  INVX4M U6 ( .A(n3), .Y(r_addr[1]) );
endmodule


module Async_FIFO_DATA_BUS8_test_1 ( W_CLK, W_RST, W_INC, R_CLK, R_RST, R_INC, 
        WR_DATA, FULL, RD_DATA, EMPTY, test_si2, test_si1, test_so2, test_so1, 
        test_se );
  input [7:0] WR_DATA;
  output [7:0] RD_DATA;
  input W_CLK, W_RST, W_INC, R_CLK, R_RST, R_INC, test_si2, test_si1, test_se;
  output FULL, EMPTY, test_so2, test_so1;
  wire   w_CLK_en, n1, n2, n3, n4, n7, n8, n12, n13, n14, n15, n16;
  wire   [2:0] R_ADDR;
  wire   [2:0] W_ADDR;
  wire   [3:0] r_ptr;
  wire   [3:0] wq2_rptr;
  wire   [3:0] w_ptr;
  wire   [3:0] rq2_wptr;

  INVX2M U3 ( .A(n2), .Y(n1) );
  INVX2M U4 ( .A(W_RST), .Y(n2) );
  INVX2M U5 ( .A(n4), .Y(n3) );
  INVX2M U6 ( .A(R_RST), .Y(n4) );
  NOR2BX2M U7 ( .AN(W_INC), .B(FULL), .Y(w_CLK_en) );
  DLY1X1M U8 ( .A(n16), .Y(n12) );
  DLY1X1M U9 ( .A(n16), .Y(n13) );
  DLY1X1M U10 ( .A(n16), .Y(n14) );
  DLY1X1M U11 ( .A(test_se), .Y(n15) );
  DLY1X1M U12 ( .A(n15), .Y(n16) );
  FIFO_MEM_test_1 U0 ( .w_clk(W_CLK), .w_rst(n1), .w_clk_en(w_CLK_en), 
        .wr_data(WR_DATA), .w_addr(W_ADDR), .r_addr(R_ADDR), .rd_data(RD_DATA), 
        .test_si2(test_si2), .test_si1(test_si1), .test_so2(n8), .test_so1(
        test_so1), .test_se(test_se) );
  DF_sync_test_0 sync_r2w ( .clk(W_CLK), .rst(n1), .ptr_in(r_ptr), .ptr_out(
        wq2_rptr), .test_so(n7), .test_se(n13) );
  DF_sync_test_1 sync_w2r ( .clk(R_CLK), .rst(n3), .ptr_in(w_ptr), .ptr_out(
        rq2_wptr), .test_si(n7), .test_so(test_so2), .test_se(n14) );
  FIFO_WR_test_1 U1 ( .w_clk(W_CLK), .w_rst(n1), .w_inc(W_INC), .wq2_rptr(
        wq2_rptr), .w_addr(W_ADDR), .w_ptr(w_ptr), .full(FULL), .test_si(n8), 
        .test_se(n15) );
  FIFO_RD_test_1 U2 ( .r_clk(R_CLK), .r_rst(n3), .r_inc(R_INC), .rq2_wptr(
        rq2_wptr), .r_addr(R_ADDR), .r_ptr(r_ptr), .empty(EMPTY), .test_si(
        w_ptr[3]), .test_se(n12) );
endmodule


module PULSE_GEN_test_1 ( CLK, RST, LVL_SIG, PULSE_SIG, test_si, test_so, 
        test_se );
  input CLK, RST, LVL_SIG, test_si, test_se;
  output PULSE_SIG, test_so;
  wire   second_ff, first_ff, n3, n4, n5, n1;

  SDFFRQX1M second_ff_reg ( .D(first_ff), .SI(first_ff), .SE(test_se), .CK(CLK), .RN(RST), .Q(second_ff) );
  NOR2BX2M U5 ( .AN(first_ff), .B(n5), .Y(PULSE_SIG) );
  INVXLM U6 ( .A(test_so), .Y(n3) );
  INVXLM U7 ( .A(n3), .Y(n4) );
  DLY1X1M U8 ( .A(n4), .Y(n5) );
  SDFFRQX2M first_ff_reg ( .D(LVL_SIG), .SI(test_si), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(first_ff) );
  INVXLM U3 ( .A(second_ff), .Y(n1) );
  INVX2M U4 ( .A(n1), .Y(test_so) );
endmodule


module Serializer_test_1 ( RST, CLK, p_data, ser_en, data_valid, busy, 
        ser_done, ser_data, test_si, test_se );
  input [7:0] p_data;
  input RST, CLK, ser_en, data_valid, busy, test_si, test_se;
  output ser_done, ser_data;
  wire   N3, N4, N5, \Counter_nxt[0] , ser_done_nxt, ser_data_nxt, N8, n1, n3,
         n5, n6, n11, n13, n15, n17, n19, n21, n23, n25, n29, n2, n4, n7, n30,
         n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n43, n44, n45, n46,
         n47, n48, n8, n9;
  wire   [7:0] loaded_data;

  SDFFSQX2M ser_data_reg ( .D(ser_data_nxt), .SI(loaded_data[7]), .SE(n48), 
        .CK(CLK), .SN(n2), .Q(ser_data) );
  SDFFRQX2M \Counter_reg[1]  ( .D(n38), .SI(n9), .SE(n44), .CK(CLK), .RN(n2), 
        .Q(N4) );
  INVX4M U3 ( .A(n3), .Y(n37) );
  INVX6M U4 ( .A(n4), .Y(n2) );
  INVX2M U5 ( .A(RST), .Y(n4) );
  NAND2BX4M U6 ( .AN(busy), .B(data_valid), .Y(n3) );
  OAI21X4M U7 ( .A0(n1), .A1(n40), .B0(ser_en), .Y(n5) );
  NOR3BX2M U8 ( .AN(ser_en), .B(n1), .C(n40), .Y(ser_done_nxt) );
  AOI21X2M U9 ( .A0(n40), .A1(n1), .B0(n5), .Y(n29) );
  AO22XLM U10 ( .A0(loaded_data[6]), .A1(n3), .B0(p_data[6]), .B1(n37), .Y(n23) );
  AO22XLM U11 ( .A0(loaded_data[2]), .A1(n3), .B0(p_data[2]), .B1(n37), .Y(n15) );
  AO22XLM U12 ( .A0(loaded_data[7]), .A1(n3), .B0(p_data[7]), .B1(n37), .Y(n25) );
  AO22XLM U13 ( .A0(loaded_data[3]), .A1(n3), .B0(p_data[3]), .B1(n37), .Y(n17) );
  AO22XLM U14 ( .A0(loaded_data[1]), .A1(n3), .B0(p_data[1]), .B1(n37), .Y(n13) );
  AO22XLM U15 ( .A0(loaded_data[5]), .A1(n3), .B0(p_data[5]), .B1(n37), .Y(n21) );
  AO22XLM U16 ( .A0(loaded_data[0]), .A1(n3), .B0(p_data[0]), .B1(n37), .Y(n11) );
  AO22XLM U17 ( .A0(loaded_data[4]), .A1(n3), .B0(p_data[4]), .B1(n37), .Y(n19) );
  NAND2X2M U18 ( .A(N4), .B(n9), .Y(n1) );
  INVX2M U19 ( .A(n9), .Y(n36) );
  INVX2M U20 ( .A(N4), .Y(n35) );
  NAND2BX2M U21 ( .AN(N8), .B(ser_en), .Y(ser_data_nxt) );
  INVX2M U22 ( .A(n6), .Y(n38) );
  OAI211X2M U36 ( .A0(n9), .A1(N4), .B0(n39), .C0(n1), .Y(n6) );
  INVX2M U37 ( .A(n5), .Y(n39) );
  INVX2M U38 ( .A(N5), .Y(n40) );
  NOR2X2M U39 ( .A(n9), .B(n5), .Y(\Counter_nxt[0] ) );
  AOI22X1M U40 ( .A0(loaded_data[2]), .A1(n36), .B0(loaded_data[3]), .B1(n9), 
        .Y(n30) );
  AOI22X1M U41 ( .A0(loaded_data[0]), .A1(n36), .B0(loaded_data[1]), .B1(n9), 
        .Y(n7) );
  OA22X1M U42 ( .A0(n35), .A1(n30), .B0(N4), .B1(n7), .Y(n34) );
  AOI22X1M U43 ( .A0(loaded_data[6]), .A1(n36), .B0(loaded_data[7]), .B1(n9), 
        .Y(n32) );
  AOI22X1M U44 ( .A0(loaded_data[4]), .A1(n36), .B0(loaded_data[5]), .B1(n9), 
        .Y(n31) );
  OAI22X1M U45 ( .A0(n32), .A1(n35), .B0(N4), .B1(n31), .Y(n33) );
  OAI2BB2X1M U46 ( .B0(n34), .B1(N5), .A0N(N5), .A1N(n33), .Y(N8) );
  DLY1X1M U47 ( .A(n47), .Y(n43) );
  DLY1X1M U48 ( .A(n45), .Y(n44) );
  DLY1X1M U49 ( .A(test_se), .Y(n45) );
  DLY1X1M U50 ( .A(n45), .Y(n46) );
  DLY1X1M U51 ( .A(n45), .Y(n47) );
  DLY1X1M U52 ( .A(n45), .Y(n48) );
  SDFFRQX2M \loaded_data_reg[0]  ( .D(n11), .SI(N5), .SE(n47), .CK(CLK), .RN(
        n2), .Q(loaded_data[0]) );
  SDFFRQX2M ser_done_reg ( .D(ser_done_nxt), .SI(ser_data), .SE(n46), .CK(CLK), 
        .RN(n2), .Q(ser_done) );
  SDFFRQX2M \loaded_data_reg[6]  ( .D(n23), .SI(loaded_data[5]), .SE(n46), 
        .CK(CLK), .RN(n2), .Q(loaded_data[6]) );
  SDFFRQX2M \loaded_data_reg[3]  ( .D(n17), .SI(loaded_data[2]), .SE(n46), 
        .CK(CLK), .RN(n2), .Q(loaded_data[3]) );
  SDFFRQX2M \loaded_data_reg[2]  ( .D(n15), .SI(loaded_data[1]), .SE(n44), 
        .CK(CLK), .RN(n2), .Q(loaded_data[2]) );
  SDFFRQX2M \Counter_reg[2]  ( .D(n29), .SI(N4), .SE(n44), .CK(CLK), .RN(n2), 
        .Q(N5) );
  SDFFRQX2M \loaded_data_reg[4]  ( .D(n19), .SI(loaded_data[3]), .SE(n48), 
        .CK(CLK), .RN(n2), .Q(loaded_data[4]) );
  SDFFRQX2M \loaded_data_reg[1]  ( .D(n13), .SI(loaded_data[0]), .SE(n48), 
        .CK(CLK), .RN(n2), .Q(loaded_data[1]) );
  SDFFRQX2M \loaded_data_reg[7]  ( .D(n25), .SI(loaded_data[6]), .SE(n43), 
        .CK(CLK), .RN(n2), .Q(loaded_data[7]) );
  SDFFRQX2M \loaded_data_reg[5]  ( .D(n21), .SI(loaded_data[4]), .SE(n43), 
        .CK(CLK), .RN(n2), .Q(loaded_data[5]) );
  SDFFRQX1M \Counter_reg[0]  ( .D(\Counter_nxt[0] ), .SI(test_si), .SE(n47), 
        .CK(CLK), .RN(n2), .Q(N3) );
  INVXLM U23 ( .A(N3), .Y(n8) );
  INVX4M U24 ( .A(n8), .Y(n9) );
endmodule


module FSM_TX_test_1 ( CLK, RST, Data_Valid, ser_done, par_en, ser_en, mux_sel, 
        busy, test_si, test_so, test_se );
  output [1:0] mux_sel;
  input CLK, RST, Data_Valid, ser_done, par_en, test_si, test_se;
  output ser_en, busy, test_so;
  wire   n8, n9, n10, n11, n12, n4, n5, n6, n14;
  wire   [2:0] Current_State;
  wire   [2:0] Next_State;
  assign test_so = Current_State[2];

  SDFFRQX2M \Current_State_reg[1]  ( .D(Next_State[1]), .SI(Current_State[0]), 
        .SE(n14), .CK(CLK), .RN(RST), .Q(Current_State[1]) );
  CLKXOR2X2M U6 ( .A(n8), .B(n9), .Y(mux_sel[1]) );
  INVX2M U7 ( .A(n11), .Y(ser_en) );
  NAND2X2M U8 ( .A(n11), .B(n4), .Y(busy) );
  INVX2M U9 ( .A(mux_sel[0]), .Y(n4) );
  NAND2X2M U10 ( .A(n11), .B(n10), .Y(Next_State[1]) );
  NAND2X2M U11 ( .A(Current_State[0]), .B(n5), .Y(n11) );
  INVX2M U12 ( .A(Current_State[2]), .Y(n5) );
  OAI22X1M U13 ( .A0(ser_done), .A1(n11), .B0(Current_State[1]), .B1(n12), .Y(
        Next_State[0]) );
  AOI21X2M U14 ( .A0(Data_Valid), .A1(n5), .B0(ser_en), .Y(n12) );
  NOR2BX2M U15 ( .AN(Current_State[1]), .B(Current_State[0]), .Y(mux_sel[0])
         );
  OAI32X1M U16 ( .A0(n6), .A1(par_en), .A2(n10), .B0(Current_State[2]), .B1(n4), .Y(Next_State[2]) );
  INVX2M U17 ( .A(ser_done), .Y(n6) );
  NAND2X2M U18 ( .A(Current_State[1]), .B(n5), .Y(n10) );
  OAI211X2M U19 ( .A0(Current_State[1]), .A1(n5), .B0(n10), .C0(
        Current_State[0]), .Y(n8) );
  NOR2BX2M U20 ( .AN(Current_State[1]), .B(n5), .Y(n9) );
  DLY1X1M U21 ( .A(test_se), .Y(n14) );
  SDFFRQX2M \Current_State_reg[2]  ( .D(Next_State[2]), .SI(Current_State[1]), 
        .SE(n14), .CK(CLK), .RN(RST), .Q(Current_State[2]) );
  SDFFRQX2M \Current_State_reg[0]  ( .D(Next_State[0]), .SI(test_si), .SE(n14), 
        .CK(CLK), .RN(RST), .Q(Current_State[0]) );
endmodule


module Parity_Calc_test_1 ( clk, rst, p_data, Data_Valid, par_typ, busy, 
        par_bit, test_si, test_se );
  input [7:0] p_data;
  input clk, rst, Data_Valid, par_typ, busy, test_si, test_se;
  output par_bit;
  wire   n1, n2, n3, n4, n5, n6, n8;

  XNOR2XLM U2 ( .A(p_data[3]), .B(p_data[2]), .Y(n5) );
  XOR3XLM U3 ( .A(p_data[5]), .B(p_data[4]), .C(n6), .Y(n3) );
  XOR2XLM U4 ( .A(p_data[7]), .B(p_data[6]), .Y(n6) );
  OAI2BB2X1M U5 ( .B0(n1), .B1(n2), .A0N(par_bit), .A1N(n2), .Y(n8) );
  NAND2BX2M U6 ( .AN(busy), .B(Data_Valid), .Y(n2) );
  XOR3XLM U7 ( .A(n3), .B(par_typ), .C(n4), .Y(n1) );
  XOR3XLM U8 ( .A(p_data[1]), .B(p_data[0]), .C(n5), .Y(n4) );
  SDFFRQX1M par_bit_reg ( .D(n8), .SI(test_si), .SE(test_se), .CK(clk), .RN(
        rst), .Q(par_bit) );
endmodule


module MUX ( mux_sel, ser_data, par_bit, tx_out );
  input [1:0] mux_sel;
  input ser_data, par_bit;
  output tx_out;
  wire   n5, n2, n3, n4;

  NAND3X2M U3 ( .A(mux_sel[1]), .B(n4), .C(ser_data), .Y(n3) );
  NOR2BX2M U4 ( .AN(mux_sel[1]), .B(par_bit), .Y(n2) );
  CLKBUFX8M U5 ( .A(n5), .Y(tx_out) );
  OAI21X2M U6 ( .A0(n2), .A1(n4), .B0(n3), .Y(n5) );
  INVX2M U7 ( .A(mux_sel[0]), .Y(n4) );
endmodule


module UART_TX_TX_IN_WIDTH8_test_1 ( CLK, RST, PAR_EN, PAR_TYP, P_DATA, 
        DATA_VALID, TX_OUT, Busy, test_si, test_so, test_se );
  input [7:0] P_DATA;
  input CLK, RST, PAR_EN, PAR_TYP, DATA_VALID, test_si, test_se;
  output TX_OUT, Busy, test_so;
  wire   SER_data, SER_en, SER_done, PAR_bit, n1, n2, n4, n7, n8;
  wire   [1:0] MUX_sel;

  INVX2M U1 ( .A(n2), .Y(n1) );
  INVX2M U2 ( .A(RST), .Y(n2) );
  DLY1X1M U4 ( .A(PAR_bit), .Y(n7) );
  DLY1X1M U5 ( .A(test_se), .Y(n8) );
  Serializer_test_1 SER_block ( .RST(n1), .CLK(CLK), .p_data(P_DATA), .ser_en(
        SER_en), .data_valid(DATA_VALID), .busy(Busy), .ser_done(SER_done), 
        .ser_data(SER_data), .test_si(n4), .test_se(n8) );
  FSM_TX_test_1 FSM_block ( .CLK(CLK), .RST(n1), .Data_Valid(DATA_VALID), 
        .ser_done(SER_done), .par_en(PAR_EN), .ser_en(SER_en), .mux_sel(
        MUX_sel), .busy(Busy), .test_si(test_si), .test_so(n4), .test_se(n8)
         );
  Parity_Calc_test_1 parity_calc_block ( .clk(CLK), .rst(n1), .p_data(P_DATA), 
        .Data_Valid(DATA_VALID), .par_typ(PAR_TYP), .busy(Busy), .par_bit(
        PAR_bit), .test_si(SER_done), .test_se(n8) );
  MUX MUX_block ( .mux_sel(MUX_sel), .ser_data(SER_data), .par_bit(n7), 
        .tx_out(TX_OUT) );
  BUFX2M U3 ( .A(PAR_bit), .Y(test_so) );
endmodule


module FSM_test_1 ( clk, rst, rx_in, par_en, bit_cnt, strt_glitch, parity_err, 
        stop_err, prescale, edge_cnt, enable, dat_samp_en, strt_chk_en, 
        par_chk_en, stp_chk_en, deser_en, data_valid, test_se );
  input [3:0] bit_cnt;
  input [5:0] prescale;
  input [5:0] edge_cnt;
  input clk, rst, rx_in, par_en, strt_glitch, parity_err, stop_err, test_se;
  output enable, dat_samp_en, strt_chk_en, par_chk_en, stp_chk_en, deser_en,
         data_valid;
  wire   N48, N49, N50, N51, N52, N53, data_valid_c, N89, N90, N91, N92, N93,
         N94, \r91/carry[4] , \r91/carry[3] , \r91/carry[2] , n2, n3, n4, n5,
         n6, n7, n8, n9, n10, n11, n12, n13, n14, n19, n20, n21, n22, n23, n24,
         n25, n26, n27, n28, n29, n30, n31, n32, n33, n34, n35, n36, n37, n38,
         n39, n40, n41, n42, n43, n44, n45, n46, n47, n48, n49, n50, n51, n53,
         n54, n55, n56, n57, n58, n59, n60, n61;
  wire   [2:0] current_state;
  wire   [2:0] next_state;

  NOR2X4M U7 ( .A(n54), .B(current_state[2]), .Y(n7) );
  OAI222X1M U8 ( .A0(n12), .A1(n13), .B0(n11), .B1(n14), .C0(n19), .C1(n10), 
        .Y(next_state[2]) );
  NAND4BX2M U9 ( .AN(bit_cnt[2]), .B(bit_cnt[3]), .C(bit_cnt[1]), .D(n36), .Y(
        n14) );
  NOR3BX2M U10 ( .AN(n7), .B(n8), .C(n9), .Y(strt_chk_en) );
  MXI2XLM U11 ( .A(n14), .B(n26), .S0(n31), .Y(n34) );
  INVX2M U12 ( .A(n33), .Y(n10) );
  NAND2XLM U13 ( .A(n20), .B(n14), .Y(n23) );
  NOR2X2M U14 ( .A(n2), .B(prescale[2]), .Y(n3) );
  NAND4BXLM U15 ( .AN(n24), .B(n61), .C(n7), .D(n25), .Y(n28) );
  AOI22XLM U16 ( .A0(n7), .A1(n8), .B0(n19), .B1(n33), .Y(n32) );
  NAND4X2M U17 ( .A(n38), .B(n39), .C(n40), .D(n41), .Y(n9) );
  NOR3X2M U18 ( .A(n57), .B(n37), .C(current_state[1]), .Y(n33) );
  NOR3X2M U19 ( .A(bit_cnt[1]), .B(bit_cnt[2]), .C(n36), .Y(n29) );
  NAND2X1M U20 ( .A(n29), .B(bit_cnt[3]), .Y(n26) );
  INVX2M U21 ( .A(n61), .Y(n8) );
  NAND4XLM U22 ( .A(n24), .B(n58), .C(n7), .D(n25), .Y(n22) );
  OR2X2M U23 ( .A(prescale[1]), .B(prescale[0]), .Y(n2) );
  INVX2M U24 ( .A(prescale[3]), .Y(n6) );
  ADDHX1M U25 ( .A(prescale[5]), .B(\r91/carry[4] ), .CO(N94), .S(N93) );
  ADDHX1M U26 ( .A(prescale[2]), .B(prescale[1]), .CO(\r91/carry[2] ), .S(N90)
         );
  ADDHX1M U27 ( .A(prescale[4]), .B(\r91/carry[3] ), .CO(\r91/carry[4] ), .S(
        N92) );
  ADDHX1M U28 ( .A(prescale[3]), .B(\r91/carry[2] ), .CO(\r91/carry[3] ), .S(
        N91) );
  BUFX2M U29 ( .A(enable), .Y(dat_samp_en) );
  OAI211X4M U30 ( .A0(n8), .A1(n55), .B0(n10), .C0(n30), .Y(enable) );
  CLKINVX1M U31 ( .A(prescale[0]), .Y(N48) );
  OAI2BB1X1M U32 ( .A0N(prescale[0]), .A1N(prescale[1]), .B0(n2), .Y(N49) );
  AO21XLM U33 ( .A0(n2), .A1(prescale[2]), .B0(n3), .Y(N50) );
  CLKNAND2X2M U34 ( .A(n3), .B(n6), .Y(n4) );
  OAI21X1M U35 ( .A0(n3), .A1(n6), .B0(n4), .Y(N51) );
  CLKXOR2X2M U38 ( .A(prescale[5]), .B(n5), .Y(N53) );
  CLKINVX1M U39 ( .A(prescale[1]), .Y(N89) );
  NOR2X1M U40 ( .A(n9), .B(n10), .Y(stp_chk_en) );
  NOR2X1M U41 ( .A(n9), .B(n11), .Y(par_chk_en) );
  CLKINVX1M U42 ( .A(n20), .Y(n11) );
  CLKINVX1M U43 ( .A(n21), .Y(n12) );
  OAI211X1M U44 ( .A0(n21), .A1(n13), .B0(n22), .C0(n23), .Y(next_state[1]) );
  NOR2X1M U45 ( .A(n26), .B(par_en), .Y(n21) );
  NAND3BX1M U46 ( .AN(n27), .B(n23), .C(n28), .Y(next_state[0]) );
  CLKINVX1M U47 ( .A(strt_glitch), .Y(n25) );
  NOR2BX1M U48 ( .AN(n29), .B(bit_cnt[3]), .Y(n24) );
  NOR2X1M U49 ( .A(n30), .B(n8), .Y(n20) );
  OAI32X1M U50 ( .A0(n31), .A1(n26), .A2(n13), .B0(rx_in), .B1(n32), .Y(n27)
         );
  NOR2BX1M U51 ( .AN(n34), .B(n35), .Y(n19) );
  CLKINVX1M U52 ( .A(bit_cnt[0]), .Y(n36) );
  CLKINVX1M U53 ( .A(par_en), .Y(n31) );
  NOR2X1M U54 ( .A(n9), .B(n13), .Y(deser_en) );
  NAND2BX1M U55 ( .AN(n30), .B(n8), .Y(n13) );
  CLKNAND2X2M U56 ( .A(current_state[1]), .B(n37), .Y(n30) );
  NOR3X1M U57 ( .A(n42), .B(n43), .C(n44), .Y(n41) );
  CLKXOR2X2M U59 ( .A(edge_cnt[1]), .B(N90), .Y(n43) );
  CLKXOR2X2M U60 ( .A(edge_cnt[0]), .B(N89), .Y(n42) );
  XNOR2X1M U62 ( .A(edge_cnt[3]), .B(N92), .Y(n39) );
  XNOR2X1M U63 ( .A(edge_cnt[5]), .B(N94), .Y(n38) );
  NOR4X1M U64 ( .A(stop_err), .B(parity_err), .C(n10), .D(n35), .Y(
        data_valid_c) );
  NAND4X1M U65 ( .A(n45), .B(n46), .C(n47), .D(n48), .Y(n35) );
  NOR3X1M U66 ( .A(n49), .B(n50), .C(n51), .Y(n48) );
  CLKXOR2X2M U68 ( .A(edge_cnt[1]), .B(N49), .Y(n50) );
  CLKXOR2X2M U69 ( .A(edge_cnt[0]), .B(N48), .Y(n49) );
  XNOR2X1M U71 ( .A(edge_cnt[3]), .B(N51), .Y(n46) );
  XNOR2X1M U72 ( .A(edge_cnt[5]), .B(N53), .Y(n45) );
  CLKINVX1M U73 ( .A(current_state[2]), .Y(n37) );
  DLY1X1M U74 ( .A(test_se), .Y(n53) );
  DLY1X1M U75 ( .A(current_state[1]), .Y(n54) );
  INVXLM U76 ( .A(n37), .Y(n55) );
  INVXLM U77 ( .A(n60), .Y(n56) );
  INVXLM U78 ( .A(n56), .Y(n57) );
  INVXLM U79 ( .A(n56), .Y(n58) );
  INVXLM U80 ( .A(current_state[0]), .Y(n59) );
  INVXLM U81 ( .A(n59), .Y(n60) );
  INVXLM U82 ( .A(n59), .Y(n61) );
  SDFFRQX2M data_valid_r_reg ( .D(data_valid_c), .SI(current_state[2]), .SE(
        test_se), .CK(clk), .RN(rst), .Q(data_valid) );
  SDFFRQX2M \current_state_reg[2]  ( .D(next_state[2]), .SI(n54), .SE(test_se), 
        .CK(clk), .RN(rst), .Q(current_state[2]) );
  SDFFRQX2M \current_state_reg[1]  ( .D(next_state[1]), .SI(n57), .SE(n53), 
        .CK(clk), .RN(rst), .Q(current_state[1]) );
  SDFFRQX2M \current_state_reg[0]  ( .D(next_state[0]), .SI(edge_cnt[5]), .SE(
        n53), .CK(clk), .RN(rst), .Q(current_state[0]) );
  XNOR2XLM U3 ( .A(edge_cnt[2]), .B(N50), .Y(n47) );
  XNOR2XLM U4 ( .A(edge_cnt[2]), .B(N91), .Y(n40) );
  XOR2XLM U5 ( .A(edge_cnt[4]), .B(N52), .Y(n51) );
  XOR2XLM U6 ( .A(edge_cnt[4]), .B(N93), .Y(n44) );
  XNOR2XLM U36 ( .A(prescale[4]), .B(n4), .Y(N52) );
  NOR2XLM U37 ( .A(prescale[4]), .B(n4), .Y(n5) );
endmodule


module DATA_SAMPLING_test_1 ( clk, rst, prescale, rx_in, dat_samp_en, edge_cnt, 
        sampled_bit, test_si, test_se );
  input [5:0] prescale;
  input [5:0] edge_cnt;
  input clk, rst, rx_in, dat_samp_en, test_si, test_se;
  output sampled_bit;
  wire   sample_1, sample_2, N6, N7, N8, N9, N10, N12, N13, N14, N15, N16, N17,
         N18, N19, N20, n15, n16, n17, n18, n19, n20, n21, n22, n23,
         \sub_20/carry[4] , \sub_20/carry[3] , n1, n2, n3, n4, n5, n6, n7, n8,
         n9, n10, n14, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34,
         n35, n36, n37, n38, n39, n40, n41, n44;
  assign N6 = prescale[1];

  SDFFRQX2M sampled_bit_reg ( .D(n21), .SI(sample_2), .SE(n44), .CK(clk), .RN(
        rst), .Q(sampled_bit) );
  NOR2X2M U4 ( .A(prescale[5]), .B(\sub_20/carry[4] ), .Y(n1) );
  NOR4X2M U5 ( .A(n32), .B(n31), .C(n30), .D(n29), .Y(N19) );
  NOR4X2M U6 ( .A(n24), .B(n14), .C(n10), .D(n9), .Y(N12) );
  NOR3X2M U7 ( .A(prescale[4]), .B(prescale[5]), .C(n3), .Y(N18) );
  NOR2BX1M U8 ( .AN(dat_samp_en), .B(N12), .Y(n17) );
  INVX2M U11 ( .A(rx_in), .Y(n41) );
  OAI2BB2X1M U13 ( .B0(n41), .B1(n19), .A0N(n19), .A1N(sample_2), .Y(n22) );
  NAND2XLM U14 ( .A(N19), .B(n17), .Y(n19) );
  OAI2BB2X1M U15 ( .B0(n41), .B1(n20), .A0N(n20), .A1N(sample_1), .Y(n23) );
  NAND2XLM U16 ( .A(N12), .B(dat_samp_en), .Y(n20) );
  OAI2BB2X1M U17 ( .B0(n15), .B1(n16), .A0N(sampled_bit), .A1N(n16), .Y(n21)
         );
  AOI21X2M U18 ( .A0(sample_1), .A1(rx_in), .B0(n18), .Y(n15) );
  NAND3BX1M U19 ( .AN(N19), .B(n17), .C(N20), .Y(n16) );
  OA21X2M U20 ( .A0(sample_1), .A1(rx_in), .B0(sample_2), .Y(n18) );
  INVX2M U21 ( .A(prescale[2]), .Y(N7) );
  XNOR2X1M U22 ( .A(\sub_20/carry[4] ), .B(prescale[5]), .Y(N10) );
  OR2X1M U23 ( .A(prescale[4]), .B(\sub_20/carry[3] ), .Y(\sub_20/carry[4] )
         );
  XNOR2X1M U24 ( .A(\sub_20/carry[3] ), .B(prescale[4]), .Y(N9) );
  OR2X1M U25 ( .A(prescale[3]), .B(prescale[2]), .Y(\sub_20/carry[3] ) );
  XNOR2X1M U26 ( .A(prescale[2]), .B(prescale[3]), .Y(N8) );
  CLKINVX1M U27 ( .A(N6), .Y(N13) );
  OAI2BB1X1M U28 ( .A0N(N6), .A1N(prescale[2]), .B0(n2), .Y(N14) );
  OR2X1M U29 ( .A(n2), .B(prescale[3]), .Y(n3) );
  OAI2BB1X1M U30 ( .A0N(n2), .A1N(prescale[3]), .B0(n3), .Y(N15) );
  XNOR2X1M U31 ( .A(prescale[4]), .B(n3), .Y(N16) );
  OAI21X1M U32 ( .A0(prescale[4]), .A1(n3), .B0(prescale[5]), .Y(n4) );
  NAND2BX1M U33 ( .AN(N18), .B(n4), .Y(N17) );
  NOR2BX1M U34 ( .AN(edge_cnt[0]), .B(N6), .Y(n5) );
  OAI2B2X1M U35 ( .A1N(N7), .A0(n5), .B0(edge_cnt[1]), .B1(n5), .Y(n8) );
  NOR2BX1M U36 ( .AN(N6), .B(edge_cnt[0]), .Y(n6) );
  OAI2B2X1M U37 ( .A1N(edge_cnt[1]), .A0(n6), .B0(N7), .B1(n6), .Y(n7) );
  NAND4BBX1M U38 ( .AN(n1), .BN(edge_cnt[5]), .C(n8), .D(n7), .Y(n24) );
  CLKXOR2X2M U41 ( .A(N9), .B(edge_cnt[3]), .Y(n9) );
  NOR2BX1M U42 ( .AN(edge_cnt[0]), .B(N13), .Y(n25) );
  OAI2B2X1M U43 ( .A1N(N14), .A0(n25), .B0(edge_cnt[1]), .B1(n25), .Y(n28) );
  NOR2BX1M U44 ( .AN(N13), .B(edge_cnt[0]), .Y(n26) );
  OAI2B2X1M U45 ( .A1N(edge_cnt[1]), .A0(n26), .B0(N14), .B1(n26), .Y(n27) );
  NAND4BBX1M U46 ( .AN(N18), .BN(edge_cnt[5]), .C(n28), .D(n27), .Y(n32) );
  CLKXOR2X2M U49 ( .A(N16), .B(edge_cnt[3]), .Y(n29) );
  NOR2BX1M U50 ( .AN(edge_cnt[0]), .B(N6), .Y(n33) );
  OAI2B2X1M U51 ( .A1N(prescale[2]), .A0(n33), .B0(edge_cnt[1]), .B1(n33), .Y(
        n36) );
  NOR2BX1M U52 ( .AN(N6), .B(edge_cnt[0]), .Y(n34) );
  OAI2B2X1M U53 ( .A1N(edge_cnt[1]), .A0(n34), .B0(prescale[2]), .B1(n34), .Y(
        n35) );
  NAND3BX1M U54 ( .AN(edge_cnt[5]), .B(n36), .C(n35), .Y(n40) );
  CLKXOR2X2M U57 ( .A(prescale[4]), .B(edge_cnt[3]), .Y(n37) );
  NOR4X1M U58 ( .A(n40), .B(n39), .C(n38), .D(n37), .Y(N20) );
  DLY1X1M U59 ( .A(test_se), .Y(n44) );
  SDFFRQX2M sample_2_reg ( .D(n22), .SI(sample_1), .SE(n44), .CK(clk), .RN(rst), .Q(sample_2) );
  SDFFRQX2M sample_1_reg ( .D(n23), .SI(test_si), .SE(n44), .CK(clk), .RN(rst), 
        .Q(sample_1) );
  XOR2XLM U3 ( .A(prescale[3]), .B(edge_cnt[2]), .Y(n38) );
  XOR2XLM U9 ( .A(N15), .B(edge_cnt[2]), .Y(n30) );
  XOR2XLM U10 ( .A(N8), .B(edge_cnt[2]), .Y(n10) );
  XOR2XLM U12 ( .A(prescale[5]), .B(edge_cnt[4]), .Y(n39) );
  XOR2XLM U39 ( .A(N17), .B(edge_cnt[4]), .Y(n31) );
  XOR2XLM U40 ( .A(N10), .B(edge_cnt[4]), .Y(n14) );
  OR2X1M U47 ( .A(prescale[2]), .B(N6), .Y(n2) );
endmodule


module EDGE_BIT_counter_test_1 ( clk, rst, enable, prescale, par_en, edge_cnt, 
        bit_cnt, test_si, test_se );
  input [5:0] prescale;
  output [5:0] edge_cnt;
  output [3:0] bit_cnt;
  input clk, rst, enable, par_en, test_si, test_se;
  wire   n11, n12, n50, n51, n64, n61, N9, N10, N11, N12, N13, N14, N15, N30,
         N31, N32, N33, N34, N35, N47, N48, N49, N50, N51, N52, n19, n20, n21,
         n22, n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34,
         \add_27/carry[5] , \add_27/carry[4] , \add_27/carry[3] ,
         \add_27/carry[2] , n1, n2, n13, n14, n15, n16, n17, n18, n35, n36,
         n37, n38, n39, n40, n41, n42, n43, n44, n45, n46, n47, n48, n49, n52,
         n53, n54, n55, n56, n57, n58, n59, n60, n62, n63, n5, n7, n9;

  SDFFRQX2M \bit_cnt_reg[1]  ( .D(n33), .SI(bit_cnt[0]), .SE(n53), .CK(clk), 
        .RN(n2), .Q(bit_cnt[1]) );
  SDFFRQX2M \bit_cnt_reg[3]  ( .D(n31), .SI(n62), .SE(n53), .CK(clk), .RN(n2), 
        .Q(bit_cnt[3]) );
  NOR4X2M U7 ( .A(n43), .B(n42), .C(n41), .D(n40), .Y(N15) );
  NOR2X2M U14 ( .A(n14), .B(prescale[2]), .Y(n15) );
  INVX4M U15 ( .A(n13), .Y(n2) );
  INVX2M U16 ( .A(rst), .Y(n13) );
  INVX2M U17 ( .A(n1), .Y(n44) );
  BUFX4M U18 ( .A(n23), .Y(n1) );
  NOR2XLM U19 ( .A(n49), .B(N15), .Y(n23) );
  AND2X2M U20 ( .A(N31), .B(n1), .Y(N48) );
  AND2X2M U21 ( .A(N32), .B(n1), .Y(N49) );
  AND2X2M U22 ( .A(N33), .B(n1), .Y(N50) );
  AND2X2M U23 ( .A(N34), .B(n1), .Y(N51) );
  INVX2M U24 ( .A(enable), .Y(n49) );
  OR2X2M U25 ( .A(prescale[1]), .B(prescale[0]), .Y(n14) );
  OAI32X1M U26 ( .A0(n21), .A1(bit_cnt[0]), .A2(n1), .B0(n45), .B1(n44), .Y(
        n34) );
  INVX2M U27 ( .A(bit_cnt[0]), .Y(n45) );
  OAI22X1M U28 ( .A0(n46), .A1(n44), .B0(n26), .B1(n21), .Y(n33) );
  AOI31X2M U29 ( .A0(n44), .A1(n46), .A2(bit_cnt[0]), .B0(n27), .Y(n26) );
  OAI32X1M U30 ( .A0(n19), .A1(n20), .A2(n21), .B0(n22), .B1(n48), .Y(n31) );
  AOI2B1X1M U31 ( .A1N(n21), .A0(n20), .B0(n1), .Y(n22) );
  NAND2X2M U32 ( .A(n44), .B(n48), .Y(n19) );
  NAND3X2M U33 ( .A(bit_cnt[0]), .B(bit_cnt[1]), .C(n63), .Y(n20) );
  NOR2X2M U34 ( .A(n24), .B(n49), .Y(n32) );
  XNOR2X2M U35 ( .A(n25), .B(n47), .Y(n24) );
  NAND3XLM U36 ( .A(bit_cnt[0]), .B(bit_cnt[1]), .C(N15), .Y(n25) );
  AND2X2M U37 ( .A(N30), .B(n1), .Y(N47) );
  AND2X2M U38 ( .A(N35), .B(n1), .Y(N52) );
  INVX2M U39 ( .A(prescale[3]), .Y(n18) );
  OAI211X4M U40 ( .A0(n28), .A1(n29), .B0(n30), .C0(enable), .Y(n21) );
  NAND2X2M U41 ( .A(bit_cnt[0]), .B(bit_cnt[3]), .Y(n29) );
  NAND3BX2M U42 ( .AN(par_en), .B(n47), .C(n46), .Y(n28) );
  NAND4X2M U43 ( .A(par_en), .B(bit_cnt[3]), .C(n27), .D(n47), .Y(n30) );
  INVX2M U44 ( .A(bit_cnt[1]), .Y(n46) );
  NOR2X2M U45 ( .A(n46), .B(bit_cnt[0]), .Y(n27) );
  INVX2M U46 ( .A(n62), .Y(n47) );
  ADDHX1M U47 ( .A(edge_cnt[1]), .B(edge_cnt[0]), .CO(\add_27/carry[2] ), .S(
        N31) );
  ADDHX1M U48 ( .A(edge_cnt[2]), .B(\add_27/carry[2] ), .CO(\add_27/carry[3] ), 
        .S(N32) );
  ADDHX1M U49 ( .A(edge_cnt[3]), .B(\add_27/carry[3] ), .CO(\add_27/carry[4] ), 
        .S(N33) );
  ADDHX1M U50 ( .A(edge_cnt[4]), .B(\add_27/carry[4] ), .CO(\add_27/carry[5] ), 
        .S(N34) );
  INVX2M U51 ( .A(bit_cnt[3]), .Y(n48) );
  CLKINVX1M U52 ( .A(prescale[0]), .Y(N9) );
  OAI2BB1X1M U53 ( .A0N(prescale[0]), .A1N(prescale[1]), .B0(n14), .Y(N10) );
  AO21XLM U54 ( .A0(n14), .A1(prescale[2]), .B0(n15), .Y(N11) );
  CLKNAND2X2M U55 ( .A(n15), .B(n18), .Y(n16) );
  OAI21X1M U56 ( .A0(n15), .A1(n18), .B0(n16), .Y(N12) );
  XNOR2X1M U57 ( .A(prescale[4]), .B(n16), .Y(N13) );
  CLKXOR2X2M U59 ( .A(prescale[5]), .B(n17), .Y(N14) );
  CLKINVX1M U60 ( .A(edge_cnt[0]), .Y(N30) );
  CLKXOR2X2M U61 ( .A(\add_27/carry[5] ), .B(edge_cnt[5]), .Y(N35) );
  NOR2BX1M U62 ( .AN(edge_cnt[0]), .B(N9), .Y(n35) );
  OAI2B2X1M U63 ( .A1N(N10), .A0(n35), .B0(edge_cnt[1]), .B1(n35), .Y(n39) );
  NOR2BX1M U64 ( .AN(N9), .B(edge_cnt[0]), .Y(n36) );
  OAI2B2X1M U65 ( .A1N(edge_cnt[1]), .A0(n36), .B0(N10), .B1(n36), .Y(n38) );
  XNOR2X1M U66 ( .A(N14), .B(edge_cnt[5]), .Y(n37) );
  NAND3X1M U67 ( .A(n39), .B(n38), .C(n37), .Y(n43) );
  CLKXOR2X2M U70 ( .A(N12), .B(edge_cnt[3]), .Y(n40) );
  DLY1X1M U71 ( .A(n55), .Y(n52) );
  DLY1X1M U72 ( .A(test_se), .Y(n53) );
  DLY1X1M U73 ( .A(test_se), .Y(n54) );
  DLY1X1M U74 ( .A(test_se), .Y(n55) );
  INVXLM U75 ( .A(n48), .Y(n56) );
  INVXLM U76 ( .A(n60), .Y(n57) );
  INVXLM U77 ( .A(n57), .Y(n58) );
  INVXLM U78 ( .A(n57), .Y(n59) );
  INVXLM U79 ( .A(n64), .Y(n60) );
  INVXLM U80 ( .A(n58), .Y(bit_cnt[2]) );
  INVXLM U81 ( .A(n59), .Y(n62) );
  INVXLM U82 ( .A(n58), .Y(n63) );
  SDFFRQX2M \bit_cnt_reg[2]  ( .D(n32), .SI(bit_cnt[1]), .SE(n54), .CK(clk), 
        .RN(n2), .Q(n64) );
  SDFFRQX1M \edge_cnt_reg[0]  ( .D(N47), .SI(n56), .SE(n54), .CK(clk), .RN(n2), 
        .Q(n51) );
  SDFFRQX1M \edge_cnt_reg[1]  ( .D(N48), .SI(edge_cnt[0]), .SE(n55), .CK(clk), 
        .RN(n2), .Q(n50) );
  SDFFRQX1M \bit_cnt_reg[0]  ( .D(n34), .SI(test_si), .SE(n53), .CK(clk), .RN(
        n2), .Q(n61) );
  SDFFRQX1M \edge_cnt_reg[4]  ( .D(N51), .SI(edge_cnt[3]), .SE(n55), .CK(clk), 
        .RN(n2), .Q(n11) );
  SDFFRQX4M \edge_cnt_reg[5]  ( .D(N52), .SI(edge_cnt[4]), .SE(n52), .CK(clk), 
        .RN(n2), .Q(edge_cnt[5]) );
  SDFFRQX1M \edge_cnt_reg[2]  ( .D(N49), .SI(edge_cnt[1]), .SE(n54), .CK(clk), 
        .RN(n2), .Q(n12) );
  SDFFRQX4M \edge_cnt_reg[3]  ( .D(N50), .SI(edge_cnt[2]), .SE(n52), .CK(clk), 
        .RN(n2), .Q(edge_cnt[3]) );
  BUFX4M U3 ( .A(n12), .Y(edge_cnt[2]) );
  XOR2XLM U4 ( .A(N11), .B(edge_cnt[2]), .Y(n41) );
  BUFX4M U5 ( .A(n11), .Y(edge_cnt[4]) );
  XOR2XLM U6 ( .A(N13), .B(edge_cnt[4]), .Y(n42) );
  INVXLM U8 ( .A(n61), .Y(n5) );
  INVX4M U9 ( .A(n5), .Y(bit_cnt[0]) );
  INVXLM U10 ( .A(n50), .Y(n7) );
  INVX4M U11 ( .A(n7), .Y(edge_cnt[1]) );
  INVXLM U12 ( .A(n51), .Y(n9) );
  INVX4M U13 ( .A(n9), .Y(edge_cnt[0]) );
  NOR2XLM U58 ( .A(prescale[4]), .B(n16), .Y(n17) );
endmodule


module DESERIALIZER_test_1 ( clk, rst, deser_en, sampled_bit, p_data, test_se
 );
  output [7:0] p_data;
  input clk, rst, deser_en, sampled_bit, test_se;
  wire   n10, n12, n14, n16, n18, n20, n22, n24, n1, n2, n3, n4, n5, n6, n7,
         n8, n25, n26, n27, n29, n30, n31;

  INVX4M U2 ( .A(n3), .Y(n2) );
  INVX2M U3 ( .A(rst), .Y(n3) );
  INVX4M U4 ( .A(n1), .Y(n27) );
  OAI22X1M U5 ( .A0(n27), .A1(n25), .B0(n1), .B1(n26), .Y(n12) );
  OAI22X1M U6 ( .A0(n27), .A1(n8), .B0(n1), .B1(n25), .Y(n14) );
  OAI22X1M U7 ( .A0(n27), .A1(n7), .B0(n1), .B1(n8), .Y(n16) );
  OAI22X1M U8 ( .A0(n27), .A1(n6), .B0(n1), .B1(n7), .Y(n18) );
  OAI22X1M U9 ( .A0(n27), .A1(n5), .B0(n1), .B1(n6), .Y(n20) );
  OAI22X1M U10 ( .A0(n27), .A1(n4), .B0(n1), .B1(n5), .Y(n22) );
  BUFX4M U11 ( .A(deser_en), .Y(n1) );
  OAI2BB2X1M U12 ( .B0(n27), .B1(n26), .A0N(p_data[0]), .A1N(n27), .Y(n10) );
  OAI2BB2X1M U13 ( .B0(n1), .B1(n4), .A0N(sampled_bit), .A1N(n1), .Y(n24) );
  INVX2M U14 ( .A(p_data[1]), .Y(n26) );
  INVX2M U15 ( .A(p_data[7]), .Y(n4) );
  INVX2M U16 ( .A(p_data[3]), .Y(n8) );
  INVX2M U17 ( .A(p_data[4]), .Y(n7) );
  INVX2M U26 ( .A(p_data[2]), .Y(n25) );
  INVX2M U27 ( .A(p_data[6]), .Y(n5) );
  INVX2M U28 ( .A(p_data[5]), .Y(n6) );
  DLY1X1M U29 ( .A(test_se), .Y(n29) );
  DLY1X1M U30 ( .A(test_se), .Y(n30) );
  DLY1X1M U31 ( .A(test_se), .Y(n31) );
  SDFFRQX2M \p_data_reg[1]  ( .D(n12), .SI(p_data[0]), .SE(n29), .CK(clk), 
        .RN(n2), .Q(p_data[1]) );
  SDFFRQX2M \p_data_reg[0]  ( .D(n10), .SI(sampled_bit), .SE(n29), .CK(clk), 
        .RN(n2), .Q(p_data[0]) );
  SDFFRQX2M \p_data_reg[7]  ( .D(n24), .SI(p_data[6]), .SE(n30), .CK(clk), 
        .RN(n2), .Q(p_data[7]) );
  SDFFRQX2M \p_data_reg[6]  ( .D(n22), .SI(p_data[5]), .SE(n31), .CK(clk), 
        .RN(n2), .Q(p_data[6]) );
  SDFFRQX2M \p_data_reg[5]  ( .D(n20), .SI(p_data[4]), .SE(n30), .CK(clk), 
        .RN(n2), .Q(p_data[5]) );
  SDFFRQX2M \p_data_reg[4]  ( .D(n18), .SI(p_data[3]), .SE(n30), .CK(clk), 
        .RN(n2), .Q(p_data[4]) );
  SDFFRQX2M \p_data_reg[3]  ( .D(n16), .SI(p_data[2]), .SE(n31), .CK(clk), 
        .RN(n2), .Q(p_data[3]) );
  SDFFRQX2M \p_data_reg[2]  ( .D(n14), .SI(p_data[1]), .SE(n31), .CK(clk), 
        .RN(n2), .Q(p_data[2]) );
endmodule


module PARITY_CHECK_test_1 ( clk, rst, p_data, par_chk_en, par_typ, 
        sampled_bit, parity_err, test_si, test_so, test_se );
  input [7:0] p_data;
  input clk, rst, par_chk_en, par_typ, sampled_bit, test_si, test_se;
  output parity_err, test_so;
  wire   n12, n1, n3, n4, n5, n6, n7, n9, n2, n11;
  assign test_so = n12;

  INVXLM U2 ( .A(n12), .Y(n2) );
  INVX8M U3 ( .A(n2), .Y(parity_err) );
  OAI2BB2XLM U4 ( .B0(n1), .B1(n11), .A0N(parity_err), .A1N(n11), .Y(n9) );
  XOR3XLM U5 ( .A(n3), .B(n4), .C(n5), .Y(n1) );
  INVX2M U6 ( .A(par_chk_en), .Y(n11) );
  XNOR2X2M U7 ( .A(par_typ), .B(p_data[1]), .Y(n5) );
  XOR3XLM U8 ( .A(p_data[6]), .B(p_data[5]), .C(n6), .Y(n4) );
  XNOR2X2M U9 ( .A(sampled_bit), .B(p_data[7]), .Y(n6) );
  XOR3XLM U11 ( .A(p_data[2]), .B(p_data[0]), .C(n7), .Y(n3) );
  XNOR2X2M U12 ( .A(p_data[4]), .B(p_data[3]), .Y(n7) );
  SDFFRQX2M parity_err_reg ( .D(n9), .SI(test_si), .SE(test_se), .CK(clk), 
        .RN(rst), .Q(n12) );
endmodule


module STRT_CHECK_test_1 ( clk, rst, strt_chk_en, sampled_bit, strt_glitch, 
        test_si, test_se );
  input clk, rst, strt_chk_en, sampled_bit, test_si, test_se;
  output strt_glitch;
  wire   n2;

  AO2B2XLM U2 ( .B0(strt_chk_en), .B1(sampled_bit), .A0(strt_glitch), .A1N(
        strt_chk_en), .Y(n2) );
  SDFFRQX2M strt_glitch_reg ( .D(n2), .SI(test_si), .SE(test_se), .CK(clk), 
        .RN(rst), .Q(strt_glitch) );
endmodule


module STOP_CHECK_test_1 ( clk, rst, stp_chk_en, sampled_bit, stop_err, 
        test_si, test_so, test_se );
  input clk, rst, stp_chk_en, sampled_bit, test_si, test_se;
  output stop_err, test_so;
  wire   n6, n3, n1, n5;
  assign test_so = n6;

  INVXLM U2 ( .A(n6), .Y(n1) );
  INVX8M U3 ( .A(n1), .Y(stop_err) );
  OAI2BB2XLM U5 ( .B0(sampled_bit), .B1(n5), .A0N(stop_err), .A1N(n5), .Y(n3)
         );
  INVX2M U6 ( .A(stp_chk_en), .Y(n5) );
  SDFFRQX2M stop_err_reg ( .D(n3), .SI(test_si), .SE(test_se), .CK(clk), .RN(
        rst), .Q(n6) );
endmodule


module UART_RX_RX_OUT_WIDTH8_PRESCALE_WIDTH6_test_1 ( CLK, RST, PAR_TYP, 
        PAR_EN, PRESCALE, RX_IN, P_DATA, DATA_VALID, PARITY_ERR, STOP_ERR, 
        test_si, test_so, test_se );
  input [5:0] PRESCALE;
  output [7:0] P_DATA;
  input CLK, RST, PAR_TYP, PAR_EN, RX_IN, test_si, test_se;
  output DATA_VALID, PARITY_ERR, STOP_ERR, test_so;
  wire   PAR_CHK_EN, STRT_CHK_EN, STP_CHK_EN, DESER_EN, DAT_SAMP_EN, ENABLE,
         STRT_GLITCH, SAMPLED_BIT, n1, n2, n4, n5, n7, n8, n9, n10, n11;
  wire   [5:0] EDGE_CNT;
  wire   [3:0] BIT_CNT;
  assign test_so = STRT_GLITCH;

  INVX4M U1 ( .A(n2), .Y(n1) );
  INVX2M U2 ( .A(RST), .Y(n2) );
  DLY1X1M U3 ( .A(test_se), .Y(n7) );
  DLY1X1M U4 ( .A(n7), .Y(n8) );
  DLY1X1M U5 ( .A(n7), .Y(n9) );
  DLY1X1M U6 ( .A(n7), .Y(n10) );
  DLY1X1M U7 ( .A(n7), .Y(n11) );
  FSM_test_1 FSM_U0 ( .clk(CLK), .rst(n1), .rx_in(RX_IN), .par_en(PAR_EN), 
        .bit_cnt(BIT_CNT), .strt_glitch(STRT_GLITCH), .parity_err(PARITY_ERR), 
        .stop_err(STOP_ERR), .prescale(PRESCALE), .edge_cnt(EDGE_CNT), 
        .enable(ENABLE), .dat_samp_en(DAT_SAMP_EN), .strt_chk_en(STRT_CHK_EN), 
        .par_chk_en(PAR_CHK_EN), .stp_chk_en(STP_CHK_EN), .deser_en(DESER_EN), 
        .data_valid(DATA_VALID), .test_se(n11) );
  DATA_SAMPLING_test_1 DATA_SAMPLING_U0 ( .clk(CLK), .rst(n1), .prescale(
        PRESCALE), .rx_in(RX_IN), .dat_samp_en(DAT_SAMP_EN), .edge_cnt(
        EDGE_CNT), .sampled_bit(SAMPLED_BIT), .test_si(test_si), .test_se(n10)
         );
  EDGE_BIT_counter_test_1 EDGE_BIT_counter_U0 ( .clk(CLK), .rst(n1), .enable(
        ENABLE), .prescale(PRESCALE), .par_en(PAR_EN), .edge_cnt(EDGE_CNT), 
        .bit_cnt(BIT_CNT), .test_si(P_DATA[7]), .test_se(n9) );
  DESERIALIZER_test_1 DESERIALIZER_U0 ( .clk(CLK), .rst(n1), .deser_en(
        DESER_EN), .sampled_bit(SAMPLED_BIT), .p_data(P_DATA), .test_se(n8) );
  PARITY_CHECK_test_1 PARITY_CHECK_U0 ( .clk(CLK), .rst(n1), .p_data(P_DATA), 
        .par_chk_en(PAR_CHK_EN), .par_typ(PAR_TYP), .sampled_bit(SAMPLED_BIT), 
        .parity_err(PARITY_ERR), .test_si(DATA_VALID), .test_so(n5), .test_se(
        n10) );
  STRT_CHECK_test_1 STRT_CHECK_U0 ( .clk(CLK), .rst(n1), .strt_chk_en(
        STRT_CHK_EN), .sampled_bit(SAMPLED_BIT), .strt_glitch(STRT_GLITCH), 
        .test_si(n4), .test_se(n9) );
  STOP_CHECK_test_1 STOP_CHECK_U0 ( .clk(CLK), .rst(n1), .stp_chk_en(
        STP_CHK_EN), .sampled_bit(SAMPLED_BIT), .stop_err(STOP_ERR), .test_si(
        n5), .test_so(n4), .test_se(n8) );
endmodule


module UART_TOP_PRESCALE_WIDTH6_DATA_WIDTH8_test_1 ( TX_CLK, RX_CLK, RST, 
        PAR_TYP, PAR_EN, PRESCALE, TX_IN_P, RX_IN_S, TX_IN_V, TX_OUT_S, 
        TX_OUT_V, RX_OUT_P, RX_OUT_V, PARITY_ERR, STOP_ERR, test_si, test_so, 
        test_se );
  input [5:0] PRESCALE;
  input [7:0] TX_IN_P;
  output [7:0] RX_OUT_P;
  input TX_CLK, RX_CLK, RST, PAR_TYP, PAR_EN, RX_IN_S, TX_IN_V, test_si,
         test_se;
  output TX_OUT_S, TX_OUT_V, RX_OUT_V, PARITY_ERR, STOP_ERR, test_so;
  wire   n1, n2, n5, n7;

  INVX2M U1 ( .A(n2), .Y(n1) );
  INVX2M U2 ( .A(RST), .Y(n2) );
  DLY1X1M U3 ( .A(test_se), .Y(n7) );
  UART_TX_TX_IN_WIDTH8_test_1 UART_TX_block ( .CLK(TX_CLK), .RST(n1), .PAR_EN(
        PAR_EN), .PAR_TYP(PAR_TYP), .P_DATA(TX_IN_P), .DATA_VALID(TX_IN_V), 
        .TX_OUT(TX_OUT_S), .Busy(TX_OUT_V), .test_si(n5), .test_so(test_so), 
        .test_se(n7) );
  UART_RX_RX_OUT_WIDTH8_PRESCALE_WIDTH6_test_1 UART_RX_block ( .CLK(RX_CLK), 
        .RST(n1), .PAR_TYP(PAR_TYP), .PAR_EN(PAR_EN), .PRESCALE(PRESCALE), 
        .RX_IN(RX_IN_S), .P_DATA(RX_OUT_P), .DATA_VALID(RX_OUT_V), 
        .PARITY_ERR(PARITY_ERR), .STOP_ERR(STOP_ERR), .test_si(test_si), 
        .test_so(n5), .test_se(n7) );
endmodule


module REG_File_WIDTH8_DEPTH8_ADDR4_test_1 ( CLK, RST, WrData, Address, WrEn, 
        RdEn, RdData, REG0, REG1, REG2, REG3, RdData_Valid, test_si, test_so, 
        test_se );
  input [7:0] WrData;
  input [3:0] Address;
  output [7:0] RdData;
  output [7:0] REG0;
  output [7:0] REG1;
  output [7:0] REG2;
  output [7:0] REG3;
  input CLK, RST, WrEn, RdEn, test_si, test_se;
  output RdData_Valid, test_so;
  wire   N11, N12, N13, n34, n35, n36, n37, n38, \Reg_File[7][7] ,
         \Reg_File[7][6] , \Reg_File[7][5] , \Reg_File[7][4] ,
         \Reg_File[7][3] , \Reg_File[7][2] , \Reg_File[7][1] ,
         \Reg_File[7][0] , \Reg_File[6][7] , \Reg_File[6][6] ,
         \Reg_File[6][5] , \Reg_File[6][4] , \Reg_File[6][3] ,
         \Reg_File[6][2] , \Reg_File[6][1] , \Reg_File[6][0] ,
         \Reg_File[5][7] , \Reg_File[5][6] , \Reg_File[5][5] ,
         \Reg_File[5][4] , \Reg_File[5][3] , \Reg_File[5][2] ,
         \Reg_File[5][1] , \Reg_File[5][0] , \Reg_File[4][7] ,
         \Reg_File[4][6] , \Reg_File[4][5] , \Reg_File[4][4] ,
         \Reg_File[4][3] , \Reg_File[4][2] , \Reg_File[4][1] ,
         \Reg_File[4][0] , N27, N28, N29, N30, N31, N32, N33, N34, n2, n3, n14,
         n15, n16, n17, n18, n19, n20, n21, n22, n23, n97, n98, n99, n100,
         n101, n102, n103, n104, n105, n106, n107, n108, n109, n110, n111,
         n112, n113, n114, n115, n116, n117, n118, n119, n120, n121, n122,
         n123, n124, n125, n126, n127, n128, n129, n130, n131, n132, n133,
         n134, n135, n136, n137, n138, n139, n140, n141, n142, n143, n144,
         n145, n146, n147, n148, n149, n150, n151, n152, n153, n154, n155,
         n156, n157, n158, n159, n160, n161, n162, n163, n164, n165, n166,
         n167, n168, n169, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n170,
         n171, n172, n173, n174, n175, n176, n177, n178, n179, n180, n181,
         n182, n183, n184, n185, n186, n187, n188, n189, n190, n191, n192,
         n193, n194, n195, n196, n197, n198, n199, n200, n201, n202, n203,
         n204, n205, n206, n207, n208, n209, n210, n211, n212, n213, n214,
         n215, n216, n217, n218, n219, n220, n221, n222, n223, n224, n225,
         n226, n227, n228, n231, n232, n233, n234, n235, n236, n237, n238,
         n239, n240, n241, n242, n243, n244, n245, n246, n247, n248, n249,
         n250, n251, n252, n253, n254, n255, n256, n257, n258, n259, n260,
         n261, n262, n263, n264, n265, n266, n267, n1, n25, n28, n30, n31, n32
;
  assign N11 = Address[0];
  assign N12 = Address[1];
  assign N13 = Address[2];
  assign test_so = \Reg_File[7][7] ;

  NOR3BX4M U97 ( .AN(WrEn), .B(Address[3]), .C(RdEn), .Y(n18) );
  SDFFRQX2M \RdData_reg[7]  ( .D(n105), .SI(RdData[6]), .SE(n234), .CK(CLK), 
        .RN(n213), .Q(RdData[7]) );
  SDFFRQX2M \RdData_reg[6]  ( .D(n104), .SI(RdData[5]), .SE(n234), .CK(CLK), 
        .RN(n213), .Q(RdData[6]) );
  SDFFRQX2M \RdData_reg[5]  ( .D(n103), .SI(RdData[4]), .SE(n251), .CK(CLK), 
        .RN(n213), .Q(RdData[5]) );
  SDFFRQX2M \RdData_reg[4]  ( .D(n102), .SI(RdData[3]), .SE(n243), .CK(CLK), 
        .RN(n213), .Q(RdData[4]) );
  SDFFRQX2M \RdData_reg[3]  ( .D(n101), .SI(RdData[2]), .SE(n243), .CK(CLK), 
        .RN(n213), .Q(RdData[3]) );
  SDFFRQX2M \RdData_reg[2]  ( .D(n100), .SI(RdData[1]), .SE(n243), .CK(CLK), 
        .RN(n213), .Q(RdData[2]) );
  SDFFRQX2M \RdData_reg[1]  ( .D(n99), .SI(RdData[0]), .SE(n261), .CK(CLK), 
        .RN(n213), .Q(RdData[1]) );
  SDFFRQX2M \RdData_reg[0]  ( .D(n98), .SI(n266), .SE(n261), .CK(CLK), .RN(
        n215), .Q(RdData[0]) );
  SDFFRQX2M RdData_Valid_reg ( .D(n97), .SI(test_si), .SE(n238), .CK(CLK), 
        .RN(n213), .Q(RdData_Valid) );
  SDFFRQX2M \Reg_File_reg[5][7]  ( .D(n153), .SI(\Reg_File[5][6] ), .SE(n238), 
        .CK(CLK), .RN(n217), .Q(\Reg_File[5][7] ) );
  SDFFRQX2M \Reg_File_reg[5][6]  ( .D(n152), .SI(\Reg_File[5][5] ), .SE(n238), 
        .CK(CLK), .RN(n217), .Q(\Reg_File[5][6] ) );
  SDFFRQX2M \Reg_File_reg[5][5]  ( .D(n151), .SI(\Reg_File[5][4] ), .SE(n260), 
        .CK(CLK), .RN(n217), .Q(\Reg_File[5][5] ) );
  SDFFRQX2M \Reg_File_reg[5][4]  ( .D(n150), .SI(\Reg_File[5][3] ), .SE(n242), 
        .CK(CLK), .RN(n217), .Q(\Reg_File[5][4] ) );
  SDFFRQX2M \Reg_File_reg[5][3]  ( .D(n149), .SI(\Reg_File[5][2] ), .SE(n242), 
        .CK(CLK), .RN(n217), .Q(\Reg_File[5][3] ) );
  SDFFRQX2M \Reg_File_reg[5][2]  ( .D(n148), .SI(\Reg_File[5][1] ), .SE(n242), 
        .CK(CLK), .RN(n216), .Q(\Reg_File[5][2] ) );
  SDFFRQX2M \Reg_File_reg[5][1]  ( .D(n147), .SI(\Reg_File[5][0] ), .SE(n259), 
        .CK(CLK), .RN(n216), .Q(\Reg_File[5][1] ) );
  SDFFRQX2M \Reg_File_reg[5][0]  ( .D(n146), .SI(\Reg_File[4][7] ), .SE(n259), 
        .CK(CLK), .RN(n216), .Q(\Reg_File[5][0] ) );
  SDFFRQX2M \Reg_File_reg[4][7]  ( .D(n145), .SI(\Reg_File[4][6] ), .SE(n237), 
        .CK(CLK), .RN(n216), .Q(\Reg_File[4][7] ) );
  SDFFRQX2M \Reg_File_reg[4][6]  ( .D(n144), .SI(\Reg_File[4][5] ), .SE(n237), 
        .CK(CLK), .RN(n216), .Q(\Reg_File[4][6] ) );
  SDFFRQX2M \Reg_File_reg[4][5]  ( .D(n143), .SI(\Reg_File[4][4] ), .SE(n237), 
        .CK(CLK), .RN(n216), .Q(\Reg_File[4][5] ) );
  SDFFRQX2M \Reg_File_reg[4][4]  ( .D(n142), .SI(\Reg_File[4][3] ), .SE(n258), 
        .CK(CLK), .RN(n216), .Q(\Reg_File[4][4] ) );
  SDFFRQX2M \Reg_File_reg[4][3]  ( .D(n141), .SI(\Reg_File[4][2] ), .SE(n241), 
        .CK(CLK), .RN(n216), .Q(\Reg_File[4][3] ) );
  SDFFRQX2M \Reg_File_reg[4][2]  ( .D(n140), .SI(\Reg_File[4][1] ), .SE(n241), 
        .CK(CLK), .RN(n216), .Q(\Reg_File[4][2] ) );
  SDFFRQX2M \Reg_File_reg[4][1]  ( .D(n139), .SI(\Reg_File[4][0] ), .SE(n241), 
        .CK(CLK), .RN(n216), .Q(\Reg_File[4][1] ) );
  SDFFRQX2M \Reg_File_reg[4][0]  ( .D(n138), .SI(REG3[7]), .SE(n257), .CK(CLK), 
        .RN(n216), .Q(\Reg_File[4][0] ) );
  SDFFRQX2M \Reg_File_reg[7][7]  ( .D(n169), .SI(\Reg_File[7][6] ), .SE(n257), 
        .CK(CLK), .RN(n215), .Q(\Reg_File[7][7] ) );
  SDFFRQX2M \Reg_File_reg[7][6]  ( .D(n168), .SI(\Reg_File[7][5] ), .SE(n236), 
        .CK(CLK), .RN(n213), .Q(\Reg_File[7][6] ) );
  SDFFRQX2M \Reg_File_reg[7][5]  ( .D(n167), .SI(\Reg_File[7][4] ), .SE(n236), 
        .CK(CLK), .RN(n214), .Q(\Reg_File[7][5] ) );
  SDFFRQX2M \Reg_File_reg[7][4]  ( .D(n166), .SI(\Reg_File[7][3] ), .SE(n236), 
        .CK(CLK), .RN(n217), .Q(\Reg_File[7][4] ) );
  SDFFRQX2M \Reg_File_reg[7][3]  ( .D(n165), .SI(\Reg_File[7][2] ), .SE(n256), 
        .CK(CLK), .RN(n216), .Q(\Reg_File[7][3] ) );
  SDFFRQX2M \Reg_File_reg[7][2]  ( .D(n164), .SI(\Reg_File[7][1] ), .SE(n248), 
        .CK(CLK), .RN(n215), .Q(\Reg_File[7][2] ) );
  SDFFRQX2M \Reg_File_reg[7][1]  ( .D(n163), .SI(\Reg_File[7][0] ), .SE(n250), 
        .CK(CLK), .RN(n213), .Q(\Reg_File[7][1] ) );
  SDFFRQX2M \Reg_File_reg[7][0]  ( .D(n162), .SI(\Reg_File[6][7] ), .SE(n253), 
        .CK(CLK), .RN(n218), .Q(\Reg_File[7][0] ) );
  SDFFRQX2M \Reg_File_reg[6][7]  ( .D(n161), .SI(\Reg_File[6][6] ), .SE(n247), 
        .CK(CLK), .RN(n217), .Q(\Reg_File[6][7] ) );
  SDFFRQX2M \Reg_File_reg[6][6]  ( .D(n160), .SI(\Reg_File[6][5] ), .SE(n254), 
        .CK(CLK), .RN(n217), .Q(\Reg_File[6][6] ) );
  SDFFRQX2M \Reg_File_reg[6][5]  ( .D(n159), .SI(\Reg_File[6][4] ), .SE(n255), 
        .CK(CLK), .RN(n217), .Q(\Reg_File[6][5] ) );
  SDFFRQX2M \Reg_File_reg[6][4]  ( .D(n158), .SI(\Reg_File[6][3] ), .SE(n235), 
        .CK(CLK), .RN(n217), .Q(\Reg_File[6][4] ) );
  SDFFRQX2M \Reg_File_reg[6][3]  ( .D(n157), .SI(\Reg_File[6][2] ), .SE(n247), 
        .CK(CLK), .RN(n217), .Q(\Reg_File[6][3] ) );
  SDFFRQX2M \Reg_File_reg[6][2]  ( .D(n156), .SI(\Reg_File[6][1] ), .SE(n255), 
        .CK(CLK), .RN(n217), .Q(\Reg_File[6][2] ) );
  SDFFRQX2M \Reg_File_reg[6][1]  ( .D(n155), .SI(\Reg_File[6][0] ), .SE(n253), 
        .CK(CLK), .RN(n217), .Q(\Reg_File[6][1] ) );
  SDFFRQX2M \Reg_File_reg[6][0]  ( .D(n154), .SI(\Reg_File[5][7] ), .SE(n232), 
        .CK(CLK), .RN(n217), .Q(\Reg_File[6][0] ) );
  SDFFRQX2M \Reg_File_reg[2][1]  ( .D(n123), .SI(n267), .SE(n231), .CK(CLK), 
        .RN(n215), .Q(REG2[1]) );
  SDFFRQX2M \Reg_File_reg[3][0]  ( .D(n130), .SI(REG2[7]), .SE(n255), .CK(CLK), 
        .RN(n215), .Q(REG3[0]) );
  SDFFSQX2M \Reg_File_reg[3][5]  ( .D(n135), .SI(REG3[4]), .SE(n264), .CK(CLK), 
        .SN(n213), .Q(REG3[5]) );
  SDFFRQX2M \Reg_File_reg[0][1]  ( .D(n107), .SI(REG0[0]), .SE(n233), .CK(CLK), 
        .RN(n214), .Q(REG0[1]) );
  SDFFRQX2M \Reg_File_reg[0][0]  ( .D(n106), .SI(RdData[7]), .SE(n231), .CK(
        CLK), .RN(n213), .Q(REG0[0]) );
  SDFFRQX2M \Reg_File_reg[3][1]  ( .D(n131), .SI(REG3[0]), .SE(n248), .CK(CLK), 
        .RN(n215), .Q(REG3[1]) );
  SDFFRQX2M \Reg_File_reg[3][4]  ( .D(n134), .SI(REG3[3]), .SE(n235), .CK(CLK), 
        .RN(n215), .Q(REG3[4]) );
  SDFFRQX2M \Reg_File_reg[3][6]  ( .D(n136), .SI(REG3[5]), .SE(n247), .CK(CLK), 
        .RN(n216), .Q(REG3[6]) );
  SDFFRQX2M \Reg_File_reg[3][3]  ( .D(n133), .SI(REG3[2]), .SE(n249), .CK(CLK), 
        .RN(n215), .Q(REG3[3]) );
  SDFFRQX2M \Reg_File_reg[3][2]  ( .D(n132), .SI(n265), .SE(n232), .CK(CLK), 
        .RN(n215), .Q(REG3[2]) );
  SDFFRQX2M \Reg_File_reg[3][7]  ( .D(n137), .SI(REG3[6]), .SE(n249), .CK(CLK), 
        .RN(n216), .Q(REG3[7]) );
  SDFFRQX2M \Reg_File_reg[0][2]  ( .D(n108), .SI(REG0[1]), .SE(n249), .CK(CLK), 
        .RN(n213), .Q(REG0[2]) );
  SDFFRQX2M \Reg_File_reg[0][3]  ( .D(n109), .SI(REG0[2]), .SE(n250), .CK(CLK), 
        .RN(n214), .Q(REG0[3]) );
  SDFFRQX2M \Reg_File_reg[0][4]  ( .D(n110), .SI(REG0[3]), .SE(n235), .CK(CLK), 
        .RN(n214), .Q(REG0[4]) );
  SDFFRQX2M \Reg_File_reg[0][5]  ( .D(n111), .SI(REG0[4]), .SE(n233), .CK(CLK), 
        .RN(n214), .Q(REG0[5]) );
  SDFFRQX2M \Reg_File_reg[0][6]  ( .D(n112), .SI(REG0[5]), .SE(n253), .CK(CLK), 
        .RN(n214), .Q(REG0[6]) );
  SDFFRQX2M \Reg_File_reg[0][7]  ( .D(n113), .SI(REG0[6]), .SE(n233), .CK(CLK), 
        .RN(n214), .Q(REG0[7]) );
  SDFFRQX2M \Reg_File_reg[1][6]  ( .D(n120), .SI(REG1[5]), .SE(n248), .CK(CLK), 
        .RN(n214), .Q(REG1[6]) );
  SDFFSQX2M \Reg_File_reg[2][0]  ( .D(n122), .SI(REG1[7]), .SE(n264), .CK(CLK), 
        .SN(n213), .Q(REG2[0]) );
  SDFFSQX4M \Reg_File_reg[2][7]  ( .D(n129), .SI(REG2[6]), .SE(n244), .CK(CLK), 
        .SN(n213), .Q(REG2[7]) );
  OAI22XLM U4 ( .A0(n198), .A1(n187), .B0(n199), .B1(n186), .Y(N28) );
  AOI221X1M U5 ( .A0(\Reg_File[4][6] ), .A1(n200), .B0(\Reg_File[6][6] ), .B1(
        n201), .C0(n185), .Y(n186) );
  AOI221X1M U6 ( .A0(\Reg_File[5][6] ), .A1(n200), .B0(\Reg_File[7][6] ), .B1(
        n201), .C0(n184), .Y(n187) );
  OAI22XLM U7 ( .A0(n198), .A1(n183), .B0(n199), .B1(n182), .Y(N29) );
  AOI221X1M U8 ( .A0(\Reg_File[4][5] ), .A1(n200), .B0(\Reg_File[6][5] ), .B1(
        n201), .C0(n181), .Y(n182) );
  AOI221X1M U9 ( .A0(\Reg_File[5][5] ), .A1(n200), .B0(\Reg_File[7][5] ), .B1(
        n201), .C0(n180), .Y(n183) );
  OAI22XLM U10 ( .A0(n198), .A1(n179), .B0(n199), .B1(n178), .Y(N30) );
  AOI221X1M U11 ( .A0(\Reg_File[4][4] ), .A1(n200), .B0(\Reg_File[6][4] ), 
        .B1(n201), .C0(n177), .Y(n178) );
  AOI221X1M U12 ( .A0(\Reg_File[5][4] ), .A1(n200), .B0(\Reg_File[7][4] ), 
        .B1(n201), .C0(n176), .Y(n179) );
  OAI22XLM U13 ( .A0(n198), .A1(n175), .B0(n199), .B1(n174), .Y(N31) );
  AOI221X1M U14 ( .A0(\Reg_File[4][3] ), .A1(n200), .B0(\Reg_File[6][3] ), 
        .B1(n201), .C0(n173), .Y(n174) );
  AOI221X1M U15 ( .A0(\Reg_File[5][3] ), .A1(n200), .B0(\Reg_File[7][3] ), 
        .B1(n201), .C0(n172), .Y(n175) );
  OAI22XLM U16 ( .A0(n198), .A1(n171), .B0(n199), .B1(n170), .Y(N32) );
  AOI221X1M U17 ( .A0(\Reg_File[4][2] ), .A1(n200), .B0(\Reg_File[6][2] ), 
        .B1(n201), .C0(n13), .Y(n170) );
  AOI221X1M U18 ( .A0(\Reg_File[5][2] ), .A1(n200), .B0(\Reg_File[7][2] ), 
        .B1(n201), .C0(n12), .Y(n171) );
  OAI22XLM U19 ( .A0(n198), .A1(n11), .B0(n199), .B1(n10), .Y(N33) );
  AOI221X1M U20 ( .A0(\Reg_File[4][1] ), .A1(n200), .B0(\Reg_File[6][1] ), 
        .B1(n201), .C0(n9), .Y(n10) );
  AOI221X1M U21 ( .A0(\Reg_File[5][1] ), .A1(n200), .B0(\Reg_File[7][1] ), 
        .B1(n201), .C0(n8), .Y(n11) );
  OAI22XLM U22 ( .A0(n198), .A1(n7), .B0(n199), .B1(n6), .Y(N34) );
  AOI221X1M U23 ( .A0(\Reg_File[4][0] ), .A1(n200), .B0(\Reg_File[6][0] ), 
        .B1(n201), .C0(n5), .Y(n6) );
  AOI221X1M U24 ( .A0(\Reg_File[5][0] ), .A1(n200), .B0(\Reg_File[7][0] ), 
        .B1(n201), .C0(n4), .Y(n7) );
  OAI22XLM U25 ( .A0(n195), .A1(n198), .B0(n199), .B1(n194), .Y(N27) );
  AOI221X1M U26 ( .A0(\Reg_File[4][7] ), .A1(n200), .B0(\Reg_File[6][7] ), 
        .B1(n201), .C0(n191), .Y(n194) );
  AOI221X1M U27 ( .A0(\Reg_File[5][7] ), .A1(n200), .B0(\Reg_File[7][7] ), 
        .B1(n201), .C0(n188), .Y(n195) );
  AND2X2M U28 ( .A(N13), .B(n18), .Y(n20) );
  BUFX4M U29 ( .A(n19), .Y(n207) );
  BUFX4M U30 ( .A(n3), .Y(n211) );
  CLKBUFX6M U31 ( .A(n192), .Y(n201) );
  NOR2X2M U32 ( .A(n197), .B(n196), .Y(n192) );
  INVX4M U33 ( .A(n199), .Y(n198) );
  NAND3X2M U34 ( .A(n198), .B(n196), .C(n14), .Y(n3) );
  NAND3X2M U35 ( .A(n198), .B(n196), .C(n20), .Y(n19) );
  INVX4M U36 ( .A(n212), .Y(n220) );
  CLKBUFX6M U37 ( .A(n218), .Y(n213) );
  CLKBUFX6M U38 ( .A(n218), .Y(n214) );
  CLKBUFX6M U39 ( .A(n218), .Y(n215) );
  CLKBUFX6M U40 ( .A(n218), .Y(n216) );
  CLKBUFX6M U41 ( .A(n218), .Y(n217) );
  INVX2M U42 ( .A(N12), .Y(n196) );
  CLKBUFX6M U43 ( .A(n190), .Y(n202) );
  NOR2X2M U44 ( .A(n196), .B(N13), .Y(n190) );
  CLKBUFX6M U45 ( .A(n193), .Y(n200) );
  NOR2X2M U46 ( .A(n197), .B(N12), .Y(n193) );
  CLKBUFX6M U47 ( .A(n189), .Y(n203) );
  NOR2X2M U48 ( .A(N12), .B(N13), .Y(n189) );
  INVX2M U49 ( .A(N13), .Y(n197) );
  CLKBUFX6M U50 ( .A(n15), .Y(n210) );
  NAND3XLM U51 ( .A(n14), .B(n196), .C(N11), .Y(n15) );
  CLKBUFX6M U52 ( .A(n21), .Y(n206) );
  NAND3XLM U53 ( .A(N11), .B(n196), .C(n20), .Y(n21) );
  CLKBUFX6M U54 ( .A(n16), .Y(n209) );
  NAND3X2M U55 ( .A(n14), .B(n198), .C(N12), .Y(n16) );
  CLKBUFX6M U56 ( .A(n22), .Y(n205) );
  NAND3XLM U57 ( .A(N12), .B(n198), .C(n20), .Y(n22) );
  CLKBUFX3M U58 ( .A(N11), .Y(n199) );
  NOR2BX4M U59 ( .AN(n18), .B(N13), .Y(n14) );
  CLKBUFX6M U60 ( .A(n23), .Y(n204) );
  NAND3XLM U61 ( .A(N12), .B(N11), .C(n20), .Y(n23) );
  CLKBUFX6M U62 ( .A(n17), .Y(n208) );
  NAND3XLM U63 ( .A(N11), .B(n14), .C(N12), .Y(n17) );
  BUFX4M U64 ( .A(n2), .Y(n212) );
  NOR2BX2M U65 ( .AN(RdEn), .B(WrEn), .Y(n2) );
  INVX4M U66 ( .A(WrData[1]), .Y(n222) );
  INVX4M U67 ( .A(WrData[2]), .Y(n223) );
  INVX4M U68 ( .A(WrData[3]), .Y(n224) );
  INVX4M U69 ( .A(WrData[4]), .Y(n225) );
  INVX4M U70 ( .A(WrData[5]), .Y(n226) );
  INVX4M U71 ( .A(WrData[6]), .Y(n227) );
  INVX4M U72 ( .A(WrData[7]), .Y(n228) );
  INVX4M U73 ( .A(WrData[0]), .Y(n221) );
  INVX2M U74 ( .A(n219), .Y(n218) );
  INVX2M U75 ( .A(RST), .Y(n219) );
  AO22X1M U76 ( .A0(N34), .A1(n212), .B0(RdData[0]), .B1(n220), .Y(n98) );
  AO22X1M U77 ( .A0(N33), .A1(n212), .B0(RdData[1]), .B1(n220), .Y(n99) );
  AO22X1M U78 ( .A0(N32), .A1(n212), .B0(RdData[2]), .B1(n220), .Y(n100) );
  AO22X1M U79 ( .A0(N31), .A1(n212), .B0(RdData[3]), .B1(n220), .Y(n101) );
  AO22X1M U80 ( .A0(N30), .A1(n212), .B0(RdData[4]), .B1(n220), .Y(n102) );
  AO22X1M U81 ( .A0(N29), .A1(n212), .B0(RdData[5]), .B1(n220), .Y(n103) );
  AO22X1M U82 ( .A0(N28), .A1(n212), .B0(RdData[6]), .B1(n220), .Y(n104) );
  AO22X1M U83 ( .A0(N27), .A1(n212), .B0(RdData[7]), .B1(n220), .Y(n105) );
  OAI2BB2X1M U85 ( .B0(n222), .B1(n210), .A0N(REG1[1]), .A1N(n210), .Y(n115)
         );
  OAI2BB2X1M U87 ( .B0(n224), .B1(n210), .A0N(REG1[3]), .A1N(n210), .Y(n117)
         );
  OAI2BB2X1M U88 ( .B0(n225), .B1(n210), .A0N(REG1[4]), .A1N(n210), .Y(n118)
         );
  OAI2BB2X1M U89 ( .B0(n222), .B1(n209), .A0N(REG2[1]), .A1N(n209), .Y(n123)
         );
  OAI2BB2X1M U90 ( .B0(n223), .B1(n209), .A0N(REG2[2]), .A1N(n209), .Y(n124)
         );
  OAI2BB2X1M U91 ( .B0(n224), .B1(n209), .A0N(REG2[3]), .A1N(n209), .Y(n125)
         );
  OAI2BB2X1M U92 ( .B0(n225), .B1(n209), .A0N(REG2[4]), .A1N(n209), .Y(n126)
         );
  OAI2BB2X1M U93 ( .B0(n221), .B1(n207), .A0N(\Reg_File[4][0] ), .A1N(n207), 
        .Y(n138) );
  OAI2BB2X1M U94 ( .B0(n222), .B1(n207), .A0N(\Reg_File[4][1] ), .A1N(n207), 
        .Y(n139) );
  OAI2BB2X1M U95 ( .B0(n223), .B1(n207), .A0N(\Reg_File[4][2] ), .A1N(n207), 
        .Y(n140) );
  OAI2BB2X1M U96 ( .B0(n224), .B1(n207), .A0N(\Reg_File[4][3] ), .A1N(n207), 
        .Y(n141) );
  OAI2BB2X1M U98 ( .B0(n225), .B1(n19), .A0N(\Reg_File[4][4] ), .A1N(n207), 
        .Y(n142) );
  OAI2BB2X1M U172 ( .B0(n221), .B1(n206), .A0N(\Reg_File[5][0] ), .A1N(n206), 
        .Y(n146) );
  OAI2BB2X1M U173 ( .B0(n222), .B1(n206), .A0N(\Reg_File[5][1] ), .A1N(n206), 
        .Y(n147) );
  OAI2BB2X1M U174 ( .B0(n223), .B1(n206), .A0N(\Reg_File[5][2] ), .A1N(n206), 
        .Y(n148) );
  OAI2BB2X1M U175 ( .B0(n224), .B1(n206), .A0N(\Reg_File[5][3] ), .A1N(n206), 
        .Y(n149) );
  OAI2BB2X1M U176 ( .B0(n225), .B1(n206), .A0N(\Reg_File[5][4] ), .A1N(n206), 
        .Y(n150) );
  OAI2BB2X1M U177 ( .B0(n221), .B1(n205), .A0N(\Reg_File[6][0] ), .A1N(n205), 
        .Y(n154) );
  OAI2BB2X1M U178 ( .B0(n222), .B1(n205), .A0N(\Reg_File[6][1] ), .A1N(n205), 
        .Y(n155) );
  OAI2BB2X1M U179 ( .B0(n223), .B1(n205), .A0N(\Reg_File[6][2] ), .A1N(n205), 
        .Y(n156) );
  OAI2BB2X1M U180 ( .B0(n224), .B1(n205), .A0N(\Reg_File[6][3] ), .A1N(n205), 
        .Y(n157) );
  OAI2BB2X1M U181 ( .B0(n225), .B1(n205), .A0N(\Reg_File[6][4] ), .A1N(n205), 
        .Y(n158) );
  OAI2BB2X1M U182 ( .B0(n226), .B1(n210), .A0N(REG1[5]), .A1N(n210), .Y(n119)
         );
  OAI2BB2X1M U183 ( .B0(n227), .B1(n210), .A0N(REG1[6]), .A1N(n210), .Y(n120)
         );
  OAI2BB2X1M U184 ( .B0(n226), .B1(n209), .A0N(REG2[5]), .A1N(n209), .Y(n127)
         );
  OAI2BB2X1M U185 ( .B0(n227), .B1(n209), .A0N(REG2[6]), .A1N(n209), .Y(n128)
         );
  OAI2BB2X1M U186 ( .B0(n226), .B1(n19), .A0N(\Reg_File[4][5] ), .A1N(n207), 
        .Y(n143) );
  OAI2BB2X1M U187 ( .B0(n227), .B1(n19), .A0N(\Reg_File[4][6] ), .A1N(n207), 
        .Y(n144) );
  OAI2BB2X1M U188 ( .B0(n226), .B1(n206), .A0N(\Reg_File[5][5] ), .A1N(n206), 
        .Y(n151) );
  OAI2BB2X1M U189 ( .B0(n226), .B1(n205), .A0N(\Reg_File[6][5] ), .A1N(n205), 
        .Y(n159) );
  OAI2BB2X1M U190 ( .B0(n228), .B1(n210), .A0N(REG1[7]), .A1N(n210), .Y(n121)
         );
  OAI2BB2X1M U191 ( .B0(n228), .B1(n207), .A0N(\Reg_File[4][7] ), .A1N(n207), 
        .Y(n145) );
  OAI2BB2X1M U192 ( .B0(n227), .B1(n206), .A0N(\Reg_File[5][6] ), .A1N(n206), 
        .Y(n152) );
  OAI2BB2X1M U193 ( .B0(n228), .B1(n206), .A0N(\Reg_File[5][7] ), .A1N(n206), 
        .Y(n153) );
  OAI2BB2X1M U194 ( .B0(n227), .B1(n205), .A0N(\Reg_File[6][6] ), .A1N(n205), 
        .Y(n160) );
  OAI2BB2X1M U195 ( .B0(n228), .B1(n205), .A0N(\Reg_File[6][7] ), .A1N(n205), 
        .Y(n161) );
  OAI2BB2X1M U196 ( .B0(n221), .B1(n209), .A0N(n267), .A1N(n209), .Y(n122) );
  OAI2BB2X1M U197 ( .B0(n228), .B1(n209), .A0N(REG2[7]), .A1N(n209), .Y(n129)
         );
  OAI2BB2X1M U198 ( .B0(n211), .B1(n221), .A0N(REG0[0]), .A1N(n211), .Y(n106)
         );
  OAI2BB2X1M U199 ( .B0(n211), .B1(n222), .A0N(REG0[1]), .A1N(n211), .Y(n107)
         );
  OAI2BB2X1M U200 ( .B0(n211), .B1(n223), .A0N(REG0[2]), .A1N(n211), .Y(n108)
         );
  OAI2BB2X1M U201 ( .B0(n211), .B1(n224), .A0N(REG0[3]), .A1N(n211), .Y(n109)
         );
  OAI2BB2X1M U202 ( .B0(n3), .B1(n225), .A0N(REG0[4]), .A1N(n211), .Y(n110) );
  OAI2BB2X1M U203 ( .B0(n3), .B1(n226), .A0N(REG0[5]), .A1N(n211), .Y(n111) );
  OAI2BB2X1M U204 ( .B0(n3), .B1(n227), .A0N(REG0[6]), .A1N(n211), .Y(n112) );
  OAI2BB2X1M U205 ( .B0(n211), .B1(n228), .A0N(REG0[7]), .A1N(n211), .Y(n113)
         );
  OAI2BB2X1M U206 ( .B0(n221), .B1(n208), .A0N(REG3[0]), .A1N(n208), .Y(n130)
         );
  OAI2BB2X1M U207 ( .B0(n222), .B1(n208), .A0N(n265), .A1N(n208), .Y(n131) );
  OAI2BB2X1M U208 ( .B0(n223), .B1(n208), .A0N(REG3[2]), .A1N(n208), .Y(n132)
         );
  OAI2BB2X1M U209 ( .B0(n224), .B1(n208), .A0N(REG3[3]), .A1N(n208), .Y(n133)
         );
  OAI2BB2X1M U210 ( .B0(n225), .B1(n208), .A0N(REG3[4]), .A1N(n208), .Y(n134)
         );
  OAI2BB2X1M U211 ( .B0(n221), .B1(n204), .A0N(\Reg_File[7][0] ), .A1N(n204), 
        .Y(n162) );
  OAI2BB2X1M U212 ( .B0(n222), .B1(n204), .A0N(\Reg_File[7][1] ), .A1N(n204), 
        .Y(n163) );
  OAI2BB2X1M U213 ( .B0(n223), .B1(n204), .A0N(\Reg_File[7][2] ), .A1N(n204), 
        .Y(n164) );
  OAI2BB2X1M U214 ( .B0(n224), .B1(n204), .A0N(\Reg_File[7][3] ), .A1N(n204), 
        .Y(n165) );
  OAI2BB2X1M U215 ( .B0(n225), .B1(n204), .A0N(\Reg_File[7][4] ), .A1N(n204), 
        .Y(n166) );
  OAI2BB2X1M U216 ( .B0(n227), .B1(n208), .A0N(REG3[6]), .A1N(n208), .Y(n136)
         );
  OAI2BB2X1M U217 ( .B0(n226), .B1(n204), .A0N(\Reg_File[7][5] ), .A1N(n204), 
        .Y(n167) );
  OAI2BB2X1M U218 ( .B0(n228), .B1(n208), .A0N(REG3[7]), .A1N(n208), .Y(n137)
         );
  OAI2BB2X1M U219 ( .B0(n227), .B1(n204), .A0N(\Reg_File[7][6] ), .A1N(n204), 
        .Y(n168) );
  OAI2BB2X1M U220 ( .B0(n228), .B1(n204), .A0N(\Reg_File[7][7] ), .A1N(n204), 
        .Y(n169) );
  OAI2BB2X1M U221 ( .B0(n226), .B1(n208), .A0N(REG3[5]), .A1N(n208), .Y(n135)
         );
  NAND2BX2M U222 ( .AN(n266), .B(n220), .Y(n97) );
  AO22X1M U224 ( .A0(REG2[0]), .A1(n202), .B0(REG0[0]), .B1(n203), .Y(n5) );
  AO22X1M U225 ( .A0(REG3[1]), .A1(n202), .B0(REG1[1]), .B1(n203), .Y(n8) );
  AO22X1M U226 ( .A0(REG2[1]), .A1(n202), .B0(REG0[1]), .B1(n203), .Y(n9) );
  AO22X1M U228 ( .A0(REG2[2]), .A1(n202), .B0(REG0[2]), .B1(n203), .Y(n13) );
  AO22X1M U229 ( .A0(REG3[3]), .A1(n202), .B0(REG1[3]), .B1(n203), .Y(n172) );
  AO22X1M U230 ( .A0(REG2[3]), .A1(n202), .B0(REG0[3]), .B1(n203), .Y(n173) );
  AO22X1M U231 ( .A0(REG3[4]), .A1(n202), .B0(REG1[4]), .B1(n203), .Y(n176) );
  AO22X1M U232 ( .A0(REG2[4]), .A1(n202), .B0(REG0[4]), .B1(n203), .Y(n177) );
  AO22X1M U233 ( .A0(REG3[5]), .A1(n202), .B0(REG1[5]), .B1(n203), .Y(n180) );
  AO22X1M U234 ( .A0(REG2[5]), .A1(n202), .B0(REG0[5]), .B1(n203), .Y(n181) );
  AO22X1M U235 ( .A0(REG3[6]), .A1(n202), .B0(REG1[6]), .B1(n203), .Y(n184) );
  AO22X1M U236 ( .A0(REG2[6]), .A1(n202), .B0(REG0[6]), .B1(n203), .Y(n185) );
  AO22X1M U237 ( .A0(REG3[7]), .A1(n202), .B0(REG1[7]), .B1(n203), .Y(n188) );
  AO22X1M U238 ( .A0(REG2[7]), .A1(n202), .B0(REG0[7]), .B1(n203), .Y(n191) );
  DLY1X1M U239 ( .A(n254), .Y(n231) );
  DLY1X1M U240 ( .A(n252), .Y(n232) );
  DLY1X1M U241 ( .A(n250), .Y(n233) );
  DLY1X1M U242 ( .A(n263), .Y(n234) );
  DLY1X1M U243 ( .A(n252), .Y(n235) );
  DLY1X1M U244 ( .A(n256), .Y(n236) );
  DLY1X1M U245 ( .A(n258), .Y(n237) );
  DLY1X1M U246 ( .A(n260), .Y(n238) );
  DLY1X1M U247 ( .A(n263), .Y(n239) );
  DLY1X1M U249 ( .A(n257), .Y(n241) );
  DLY1X1M U250 ( .A(n259), .Y(n242) );
  DLY1X1M U251 ( .A(n261), .Y(n243) );
  DLY1X1M U252 ( .A(n264), .Y(n244) );
  DLY1X1M U253 ( .A(n251), .Y(n245) );
  DLY1X1M U254 ( .A(n251), .Y(n246) );
  DLY1X1M U255 ( .A(n245), .Y(n247) );
  DLY1X1M U256 ( .A(n246), .Y(n248) );
  DLY1X1M U257 ( .A(n245), .Y(n249) );
  DLY1X1M U258 ( .A(n246), .Y(n250) );
  DLY1X1M U259 ( .A(test_se), .Y(n251) );
  DLY1X1M U260 ( .A(n245), .Y(n252) );
  DLY1X1M U261 ( .A(n245), .Y(n253) );
  DLY1X1M U262 ( .A(n246), .Y(n254) );
  DLY1X1M U263 ( .A(n246), .Y(n255) );
  DLY1X1M U264 ( .A(n254), .Y(n256) );
  DLY1X1M U265 ( .A(n256), .Y(n257) );
  DLY1X1M U266 ( .A(n252), .Y(n258) );
  DLY1X1M U267 ( .A(n258), .Y(n259) );
  DLY1X1M U268 ( .A(n231), .Y(n260) );
  DLY1X1M U269 ( .A(n260), .Y(n261) );
  DLY1X1M U270 ( .A(n232), .Y(n262) );
  DLY1X1M U271 ( .A(n252), .Y(n263) );
  DLY1X1M U272 ( .A(n263), .Y(n264) );
  DLY1X1M U273 ( .A(REG3[1]), .Y(n265) );
  DLY1X1M U274 ( .A(RdData_Valid), .Y(n266) );
  DLY1X1M U275 ( .A(REG2[0]), .Y(n267) );
  SDFFRQX2M \Reg_File_reg[1][0]  ( .D(n114), .SI(REG0[7]), .SE(n262), .CK(CLK), 
        .RN(n214), .Q(n35) );
  SDFFRQX2M \Reg_File_reg[2][3]  ( .D(n125), .SI(REG2[2]), .SE(n239), .CK(CLK), 
        .RN(n215), .Q(n38) );
  SDFFRQX4M \Reg_File_reg[2][5]  ( .D(n127), .SI(REG2[4]), .SE(n262), .CK(CLK), 
        .RN(n215), .Q(REG2[5]) );
  SDFFRQX4M \Reg_File_reg[1][7]  ( .D(n121), .SI(REG1[6]), .SE(n234), .CK(CLK), 
        .RN(n214), .Q(REG1[7]) );
  SDFFRQX4M \Reg_File_reg[1][1]  ( .D(n115), .SI(n30), .SE(n240), .CK(CLK), 
        .RN(n214), .Q(REG1[1]) );
  SDFFRQX4M \Reg_File_reg[1][5]  ( .D(n119), .SI(REG1[4]), .SE(n240), .CK(CLK), 
        .RN(n215), .Q(REG1[5]) );
  SDFFRQX4M \Reg_File_reg[1][4]  ( .D(n118), .SI(REG1[3]), .SE(n240), .CK(CLK), 
        .RN(n214), .Q(REG1[4]) );
  SDFFRQX4M \Reg_File_reg[1][2]  ( .D(n116), .SI(REG1[1]), .SE(n263), .CK(CLK), 
        .RN(n214), .Q(n34) );
  SDFFRQX4M \Reg_File_reg[1][3]  ( .D(n117), .SI(n28), .SE(n239), .CK(CLK), 
        .RN(n214), .Q(REG1[3]) );
  SDFFRQX4M \Reg_File_reg[2][2]  ( .D(n124), .SI(REG2[1]), .SE(n239), .CK(CLK), 
        .RN(n215), .Q(REG2[2]) );
  SDFFRQX2M \Reg_File_reg[2][6]  ( .D(n128), .SI(REG2[5]), .SE(n244), .CK(CLK), 
        .RN(n215), .Q(n36) );
  SDFFRQX2M \Reg_File_reg[2][4]  ( .D(n126), .SI(REG2[3]), .SE(n244), .CK(CLK), 
        .RN(n215), .Q(n37) );
  INVXLM U3 ( .A(n37), .Y(n1) );
  INVX6M U84 ( .A(n1), .Y(REG2[4]) );
  INVXLM U86 ( .A(n36), .Y(n25) );
  INVX6M U99 ( .A(n25), .Y(REG2[6]) );
  BUFX4M U100 ( .A(n34), .Y(REG1[2]) );
  CLKBUFX1M U101 ( .A(n34), .Y(n28) );
  OAI2BB2XLM U102 ( .B0(n223), .B1(n210), .A0N(n28), .A1N(n210), .Y(n116) );
  AO22XLM U103 ( .A0(REG3[2]), .A1(n202), .B0(n28), .B1(n203), .Y(n12) );
  BUFX2M U104 ( .A(n262), .Y(n240) );
  BUFX4M U105 ( .A(n35), .Y(REG1[0]) );
  CLKBUFX1M U106 ( .A(n35), .Y(n30) );
  CLKBUFX1M U107 ( .A(n35), .Y(n31) );
  OAI2BB2XLM U108 ( .B0(n221), .B1(n210), .A0N(n31), .A1N(n210), .Y(n114) );
  AO22XLM U109 ( .A0(REG3[0]), .A1(n202), .B0(n30), .B1(n203), .Y(n4) );
  INVXLM U110 ( .A(n38), .Y(n32) );
  INVX6M U111 ( .A(n32), .Y(REG2[3]) );
endmodule


module SYS_CTRL_BUS_WIDTH8_ADDR_WIDTH4_ALU_WIDTH16_test_1 ( CLK, RST, 
        RX_P_DATA, RX_D_Vld, Rd_D_REG_file, Rd_D_Vld_REG_file, ALU_OUT, 
        ALU_OUT_Vld, FIFO_FULL, ALU_FUN, ALU_EN, GATE_EN, CLK_DIV_EN, 
        Address_REG_file, WrEn_REG_file, RdEn_REG_file, Wr_D_REG_file, 
        TX_P_DATA, wr_inc, test_si2, test_si1, test_so2, test_so1, test_se );
  input [7:0] RX_P_DATA;
  input [7:0] Rd_D_REG_file;
  input [15:0] ALU_OUT;
  output [3:0] ALU_FUN;
  output [3:0] Address_REG_file;
  output [7:0] Wr_D_REG_file;
  output [7:0] TX_P_DATA;
  input CLK, RST, RX_D_Vld, Rd_D_Vld_REG_file, ALU_OUT_Vld, FIFO_FULL,
         test_si2, test_si1, test_se;
  output ALU_EN, GATE_EN, CLK_DIV_EN, WrEn_REG_file, RdEn_REG_file, wr_inc,
         test_so2, test_so1;
  wire   n159, n1, n2, n3, n4, n5, n6, n7, n9, n12, n13, n14, n15, n16, n20,
         n21, n23, n24, n25, n26, n27, n28, n29, n30, n31, n34, n35, n38, n39,
         n40, n41, n42, n43, n45, n46, n47, n79, n80, n81, n85, n87, n89, n91,
         n93, n95, n97, n99, n101, n103, n105, n107, n109, n111, n113, n115,
         n117, n119, n121, n123, n125, n127, n129, n131, n133, n135, n137,
         n139, n18, n19, n22, n32, n33, n36, n37, n44, n48, n49, n50, n51, n52,
         n53, n54, n55, n56, n57, n58, n59, n60, n61, n62, n63, n64, n65, n66,
         n67, n68, n69, n70, n71, n72, n73, n74, n75, n76, n77, n78, n82, n83,
         n144, n145, n146, n147, n148, n149, n150, n151, n152, n153, n154,
         n155, n156, n157, n158, n163, n164, n165, n166, n167, n168, n169,
         n170, n171, n172, n173, n174, n175, n176, n177, n178, n179;
  wire   [3:0] current_state;
  wire   [3:0] next_state;
  wire   [3:0] WR_addr_reg;
  wire   [7:0] RD_data_reg;
  wire   [15:0] ALU_OUT_reg;
  assign test_so2 = current_state[3];
  assign test_so1 = ALU_OUT_reg[1];

  OAI22X8M U121 ( .A0(n157), .A1(n54), .B0(n61), .B1(n80), .Y(
        Address_REG_file[1]) );
  SDFFRQX2M \WR_addr_reg_reg[3]  ( .D(n139), .SI(WR_addr_reg[2]), .SE(n165), 
        .CK(CLK), .RN(n44), .Q(WR_addr_reg[3]) );
  SDFFRQX2M \RD_data_reg_reg[7]  ( .D(n131), .SI(RD_data_reg[6]), .SE(n172), 
        .CK(CLK), .RN(n44), .Q(RD_data_reg[7]) );
  SDFFRQX2M \RD_data_reg_reg[6]  ( .D(n129), .SI(RD_data_reg[5]), .SE(n164), 
        .CK(CLK), .RN(n44), .Q(RD_data_reg[6]) );
  SDFFRQX2M \RD_data_reg_reg[5]  ( .D(n127), .SI(RD_data_reg[4]), .SE(n178), 
        .CK(CLK), .RN(n44), .Q(RD_data_reg[5]) );
  SDFFRQX2M \RD_data_reg_reg[4]  ( .D(n125), .SI(RD_data_reg[3]), .SE(n174), 
        .CK(CLK), .RN(n44), .Q(RD_data_reg[4]) );
  SDFFRQX2M \RD_data_reg_reg[3]  ( .D(n123), .SI(RD_data_reg[2]), .SE(n171), 
        .CK(CLK), .RN(n48), .Q(RD_data_reg[3]) );
  SDFFRQX2M \RD_data_reg_reg[2]  ( .D(n121), .SI(RD_data_reg[1]), .SE(n172), 
        .CK(CLK), .RN(n48), .Q(RD_data_reg[2]) );
  SDFFRQX2M \RD_data_reg_reg[1]  ( .D(n119), .SI(RD_data_reg[0]), .SE(n166), 
        .CK(CLK), .RN(n48), .Q(RD_data_reg[1]) );
  SDFFRQX2M \RD_data_reg_reg[0]  ( .D(n117), .SI(ALU_OUT_reg[15]), .SE(n165), 
        .CK(CLK), .RN(n48), .Q(RD_data_reg[0]) );
  SDFFRQX2M \ALU_OUT_reg_reg[15]  ( .D(n115), .SI(ALU_OUT_reg[14]), .SE(n163), 
        .CK(CLK), .RN(n48), .Q(ALU_OUT_reg[15]) );
  SDFFRQX2M \ALU_OUT_reg_reg[14]  ( .D(n113), .SI(ALU_OUT_reg[13]), .SE(n177), 
        .CK(CLK), .RN(n48), .Q(ALU_OUT_reg[14]) );
  SDFFRQX2M \ALU_OUT_reg_reg[13]  ( .D(n111), .SI(ALU_OUT_reg[12]), .SE(n171), 
        .CK(CLK), .RN(n48), .Q(ALU_OUT_reg[13]) );
  SDFFRQX2M \ALU_OUT_reg_reg[12]  ( .D(n109), .SI(ALU_OUT_reg[11]), .SE(n174), 
        .CK(CLK), .RN(n48), .Q(ALU_OUT_reg[12]) );
  SDFFRQX2M \ALU_OUT_reg_reg[11]  ( .D(n107), .SI(ALU_OUT_reg[10]), .SE(n171), 
        .CK(CLK), .RN(n48), .Q(ALU_OUT_reg[11]) );
  SDFFRQX2M \ALU_OUT_reg_reg[10]  ( .D(n105), .SI(ALU_OUT_reg[9]), .SE(n176), 
        .CK(CLK), .RN(n48), .Q(ALU_OUT_reg[10]) );
  SDFFRQX2M \ALU_OUT_reg_reg[9]  ( .D(n103), .SI(ALU_OUT_reg[8]), .SE(n177), 
        .CK(CLK), .RN(n48), .Q(ALU_OUT_reg[9]) );
  SDFFRQX2M \ALU_OUT_reg_reg[8]  ( .D(n101), .SI(ALU_OUT_reg[7]), .SE(n173), 
        .CK(CLK), .RN(n48), .Q(ALU_OUT_reg[8]) );
  SDFFRQX2M \ALU_OUT_reg_reg[7]  ( .D(n99), .SI(ALU_OUT_reg[6]), .SE(n178), 
        .CK(CLK), .RN(n48), .Q(ALU_OUT_reg[7]) );
  SDFFRQX2M \ALU_OUT_reg_reg[6]  ( .D(n97), .SI(ALU_OUT_reg[5]), .SE(n164), 
        .CK(CLK), .RN(n44), .Q(ALU_OUT_reg[6]) );
  SDFFRQX2M \ALU_OUT_reg_reg[5]  ( .D(n95), .SI(ALU_OUT_reg[4]), .SE(n178), 
        .CK(CLK), .RN(n48), .Q(ALU_OUT_reg[5]) );
  SDFFRQX2M \ALU_OUT_reg_reg[4]  ( .D(n93), .SI(ALU_OUT_reg[3]), .SE(n174), 
        .CK(CLK), .RN(n49), .Q(ALU_OUT_reg[4]) );
  SDFFRQX2M \ALU_OUT_reg_reg[3]  ( .D(n91), .SI(ALU_OUT_reg[2]), .SE(n179), 
        .CK(CLK), .RN(RST), .Q(ALU_OUT_reg[3]) );
  SDFFRQX2M \ALU_OUT_reg_reg[2]  ( .D(n89), .SI(test_si2), .SE(n179), .CK(CLK), 
        .RN(n49), .Q(ALU_OUT_reg[2]) );
  SDFFRQX2M \ALU_OUT_reg_reg[1]  ( .D(n87), .SI(ALU_OUT_reg[0]), .SE(n176), 
        .CK(CLK), .RN(n49), .Q(ALU_OUT_reg[1]) );
  SDFFRQX2M \ALU_OUT_reg_reg[0]  ( .D(n85), .SI(test_si1), .SE(n179), .CK(CLK), 
        .RN(n49), .Q(ALU_OUT_reg[0]) );
  SDFFRQX2M \WR_addr_reg_reg[0]  ( .D(n133), .SI(RD_data_reg[7]), .SE(n166), 
        .CK(CLK), .RN(n44), .Q(WR_addr_reg[0]) );
  SDFFRQX2M \WR_addr_reg_reg[2]  ( .D(n137), .SI(WR_addr_reg[1]), .SE(n172), 
        .CK(CLK), .RN(n44), .Q(WR_addr_reg[2]) );
  SDFFRQX2M \WR_addr_reg_reg[1]  ( .D(n135), .SI(WR_addr_reg[0]), .SE(n177), 
        .CK(CLK), .RN(n44), .Q(WR_addr_reg[1]) );
  SDFFRQX2M \current_state_reg[3]  ( .D(next_state[3]), .SI(current_state[2]), 
        .SE(n173), .CK(CLK), .RN(n44), .Q(current_state[3]) );
  SDFFRQX2M \current_state_reg[1]  ( .D(next_state[1]), .SI(current_state[0]), 
        .SE(n173), .CK(CLK), .RN(n44), .Q(current_state[1]) );
  SDFFRQX2M \current_state_reg[2]  ( .D(next_state[2]), .SI(current_state[1]), 
        .SE(n176), .CK(CLK), .RN(n44), .Q(current_state[2]) );
  SDFFRQX2M \current_state_reg[0]  ( .D(next_state[0]), .SI(WR_addr_reg[3]), 
        .SE(n163), .CK(CLK), .RN(n44), .Q(current_state[0]) );
  OAI22X4M U5 ( .A0(n156), .A1(n54), .B0(n60), .B1(n80), .Y(
        Address_REG_file[2]) );
  NOR2X8M U6 ( .A(n27), .B(n150), .Y(ALU_EN) );
  INVX2M U7 ( .A(RX_P_DATA[1]), .Y(n157) );
  INVXLM U8 ( .A(Rd_D_Vld_REG_file), .Y(n32) );
  BUFX2M U9 ( .A(n159), .Y(Address_REG_file[0]) );
  OAI221X1M U10 ( .A0(n62), .A1(n80), .B0(n158), .B1(n54), .C0(n9), .Y(n159)
         );
  NOR2X4M U11 ( .A(n155), .B(n27), .Y(ALU_FUN[3]) );
  NOR2X2M U12 ( .A(n156), .B(n27), .Y(ALU_FUN[2]) );
  NOR2X6M U13 ( .A(n27), .B(n157), .Y(ALU_FUN[1]) );
  INVX2M U14 ( .A(current_state[2]), .Y(n58) );
  NAND2X4M U15 ( .A(n43), .B(current_state[0]), .Y(n3) );
  INVX2M U16 ( .A(RX_P_DATA[2]), .Y(n156) );
  INVX2M U17 ( .A(RX_P_DATA[3]), .Y(n155) );
  INVX2M U18 ( .A(RX_P_DATA[4]), .Y(n154) );
  INVX2M U19 ( .A(RdEn_REG_file), .Y(n54) );
  BUFX2M U20 ( .A(n79), .Y(n22) );
  INVX2M U21 ( .A(n26), .Y(n52) );
  CLKBUFX6M U22 ( .A(n49), .Y(n48) );
  CLKBUFX6M U23 ( .A(n49), .Y(n44) );
  NOR3X6M U24 ( .A(n12), .B(n58), .C(n150), .Y(RdEn_REG_file) );
  NAND3X2M U25 ( .A(n56), .B(n57), .C(n55), .Y(n12) );
  NOR2X2M U26 ( .A(n158), .B(n27), .Y(ALU_FUN[0]) );
  OAI22X1M U27 ( .A0(n155), .A1(n54), .B0(n59), .B1(n80), .Y(
        Address_REG_file[3]) );
  NOR3X4M U28 ( .A(n56), .B(n57), .C(n58), .Y(n43) );
  NAND3X2M U29 ( .A(n55), .B(n57), .C(n23), .Y(n9) );
  NOR2X2M U30 ( .A(n22), .B(n150), .Y(WrEn_REG_file) );
  NAND3X2M U31 ( .A(n18), .B(n19), .C(n3), .Y(wr_inc) );
  BUFX4M U32 ( .A(n2), .Y(n19) );
  NAND2X2M U33 ( .A(n81), .B(n55), .Y(n2) );
  AND3X2M U34 ( .A(n9), .B(n80), .C(n20), .Y(n79) );
  OAI222X1M U35 ( .A0(n18), .A1(n78), .B0(n149), .B1(n3), .C0(n70), .C1(n19), 
        .Y(TX_P_DATA[0]) );
  OAI222X1M U36 ( .A0(n18), .A1(n77), .B0(n148), .B1(n3), .C0(n69), .C1(n19), 
        .Y(TX_P_DATA[1]) );
  OAI222X1M U37 ( .A0(n18), .A1(n76), .B0(n147), .B1(n3), .C0(n68), .C1(n19), 
        .Y(TX_P_DATA[2]) );
  OAI222X1M U38 ( .A0(n18), .A1(n75), .B0(n146), .B1(n3), .C0(n67), .C1(n19), 
        .Y(TX_P_DATA[3]) );
  OAI222X1M U39 ( .A0(n18), .A1(n74), .B0(n145), .B1(n3), .C0(n66), .C1(n19), 
        .Y(TX_P_DATA[4]) );
  OAI222X1M U40 ( .A0(n18), .A1(n73), .B0(n144), .B1(n3), .C0(n65), .C1(n19), 
        .Y(TX_P_DATA[5]) );
  OAI222X1M U41 ( .A0(n18), .A1(n72), .B0(n83), .B1(n3), .C0(n64), .C1(n19), 
        .Y(TX_P_DATA[6]) );
  OAI222X1M U42 ( .A0(n18), .A1(n71), .B0(n82), .B1(n3), .C0(n63), .C1(n19), 
        .Y(TX_P_DATA[7]) );
  NOR3X4M U43 ( .A(n155), .B(n150), .C(n151), .Y(n34) );
  NOR2X2M U44 ( .A(n22), .B(n157), .Y(Wr_D_REG_file[1]) );
  NOR2X2M U45 ( .A(n22), .B(n156), .Y(Wr_D_REG_file[2]) );
  NOR2X2M U46 ( .A(n79), .B(n155), .Y(Wr_D_REG_file[3]) );
  NOR2X2M U47 ( .A(n79), .B(n154), .Y(Wr_D_REG_file[4]) );
  NOR2X2M U48 ( .A(n79), .B(n153), .Y(Wr_D_REG_file[5]) );
  NOR2X2M U49 ( .A(n79), .B(n152), .Y(Wr_D_REG_file[6]) );
  NOR2X2M U50 ( .A(n79), .B(n151), .Y(Wr_D_REG_file[7]) );
  NOR2X2M U51 ( .A(n22), .B(n158), .Y(Wr_D_REG_file[0]) );
  OAI21X2M U52 ( .A0(n18), .A1(n51), .B0(n3), .Y(n31) );
  INVX2M U53 ( .A(n25), .Y(n53) );
  NOR2BX2M U54 ( .AN(n46), .B(n58), .Y(n7) );
  OAI22X1M U55 ( .A0(n53), .A1(n62), .B0(n158), .B1(n25), .Y(n133) );
  OAI22X1M U56 ( .A0(n53), .A1(n61), .B0(n157), .B1(n25), .Y(n135) );
  OAI22X1M U57 ( .A0(n53), .A1(n60), .B0(n156), .B1(n25), .Y(n137) );
  OAI22X1M U58 ( .A0(n53), .A1(n59), .B0(n155), .B1(n25), .Y(n139) );
  OAI211X2M U59 ( .A0(n150), .A1(n20), .B0(n5), .C0(n21), .Y(next_state[1]) );
  AOI31X2M U60 ( .A0(n150), .A1(n57), .A2(n23), .B0(n24), .Y(n21) );
  NAND2X2M U61 ( .A(n25), .B(n9), .Y(n24) );
  NAND2X2M U62 ( .A(n43), .B(n55), .Y(n26) );
  AND3X2M U63 ( .A(n26), .B(n27), .C(n28), .Y(n5) );
  AOI21X2M U64 ( .A0(n29), .A1(n30), .B0(n31), .Y(n28) );
  NOR4X1M U65 ( .A(n156), .B(n152), .C(n158), .D(n154), .Y(n29) );
  AND4X2M U66 ( .A(n153), .B(n157), .C(n34), .D(n35), .Y(n30) );
  NAND3BX2M U67 ( .AN(n4), .B(n5), .C(n6), .Y(next_state[3]) );
  AOI2BB2XLM U68 ( .B0(n7), .B1(n51), .A0N(n9), .A1N(n150), .Y(n6) );
  CLKBUFX6M U69 ( .A(ALU_OUT_Vld), .Y(n37) );
  BUFX4M U70 ( .A(ALU_OUT_Vld), .Y(n36) );
  INVX4M U71 ( .A(n32), .Y(n33) );
  INVX2M U72 ( .A(n50), .Y(n49) );
  INVX2M U73 ( .A(RST), .Y(n50) );
  NAND3X4M U74 ( .A(n23), .B(n57), .C(current_state[0]), .Y(n80) );
  INVX4M U75 ( .A(RX_D_Vld), .Y(n150) );
  INVX4M U76 ( .A(current_state[0]), .Y(n55) );
  NOR2X4M U77 ( .A(n56), .B(current_state[2]), .Y(n23) );
  INVX4M U78 ( .A(current_state[3]), .Y(n57) );
  INVX2M U79 ( .A(current_state[1]), .Y(n56) );
  NAND3X4M U80 ( .A(current_state[3]), .B(n55), .C(n23), .Y(n27) );
  INVX2M U81 ( .A(WR_addr_reg[1]), .Y(n61) );
  INVX4M U82 ( .A(RX_P_DATA[0]), .Y(n158) );
  NOR3X4M U83 ( .A(current_state[1]), .B(current_state[2]), .C(n57), .Y(n81)
         );
  NAND2X2M U84 ( .A(current_state[0]), .B(n81), .Y(n20) );
  INVX2M U85 ( .A(WR_addr_reg[2]), .Y(n60) );
  NOR2X2M U86 ( .A(n12), .B(current_state[2]), .Y(n35) );
  OAI211X2M U87 ( .A0(n58), .A1(n12), .B0(n13), .C0(n14), .Y(next_state[2]) );
  OAI2B1X2M U88 ( .A1N(n3), .A0(n7), .B0(FIFO_FULL), .Y(n13) );
  AOI211X2M U89 ( .A0(n15), .A1(n16), .B0(ALU_EN), .C0(n52), .Y(n14) );
  NOR2X2M U90 ( .A(n158), .B(n154), .Y(n15) );
  NAND3X2M U91 ( .A(n38), .B(n39), .C(n40), .Y(next_state[0]) );
  AOI31X2M U92 ( .A0(n58), .A1(n57), .A2(n45), .B0(RdEn_REG_file), .Y(n39) );
  AOI211X2M U93 ( .A0(ALU_OUT_Vld), .A1(n52), .B0(n4), .C0(n31), .Y(n40) );
  AOI32X1M U94 ( .A0(n158), .A1(n154), .A2(n16), .B0(n7), .B1(FIFO_FULL), .Y(
        n38) );
  BUFX4M U95 ( .A(n1), .Y(n18) );
  NAND3X2M U96 ( .A(n23), .B(current_state[3]), .C(current_state[0]), .Y(n1)
         );
  AND4X2M U97 ( .A(RX_P_DATA[1]), .B(n35), .C(RX_P_DATA[5]), .D(n47), .Y(n16)
         );
  NOR3BX2M U98 ( .AN(n34), .B(RX_P_DATA[6]), .C(RX_P_DATA[2]), .Y(n47) );
  INVX2M U99 ( .A(WR_addr_reg[0]), .Y(n62) );
  NAND3X4M U100 ( .A(RX_D_Vld), .B(n58), .C(n46), .Y(n25) );
  NOR3X4M U101 ( .A(current_state[1]), .B(current_state[3]), .C(n55), .Y(n46)
         );
  OAI22X2M U102 ( .A0(RX_D_Vld), .A1(n20), .B0(n41), .B1(n42), .Y(n4) );
  NAND4X2M U103 ( .A(n158), .B(n157), .C(n154), .D(n153), .Y(n41) );
  NAND4X2M U104 ( .A(RX_P_DATA[6]), .B(RX_P_DATA[2]), .C(n35), .D(n34), .Y(n42) );
  AOI21X2M U105 ( .A0(RX_D_Vld), .A1(current_state[1]), .B0(n55), .Y(n45) );
  INVX2M U106 ( .A(RX_P_DATA[5]), .Y(n153) );
  INVX2M U107 ( .A(RX_P_DATA[7]), .Y(n151) );
  INVX2M U108 ( .A(WR_addr_reg[3]), .Y(n59) );
  INVX2M U109 ( .A(RD_data_reg[0]), .Y(n70) );
  INVX2M U110 ( .A(RD_data_reg[1]), .Y(n69) );
  INVX2M U111 ( .A(RD_data_reg[2]), .Y(n68) );
  INVX2M U112 ( .A(RD_data_reg[3]), .Y(n67) );
  INVX2M U113 ( .A(RD_data_reg[4]), .Y(n66) );
  INVX2M U114 ( .A(RD_data_reg[5]), .Y(n65) );
  INVX2M U115 ( .A(RD_data_reg[6]), .Y(n64) );
  INVX2M U116 ( .A(RD_data_reg[7]), .Y(n63) );
  INVX2M U117 ( .A(ALU_OUT_reg[0]), .Y(n149) );
  INVX2M U118 ( .A(ALU_OUT_reg[1]), .Y(n148) );
  INVX2M U119 ( .A(ALU_OUT_reg[2]), .Y(n147) );
  INVX2M U120 ( .A(ALU_OUT_reg[3]), .Y(n146) );
  INVX2M U122 ( .A(ALU_OUT_reg[4]), .Y(n145) );
  INVX2M U123 ( .A(ALU_OUT_reg[5]), .Y(n144) );
  INVX2M U124 ( .A(ALU_OUT_reg[6]), .Y(n83) );
  INVX2M U125 ( .A(ALU_OUT_reg[7]), .Y(n82) );
  INVX2M U126 ( .A(ALU_OUT_reg[8]), .Y(n78) );
  INVX2M U127 ( .A(ALU_OUT_reg[9]), .Y(n77) );
  INVX2M U128 ( .A(ALU_OUT_reg[10]), .Y(n76) );
  INVX2M U129 ( .A(ALU_OUT_reg[11]), .Y(n75) );
  INVX2M U130 ( .A(ALU_OUT_reg[12]), .Y(n74) );
  INVX2M U131 ( .A(ALU_OUT_reg[13]), .Y(n73) );
  INVX2M U132 ( .A(ALU_OUT_reg[14]), .Y(n72) );
  INVX2M U133 ( .A(ALU_OUT_reg[15]), .Y(n71) );
  OAI2BB2X1M U134 ( .B0(n37), .B1(n149), .A0N(ALU_OUT[0]), .A1N(ALU_OUT_Vld), 
        .Y(n85) );
  OAI2BB2X1M U135 ( .B0(n37), .B1(n148), .A0N(ALU_OUT[1]), .A1N(ALU_OUT_Vld), 
        .Y(n87) );
  OAI2BB2X1M U136 ( .B0(n37), .B1(n147), .A0N(ALU_OUT[2]), .A1N(n37), .Y(n89)
         );
  OAI2BB2X1M U137 ( .B0(n37), .B1(n146), .A0N(ALU_OUT[3]), .A1N(n37), .Y(n91)
         );
  OAI2BB2X1M U138 ( .B0(n36), .B1(n145), .A0N(ALU_OUT[4]), .A1N(n37), .Y(n93)
         );
  OAI2BB2X1M U139 ( .B0(n36), .B1(n144), .A0N(ALU_OUT[5]), .A1N(n37), .Y(n95)
         );
  OAI2BB2X1M U140 ( .B0(n36), .B1(n83), .A0N(ALU_OUT[6]), .A1N(n37), .Y(n97)
         );
  OAI2BB2X1M U141 ( .B0(n36), .B1(n82), .A0N(ALU_OUT[7]), .A1N(n37), .Y(n99)
         );
  OAI2BB2X1M U142 ( .B0(n36), .B1(n78), .A0N(ALU_OUT[8]), .A1N(n37), .Y(n101)
         );
  OAI2BB2X1M U143 ( .B0(n36), .B1(n77), .A0N(ALU_OUT[9]), .A1N(n37), .Y(n103)
         );
  OAI2BB2X1M U144 ( .B0(n36), .B1(n76), .A0N(ALU_OUT[10]), .A1N(n37), .Y(n105)
         );
  OAI2BB2X1M U145 ( .B0(n36), .B1(n75), .A0N(ALU_OUT[11]), .A1N(n37), .Y(n107)
         );
  OAI2BB2X1M U178 ( .B0(n36), .B1(n74), .A0N(ALU_OUT[12]), .A1N(n37), .Y(n109)
         );
  OAI2BB2X1M U179 ( .B0(n36), .B1(n73), .A0N(ALU_OUT[13]), .A1N(n37), .Y(n111)
         );
  OAI2BB2X1M U180 ( .B0(n36), .B1(n72), .A0N(ALU_OUT[14]), .A1N(ALU_OUT_Vld), 
        .Y(n113) );
  OAI2BB2X1M U181 ( .B0(n36), .B1(n71), .A0N(ALU_OUT[15]), .A1N(n37), .Y(n115)
         );
  OAI2BB2X1M U182 ( .B0(n33), .B1(n70), .A0N(n33), .A1N(Rd_D_REG_file[0]), .Y(
        n117) );
  OAI2BB2X1M U183 ( .B0(Rd_D_Vld_REG_file), .B1(n69), .A0N(Rd_D_REG_file[1]), 
        .A1N(n33), .Y(n119) );
  OAI2BB2X1M U184 ( .B0(n33), .B1(n68), .A0N(Rd_D_REG_file[2]), .A1N(
        Rd_D_Vld_REG_file), .Y(n121) );
  OAI2BB2X1M U185 ( .B0(Rd_D_Vld_REG_file), .B1(n67), .A0N(Rd_D_REG_file[3]), 
        .A1N(n33), .Y(n123) );
  OAI2BB2X1M U186 ( .B0(n33), .B1(n66), .A0N(Rd_D_REG_file[4]), .A1N(
        Rd_D_Vld_REG_file), .Y(n125) );
  OAI2BB2X1M U187 ( .B0(n33), .B1(n65), .A0N(Rd_D_REG_file[5]), .A1N(n33), .Y(
        n127) );
  OAI2BB2X1M U188 ( .B0(n33), .B1(n64), .A0N(Rd_D_REG_file[6]), .A1N(
        Rd_D_Vld_REG_file), .Y(n129) );
  OAI2BB2X1M U189 ( .B0(n33), .B1(n63), .A0N(Rd_D_REG_file[7]), .A1N(n33), .Y(
        n131) );
  INVX2M U190 ( .A(RX_P_DATA[6]), .Y(n152) );
  INVX2M U191 ( .A(FIFO_FULL), .Y(n51) );
  BUFX2M U192 ( .A(ALU_EN), .Y(GATE_EN) );
  DLY1X1M U193 ( .A(n170), .Y(n163) );
  DLY1X1M U194 ( .A(n168), .Y(n164) );
  DLY1X1M U195 ( .A(n167), .Y(n165) );
  DLY1X1M U196 ( .A(n169), .Y(n166) );
  DLY1X1M U197 ( .A(n175), .Y(n167) );
  DLY1X1M U198 ( .A(n175), .Y(n168) );
  DLY1X1M U199 ( .A(n175), .Y(n169) );
  DLY1X1M U200 ( .A(n175), .Y(n170) );
  DLY1X1M U201 ( .A(n168), .Y(n171) );
  DLY1X1M U202 ( .A(n167), .Y(n172) );
  DLY1X1M U203 ( .A(n170), .Y(n173) );
  DLY1X1M U204 ( .A(n169), .Y(n174) );
  DLY1X1M U205 ( .A(test_se), .Y(n175) );
  DLY1X1M U206 ( .A(n170), .Y(n176) );
  DLY1X1M U207 ( .A(n168), .Y(n177) );
  DLY1X1M U208 ( .A(n167), .Y(n178) );
  DLY1X1M U209 ( .A(n169), .Y(n179) );
  INVX2M U3 ( .A(1'b0), .Y(CLK_DIV_EN) );
endmodule


module ALU_ALU_FUN_WIDTH4_ALU_OUT_WIDTH16_ALU_IN_WIDTH8_DW_div_uns_0 ( a, b, 
        quotient, remainder, divide_by_0 );
  input [7:0] a;
  input [7:0] b;
  output [7:0] quotient;
  output [7:0] remainder;
  output divide_by_0;
  wire   \u_div/SumTmp[1][0] , \u_div/SumTmp[1][1] , \u_div/SumTmp[1][2] ,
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
         \u_div/PartRem[7][1] , n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11,
         n12;

  ADDFX2M \u_div/u_fa_PartRem_0_6_1  ( .A(\u_div/PartRem[7][1] ), .B(n8), .CI(
        \u_div/CryTmp[6][1] ), .CO(\u_div/CryTmp[6][2] ), .S(
        \u_div/SumTmp[6][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_2_5  ( .A(\u_div/PartRem[3][5] ), .B(n4), .CI(
        \u_div/CryTmp[2][5] ), .CO(\u_div/CryTmp[2][6] ), .S(
        \u_div/SumTmp[2][5] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_4_3  ( .A(\u_div/PartRem[5][3] ), .B(n6), .CI(
        \u_div/CryTmp[4][3] ), .CO(\u_div/CryTmp[4][4] ), .S(
        \u_div/SumTmp[4][3] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_5_2  ( .A(\u_div/PartRem[6][2] ), .B(n7), .CI(
        \u_div/CryTmp[5][2] ), .CO(\u_div/CryTmp[5][3] ), .S(
        \u_div/SumTmp[5][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_3_4  ( .A(\u_div/PartRem[4][4] ), .B(n5), .CI(
        \u_div/CryTmp[3][4] ), .CO(\u_div/CryTmp[3][5] ), .S(
        \u_div/SumTmp[3][4] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_5  ( .A(\u_div/PartRem[1][5] ), .B(n4), .CI(
        \u_div/CryTmp[0][5] ), .CO(\u_div/CryTmp[0][6] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_6  ( .A(\u_div/PartRem[1][6] ), .B(n3), .CI(
        \u_div/CryTmp[0][6] ), .CO(\u_div/CryTmp[0][7] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_3  ( .A(\u_div/PartRem[1][3] ), .B(n6), .CI(
        \u_div/CryTmp[0][3] ), .CO(\u_div/CryTmp[0][4] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_4  ( .A(\u_div/PartRem[1][4] ), .B(n5), .CI(
        \u_div/CryTmp[0][4] ), .CO(\u_div/CryTmp[0][5] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_1_5  ( .A(\u_div/PartRem[2][5] ), .B(n4), .CI(
        \u_div/CryTmp[1][5] ), .CO(\u_div/CryTmp[1][6] ), .S(
        \u_div/SumTmp[1][5] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_1_4  ( .A(\u_div/PartRem[2][4] ), .B(n5), .CI(
        \u_div/CryTmp[1][4] ), .CO(\u_div/CryTmp[1][5] ), .S(
        \u_div/SumTmp[1][4] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_2_4  ( .A(\u_div/PartRem[3][4] ), .B(n5), .CI(
        \u_div/CryTmp[2][4] ), .CO(\u_div/CryTmp[2][5] ), .S(
        \u_div/SumTmp[2][4] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_1_3  ( .A(\u_div/PartRem[2][3] ), .B(n6), .CI(
        \u_div/CryTmp[1][3] ), .CO(\u_div/CryTmp[1][4] ), .S(
        \u_div/SumTmp[1][3] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_2_3  ( .A(\u_div/PartRem[3][3] ), .B(n6), .CI(
        \u_div/CryTmp[2][3] ), .CO(\u_div/CryTmp[2][4] ), .S(
        \u_div/SumTmp[2][3] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_3_3  ( .A(\u_div/PartRem[4][3] ), .B(n6), .CI(
        \u_div/CryTmp[3][3] ), .CO(\u_div/CryTmp[3][4] ), .S(
        \u_div/SumTmp[3][3] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_1  ( .A(\u_div/PartRem[1][1] ), .B(n8), .CI(
        \u_div/CryTmp[0][1] ), .CO(\u_div/CryTmp[0][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_2  ( .A(\u_div/PartRem[1][2] ), .B(n7), .CI(
        \u_div/CryTmp[0][2] ), .CO(\u_div/CryTmp[0][3] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_1_2  ( .A(\u_div/PartRem[2][2] ), .B(n7), .CI(
        \u_div/CryTmp[1][2] ), .CO(\u_div/CryTmp[1][3] ), .S(
        \u_div/SumTmp[1][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_2_2  ( .A(\u_div/PartRem[3][2] ), .B(n7), .CI(
        \u_div/CryTmp[2][2] ), .CO(\u_div/CryTmp[2][3] ), .S(
        \u_div/SumTmp[2][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_3_2  ( .A(\u_div/PartRem[4][2] ), .B(n7), .CI(
        \u_div/CryTmp[3][2] ), .CO(\u_div/CryTmp[3][3] ), .S(
        \u_div/SumTmp[3][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_4_2  ( .A(\u_div/PartRem[5][2] ), .B(n7), .CI(
        \u_div/CryTmp[4][2] ), .CO(\u_div/CryTmp[4][3] ), .S(
        \u_div/SumTmp[4][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_1_1  ( .A(\u_div/PartRem[2][1] ), .B(n8), .CI(
        \u_div/CryTmp[1][1] ), .CO(\u_div/CryTmp[1][2] ), .S(
        \u_div/SumTmp[1][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_2_1  ( .A(\u_div/PartRem[3][1] ), .B(n8), .CI(
        \u_div/CryTmp[2][1] ), .CO(\u_div/CryTmp[2][2] ), .S(
        \u_div/SumTmp[2][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_3_1  ( .A(\u_div/PartRem[4][1] ), .B(n8), .CI(
        \u_div/CryTmp[3][1] ), .CO(\u_div/CryTmp[3][2] ), .S(
        \u_div/SumTmp[3][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_4_1  ( .A(\u_div/PartRem[5][1] ), .B(n8), .CI(
        \u_div/CryTmp[4][1] ), .CO(\u_div/CryTmp[4][2] ), .S(
        \u_div/SumTmp[4][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_5_1  ( .A(\u_div/PartRem[6][1] ), .B(n8), .CI(
        \u_div/CryTmp[5][1] ), .CO(\u_div/CryTmp[5][2] ), .S(
        \u_div/SumTmp[5][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_1_6  ( .A(\u_div/PartRem[2][6] ), .B(n3), .CI(
        \u_div/CryTmp[1][6] ), .CO(\u_div/CryTmp[1][7] ), .S(
        \u_div/SumTmp[1][6] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_7  ( .A(\u_div/PartRem[1][7] ), .B(n2), .CI(
        \u_div/CryTmp[0][7] ), .CO(quotient[0]) );
  CLKAND2X4M U2 ( .A(\u_div/CryTmp[2][6] ), .B(n12), .Y(quotient[2]) );
  CLKAND2X4M U3 ( .A(\u_div/CryTmp[1][7] ), .B(n2), .Y(quotient[1]) );
  AND2X2M U4 ( .A(\u_div/CryTmp[4][4] ), .B(n11), .Y(quotient[4]) );
  MX2XLM U5 ( .A(\u_div/PartRem[3][1] ), .B(\u_div/SumTmp[2][1] ), .S0(
        quotient[2]), .Y(\u_div/PartRem[2][2] ) );
  MX2XLM U6 ( .A(\u_div/PartRem[5][1] ), .B(\u_div/SumTmp[4][1] ), .S0(
        quotient[4]), .Y(\u_div/PartRem[4][2] ) );
  MX2XLM U7 ( .A(\u_div/PartRem[6][1] ), .B(\u_div/SumTmp[5][1] ), .S0(
        quotient[5]), .Y(\u_div/PartRem[5][2] ) );
  MX2XLM U8 ( .A(\u_div/PartRem[3][2] ), .B(\u_div/SumTmp[2][2] ), .S0(
        quotient[2]), .Y(\u_div/PartRem[2][3] ) );
  MX2XLM U9 ( .A(\u_div/PartRem[3][3] ), .B(\u_div/SumTmp[2][3] ), .S0(
        quotient[2]), .Y(\u_div/PartRem[2][4] ) );
  MX2XLM U10 ( .A(\u_div/PartRem[3][4] ), .B(\u_div/SumTmp[2][4] ), .S0(
        quotient[2]), .Y(\u_div/PartRem[2][5] ) );
  MX2XLM U11 ( .A(\u_div/PartRem[5][2] ), .B(\u_div/SumTmp[4][2] ), .S0(
        quotient[4]), .Y(\u_div/PartRem[4][3] ) );
  MX2XLM U12 ( .A(\u_div/PartRem[5][3] ), .B(\u_div/SumTmp[4][3] ), .S0(
        quotient[4]), .Y(\u_div/PartRem[4][4] ) );
  MX2XLM U13 ( .A(\u_div/PartRem[6][2] ), .B(\u_div/SumTmp[5][2] ), .S0(
        quotient[5]), .Y(\u_div/PartRem[5][3] ) );
  MX2XLM U14 ( .A(\u_div/PartRem[3][5] ), .B(\u_div/SumTmp[2][5] ), .S0(
        quotient[2]), .Y(\u_div/PartRem[2][6] ) );
  AND3X2M U15 ( .A(n12), .B(n4), .C(\u_div/CryTmp[3][5] ), .Y(quotient[3]) );
  NOR2X2M U16 ( .A(b[6]), .B(b[7]), .Y(n12) );
  INVX2M U17 ( .A(b[4]), .Y(n5) );
  INVX2M U18 ( .A(b[3]), .Y(n6) );
  OR2X2M U19 ( .A(a[7]), .B(n9), .Y(\u_div/CryTmp[7][1] ) );
  XNOR2X2M U20 ( .A(n9), .B(a[2]), .Y(\u_div/SumTmp[2][0] ) );
  XNOR2X2M U21 ( .A(n9), .B(a[3]), .Y(\u_div/SumTmp[3][0] ) );
  XNOR2X2M U22 ( .A(n9), .B(a[4]), .Y(\u_div/SumTmp[4][0] ) );
  XNOR2X2M U23 ( .A(n9), .B(a[5]), .Y(\u_div/SumTmp[5][0] ) );
  XNOR2X2M U24 ( .A(n9), .B(a[6]), .Y(\u_div/SumTmp[6][0] ) );
  XNOR2X2M U25 ( .A(n9), .B(a[7]), .Y(\u_div/SumTmp[7][0] ) );
  XNOR2X2M U26 ( .A(n9), .B(a[1]), .Y(\u_div/SumTmp[1][0] ) );
  OR2X2M U27 ( .A(a[5]), .B(n9), .Y(\u_div/CryTmp[5][1] ) );
  OR2X2M U28 ( .A(a[4]), .B(n9), .Y(\u_div/CryTmp[4][1] ) );
  OR2X2M U29 ( .A(a[3]), .B(n9), .Y(\u_div/CryTmp[3][1] ) );
  OR2X2M U30 ( .A(a[2]), .B(n9), .Y(\u_div/CryTmp[2][1] ) );
  OR2X2M U31 ( .A(a[1]), .B(n9), .Y(\u_div/CryTmp[1][1] ) );
  OR2X2M U33 ( .A(a[6]), .B(n9), .Y(\u_div/CryTmp[6][1] ) );
  INVX2M U34 ( .A(b[6]), .Y(n3) );
  INVX2M U35 ( .A(a[0]), .Y(n1) );
  INVX4M U36 ( .A(b[1]), .Y(n8) );
  INVX2M U38 ( .A(b[5]), .Y(n4) );
  INVX2M U39 ( .A(b[7]), .Y(n2) );
  CLKMX2X2M U40 ( .A(\u_div/PartRem[2][6] ), .B(\u_div/SumTmp[1][6] ), .S0(
        quotient[1]), .Y(\u_div/PartRem[1][7] ) );
  CLKMX2X2M U41 ( .A(\u_div/PartRem[4][4] ), .B(\u_div/SumTmp[3][4] ), .S0(
        quotient[3]), .Y(\u_div/PartRem[3][5] ) );
  CLKMX2X2M U42 ( .A(\u_div/PartRem[7][1] ), .B(\u_div/SumTmp[6][1] ), .S0(
        quotient[6]), .Y(\u_div/PartRem[6][2] ) );
  CLKMX2X2M U43 ( .A(a[7]), .B(\u_div/SumTmp[7][0] ), .S0(quotient[7]), .Y(
        \u_div/PartRem[7][1] ) );
  CLKMX2X2M U44 ( .A(\u_div/PartRem[2][5] ), .B(\u_div/SumTmp[1][5] ), .S0(
        quotient[1]), .Y(\u_div/PartRem[1][6] ) );
  CLKMX2X2M U45 ( .A(\u_div/PartRem[4][3] ), .B(\u_div/SumTmp[3][3] ), .S0(
        quotient[3]), .Y(\u_div/PartRem[3][4] ) );
  CLKMX2X2M U46 ( .A(a[6]), .B(\u_div/SumTmp[6][0] ), .S0(quotient[6]), .Y(
        \u_div/PartRem[6][1] ) );
  CLKMX2X2M U47 ( .A(\u_div/PartRem[2][4] ), .B(\u_div/SumTmp[1][4] ), .S0(
        quotient[1]), .Y(\u_div/PartRem[1][5] ) );
  CLKMX2X2M U48 ( .A(\u_div/PartRem[4][2] ), .B(\u_div/SumTmp[3][2] ), .S0(
        quotient[3]), .Y(\u_div/PartRem[3][3] ) );
  CLKMX2X2M U49 ( .A(a[5]), .B(\u_div/SumTmp[5][0] ), .S0(quotient[5]), .Y(
        \u_div/PartRem[5][1] ) );
  CLKMX2X2M U50 ( .A(\u_div/PartRem[2][3] ), .B(\u_div/SumTmp[1][3] ), .S0(
        quotient[1]), .Y(\u_div/PartRem[1][4] ) );
  CLKMX2X2M U51 ( .A(\u_div/PartRem[4][1] ), .B(\u_div/SumTmp[3][1] ), .S0(
        quotient[3]), .Y(\u_div/PartRem[3][2] ) );
  CLKMX2X2M U52 ( .A(a[4]), .B(\u_div/SumTmp[4][0] ), .S0(quotient[4]), .Y(
        \u_div/PartRem[4][1] ) );
  CLKMX2X2M U53 ( .A(\u_div/PartRem[2][2] ), .B(\u_div/SumTmp[1][2] ), .S0(
        quotient[1]), .Y(\u_div/PartRem[1][3] ) );
  CLKMX2X2M U54 ( .A(a[3]), .B(\u_div/SumTmp[3][0] ), .S0(quotient[3]), .Y(
        \u_div/PartRem[3][1] ) );
  CLKMX2X2M U55 ( .A(\u_div/PartRem[2][1] ), .B(\u_div/SumTmp[1][1] ), .S0(
        quotient[1]), .Y(\u_div/PartRem[1][2] ) );
  CLKMX2X2M U56 ( .A(a[2]), .B(\u_div/SumTmp[2][0] ), .S0(quotient[2]), .Y(
        \u_div/PartRem[2][1] ) );
  CLKMX2X2M U57 ( .A(a[1]), .B(\u_div/SumTmp[1][0] ), .S0(quotient[1]), .Y(
        \u_div/PartRem[1][1] ) );
  AND4X1M U58 ( .A(\u_div/CryTmp[7][1] ), .B(n10), .C(n8), .D(n7), .Y(
        quotient[7]) );
  AND3X1M U59 ( .A(n10), .B(n7), .C(\u_div/CryTmp[6][2] ), .Y(quotient[6]) );
  AND2X1M U60 ( .A(\u_div/CryTmp[5][3] ), .B(n10), .Y(quotient[5]) );
  AND2X1M U61 ( .A(n11), .B(n6), .Y(n10) );
  AND3X1M U62 ( .A(n12), .B(n5), .C(n4), .Y(n11) );
  INVX6M U1 ( .A(b[0]), .Y(n9) );
  INVX4M U32 ( .A(b[2]), .Y(n7) );
  NAND2XLM U37 ( .A(b[0]), .B(n1), .Y(\u_div/CryTmp[0][1] ) );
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

  ADDFX2M U2_1 ( .A(A[1]), .B(n7), .CI(carry[1]), .CO(carry[2]), .S(DIFF[1])
         );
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
  ADDFX2M U2_6 ( .A(A[6]), .B(n2), .CI(carry[6]), .CO(carry[7]), .S(DIFF[6])
         );
  XNOR2X2M U1 ( .A(n8), .B(A[0]), .Y(DIFF[0]) );
  INVX2M U2 ( .A(B[6]), .Y(n2) );
  INVX2M U5 ( .A(B[3]), .Y(n5) );
  INVX2M U6 ( .A(B[4]), .Y(n4) );
  INVX2M U7 ( .A(B[5]), .Y(n3) );
  INVX2M U8 ( .A(B[7]), .Y(n1) );
  INVX2M U9 ( .A(B[1]), .Y(n7) );
  OR2X2M U10 ( .A(A[0]), .B(n8), .Y(carry[1]) );
  CLKINVX1M U11 ( .A(carry[8]), .Y(DIFF[8]) );
  INVXLM U3 ( .A(B[2]), .Y(n6) );
  INVXLM U4 ( .A(B[0]), .Y(n8) );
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
  ADDFX2M U1_7 ( .A(A[7]), .B(B[7]), .CI(carry[7]), .CO(SUM[8]), .S(SUM[7]) );
  ADDFX2M U1_1 ( .A(A[1]), .B(B[1]), .CI(n1), .CO(carry[2]), .S(SUM[1]) );
  ADDFX2M U1_6 ( .A(A[6]), .B(B[6]), .CI(carry[6]), .CO(carry[7]), .S(SUM[6])
         );
  XOR2XLM U1 ( .A(B[0]), .B(A[0]), .Y(SUM[0]) );
  AND2X1M U2 ( .A(B[0]), .B(A[0]), .Y(n1) );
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

  ADDFX2M S5_6 ( .A(\ab[7][6] ), .B(\CARRYB[6][6] ), .CI(\ab[6][7] ), .CO(
        \CARRYB[7][6] ), .S(\SUMB[7][6] ) );
  ADDFX2M S3_6_6 ( .A(\ab[6][6] ), .B(\CARRYB[5][6] ), .CI(\ab[5][7] ), .CO(
        \CARRYB[6][6] ), .S(\SUMB[6][6] ) );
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
  CLKXOR2X2M U10 ( .A(\CARRYB[7][2] ), .B(\SUMB[7][3] ), .Y(\A1[8] ) );
  AND2X2M U11 ( .A(\CARRYB[7][1] ), .B(\SUMB[7][2] ), .Y(n11) );
  CLKXOR2X2M U12 ( .A(\CARRYB[7][1] ), .B(\SUMB[7][2] ), .Y(\A1[7] ) );
  CLKXOR2X2M U13 ( .A(\CARRYB[7][3] ), .B(\SUMB[7][4] ), .Y(\A1[9] ) );
  AND2X2M U14 ( .A(\CARRYB[7][0] ), .B(\SUMB[7][1] ), .Y(n12) );
  AND2X2M U15 ( .A(\CARRYB[7][2] ), .B(\SUMB[7][3] ), .Y(n13) );
  CLKXOR2X2M U16 ( .A(\CARRYB[7][4] ), .B(\SUMB[7][5] ), .Y(\A1[10] ) );
  CLKXOR2X2M U17 ( .A(\CARRYB[7][5] ), .B(\SUMB[7][6] ), .Y(\A1[11] ) );
  AND2X2M U18 ( .A(\CARRYB[7][3] ), .B(\SUMB[7][4] ), .Y(n14) );
  AND2X2M U19 ( .A(\CARRYB[7][4] ), .B(\SUMB[7][5] ), .Y(n15) );
  CLKXOR2X2M U20 ( .A(\CARRYB[7][6] ), .B(\ab[7][7] ), .Y(\A1[12] ) );
  AND2X2M U21 ( .A(\CARRYB[7][5] ), .B(\SUMB[7][6] ), .Y(n16) );
  CLKXOR2X2M U22 ( .A(\CARRYB[7][0] ), .B(\SUMB[7][1] ), .Y(\A1[6] ) );
  XOR2XLM U23 ( .A(\ab[1][0] ), .B(\ab[0][1] ), .Y(PRODUCT[1]) );
  XOR2XLM U24 ( .A(\ab[1][3] ), .B(\ab[0][4] ), .Y(\SUMB[1][3] ) );
  XOR2XLM U25 ( .A(\ab[1][4] ), .B(\ab[0][5] ), .Y(\SUMB[1][4] ) );
  XOR2XLM U26 ( .A(\ab[1][5] ), .B(\ab[0][6] ), .Y(\SUMB[1][5] ) );
  XOR2XLM U27 ( .A(\ab[1][6] ), .B(\ab[0][7] ), .Y(\SUMB[1][6] ) );
  INVX4M U28 ( .A(B[6]), .Y(n18) );
  INVX4M U29 ( .A(A[0]), .Y(n32) );
  INVX4M U30 ( .A(A[1]), .Y(n31) );
  INVX4M U31 ( .A(A[2]), .Y(n30) );
  XOR2XLM U32 ( .A(\ab[1][1] ), .B(\ab[0][2] ), .Y(\SUMB[1][1] ) );
  XOR2XLM U33 ( .A(\ab[1][2] ), .B(\ab[0][3] ), .Y(\SUMB[1][2] ) );
  INVX4M U34 ( .A(A[3]), .Y(n29) );
  INVX4M U35 ( .A(A[4]), .Y(n28) );
  INVX4M U36 ( .A(A[5]), .Y(n27) );
  INVX4M U37 ( .A(A[7]), .Y(n25) );
  INVX4M U38 ( .A(A[6]), .Y(n26) );
  INVX4M U39 ( .A(B[7]), .Y(n17) );
  INVX4M U40 ( .A(B[4]), .Y(n20) );
  INVX4M U41 ( .A(B[5]), .Y(n19) );
  INVX4M U42 ( .A(B[3]), .Y(n21) );
  INVX4M U44 ( .A(B[1]), .Y(n23) );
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
  ALU_ALU_FUN_WIDTH4_ALU_OUT_WIDTH16_ALU_IN_WIDTH8_DW01_add_1 FS_1 ( .A({1'b0, 
        \A1[12] , \A1[11] , \A1[10] , \A1[9] , \A1[8] , \A1[7] , \A1[6] , 
        \SUMB[7][0] , \A1[4] , \A1[3] , \A1[2] , \A1[1] , \A1[0] }), .B({n10, 
        n16, n15, n14, n13, n11, n12, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0}), .CI(1'b0), .SUM(PRODUCT[15:2]) );
  INVX4M U43 ( .A(B[2]), .Y(n22) );
  INVX4M U45 ( .A(B[0]), .Y(n24) );
endmodule


module ALU_ALU_FUN_WIDTH4_ALU_OUT_WIDTH16_ALU_IN_WIDTH8_test_1 ( CLK, RST, 
        ALU_EN, A, B, ALU_FUN, ALU_OUT, OUT_VALID, test_si, test_se );
  input [7:0] A;
  input [7:0] B;
  input [3:0] ALU_FUN;
  output [15:0] ALU_OUT;
  input CLK, RST, ALU_EN, test_si, test_se;
  output OUT_VALID;
  wire   N89, N90, N91, N92, N93, N94, N95, N96, N97, N98, N99, N100, N101,
         N102, N103, N104, N105, N106, N107, N108, N109, N110, N111, N112,
         N113, N114, N115, N116, N117, N118, N119, N120, N121, N122, N123,
         N124, N125, N126, N127, N128, N129, N130, N155, N156, N157, n10, n12,
         n14, n15, n16, n17, n20, n21, n22, n25, n26, n28, n29, n34, n35, n36,
         n37, n38, n40, n42, n43, n44, n45, n46, n48, n49, n50, n51, n52, n53,
         n54, n55, n56, n57, n58, n60, n61, n63, n64, n65, n66, n67, n68, n69,
         n70, n72, n73, n74, n75, n76, n77, n78, n79, n81, n82, n83, n84, n85,
         n86, n87, n88, n90, n91, n92, n93, n94, n95, n96, n97, n99, n100,
         n101, n102, n103, n104, n105, n107, n108, n109, n110, n111, n112,
         n113, n114, n115, n116, n118, n119, n120, n121, n122, n123, n124,
         n125, n126, n129, n131, n133, n135, n137, n139, n141, n143, n145,
         n147, n149, n151, n153, n155, n157, n159, n161, n3, n4, n5, n6, n7,
         n8, n9, n11, n13, n18, n19, n23, n24, n27, n30, n31, n32, n33, n39,
         n41, n47, n59, n62, n71, n80, n89, n98, n106, n117, n127, n162, n163,
         n164, n165, n166, n167, n168, n169, n170, n171, n172, n173, n174,
         n175, n176, n177, n178, n179, n180, n181, n182, n183, n184, n185,
         n186, n187, n188, n189, n190, n191, n192, n193, n194, n195, n196,
         n197, n198, n199, n200, n201, n202, n203, n204, n205, n206, n207,
         n208, n212, n213, n214, n215, n216, n217, n218, n219;

  NOR3BX4M U33 ( .AN(N157), .B(n53), .C(n13), .Y(n36) );
  SDFFRQX2M \ALU_OUT_reg[7]  ( .D(n145), .SI(ALU_OUT[6]), .SE(n214), .CK(CLK), 
        .RN(n39), .Q(ALU_OUT[7]) );
  SDFFRQX2M \ALU_OUT_reg[6]  ( .D(n143), .SI(ALU_OUT[5]), .SE(n213), .CK(CLK), 
        .RN(n39), .Q(ALU_OUT[6]) );
  SDFFRQX2M \ALU_OUT_reg[5]  ( .D(n141), .SI(ALU_OUT[4]), .SE(n218), .CK(CLK), 
        .RN(n39), .Q(ALU_OUT[5]) );
  SDFFRQX2M \ALU_OUT_reg[4]  ( .D(n139), .SI(ALU_OUT[3]), .SE(n212), .CK(CLK), 
        .RN(n39), .Q(ALU_OUT[4]) );
  SDFFRQX2M \ALU_OUT_reg[3]  ( .D(n137), .SI(ALU_OUT[2]), .SE(n214), .CK(CLK), 
        .RN(n41), .Q(ALU_OUT[3]) );
  SDFFRQX2M \ALU_OUT_reg[2]  ( .D(n135), .SI(ALU_OUT[1]), .SE(n213), .CK(CLK), 
        .RN(n41), .Q(ALU_OUT[2]) );
  SDFFRQX2M \ALU_OUT_reg[1]  ( .D(n133), .SI(ALU_OUT[0]), .SE(n218), .CK(CLK), 
        .RN(n41), .Q(ALU_OUT[1]) );
  SDFFRQX2M \ALU_OUT_reg[0]  ( .D(n131), .SI(test_si), .SE(n212), .CK(CLK), 
        .RN(n41), .Q(ALU_OUT[0]) );
  SDFFRQX2M \ALU_OUT_reg[15]  ( .D(n161), .SI(ALU_OUT[14]), .SE(n214), .CK(CLK), .RN(n39), .Q(ALU_OUT[15]) );
  SDFFRQX2M \ALU_OUT_reg[14]  ( .D(n159), .SI(ALU_OUT[13]), .SE(n219), .CK(CLK), .RN(n39), .Q(ALU_OUT[14]) );
  SDFFRQX2M \ALU_OUT_reg[13]  ( .D(n157), .SI(ALU_OUT[12]), .SE(n218), .CK(CLK), .RN(n39), .Q(ALU_OUT[13]) );
  SDFFRQX2M \ALU_OUT_reg[12]  ( .D(n155), .SI(ALU_OUT[11]), .SE(n217), .CK(CLK), .RN(n39), .Q(ALU_OUT[12]) );
  SDFFRQX2M \ALU_OUT_reg[11]  ( .D(n153), .SI(ALU_OUT[10]), .SE(n216), .CK(CLK), .RN(n39), .Q(ALU_OUT[11]) );
  SDFFRQX2M \ALU_OUT_reg[10]  ( .D(n151), .SI(ALU_OUT[9]), .SE(n219), .CK(CLK), 
        .RN(n39), .Q(ALU_OUT[10]) );
  SDFFRQX2M \ALU_OUT_reg[9]  ( .D(n149), .SI(ALU_OUT[8]), .SE(n213), .CK(CLK), 
        .RN(n39), .Q(ALU_OUT[9]) );
  SDFFRQX2M \ALU_OUT_reg[8]  ( .D(n147), .SI(ALU_OUT[7]), .SE(n217), .CK(CLK), 
        .RN(n39), .Q(ALU_OUT[8]) );
  SDFFRQX2M OUT_VALID_reg ( .D(n129), .SI(ALU_OUT[15]), .SE(n216), .CK(CLK), 
        .RN(n41), .Q(OUT_VALID) );
  BUFX4M U3 ( .A(A[6]), .Y(n32) );
  AOI222X1M U4 ( .A0(n23), .A1(n191), .B0(N123), .B1(n8), .C0(N98), .C1(n4), 
        .Y(n40) );
  BUFX4M U7 ( .A(B[6]), .Y(n18) );
  OR4X1M U8 ( .A(n38), .B(n9), .C(n13), .D(ALU_FUN[1]), .Y(n3) );
  XNOR2X2M U9 ( .A(n32), .B(n18), .Y(n172) );
  NOR3X2M U10 ( .A(ALU_FUN[2]), .B(ALU_FUN[3]), .C(n9), .Y(n108) );
  NOR2X2M U11 ( .A(n199), .B(ALU_FUN[3]), .Y(n114) );
  INVX2M U12 ( .A(ALU_FUN[1]), .Y(n198) );
  INVX2M U13 ( .A(n27), .Y(n205) );
  INVX2M U14 ( .A(n30), .Y(n204) );
  INVX2M U15 ( .A(n31), .Y(n203) );
  INVX2M U16 ( .A(n32), .Y(n202) );
  BUFX4M U17 ( .A(A[7]), .Y(n33) );
  BUFX4M U18 ( .A(A[2]), .Y(n24) );
  BUFX4M U19 ( .A(A[1]), .Y(n23) );
  NAND2X4M U20 ( .A(n17), .B(n196), .Y(n49) );
  INVX4M U21 ( .A(n109), .Y(n189) );
  INVX4M U22 ( .A(n7), .Y(n192) );
  INVX4M U23 ( .A(n113), .Y(n195) );
  NOR2X4M U24 ( .A(n200), .B(n199), .Y(n17) );
  INVX2M U25 ( .A(n53), .Y(n191) );
  INVX6M U26 ( .A(n112), .Y(n194) );
  INVX2M U27 ( .A(n37), .Y(n196) );
  NAND2X2M U28 ( .A(n4), .B(n197), .Y(n109) );
  BUFX4M U29 ( .A(n190), .Y(n9) );
  BUFX4M U30 ( .A(n42), .Y(n8) );
  NOR2BX2M U31 ( .AN(n108), .B(n198), .Y(n42) );
  INVX4M U32 ( .A(n3), .Y(n5) );
  INVX4M U34 ( .A(n3), .Y(n6) );
  NOR2X2M U35 ( .A(n37), .B(n38), .Y(n35) );
  BUFX4M U36 ( .A(n190), .Y(n11) );
  OAI21X2M U37 ( .A0(n53), .A1(n201), .B0(n99), .Y(n97) );
  AOI22X1M U38 ( .A0(N129), .A1(n8), .B0(N104), .B1(n4), .Y(n99) );
  NAND3X4M U39 ( .A(ALU_EN), .B(n198), .C(n17), .Y(n53) );
  NOR2BX8M U40 ( .AN(n8), .B(n13), .Y(n34) );
  INVX4M U41 ( .A(n120), .Y(n188) );
  NAND3X2M U42 ( .A(ALU_EN), .B(n197), .C(ALU_FUN[1]), .Y(n37) );
  INVX4M U43 ( .A(n13), .Y(n197) );
  INVX4M U44 ( .A(n115), .Y(n193) );
  OAI211X2M U45 ( .A0(n114), .A1(n116), .B0(n198), .C0(ALU_EN), .Y(n115) );
  NOR2X2M U46 ( .A(n197), .B(n38), .Y(n116) );
  NAND2X2M U47 ( .A(ALU_FUN[3]), .B(n199), .Y(n38) );
  NAND4X2M U48 ( .A(ALU_FUN[1]), .B(ALU_EN), .C(n114), .D(n197), .Y(n112) );
  NAND3X2M U49 ( .A(n13), .B(ALU_EN), .C(n126), .Y(n113) );
  AOI221X1M U50 ( .A0(ALU_FUN[1]), .A1(n199), .B0(n198), .B1(n200), .C0(n17), 
        .Y(n126) );
  OAI22X1M U51 ( .A0(n7), .A1(n204), .B0(n49), .B1(n205), .Y(n78) );
  OAI22X1M U52 ( .A0(n7), .A1(n203), .B0(n49), .B1(n204), .Y(n87) );
  OAI22X1M U53 ( .A0(n7), .A1(n202), .B0(n49), .B1(n203), .Y(n96) );
  OAI22X1M U54 ( .A0(n7), .A1(n201), .B0(n49), .B1(n202), .Y(n105) );
  OAI22X1M U55 ( .A0(n7), .A1(n206), .B0(n207), .B1(n49), .Y(n60) );
  OAI22X1M U56 ( .A0(n7), .A1(n205), .B0(n206), .B1(n49), .Y(n69) );
  INVX2M U57 ( .A(ALU_FUN[2]), .Y(n199) );
  INVX2M U58 ( .A(ALU_FUN[3]), .Y(n200) );
  INVX2M U59 ( .A(ALU_EN), .Y(n190) );
  BUFX4M U60 ( .A(n29), .Y(n7) );
  NAND4X2M U61 ( .A(n13), .B(ALU_EN), .C(n114), .D(n198), .Y(n29) );
  BUFX4M U62 ( .A(n43), .Y(n4) );
  NOR2BX2M U63 ( .AN(n108), .B(ALU_FUN[1]), .Y(n43) );
  NOR2X6M U64 ( .A(n37), .B(ALU_FUN[3]), .Y(n12) );
  INVX4M U65 ( .A(n47), .Y(n39) );
  INVX2M U66 ( .A(n47), .Y(n41) );
  OAI222X1M U67 ( .A0(n208), .A1(n49), .B0(n50), .B1(n197), .C0(n207), .C1(n7), 
        .Y(n48) );
  AOI221X1M U68 ( .A0(N99), .A1(n4), .B0(n24), .B1(n191), .C0(n51), .Y(n50) );
  OAI2BB1XLM U69 ( .A0N(N124), .A1N(n8), .B0(n52), .Y(n51) );
  NAND4BX1M U70 ( .AN(n38), .B(N156), .C(ALU_FUN[1]), .D(ALU_EN), .Y(n52) );
  OAI21X2M U71 ( .A0(n53), .A1(n205), .B0(n63), .Y(n61) );
  AOI22XLM U72 ( .A0(N125), .A1(n8), .B0(N100), .B1(n4), .Y(n63) );
  OAI21X2M U73 ( .A0(n53), .A1(n204), .B0(n72), .Y(n70) );
  AOI22XLM U74 ( .A0(N126), .A1(n8), .B0(N101), .B1(n4), .Y(n72) );
  OAI21X2M U75 ( .A0(n53), .A1(n203), .B0(n81), .Y(n79) );
  AOI22XLM U76 ( .A0(N127), .A1(n8), .B0(N102), .B1(n4), .Y(n81) );
  OAI21X2M U77 ( .A0(n53), .A1(n202), .B0(n90), .Y(n88) );
  AOI22XLM U78 ( .A0(N128), .A1(n8), .B0(N103), .B1(n4), .Y(n90) );
  INVX2M U79 ( .A(n18), .Y(n187) );
  INVX2M U80 ( .A(n32), .Y(n180) );
  INVX2M U81 ( .A(n23), .Y(n179) );
  AOI221X1M U82 ( .A0(n27), .A1(n5), .B0(n195), .B1(n205), .C0(n194), .Y(n74)
         );
  AOI221X1M U83 ( .A0(n30), .A1(n6), .B0(n195), .B1(n204), .C0(n194), .Y(n83)
         );
  AOI221X1M U84 ( .A0(n31), .A1(n5), .B0(n195), .B1(n203), .C0(n194), .Y(n92)
         );
  AOI221X1M U85 ( .A0(n32), .A1(n6), .B0(n195), .B1(n202), .C0(n194), .Y(n101)
         );
  AOI221X1M U86 ( .A0(n24), .A1(n6), .B0(n195), .B1(n206), .C0(n194), .Y(n65)
         );
  AOI221X1M U87 ( .A0(n33), .A1(n5), .B0(n195), .B1(n201), .C0(n194), .Y(n111)
         );
  AOI221X1M U88 ( .A0(n5), .A1(n23), .B0(n195), .B1(n207), .C0(n194), .Y(n55)
         );
  AOI221X1M U89 ( .A0(n5), .A1(n206), .B0(n24), .B1(n193), .C0(n192), .Y(n64)
         );
  AOI221X1M U90 ( .A0(n6), .A1(n205), .B0(n27), .B1(n193), .C0(n192), .Y(n73)
         );
  AOI221X1M U91 ( .A0(n5), .A1(n204), .B0(n30), .B1(n193), .C0(n192), .Y(n82)
         );
  AOI221X1M U92 ( .A0(n6), .A1(n203), .B0(n31), .B1(n193), .C0(n192), .Y(n91)
         );
  AOI221X1M U93 ( .A0(n5), .A1(n202), .B0(n32), .B1(n193), .C0(n192), .Y(n100)
         );
  AOI221X1M U94 ( .A0(n6), .A1(n201), .B0(n33), .B1(n193), .C0(n192), .Y(n110)
         );
  AOI221X1M U95 ( .A0(n6), .A1(n207), .B0(n193), .B1(n23), .C0(n192), .Y(n54)
         );
  NAND3X2M U96 ( .A(n113), .B(n112), .C(n125), .Y(n120) );
  NAND3X2M U97 ( .A(n4), .B(n13), .C(N106), .Y(n125) );
  CLKBUFX6M U98 ( .A(ALU_FUN[0]), .Y(n13) );
  INVX2M U99 ( .A(n33), .Y(n181) );
  AO22X1M U100 ( .A0(N105), .A1(n4), .B0(N130), .B1(n8), .Y(n107) );
  INVX2M U101 ( .A(n24), .Y(n206) );
  INVX2M U102 ( .A(n33), .Y(n201) );
  INVX2M U103 ( .A(n23), .Y(n207) );
  INVX2M U104 ( .A(n19), .Y(n208) );
  INVX2M U105 ( .A(RST), .Y(n47) );
  NAND3X2M U106 ( .A(n20), .B(n21), .C(n22), .Y(n131) );
  AOI221X1M U107 ( .A0(n194), .A1(n208), .B0(ALU_OUT[0]), .B1(n9), .C0(n25), 
        .Y(n22) );
  AOI221X1M U108 ( .A0(N107), .A1(n34), .B0(n35), .B1(N155), .C0(n36), .Y(n21)
         );
  AOI2BB2XLM U109 ( .B0(N89), .B1(n189), .A0N(n40), .A1N(n197), .Y(n20) );
  NAND3BX2M U110 ( .AN(n44), .B(n45), .C(n46), .Y(n133) );
  OAI2B2X1M U111 ( .A1N(B[1]), .A0(n54), .B0(B[1]), .B1(n55), .Y(n44) );
  AOI221X1M U112 ( .A0(N90), .A1(n189), .B0(N108), .B1(n34), .C0(n36), .Y(n45)
         );
  AOI221X1M U113 ( .A0(n194), .A1(n207), .B0(ALU_OUT[1]), .B1(n9), .C0(n48), 
        .Y(n46) );
  BUFX4M U114 ( .A(A[5]), .Y(n31) );
  NAND3BX2M U115 ( .AN(n56), .B(n57), .C(n58), .Y(n135) );
  AOI221X1M U116 ( .A0(n194), .A1(n206), .B0(ALU_OUT[2]), .B1(n9), .C0(n60), 
        .Y(n58) );
  AOI222X1M U118 ( .A0(n13), .A1(n61), .B0(N109), .B1(n34), .C0(N91), .C1(n189), .Y(n57) );
  BUFX4M U119 ( .A(A[4]), .Y(n30) );
  NAND3BX2M U120 ( .AN(n66), .B(n67), .C(n68), .Y(n137) );
  AOI221X1M U121 ( .A0(n194), .A1(n205), .B0(ALU_OUT[3]), .B1(n9), .C0(n69), 
        .Y(n68) );
  OAI2B2X1M U122 ( .A1N(B[3]), .A0(n73), .B0(B[3]), .B1(n74), .Y(n66) );
  AOI222X1M U123 ( .A0(n13), .A1(n70), .B0(N110), .B1(n34), .C0(N92), .C1(n189), .Y(n67) );
  BUFX4M U124 ( .A(A[3]), .Y(n27) );
  NAND3BX2M U125 ( .AN(n75), .B(n76), .C(n77), .Y(n139) );
  AOI221X1M U126 ( .A0(n194), .A1(n204), .B0(ALU_OUT[4]), .B1(n11), .C0(n78), 
        .Y(n77) );
  OAI2B2X1M U127 ( .A1N(B[4]), .A0(n82), .B0(B[4]), .B1(n83), .Y(n75) );
  AOI222X1M U128 ( .A0(n13), .A1(n79), .B0(N111), .B1(n34), .C0(N93), .C1(n189), .Y(n76) );
  NAND2X2M U129 ( .A(n15), .B(n188), .Y(n161) );
  AOI22X1M U130 ( .A0(N122), .A1(n12), .B0(ALU_OUT[15]), .B1(n11), .Y(n15) );
  NAND2X2M U131 ( .A(n14), .B(n188), .Y(n159) );
  AOI22X1M U132 ( .A0(N121), .A1(n12), .B0(ALU_OUT[14]), .B1(n11), .Y(n14) );
  BUFX4M U133 ( .A(A[0]), .Y(n19) );
  NAND3BX2M U134 ( .AN(n84), .B(n85), .C(n86), .Y(n141) );
  AOI221X1M U135 ( .A0(n194), .A1(n203), .B0(ALU_OUT[5]), .B1(n11), .C0(n87), 
        .Y(n86) );
  OAI2B2X1M U136 ( .A1N(B[5]), .A0(n91), .B0(B[5]), .B1(n92), .Y(n84) );
  AOI222X1M U137 ( .A0(n13), .A1(n88), .B0(N112), .B1(n34), .C0(N94), .C1(n189), .Y(n85) );
  NAND2X2M U138 ( .A(n124), .B(n188), .Y(n155) );
  AOI22X1M U139 ( .A0(N119), .A1(n12), .B0(ALU_OUT[12]), .B1(n11), .Y(n124) );
  NAND2X2M U140 ( .A(n10), .B(n188), .Y(n157) );
  AOI22X1M U158 ( .A0(N120), .A1(n12), .B0(ALU_OUT[13]), .B1(n11), .Y(n10) );
  INVX2M U159 ( .A(n164), .Y(n185) );
  INVX2M U161 ( .A(n59), .Y(n183) );
  NAND3BX2M U162 ( .AN(n93), .B(n94), .C(n95), .Y(n143) );
  AOI221X1M U163 ( .A0(n194), .A1(n202), .B0(ALU_OUT[6]), .B1(n11), .C0(n96), 
        .Y(n95) );
  OAI2B2X1M U164 ( .A1N(n18), .A0(n100), .B0(n18), .B1(n101), .Y(n93) );
  AOI222X1M U165 ( .A0(n13), .A1(n97), .B0(N113), .B1(n34), .C0(N95), .C1(n189), .Y(n94) );
  INVX2M U167 ( .A(B[3]), .Y(n186) );
  NAND2X2M U168 ( .A(n122), .B(n188), .Y(n151) );
  AOI22X1M U169 ( .A0(N117), .A1(n12), .B0(ALU_OUT[10]), .B1(n11), .Y(n122) );
  NAND2X2M U170 ( .A(n123), .B(n188), .Y(n153) );
  AOI22X1M U171 ( .A0(N118), .A1(n12), .B0(ALU_OUT[11]), .B1(n11), .Y(n123) );
  OAI2B11X2M U172 ( .A1N(N97), .A0(n109), .B0(n118), .C0(n119), .Y(n147) );
  AOI21X2M U173 ( .A0(ALU_OUT[8]), .A1(n9), .B0(n120), .Y(n119) );
  AOI32X1M U174 ( .A0(n196), .A1(ALU_FUN[2]), .A2(n33), .B0(N115), .B1(n12), 
        .Y(n118) );
  NAND3BX2M U175 ( .AN(n102), .B(n103), .C(n104), .Y(n145) );
  AOI221X1M U176 ( .A0(n194), .A1(n201), .B0(ALU_OUT[7]), .B1(n11), .C0(n105), 
        .Y(n104) );
  OAI2B2X1M U177 ( .A1N(B[7]), .A0(n110), .B0(B[7]), .B1(n111), .Y(n102) );
  AOI222X1M U178 ( .A0(N96), .A1(n189), .B0(n13), .B1(n107), .C0(N114), .C1(
        n34), .Y(n103) );
  NAND2X2M U179 ( .A(n121), .B(n188), .Y(n149) );
  AOI22X1M U180 ( .A0(N116), .A1(n12), .B0(ALU_OUT[9]), .B1(n11), .Y(n121) );
  AOI221X1M U182 ( .A0(n19), .A1(n5), .B0(n195), .B1(n208), .C0(n194), .Y(n28)
         );
  AOI221X1M U183 ( .A0(n6), .A1(n208), .B0(n193), .B1(n19), .C0(n192), .Y(n26)
         );
  OAI2BB2X1M U184 ( .B0(n16), .B1(n9), .A0N(OUT_VALID), .A1N(n9), .Y(n129) );
  NOR3BX2M U185 ( .AN(n17), .B(n198), .C(n197), .Y(n16) );
  NOR2X1M U186 ( .A(n181), .B(B[7]), .Y(n175) );
  NAND2BX1M U187 ( .AN(B[4]), .B(n30), .Y(n168) );
  NAND2BX1M U188 ( .AN(n30), .B(B[4]), .Y(n89) );
  CLKNAND2X2M U189 ( .A(n168), .B(n89), .Y(n170) );
  NOR2X1M U190 ( .A(n186), .B(n27), .Y(n165) );
  NOR2X1M U191 ( .A(n184), .B(n24), .Y(n80) );
  NOR2X1M U192 ( .A(n182), .B(n19), .Y(n59) );
  CLKNAND2X2M U193 ( .A(n24), .B(n184), .Y(n167) );
  NAND2BX1M U194 ( .AN(n80), .B(n167), .Y(n162) );
  AOI21X1M U195 ( .A0(n59), .A1(n179), .B0(B[1]), .Y(n62) );
  AOI211X1M U196 ( .A0(n23), .A1(n183), .B0(n162), .C0(n62), .Y(n71) );
  CLKNAND2X2M U197 ( .A(n27), .B(n186), .Y(n166) );
  OAI31X1M U198 ( .A0(n165), .A1(n80), .A2(n71), .B0(n166), .Y(n98) );
  NAND2BX1M U199 ( .AN(n31), .B(B[5]), .Y(n173) );
  OAI211X1M U200 ( .A0(n170), .A1(n98), .B0(n89), .C0(n173), .Y(n106) );
  NAND2BX1M U201 ( .AN(B[5]), .B(n31), .Y(n169) );
  AOI32X1M U202 ( .A0(n106), .A1(n169), .A2(n172), .B0(n18), .B1(n180), .Y(
        n117) );
  CLKNAND2X2M U203 ( .A(B[7]), .B(n181), .Y(n176) );
  OAI21X1M U204 ( .A0(n175), .A1(n117), .B0(n176), .Y(N157) );
  CLKNAND2X2M U205 ( .A(n19), .B(n182), .Y(n163) );
  OA21X1M U206 ( .A0(n163), .A1(n179), .B0(B[1]), .Y(n127) );
  AOI211X1M U207 ( .A0(n163), .A1(n179), .B0(n162), .C0(n127), .Y(n164) );
  AOI31X1M U208 ( .A0(n185), .A1(n167), .A2(n166), .B0(n165), .Y(n171) );
  OAI2B11X1M U209 ( .A1N(n171), .A0(n170), .B0(n169), .C0(n168), .Y(n174) );
  AOI32X1M U210 ( .A0(n174), .A1(n173), .A2(n172), .B0(n32), .B1(n187), .Y(
        n177) );
  AOI2B1X1M U211 ( .A1N(n177), .A0(n176), .B0(n175), .Y(n178) );
  CLKINVX1M U212 ( .A(n178), .Y(N156) );
  NOR2X1M U213 ( .A(N157), .B(N156), .Y(N155) );
  DLY1X1M U215 ( .A(n217), .Y(n212) );
  DLY1X1M U216 ( .A(n219), .Y(n213) );
  DLY1X1M U217 ( .A(n216), .Y(n214) );
  DLY1X1M U218 ( .A(test_se), .Y(n215) );
  DLY1X1M U219 ( .A(n215), .Y(n216) );
  DLY1X1M U220 ( .A(n215), .Y(n217) );
  DLY1X1M U221 ( .A(n215), .Y(n218) );
  DLY1X1M U222 ( .A(n215), .Y(n219) );
  ALU_ALU_FUN_WIDTH4_ALU_OUT_WIDTH16_ALU_IN_WIDTH8_DW_div_uns_0 div_60 ( .a({
        n33, n32, n31, n30, n27, n24, n23, n19}), .b({B[7], n18, B[5:0]}), 
        .quotient({N130, N129, N128, N127, N126, N125, N124, N123}) );
  ALU_ALU_FUN_WIDTH4_ALU_OUT_WIDTH16_ALU_IN_WIDTH8_DW01_sub_0 sub_44 ( .A({
        1'b0, n33, n32, n31, n30, n27, n24, n23, n19}), .B({1'b0, B[7], n18, 
        B[5:0]}), .CI(1'b0), .DIFF({N106, N105, N104, N103, N102, N101, N100, 
        N99, N98}) );
  ALU_ALU_FUN_WIDTH4_ALU_OUT_WIDTH16_ALU_IN_WIDTH8_DW01_add_0 add_36 ( .A({
        1'b0, n33, n32, n31, n30, n27, n24, n23, n19}), .B({1'b0, B[7], n18, 
        B[5:0]}), .CI(1'b0), .SUM({N97, N96, N95, N94, N93, N92, N91, N90, N89}) );
  ALU_ALU_FUN_WIDTH4_ALU_OUT_WIDTH16_ALU_IN_WIDTH8_DW02_mult_0 mult_52 ( .A({
        n33, n32, n31, n30, n27, n24, n23, n19}), .B({B[7], n18, B[5:0]}), 
        .TC(1'b0), .PRODUCT({N122, N121, N120, N119, N118, N117, N116, N115, 
        N114, N113, N112, N111, N110, N109, N108, N107}) );
  OAI222X1M U117 ( .A0(n26), .A1(n182), .B0(B[0]), .B1(n28), .C0(n208), .C1(n7), .Y(n25) );
  OAI2B2XLM U141 ( .A1N(B[2]), .A0(n64), .B0(B[2]), .B1(n65), .Y(n56) );
  INVXLM U142 ( .A(B[2]), .Y(n184) );
  CLKINVX1M U143 ( .A(B[0]), .Y(n182) );
endmodule


module CLK_GATE ( CLK, CLK_EN, TEST_MODE, GATED_CLK );
  input CLK, CLK_EN, TEST_MODE;
  output GATED_CLK;
  wire   _0_net_;

  TLATNCAX4M U0 ( .E(_0_net_), .CK(CLK), .ECK(GATED_CLK) );
  OR2X2M U1 ( .A(CLK_EN), .B(TEST_MODE), .Y(_0_net_) );
endmodule


module MUX_CLKDIV ( in_prescale, OUT_DIV );
  input [5:0] in_prescale;
  output [7:0] OUT_DIV;
  wire   n1, n2, n3;

  AND2X2M U16 ( .A(n1), .B(n2), .Y(OUT_DIV[2]) );
  AND2X2M U17 ( .A(n2), .B(n3), .Y(OUT_DIV[1]) );
  OAI21X2M U18 ( .A0(n1), .A1(n3), .B0(n2), .Y(OUT_DIV[0]) );
  INVX2M U3 ( .A(1'b1), .Y(OUT_DIV[7]) );
  INVX2M U5 ( .A(1'b1), .Y(OUT_DIV[6]) );
  INVX2M U7 ( .A(1'b1), .Y(OUT_DIV[5]) );
  INVX2M U9 ( .A(1'b1), .Y(OUT_DIV[4]) );
  INVX2M U11 ( .A(1'b1), .Y(OUT_DIV[3]) );
  NOR3X4M U13 ( .A(in_prescale[2]), .B(in_prescale[1]), .C(in_prescale[0]), 
        .Y(n2) );
  NOR3BX2M U14 ( .AN(in_prescale[4]), .B(in_prescale[3]), .C(in_prescale[5]), 
        .Y(n3) );
  NOR3BX2M U15 ( .AN(in_prescale[3]), .B(in_prescale[4]), .C(in_prescale[5]), 
        .Y(n1) );
endmodule


module SYSTEM_TOP ( REF_CLK, UART_CLK, SCAN_CLK, SCAN_RST, TEST_MODE, SE, SI, 
        SO, RST, RX_IN, TX_OUT, PAR_ERR, STOP_ERR );
  input [3:0] SI;
  output [3:0] SO;
  input REF_CLK, UART_CLK, SCAN_CLK, SCAN_RST, TEST_MODE, SE, RST, RX_IN;
  output TX_OUT, PAR_ERR, STOP_ERR;
  wire   N8, CLK_M_REF, CLK_M_UART, RST_M, UART_TX_M, UART_TX_CLK, UART_RX_M,
         UART_RX_CLK, ALU_CLK_M, ALU_CLK, SYNC_RST_UART_M, SYNC_UART_RST,
         SYNC_RST_SYS_M, SYNC_SYS_RST, RX_D_Vld, SYNC_RX_D_Vld, WR_INC_FIFO,
         UART_TX_R_INC, FIFO_FULL, UART_TX_V, TX_OUT_busy, WR_EN_RF_SYS_CTRL,
         RD_EN_RF_SYS_CTRL, RD_DATA_V_RF_SYS_CTRL, ALU_OUT_Vld, ALU_EN,
         GATE_EN, n1, n2, n3, n4, n5, n6, n9, n12, n15, n18, n19, n20, n22,
         n23, n24, n25, n26, n27, n28, n29, n30, n31, n32;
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
  assign N8 = TEST_MODE;

  INVX2M U10 ( .A(n6), .Y(n5) );
  INVX2M U11 ( .A(UART_TX_V), .Y(n1) );
  BUFX2M U12 ( .A(ALU_OUT_Vld), .Y(n4) );
  MX2X2M U13 ( .A(RST), .B(SCAN_RST), .S0(n3), .Y(RST_M) );
  INVX2M U14 ( .A(SYNC_RST_SYS_M), .Y(n6) );
  MX2X2M U15 ( .A(SYNC_SYS_RST), .B(SCAN_RST), .S0(n3), .Y(SYNC_RST_SYS_M) );
  MX2X2M U16 ( .A(SYNC_UART_RST), .B(SCAN_RST), .S0(n3), .Y(SYNC_RST_UART_M)
         );
  BUFX4M U17 ( .A(N8), .Y(n3) );
  BUFX2M U18 ( .A(RX_IN), .Y(n2) );
  CLKMX2X4M U19 ( .A(REF_CLK), .B(SCAN_CLK), .S0(n3), .Y(CLK_M_REF) );
  CLKMX2X4M U20 ( .A(UART_TX_CLK), .B(SCAN_CLK), .S0(n3), .Y(UART_TX_M) );
  CLKMX2X4M U21 ( .A(UART_RX_CLK), .B(SCAN_CLK), .S0(n3), .Y(UART_RX_M) );
  CLKMX2X4M U22 ( .A(UART_CLK), .B(SCAN_CLK), .S0(n3), .Y(CLK_M_UART) );
  CLKMX2X4M U23 ( .A(ALU_CLK), .B(SCAN_CLK), .S0(n3), .Y(ALU_CLK_M) );
  DLY1X1M U30 ( .A(n27), .Y(n22) );
  DLY1X1M U31 ( .A(n27), .Y(n23) );
  DLY1X1M U32 ( .A(n27), .Y(n24) );
  DLY1X1M U33 ( .A(n27), .Y(n25) );
  DLY1X1M U34 ( .A(SE), .Y(n26) );
  DLY1X1M U35 ( .A(n26), .Y(n27) );
  DLY1X1M U36 ( .A(n25), .Y(n28) );
  INVXLM U37 ( .A(n32), .Y(n29) );
  INVXLM U38 ( .A(n29), .Y(n30) );
  INVXLM U39 ( .A(n29), .Y(n31) );
  DLY1X1M U40 ( .A(n22), .Y(n32) );
  RST_SYNC_NUM_STAGES2_test_0 UART_RST_SYNC ( .CLK(CLK_M_UART), .RST(RST_M), 
        .SYNC_RST(SYNC_UART_RST), .test_si(SYNC_SYS_RST), .test_se(n30) );
  RST_SYNC_NUM_STAGES2_test_1 SYS_RST_SYNC ( .CLK(CLK_M_REF), .RST(RST_M), 
        .SYNC_RST(SYNC_SYS_RST), .test_si(SI[3]), .test_se(n22) );
  CLK_DIV_DIV_WIDTH8_test_1 UART_TX_CLK_DIV ( .i_ref_clk(CLK_M_UART), 
        .i_rst_n(SYNC_RST_UART_M), .i_clk_en(1'b1), .i_div_ratio(DIV_RATIO_TX), 
        .o_div_clk(UART_TX_CLK), .test_si(n19), .test_so(n18), .test_se(n28)
         );
  CLK_DIV_DIV_WIDTH8_test_0 UART_RX_CLK_DIV ( .i_ref_clk(CLK_M_UART), 
        .i_rst_n(SYNC_RST_UART_M), .i_clk_en(1'b1), .i_div_ratio({1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, DIV_RATIO_RX[2:0]}), .o_div_clk(UART_RX_CLK), 
        .test_si(SYNC_UART_RST), .test_so(n20), .test_se(n24) );
  DATA_SYNC_BUS_WIDTH8_test_1 UART_RX_DATA_SYNC ( .CLK(CLK_M_REF), .RST(n5), 
        .Unsync_bus(RX_P_DATA), .Bus_enable(RX_D_Vld), .Sync_bus(
        SYNC_RX_P_DATA), .Enable_pulse(SYNC_RX_D_Vld), .test_si(n20), 
        .test_so(n19), .test_se(n23) );
  Async_FIFO_DATA_BUS8_test_1 U_ASYNC_FIFO ( .W_CLK(CLK_M_REF), .W_RST(n5), 
        .W_INC(WR_INC_FIFO), .R_CLK(UART_TX_M), .R_RST(SYNC_RST_UART_M), 
        .R_INC(UART_TX_R_INC), .WR_DATA(WR_DATA_FIFO), .FULL(FIFO_FULL), 
        .RD_DATA(RD_DATA_FIFO), .EMPTY(UART_TX_V), .test_si2(SI[2]), 
        .test_si1(ALU_OUT_Vld), .test_so2(n15), .test_so1(SO[3]), .test_se(SE)
         );
  PULSE_GEN_test_1 U_PULSE_GEN ( .CLK(UART_TX_M), .RST(SYNC_RST_UART_M), 
        .LVL_SIG(TX_OUT_busy), .PULSE_SIG(UART_TX_R_INC), .test_si(n15), 
        .test_so(SO[2]), .test_se(n31) );
  UART_TOP_PRESCALE_WIDTH6_DATA_WIDTH8_test_1 U_UART_TOP ( .TX_CLK(UART_TX_M), 
        .RX_CLK(UART_RX_M), .RST(SYNC_RST_UART_M), .PAR_TYP(UART_Config[1]), 
        .PAR_EN(UART_Config[0]), .PRESCALE(UART_Config[7:2]), .TX_IN_P(
        RD_DATA_FIFO), .RX_IN_S(n2), .TX_IN_V(n1), .TX_OUT_S(TX_OUT), 
        .TX_OUT_V(TX_OUT_busy), .RX_OUT_P(RX_P_DATA), .RX_OUT_V(RX_D_Vld), 
        .PARITY_ERR(PAR_ERR), .STOP_ERR(STOP_ERR), .test_si(n9), .test_so(
        SO[0]), .test_se(n32) );
  REG_File_WIDTH8_DEPTH8_ADDR4_test_1 U_REG_File ( .CLK(CLK_M_REF), .RST(n5), 
        .WrData(WR_DATA_RF_SYS_CTRL), .Address(ADDR_RF_SYS_CTRL), .WrEn(
        WR_EN_RF_SYS_CTRL), .RdEn(RD_EN_RF_SYS_CTRL), .RdData(
        RD_DATA_RF_SYS_CTRL), .REG0(OPERAND_A), .REG1(OPERAND_B), .REG2(
        UART_Config), .REG3(DIV_RATIO_TX), .RdData_Valid(RD_DATA_V_RF_SYS_CTRL), .test_si(SI[1]), .test_so(n12), .test_se(n32) );
  SYS_CTRL_BUS_WIDTH8_ADDR_WIDTH4_ALU_WIDTH16_test_1 U_SYS_CTRL ( .CLK(
        CLK_M_REF), .RST(n5), .RX_P_DATA(SYNC_RX_P_DATA), .RX_D_Vld(
        SYNC_RX_D_Vld), .Rd_D_REG_file(RD_DATA_RF_SYS_CTRL), 
        .Rd_D_Vld_REG_file(RD_DATA_V_RF_SYS_CTRL), .ALU_OUT(ALU_OUT), 
        .ALU_OUT_Vld(n4), .FIFO_FULL(FIFO_FULL), .ALU_FUN(ALU_FUN), .ALU_EN(
        ALU_EN), .GATE_EN(GATE_EN), .Address_REG_file(ADDR_RF_SYS_CTRL), 
        .WrEn_REG_file(WR_EN_RF_SYS_CTRL), .RdEn_REG_file(RD_EN_RF_SYS_CTRL), 
        .Wr_D_REG_file(WR_DATA_RF_SYS_CTRL), .TX_P_DATA(WR_DATA_FIFO), 
        .wr_inc(WR_INC_FIFO), .test_si2(SI[0]), .test_si1(n12), .test_so2(n9), 
        .test_so1(SO[1]), .test_se(n26) );
  ALU_ALU_FUN_WIDTH4_ALU_OUT_WIDTH16_ALU_IN_WIDTH8_test_1 U_ALU ( .CLK(
        ALU_CLK_M), .RST(n5), .ALU_EN(ALU_EN), .A(OPERAND_A), .B(OPERAND_B), 
        .ALU_FUN(ALU_FUN), .ALU_OUT(ALU_OUT), .OUT_VALID(ALU_OUT_Vld), 
        .test_si(n18), .test_se(n26) );
  CLK_GATE U_CLK_GATE ( .CLK(CLK_M_REF), .CLK_EN(GATE_EN), .TEST_MODE(n3), 
        .GATED_CLK(ALU_CLK) );
  MUX_CLKDIV U_MUX_CLKDIV ( .in_prescale(UART_Config[7:2]), .OUT_DIV({
        SYNOPSYS_UNCONNECTED__0, SYNOPSYS_UNCONNECTED__1, 
        SYNOPSYS_UNCONNECTED__2, SYNOPSYS_UNCONNECTED__3, 
        SYNOPSYS_UNCONNECTED__4, DIV_RATIO_RX[2:0]}) );
endmodule

