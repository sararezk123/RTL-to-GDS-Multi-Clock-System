module REG_File #(
    parameter WIDTH = 16,
    parameter DEPTH = 8,
    parameter ADDR  = 4
)
(
    input                       CLK,
    input                       RST,
    input  [WIDTH-1:0]          WrData,
    input  [ADDR-1:0]           Address,
    input                       WrEn,
    input                       RdEn,
    output reg [WIDTH-1:0]      RdData,
    output      [WIDTH-1:0]     REG0,
    output      [WIDTH-1:0]     REG1,
    output      [WIDTH-1:0]     REG2,
    output      [WIDTH-1:0]     REG3,
    output reg                  RdData_Valid
);

    // Register file memory
    // DEPTH registers, each with WIDTH bits
    reg [WIDTH-1:0] Reg_File [DEPTH-1:0];

    integer i;

    // Sequential logic for register file operations
    // Active-low asynchronous reset
    always @ (posedge CLK or negedge RST)
    begin 

        // Reset the register file and read outputs
        if(!RST)
        begin
            RdData <= 'b0;
            RdData_Valid <= 1'b0;

            // Initialize all registers
            for(i = 0; i < DEPTH; i = i + 1)
            begin

                // REG2 stores the default UART configuration
                // PRESCALE = 32, EVEN PARITY, PARITY ENABLED
                if(i == 'd2)
                    Reg_File[i] <= 'b1000_0001;

                // REG3 stores the default TX clock divider ratio
                else if(i == 'd3)
                    Reg_File[i] <= 'b0010_0000;

                // All other registers are initialized to zero
                else
                    Reg_File[i] <= 'b0;
            end
        end

        // Write operation
        // Write is performed only when WrEn is high
        // and RdEn is low
        else if(WrEn && !RdEn)
        begin
            Reg_File[Address] <= WrData;
        end

        // Read operation
        // Read is performed only when RdEn is high
        // and WrEn is low
        else if(RdEn && !WrEn)
        begin
            RdData <= Reg_File[Address];

            // Indicate that the read data is valid
            RdData_Valid <= 1'b1;
        end

    end

    // Direct access to the first four registers
    assign REG0 = Reg_File[0];
    assign REG1 = Reg_File[1];
    assign REG2 = Reg_File[2];
    assign REG3 = Reg_File[3];

endmodule

