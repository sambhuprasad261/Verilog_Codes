module full_adder_behav(a, b, ci, s, co);

input [3:0] a, b;
input ci;
output reg [3:0] s;
output reg co;

always @(a or b  or ci) begin
/*
s = a^b^ci; // wrong

//co = (ci & (a^b)) | (a&b); //wrong

co = a&b | b&ci | ci&a; // wrong 
*/

{co, s} = a+b+ci;

end
endmodule
