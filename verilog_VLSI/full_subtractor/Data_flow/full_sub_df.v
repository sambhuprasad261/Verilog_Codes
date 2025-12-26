
module full_sub_df(a, b, bin, d, bo);

input a, b, bin;
output d, bo;

assign d = a  ^ b ^ bin;
assign bo = ((~a)&b) |(((~(a^b))&bin));

endmodule