`include "half_sub.v"

module full_sub(a, b, bin, d, bo);

input a, b, bin;
output d, bo;

half_sub u0(.a(a), .b(b), .d(n1), .bo(n2));
half_sub u1(.a(n1), .b(bin), .d(d), .bo(n3));
or(bo, n3, n2);

endmodule
