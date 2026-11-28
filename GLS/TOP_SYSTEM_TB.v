`timescale 1ns/1ps 
module SYSTEM_TOP_tb(); 
 
reg   REF_CLK_tb; 
reg   UART_CLK_tb; 
reg   RST_tb; 
reg   RX_IN_tb; 
reg   SCAN_CLK_tb, SCAN_RST_tb, TEST_MODE_tb, SE_tb; 
reg   [3:0] SI_tb; 
wire  [3:0] SO_tb; 
wire  TX_OUT_tb; 
wire  PAR_ERR_tb; 
wire  STOP_ERR_tb; 
 
parameter REF_CLK_PERIOD = 20; 
parameter UART_CLK_PERIOD = 271.267; 
 
 
initial begin 
    //initialization 
    $dumpfile("SYSTEM_TOP.vcd");
    $dumpvars(0, SYSTEM_TOP_tb.DUT);

    initialize(); 
    
    //reset 
    reset(); 


 //////////////// Default Configuration //////////////////
 ////////////////   PRESCALE : 32       //////////////////
 ////////////////   Parity   : Enabled  //////////////////
 ////////////////   TYPE     : EVEN     //////////////////

 /////////////////////  WRITE CMD  ///////////////////////

  //Send Write Command (Address:8'h06 & Data: 8'hA5)

    $display("");
    $display("**************************************************");
    $display("******** CONFIGURATION 1: PRESCALE 32 ***********");
    $display("*************** EVEN PARITY *********************");
    $display("**************************************************");
    $display("");
 
    $display("Starting Write with Configuration 1: PRESCALE 32, EVEN PARITY Test"); 
 
    SEND_WR_CMD(8'h06,8'hA5); 
 
    CHECK_WR(8'h06,8'hA5); 
 
    $display("Write Test Done");

  /////////////////////  READ CMD   ///////////////////////

  // Send Read Command (Address:8'h02)

    $display("Starting Read with Configuration 1: PRESCALE 32, EVEN PARITY Test");
 
    SEND_RD_CMD(8'h02); 
 
    CHECK_RD(8'h02); 
 
    $display("Read Test Done"); 


  ////////////////////  ALU_WOP CMD   ////////////////////

  // Send ALU WOP Command (OP_A = 5 & OP_B = 3 & FUNC = ADDITION)
 
    $display("Starting ALU WOP Test with Configuration 1: PRESCALE 32, EVEN PARITY Test"); 
 
    SEND_ALU_WOP_CMD(8'h05,8'h03,8'h00); 
 
    CHECK_ALU(4'h0); 
 
    $display("ALU Test WOP Done"); 
 
  //////////////////// ALU_WNOP CMD //////////////////////

  // Send ALU WNOP Command (FUNC = MULTIPLICATION)
    $display("Starting ALU WNOP Test with Configuration 1: PRESCALE 32, EVEN PARITY Test"); 
 
    SEND_ALU_WOP_CMD_DD(8'h02); 
 
    CHECK_ALU(4'h2); 
 
    $display("ALU WNOP Test Done");

    //reset 
    reset();

  ///////////////   Configuration 2     //////////////////
 ////////////////   PRESCALE : 16       //////////////////
 ////////////////   Parity   : Enabled  //////////////////
 ////////////////   TYPE     : EVEN     //////////////////

  SEND_WR_CMD(8'h02,8'h41) ;

 /////////////////////  WRITE CMD  ///////////////////////

    $display("");
    $display("**************************************************");
    $display("******** CONFIGURATION 2: PRESCALE 16 ***********");
    $display("*************** EVEN PARITY *********************");
    $display("**************************************************");
    $display("");

  //Send Write Command (Address:8'h07 & Data: 8'h9E)
    $display("Starting Write with Configuration 2: PRESCALE 16, EVEN PARITY Test");

     SEND_WR_CMD(8'h07,8'h9E); 
 
    CHECK_WR(8'h07,8'h9E); 
 
    $display("Write Test Done");
    /////////////////////  READ CMD   ///////////////////////
    // Send Read Command (Address:8'h03)
    $display("Starting Read with Configuration 2: PRESCALE 16, EVEN PARITY Test");

    SEND_RD_CMD(8'h03); 
 
    CHECK_RD(8'h03); 
 
    $display("Read Test Done"); 

    ////////////////////  ALU_WOP CMD   ////////////////////

     // Send ALU WOP Command (OP_A = 8 & OP_B = 4 & FUNC = SUBTRACTION)
    $display("Starting ALU WOP Test with Configuration 2: PRESCALE 16, EVEN PARITY Test");

    SEND_ALU_WOP_CMD(8'h08,8'h04,8'h01);

    CHECK_ALU(4'h1);

    $display("ALU Test WOP Done");

    //////////////////// ALU_WNOP CMD //////////////////////

    // Send ALU WNOP Command (FUNC = DIVISION)
    $display("Starting ALU WNOP Test with Configuration 2: PRESCALE 16, EVEN PARITY Test");

    SEND_ALU_WOP_CMD_DD(8'h03);

    CHECK_ALU(4'h3);

    $display("ALU WNOP Test Done");
    
    reset();

 ///////////////   Configuration 3      //////////////////
 ////////////////   PRESCALE : 8        //////////////////
 ////////////////   Parity   : Enabled  //////////////////
 ////////////////   TYPE     : ODD     //////////////////

    SEND_WR_CMD(8'h02,8'h23) ;

    $display("");
    $display("**************************************************");
    $display("******** CONFIGURATION 3: PRESCALE 8 ***********");
    $display("*************** ODD PARITY *********************");
    $display("**************************************************");
    $display("");

    //Send Write Command (Address:8'h09 & Data: 8'h43)
    $display("Starting Write with Configuration 3: PRESCALE 8, ODD PARITY Test");

    SEND_WR_CMD(8'h05,8'h43); 
 
    CHECK_WR(8'h05,8'h43); 
 
    $display("Write Test Done");
    /////////////////////  READ CMD   ///////////////////////
    // Send Read Command (Address:8'h06)
    $display("Starting Read with Configuration 3: PRESCALE 8, ODD PARITY Test");

    SEND_RD_CMD(8'h06); 
 
    CHECK_RD(8'h06); 
 
    $display("Read Test Done"); 

    ////////////////////  ALU_WOP CMD   ////////////////////

     // Send ALU WOP Command (OP_A = 10 & OP_B = 5 & FUNC = AND)
    $display("Starting ALU WOP Test with Configuration 3: PRESCALE 8, ODD PARITY Test");

    SEND_ALU_WOP_CMD(8'h0A,8'h05,8'h04);

    CHECK_ALU(4'h4);

    $display("ALU Test WOP Done");

    //////////////////// ALU_WNOP CMD //////////////////////

    // Send ALU WNOP Command (FUNC = OR)
    $display("Starting ALU WNOP Test with Configuration 3: PRESCALE 8, ODD PARITY Test");

    SEND_ALU_WOP_CMD_DD(8'h05);

    CHECK_ALU(4'h5);

    $display("ALU WNOP Test Done");
    
  
 
    #4000; 
    $finish; 
 
end 
 
 
 
//////////////////////////////////////// 
//////////////TASKS//////////////////// 
////////////////////////////////////// 
 
////////////initialize/////////////// 
 
task initialize; 
begin 
    REF_CLK_tb = 1'b0; 
    UART_CLK_tb = 1'b0; 
    RST_tb = 1'b1; 
    RX_IN_tb = 1'b1; 
    SCAN_CLK_tb = 1'b0; 
    SCAN_RST_tb = 1'b1; 
    TEST_MODE_tb = 1'b0; 
    SE_tb = 1'b0; 
    SI_tb = 4'b0; 
end 
endtask 
 
 
//////////////reset////////////// 
 
task reset; 
begin 
    #(REF_CLK_PERIOD); 
    RST_tb = 1'b0; 
    
    #(REF_CLK_PERIOD); 
    RST_tb = 1'b1; 
    
    #(REF_CLK_PERIOD); 
end 
endtask 
 
 
///////////////////LD_FRAME////////////// 
 
task LD_FRAME; 
input [7:0] DATA; 
integer i; 
 
begin 
 
    @(posedge DUT.U_UART_TOP.TX_CLK);  
    RX_IN_tb = 1'b0;  
 
    for(i=0; i<8; i=i+1) begin 
 
        @(posedge DUT.U_UART_TOP.TX_CLK);  
        RX_IN_tb = DATA[i];  
 
    end 
 
    if(DUT.U_REG_File.REG2[0]) 
    begin 
 
        @(posedge DUT.U_UART_TOP.TX_CLK); 
 
        if(DUT.U_REG_File.REG2[1]) 
            RX_IN_tb = ~(^DATA); 
        else 
            RX_IN_tb = (^DATA);   
 
    end 
 
    @(posedge DUT.U_UART_TOP.TX_CLK); 
    RX_IN_tb = 1'b1; 
        
end 
endtask 
 
 
 
//////////// read register file in GATE LEVEL (flops after synthesis) ////////////
function [7:0] RF_READ;
input [3:0] A;
begin
  case (A)
    4'd0: RF_READ = {DUT.U_REG_File.\Reg_File_reg[0][7] .Q,
           DUT.U_REG_File.\Reg_File_reg[0][6] .Q,
           DUT.U_REG_File.\Reg_File_reg[0][5] .Q,
           DUT.U_REG_File.\Reg_File_reg[0][4] .Q,
           DUT.U_REG_File.\Reg_File_reg[0][3] .Q,
           DUT.U_REG_File.\Reg_File_reg[0][2] .Q,
           DUT.U_REG_File.\Reg_File_reg[0][1] .Q,
           DUT.U_REG_File.\Reg_File_reg[0][0] .Q};
    4'd1: RF_READ = {DUT.U_REG_File.\Reg_File_reg[1][7] .Q,
           DUT.U_REG_File.\Reg_File_reg[1][6] .Q,
           DUT.U_REG_File.\Reg_File_reg[1][5] .Q,
           DUT.U_REG_File.\Reg_File_reg[1][4] .Q,
           DUT.U_REG_File.\Reg_File_reg[1][3] .Q,
           DUT.U_REG_File.\Reg_File_reg[1][2] .Q,
           DUT.U_REG_File.\Reg_File_reg[1][1] .Q,
           DUT.U_REG_File.\Reg_File_reg[1][0] .Q};
    4'd2: RF_READ = {DUT.U_REG_File.\Reg_File_reg[2][7] .Q,
           DUT.U_REG_File.\Reg_File_reg[2][6] .Q,
           DUT.U_REG_File.\Reg_File_reg[2][5] .Q,
           DUT.U_REG_File.\Reg_File_reg[2][4] .Q,
           DUT.U_REG_File.\Reg_File_reg[2][3] .Q,
           DUT.U_REG_File.\Reg_File_reg[2][2] .Q,
           DUT.U_REG_File.\Reg_File_reg[2][1] .Q,
           DUT.U_REG_File.\Reg_File_reg[2][0] .Q};
    4'd3: RF_READ = {DUT.U_REG_File.\Reg_File_reg[3][7] .Q,
           DUT.U_REG_File.\Reg_File_reg[3][6] .Q,
           DUT.U_REG_File.\Reg_File_reg[3][5] .Q,
           DUT.U_REG_File.\Reg_File_reg[3][4] .Q,
           DUT.U_REG_File.\Reg_File_reg[3][3] .Q,
           DUT.U_REG_File.\Reg_File_reg[3][2] .Q,
           DUT.U_REG_File.\Reg_File_reg[3][1] .Q,
           DUT.U_REG_File.\Reg_File_reg[3][0] .Q};
    4'd4: RF_READ = {DUT.U_REG_File.\Reg_File_reg[4][7] .Q,
           DUT.U_REG_File.\Reg_File_reg[4][6] .Q,
           DUT.U_REG_File.\Reg_File_reg[4][5] .Q,
           DUT.U_REG_File.\Reg_File_reg[4][4] .Q,
           DUT.U_REG_File.\Reg_File_reg[4][3] .Q,
           DUT.U_REG_File.\Reg_File_reg[4][2] .Q,
           DUT.U_REG_File.\Reg_File_reg[4][1] .Q,
           DUT.U_REG_File.\Reg_File_reg[4][0] .Q};
    4'd5: RF_READ = {DUT.U_REG_File.\Reg_File_reg[5][7] .Q,
           DUT.U_REG_File.\Reg_File_reg[5][6] .Q,
           DUT.U_REG_File.\Reg_File_reg[5][5] .Q,
           DUT.U_REG_File.\Reg_File_reg[5][4] .Q,
           DUT.U_REG_File.\Reg_File_reg[5][3] .Q,
           DUT.U_REG_File.\Reg_File_reg[5][2] .Q,
           DUT.U_REG_File.\Reg_File_reg[5][1] .Q,
           DUT.U_REG_File.\Reg_File_reg[5][0] .Q};
    4'd6: RF_READ = {DUT.U_REG_File.\Reg_File_reg[6][7] .Q,
           DUT.U_REG_File.\Reg_File_reg[6][6] .Q,
           DUT.U_REG_File.\Reg_File_reg[6][5] .Q,
           DUT.U_REG_File.\Reg_File_reg[6][4] .Q,
           DUT.U_REG_File.\Reg_File_reg[6][3] .Q,
           DUT.U_REG_File.\Reg_File_reg[6][2] .Q,
           DUT.U_REG_File.\Reg_File_reg[6][1] .Q,
           DUT.U_REG_File.\Reg_File_reg[6][0] .Q};
    4'd7: RF_READ = {DUT.U_REG_File.\Reg_File_reg[7][7] .Q,
           DUT.U_REG_File.\Reg_File_reg[7][6] .Q,
           DUT.U_REG_File.\Reg_File_reg[7][5] .Q,
           DUT.U_REG_File.\Reg_File_reg[7][4] .Q,
           DUT.U_REG_File.\Reg_File_reg[7][3] .Q,
           DUT.U_REG_File.\Reg_File_reg[7][2] .Q,
           DUT.U_REG_File.\Reg_File_reg[7][1] .Q,
           DUT.U_REG_File.\Reg_File_reg[7][0] .Q};
    default: RF_READ = 8'hxx;
  endcase
end
endfunction

//////////////// SEND WRITE COMMAND ////////////////// 
 
task SEND_WR_CMD; 
input [7:0] ADDR; 
input [7:0] DATA; 
 
begin 
 
    LD_FRAME(8'hAA); 
    LD_FRAME(ADDR); 
    LD_FRAME(DATA); 
 
end 
endtask 
 
 
 
//////////////// CHECK WRITE ////////////////// 
 
task CHECK_WR; 
input [7:0] ADDR; 
input [7:0] DATA; 
 
begin 
 
    wait(DUT.U_REG_File.WrEn); 
 
    repeat(2) 
        @(posedge REF_CLK_tb); 
 
    if(RF_READ(ADDR[3:0]) == DATA) 
    begin 
 
        $display("Write Operation PASSED"); 
 
    end 
    else 
    begin 
 
        $display("Write Operation FAILED"); 
 
        $display("Expected = %h , Actual = %h", 
                 DATA, 
                 RF_READ(ADDR[3:0])); 
 
    end 
 
end 
endtask 
 
 
 
//////////////// SEND READ COMMAND ////////////////// 
 
task SEND_RD_CMD; 
input [7:0] ADDR; 
 
begin 
 
    LD_FRAME(8'hBB); 
    LD_FRAME(ADDR); 
 
end 
endtask 
 
 
 
//////////////// CHECK READ OPERATION ///////////////// 
 
task CHECK_RD; 
input [7:0] ADDR; 
 
reg [10:0] gener_out, expec_out; 
reg parity_bit; 
 
integer i; 
 
begin 
 
    // generated frame 
 
    @(posedge DUT.U_UART_TOP.TX_OUT_V); 
 
    for(i=0; i<11; i=i+1) 
    begin 
 
        @(negedge DUT.U_UART_TOP.TX_CLK); 
        gener_out[i] = TX_OUT_tb; 
 
    end 
 
 
    // calculate expected parity bit 
 
    if(DUT.U_REG_File.REG2[0]) 
    begin 
 
        if(DUT.U_REG_File.REG2[1]) 
            parity_bit = ~^RF_READ(ADDR[3:0]); 
        else 
            parity_bit = ^RF_READ(ADDR[3:0]); 
 
    end 
    else 
        parity_bit = 1'b1; 
 
 
    // expected frame 
 
    if(DUT.U_REG_File.REG2[0]) 
        expec_out = { 
            1'b1, 
            parity_bit, 
            RF_READ(ADDR[3:0]), 
            1'b0 
        }; 
    else 
        expec_out = { 
            1'b1, 
            1'b1, 
            RF_READ(ADDR[3:0]), 
            1'b0 
        }; 
 
 
    if(gener_out == expec_out) 
    begin 
 
        $display("Read Operation is succeeded with configurations PARITY_ENABLE=%d PARITY_TYPE=%d PRESCALE=%d", 
                 DUT.U_REG_File.REG2[0], 
                 DUT.U_REG_File.REG2[1], 
                 DUT.U_REG_File.REG2[7:2]); 
 
        $display("Generated = %b , Expected = %b", 
                 gener_out, 
                 expec_out); 
 
    end 
    else 
    begin 
 
        $display("Read Operation is failed with configurations PARITY_ENABLE=%d PARITY_TYPE=%d PRESCALE=%d", 
                 DUT.U_REG_File.REG2[0], 
                 DUT.U_REG_File.REG2[1], 
                 DUT.U_REG_File.REG2[7:2]); 
 
        $display("Generated = %b , Expected = %b", 
                 gener_out, 
                 expec_out); 
 
        $display("Generated = %h , Expected = %h", 
                 gener_out, 
                 expec_out); 
 
    end 
 
end 
endtask 
 
 
 
//////////////// SEND ALU CC COMMAND ////////////////// 
 
task SEND_ALU_WOP_CMD; 
input [7:0] OP_A; 
input [7:0] OP_B; 
input [7:0] FUNC; 
 
begin 
 
    LD_FRAME(8'hCC);    
    LD_FRAME(OP_A);    
    LD_FRAME(OP_B);    
    LD_FRAME(FUNC);    
 
end 
endtask 
 
 
 
//////////////// SEND ALU DD COMMAND ////////////////// 
 
task SEND_ALU_WOP_CMD_DD; 
input [7:0] FUNC; 
 
begin 
 
    LD_FRAME(8'hDD); 
    LD_FRAME(FUNC); 
 
end 
endtask 
 
 
 
//////////////// CHECK ALU ////////////////// 
 
task CHECK_ALU; 
input [3:0] FUNCTION; 
 
reg [10:0] gener_byte0, gener_byte1; 
reg [10:0] expec_byte0, expec_byte1; 
 
reg parity_bit0, parity_bit1; 
 
reg [15:0] ALU_OUT_RESULT; 
 
integer i; 
 
begin 
 
    // generated first byte 
 
    @(posedge DUT.U_UART_TOP.TX_OUT_V); 
 
    for(i=0; i<11; i=i+1) begin 
 
        @(negedge DUT.U_UART_TOP.TX_CLK); 
        gener_byte0[i] = TX_OUT_tb; 
 
    end 
 
 
    // generated second byte 
 
    @(posedge DUT.U_UART_TOP.TX_OUT_V); 
 
    for(i=0; i<11; i=i+1) begin 
 
        @(negedge DUT.U_UART_TOP.TX_CLK); 
        gener_byte1[i] = TX_OUT_tb; 
 
    end 
 
 
    // calculate expected ALU result 
 
    case (FUNCTION) 
 
        4'b0000: 
            ALU_OUT_RESULT = RF_READ(0) + 
                             RF_READ(1); 
 
        4'b0001: 
            ALU_OUT_RESULT = RF_READ(0) - 
                             RF_READ(1); 
 
        4'b0010: 
            ALU_OUT_RESULT = RF_READ(0) * 
                             RF_READ(1); 
 
        4'b0011: 
            ALU_OUT_RESULT = RF_READ(0) / 
                             RF_READ(1); 
 
        4'b0100: 
            ALU_OUT_RESULT = RF_READ(0) & 
                             RF_READ(1); 
 
        4'b0101: 
            ALU_OUT_RESULT = RF_READ(0) | 
                             RF_READ(1); 
 
        4'b0110: 
            ALU_OUT_RESULT = ~(RF_READ(0) & 
                               RF_READ(1)); 
 
        4'b0111: 
            ALU_OUT_RESULT = ~(RF_READ(0) | 
                               RF_READ(1)); 
 
        4'b1000: 
            ALU_OUT_RESULT = RF_READ(0) ^ 
                             RF_READ(1); 
 
        4'b1001: 
            ALU_OUT_RESULT = ~(RF_READ(0) ^ 
                               RF_READ(1)); 
 
        4'b1010: begin 
 
            if(RF_READ(0) == 
               RF_READ(1)) 
 
                ALU_OUT_RESULT = 16'b1; 
 
            else 
                ALU_OUT_RESULT = 16'b0; 
 
        end 
 
        4'b1011: begin 
 
            if(RF_READ(0) > 
               RF_READ(1)) 
 
                ALU_OUT_RESULT = 16'b10; 
 
            else 
                ALU_OUT_RESULT = 16'b0; 
 
        end 
 
        4'b1100: begin 
 
            if(RF_READ(0) < 
               RF_READ(1)) 
 
                ALU_OUT_RESULT = 16'b11; 
 
            else 
                ALU_OUT_RESULT = 16'b0; 
 
        end 
 
        4'b1101: 
            ALU_OUT_RESULT = RF_READ(0) >> 1; 
 
        4'b1110: 
            ALU_OUT_RESULT = RF_READ(0) << 1; 
 
        4'b1111: 
            ALU_OUT_RESULT = 16'b0; 
 
    endcase 
 
 
    // calculate parity for first byte 
 
    if(DUT.U_REG_File.REG2[0]) 
    begin 
 
        if(DUT.U_REG_File.REG2[1]) 
            parity_bit0 = ~^ALU_OUT_RESULT[7:0]; 
        else 
            parity_bit0 = ^ALU_OUT_RESULT[7:0]; 
 
    end 
    else 
        parity_bit0 = 1'b1; 
 
 
    // calculate parity for second byte 
 
    if(DUT.U_REG_File.REG2[0]) 
    begin 
 
        if(DUT.U_REG_File.REG2[1]) 
            parity_bit1 = ~^ALU_OUT_RESULT[15:8]; 
        else 
            parity_bit1 = ^ALU_OUT_RESULT[15:8]; 
 
    end 
    else 
        parity_bit1 = 1'b1; 
 
 
    // expected first byte 
 
    if(DUT.U_REG_File.REG2[0]) 
        expec_byte0 = { 
            1'b1, 
            parity_bit0, 
            ALU_OUT_RESULT[7:0], 
            1'b0 
        }; 
    else 
        expec_byte0 = { 
            1'b1, 
            1'b1, 
            ALU_OUT_RESULT[7:0], 
            1'b0 
        }; 
 
 
    // expected second byte 
 
    if(DUT.U_REG_File.REG2[0]) 
        expec_byte1 = { 
            1'b1, 
            parity_bit1, 
            ALU_OUT_RESULT[15:8], 
            1'b0 
        }; 
    else 
        expec_byte1 = { 
            1'b1, 
            1'b1, 
            ALU_OUT_RESULT[15:8], 
            1'b0 
        }; 
 
 
    // compare generated and expected 
 
    if(gener_byte0 == expec_byte0 && 
       gener_byte1 == expec_byte1) 
 
        $display("ALU Operation is succeeded"); 
 
    else begin 
 
        $display("ALU Operation is failed"); 
 
        $display("Generated Byte 0 = %b , Expected Byte 0 = %b", 
                 gener_byte0, expec_byte0); 
 
        $display("Generated Byte 1 = %b , Expected Byte 1 = %b", 
                 gener_byte1, expec_byte1); 
 
        $display("Generated Byte 0 = %h , Expected Byte 0 = %h", 
                 gener_byte0, expec_byte0); 
 
        $display("Generated Byte 1 = %h , Expected Byte 1 = %h", 
                 gener_byte1, expec_byte1); 
 
    end 
 
end 
endtask 
 
 
 
///////////////////////////DUT////////////////////// 
 
SYSTEM_TOP DUT ( 
.REF_CLK(REF_CLK_tb), 
.UART_CLK(UART_CLK_tb), 
.SCAN_CLK(SCAN_CLK_tb), 
.SCAN_RST(SCAN_RST_tb), 
.TEST_MODE(TEST_MODE_tb), 
.SE(SE_tb), 
.SI(SI_tb), 
.SO(SO_tb), 
.RST(RST_tb), 
.RX_IN(RX_IN_tb), 
.TX_OUT(TX_OUT_tb), 
.PAR_ERR(PAR_ERR_tb), 
.STOP_ERR(STOP_ERR_tb) 
); 
 
 
 
////////////////Generate_CLK/////////////////// 
 
//REF_CLK 
 
always #(REF_CLK_PERIOD / 2.0) REF_CLK_tb = ~REF_CLK_tb; 
 
 
//UART_CLK 
 
always #(UART_CLK_PERIOD / 2.0) UART_CLK_tb = ~UART_CLK_tb; 
 
 
endmodule
