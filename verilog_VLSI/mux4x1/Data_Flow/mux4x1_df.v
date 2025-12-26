
module mux4x1_df(i, s, y);

input [3:0] i;
input [1:0] s;
output y;

//assign y = ((s == 2'b00) ? i[0]:(s == 2'b01) ? i[1]:(s == 2'b10) ? i[2]:(s == 2'b11) ? i[3]: 1'bx); 

assign y = (i[0]&~s[0]&~s[1]) | (i[1]&s[0]&~s[1]) | (i[2]&~s[0]&s[1]) | (i[3]&s[0]&s[1]);
endmodule