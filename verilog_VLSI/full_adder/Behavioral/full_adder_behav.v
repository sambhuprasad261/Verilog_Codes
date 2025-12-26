module full_adder_behav(a, b, ci, s, co);

input a, b, ci;
output reg s, co;

always @(a or b  or ci) begin

s = a^b^ci;

co = (a&b) | (b&ci) | (ci&a);


end
endmodule
