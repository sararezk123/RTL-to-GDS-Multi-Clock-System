module FSM_TX (

input             CLK,
input             RST,
input             Data_Valid,
input             ser_done,
input             par_en,
output  reg       ser_en,
output  reg [1:0] mux_sel,
output  reg       busy
);

reg [2:0] Current_State,Next_State;

localparam  IDLE =3'b000,
            START =3'b001,
            SERIAL =3'b011,
            PARITY =3'b010,
            STOP =3'b110;
            

always @ (posedge CLK or negedge RST)
begin
 if(!RST)
  begin
  Current_State <= IDLE;
  end
 else
  begin
  Current_State <= Next_State;
  end
end

 always @ (*)
begin
  case (Current_State)
   IDLE: begin 
     if(Data_Valid)
      Next_State = START;
     else
       Next_State = IDLE;
       end
    START: begin
      Next_State = SERIAL;
       end
    SERIAL : begin 
       if(!ser_done)
     Next_State = SERIAL;
       else if(par_en)
     Next_State = PARITY;
       else
     Next_State = STOP;
      end 
    PARITY : begin
     Next_State = STOP;
      end
    STOP : begin 
     Next_State = IDLE;
      end
    default : begin
     Next_State = IDLE;
      end
    endcase
  end
  

always @ (*)
 begin 
    busy = 1'b0;
    ser_en  = 1'b0;
    mux_sel = 2'b10;
  case(Current_State)
  IDLE : begin
    busy = 1'b0;
    ser_en = 1'b0;
    mux_sel = 2'b10;
 end
START : begin
  busy = 1'b1;
  ser_en = 1'b1;
  mux_sel = 2'b00;
 end
SERIAL : begin
  busy = 1'b1;
  ser_en = 1'b1;
  mux_sel = 2'b10;
 end
PARITY : begin
  busy = 1'b1;
  ser_en = 1'b0;
  mux_sel = 2'b11;
 end
STOP : begin 
  busy = 1'b1;
  ser_en = 1'b0;
  mux_sel = 2'b01;
 end
default : begin
  busy = 1'b0;
  ser_en  = 1'b0;
  mux_sel = 2'b10;
  end
endcase
end
endmodule

 

    






