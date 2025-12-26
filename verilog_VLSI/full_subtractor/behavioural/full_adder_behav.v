

module full_sub_behav(a, b, bin, d, bo);

input a, b, bin;
output reg d, bo;

always @(a or b or bin) begin
d = a  ^ b ^ bin;
bo = ((~a)&b) |(((~(a^b))&bin));
end
endmodule