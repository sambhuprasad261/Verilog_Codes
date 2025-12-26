
module mux2x1(i0, i1, s, y);

input [4:0] i0, i1;
input s;
output reg [4:0] y;

always @(i0 or i1 or s) begin

if( s == 1) begin

y <= i1;
end

else if ( s == 0) begin

y <= i0;
end

else begin
y <= 1'bx;
end

end

endmodule