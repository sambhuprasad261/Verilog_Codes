

module encode4x2_behav(i, o, v);

input [3:0] i;
output reg v;
output reg [1:0] o;
/*
always @(*) begin
v = 1;
o = 2'b00;

casex(i)

4'b0001: o = 2'b00;

4'b0010: o = 2'b01;

4'b0100: o = 2'b10;

4'b1000: o = 2'b11;

4'bxxxx: o = 2'bxx;

default: o = 2'b00;

endcase
end
*/



endmodule