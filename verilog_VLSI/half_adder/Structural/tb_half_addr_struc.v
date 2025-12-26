

`include "half_adder_struc.v"

module tb_s;
  
  reg p,q;
  wire r,t;
  
  half_adder_struc dut(p, q, r, t);
  initial begin
/*
  p = 0;
  q = 0;
  #1;
  $display("[%0t] a = %0b, b = %0b, s = %0b, c = %0b",$time, p, q, r, t );
  
  p = 0;
  q = 1;
  #1;
  $display("[%0t] a = %0b, b = %0b, s = %0b, c = %0b",$time, p, q, r, t );
  
  p = 1;
  q = 0;
  #1;
  $display("[%0t] a = %0b, b = %0b, s = %0b, c = %0b",$time, p, q, r, t );
  
  p = 1;
  q = 1;
  #1;
  $display("[%0t] a = %0b, b = %0b, s = %0b, c = %0b",$time, p, q, r, t );
*/

//random values
repeat(10) begin
p = $random;
q = $random;
#1
$display("[%0t] a = %0b, b = %0b, s = %0b, c = %0b",$time, p, q, r, t );
end
  end
endmodule