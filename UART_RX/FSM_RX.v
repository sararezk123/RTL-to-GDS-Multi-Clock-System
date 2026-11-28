module FSM (
    input         clk,
    input         rst,
    input         rx_in,
    input         par_en,
    input [3:0]   bit_cnt,
    input         strt_glitch,
    input         parity_err,
    input         stop_err,
    input [5:0]   prescale,
    input [5:0]   edge_cnt,
    output reg    enable,
    output reg    dat_samp_en,
    output reg    strt_chk_en,
    output reg    par_chk_en,
    output reg    stp_chk_en,
    output reg    deser_en,
    output        data_valid

);

    localparam     IDLE = 3'b000,
                   START = 3'b001,
                   DATA = 3'b010,
                   PARITY = 3'b011,
                   STOP = 3'b100;

    reg [2:0]  current_state, next_state;
    reg data_valid_c;   // combinational
    reg data_valid_r;   // registered


   
    always @(posedge clk or negedge rst) begin
        if (!rst)
            current_state <= IDLE;
        else
            current_state <= next_state;
    end


    always @(*) begin
        case (current_state)
            IDLE: begin
                if (!rx_in)
                    next_state = START;
                else
                    next_state = IDLE;
            end
            START: begin
                if (strt_glitch)
                    next_state = IDLE; 
                else if (bit_cnt == 4'b0001) 
                    next_state = DATA;
                else
                    next_state = START;
            end
            DATA: begin
                if (bit_cnt == 4'b1001) 
                    next_state = par_en ? PARITY : STOP; 
                else
                    next_state = DATA;
            end
            PARITY: begin
                if (bit_cnt == 4'b1010)
                    next_state = STOP;
                else
                    next_state = PARITY;
            end
            STOP: begin
                if (par_en) begin
                 if (bit_cnt == 4'd10 && edge_cnt == prescale - 1'b1) begin
                  if (!rx_in)
                    next_state = START;
                   else
                    next_state = IDLE;
                  end
                 else begin
                   next_state = STOP;
                 end
                end
                else begin
                 if (bit_cnt == 4'd9 && edge_cnt == prescale - 1'b1) begin
                  if (!rx_in)
                   next_state = START;
                  else
                   next_state = IDLE;
                  end
                else begin
                   next_state = STOP;
                end
                end
            end
            default: next_state = IDLE; 
        endcase
    end

    always @(*) begin
        enable = 1'b0;
        dat_samp_en = 1'b0;
        strt_chk_en = 1'b0;
        par_chk_en = 1'b0;
        stp_chk_en = 1'b0;
        deser_en = 1'b0;
        data_valid_c = 1'b0;

        case (current_state)
            IDLE: begin
                enable = 1'b0; 
                dat_samp_en = 1'b0;
                strt_chk_en = 1'b0;
                par_chk_en = 1'b0;
                stp_chk_en = 1'b0;
                deser_en = 1'b0;
                data_valid_c = 1'b0;
            end
            START: begin
                enable = 1'b1;
                dat_samp_en = 1'b1;
              if(edge_cnt == (prescale/2) + 1'b1 )
                strt_chk_en = 1'b1; 
              else
                strt_chk_en = 1'b0;

            end
            DATA: begin
                enable = 1'b1;
                dat_samp_en = 1'b1; 
                if (edge_cnt == (prescale/2) + 1'b1)
                    deser_en = 1'b1; 
            else 
                deser_en = 1'b0; 
            end
            PARITY: begin
                enable = 1'b1;
                dat_samp_en = 1'b1;
            if (edge_cnt == (prescale/2) + 1'b1)
                par_chk_en = 1'b1; 
            else
                par_chk_en = 1'b0;
            end
            STOP: begin
                enable = 1'b1;
                dat_samp_en = 1'b1;

            if (edge_cnt == (prescale/2) + 1'b1)
                stp_chk_en = 1'b1; 
            else
                stp_chk_en = 1'b0;

            if (edge_cnt == (prescale-1'b1))
                data_valid_c = (!parity_err) & (!stop_err); 
            else
                data_valid_c = 1'b0;
            end
        endcase
    end

    always @(posedge clk or negedge rst) begin
    if (!rst) data_valid_r <= 1'b0;
    else      data_valid_r <= data_valid_c;
    end

assign data_valid = data_valid_r;

endmodule


