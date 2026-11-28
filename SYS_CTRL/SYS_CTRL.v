module SYS_CTRL #(
parameter BUS_WIDTH = 8,
parameter ADDR_WIDTH = 4,
parameter ALU_WIDTH = 16

)(

input                             CLK,
input                             RST,
input       [BUS_WIDTH-1:0]       RX_P_DATA,
input                             RX_D_Vld,
input       [BUS_WIDTH-1:0]       Rd_D_REG_file,
input                             Rd_D_Vld_REG_file,
input       [ALU_WIDTH-1:0]       ALU_OUT,
input                             ALU_OUT_Vld,
input                             FIFO_FULL,
output reg  [3:0]                 ALU_FUN,
output reg                        ALU_EN,
output reg                        GATE_EN,
output reg                        CLK_DIV_EN,
output reg  [ADDR_WIDTH-1:0]      Address_REG_file,
output reg                        WrEn_REG_file,
output reg                        RdEn_REG_file,
output reg  [BUS_WIDTH-1:0]       Wr_D_REG_file,
output reg  [BUS_WIDTH-1:0]        TX_P_DATA,
output reg                         wr_inc
);


// Stores the ALU result before sending it to the FIFO byte by byte
reg [15:0] ALU_OUT_reg;

// Stores the register file address received after a write command
reg [3:0]  WR_addr_reg;

// Stores the data read from the register file before sending it to the FIFO
reg [7:0]  RD_data_reg;


// Current and next states of the controller FSM
reg [3:0] current_state, next_state;


// FSM states
localparam IDLE                   = 4'b0000,
           WR_addr                = 4'b0001,
           WR_DATA                = 4'b0011,
           RD_addr                = 4'b0100,
           FIFO_FULL_check        = 4'b0101,
           DATA_READY             = 4'b1000,
           ALU_A_operand          = 4'b1001,
           ALU_B_operand          = 4'b0010,
           ALU_FUNC               = 4'b1010,
           ALU_OUT_wait           = 4'b1110,
           ALU_first_byte_write   = 4'b1111,
           ALU_second_byte_write  = 4'b1011;


// State register
// Updates the current state on every rising edge of CLK
always @(posedge CLK or negedge RST) begin

    if(!RST)
        current_state <= IDLE;
    else
        current_state <= next_state;

end


