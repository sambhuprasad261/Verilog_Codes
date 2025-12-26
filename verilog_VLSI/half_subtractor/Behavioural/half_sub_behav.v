module half_sub_behav(p, q, d, b);

input p, q;
output reg d;
output reg b;

always @(p or q) begin

d <= p ^ q;
b <= ~(p) & q;

end

endmodule
