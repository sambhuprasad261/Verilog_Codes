
module priority_4x2_behav(i, o, v);

input [3:0] i;
output reg v;
output reg[1:0] o;

//method 1 :- boolean expressions
/*
always @(*) begin

o[1] <= i[3] | i[2];
o[0] <= i[3] | (i[1] & (~i[2]));
v <= i[3] | i[2] | i[1] | i[0];

end
*/

//method 2 :- case statements
always @(*) begin
o = 2'bxx;
v = 1;

casex(i)

4'b0001: o = 2'b00;
4'b001x: o = 2'b01;
4'b01xx: o = 2'b10;
4'b1xxx: o = 2'b11;
default: begin
o = 2'b00;
v = 0;
end
endcase

end

endmodule