// Next-state logic
// Determines the next FSM state according to the received command
// and the status of the system
always @(*) begin

    case (current_state)

    // Wait for a new command from the UART receiver
    IDLE : begin

        if(RX_P_DATA == 8'hAA && RX_D_Vld)
            next_state = WR_addr;

        else if(RX_P_DATA == 8'hBB && RX_D_Vld)
            next_state = RD_addr;

        else if(RX_P_DATA == 8'hCC && RX_D_Vld)
            next_state = ALU_A_operand;

        else if(RX_P_DATA == 8'hDD && RX_D_Vld)
            next_state = ALU_FUNC;

        else
            next_state = IDLE;

    end


    // Receive the register address for the write command
    WR_addr : begin

        if(RX_D_Vld)
            next_state = WR_DATA;

        else
            next_state = WR_addr;

    end


    // Receive the data that will be written into the register file
    WR_DATA : begin

        if(RX_D_Vld)
            next_state = IDLE;

        else
            next_state = WR_DATA;

    end


    // Receive the register address for the read command
    RD_addr : begin

        if(RX_D_Vld)
            next_state = FIFO_FULL_check;

        else
            next_state = RD_addr;

    end


    // Wait until the FIFO has space to store the read data
    FIFO_FULL_check : begin

        if(!FIFO_FULL)
            next_state = DATA_READY;

        else
            next_state = FIFO_FULL_check;

    end


    // Send the register file data to the FIFO
    DATA_READY : begin

        next_state = IDLE;

    end


    // Receive the first ALU operand and store it in register 0
    ALU_A_operand : begin

        if(RX_D_Vld)
            next_state = ALU_B_operand;

        else
            next_state = ALU_A_operand;

    end


    // Receive the second ALU operand and store it in register 1
    ALU_B_operand : begin

        if(RX_D_Vld)
            next_state = ALU_FUNC;

        else
            next_state = ALU_B_operand;

    end


    // Receive the ALU function and start the ALU operation
    ALU_FUNC : begin

        if(RX_D_Vld)
            next_state = ALU_OUT_wait;

        else
            next_state = ALU_FUNC;

    end


    // Wait until the ALU finishes the operation
    ALU_OUT_wait : begin

        if(ALU_OUT_Vld)
            next_state = ALU_first_byte_write;

        else
            next_state = ALU_OUT_wait;

    end


    // Write the lower byte of the ALU result into the FIFO
    // Stay in this state if the FIFO is full
    ALU_first_byte_write : begin

        if(FIFO_FULL)
            next_state = ALU_first_byte_write;

        else
            next_state = ALU_second_byte_write;

    end


    // Write the upper byte of the ALU result into the FIFO
    // Stay in this state if the FIFO is full
    ALU_second_byte_write : begin

        if(FIFO_FULL)
            next_state = ALU_second_byte_write;

        else
            next_state = IDLE;

    end


    // Return to the idle state if an invalid state is reached
    default : begin

        next_state = IDLE;

    end

    endcase

end


// Store the register address received during a write command
always @(posedge CLK or negedge RST) begin

    if(!RST)
        WR_addr_reg <= 4'b0;

    else if(current_state == WR_addr && RX_D_Vld)
        WR_addr_reg <= RX_P_DATA[3:0];

end


// Store the data read from the register file
// This registered value is used later when writing to the FIFO
always @(posedge CLK or negedge RST) begin

    if(!RST)
        RD_data_reg <= 8'b0;

    else if(Rd_D_Vld_REG_file)
        RD_data_reg <= Rd_D_REG_file;

end


// Store the ALU result when it becomes valid
// The result is later transmitted as two separate bytes
always @(posedge CLK or negedge RST) begin

    if(!RST)
        ALU_OUT_reg <= 16'b0;

    else if(ALU_OUT_Vld)
        ALU_OUT_reg <= ALU_OUT;

end


// Output and control logic
// Generates the control signals according to the current FSM state
always @(*) begin

    // Default values
    ALU_FUN         = 4'b0;
    ALU_EN          = 1'b0;
    GATE_EN         = 1'b0;
    Address_REG_file = 4'b0;
    WrEn_REG_file   = 1'b0;
    RdEn_REG_file   = 1'b0;
    Wr_D_REG_file   = 8'b0;
    TX_P_DATA       = 8'b0;
    wr_inc          = 1'b0;
    CLK_DIV_EN      = 1'b1;


    case (current_state)

        // No operation while waiting for a new command
        IDLE : begin
        end


        // Address is received through RX_P_DATA
        WR_addr : begin
        end


        // Write the received data into the selected register
        WR_DATA : begin

            Address_REG_file = WR_addr_reg;
            WrEn_REG_file    = RX_D_Vld;
            Wr_D_REG_file    = RX_P_DATA;

        end


        // Read data from the selected register
        RD_addr : begin

            if(RX_D_Vld) begin

                Address_REG_file = RX_P_DATA[3:0];
                RdEn_REG_file    = 1'b1;

            end

        end


        // Wait for FIFO space
        FIFO_FULL_check : begin
        end


        // Send the stored register data to the FIFO
        DATA_READY : begin

            TX_P_DATA = RD_data_reg;
            wr_inc    = 1'b1;

        end


        // Store the first ALU operand in register 0
        ALU_A_operand : begin

            Address_REG_file = 4'b0;
            WrEn_REG_file    = RX_D_Vld;
            Wr_D_REG_file    = RX_P_DATA;

        end


        // Store the second ALU operand in register 1
        ALU_B_operand : begin

            Address_REG_file = 4'b1;
            WrEn_REG_file    = RX_D_Vld;
            Wr_D_REG_file    = RX_P_DATA;

        end


        // Apply the ALU function and enable the ALU operation
        ALU_FUNC : begin

            ALU_FUN = RX_P_DATA[3:0];
            ALU_EN  = RX_D_Vld;
            GATE_EN = RX_D_Vld;

        end


        // Wait for the ALU result
        ALU_OUT_wait : begin
        end


        // Send the lower byte of the ALU result to the FIFO
        ALU_first_byte_write : begin

            TX_P_DATA = ALU_OUT_reg[7:0];
            wr_inc    = 1'b1;

        end


        // Send the upper byte of the ALU result to the FIFO
        ALU_second_byte_write : begin

            TX_P_DATA = ALU_OUT_reg[15:8];
            wr_inc    = 1'b1;

        end


        // Default output values for an invalid state
        default : begin

            ALU_FUN          = 4'b0;
            ALU_EN           = 1'b0;
            GATE_EN          = 1'b0;
            Address_REG_file = 4'b0;
            WrEn_REG_file    = 1'b0;
            RdEn_REG_file    = 1'b0;
            Wr_D_REG_file   = 8'b0;
            TX_P_DATA        = 8'b0;
            wr_inc           = 1'b0;
            CLK_DIV_EN       = 1'b1;

        end

    endcase

end

endmodule    



