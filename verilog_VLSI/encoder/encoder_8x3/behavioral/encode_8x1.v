
module encode_8x1(i, o, v);

input [7:0] i;
output reg v;
output reg [2:0] o;

always @(*) begin
v = 1;
o = 3'b000;

case(i)

8'b00000001: o = 3'b000;
8'b00000010: o = 3'b001;
8'b00000100: o = 3'b010;
8'b00001000: o = 3'b011;
8'b00010000: o = 3'b100;
8'b00100000: o = 3'b101;
8'b01000000: o = 3'b110;
8'b10000000: o = 3'b111;

default: begin

v= 0;
o= 3'bxxx;

end

endcase

end

endmodule
