
module mux8x1(i, s, y);

input [7:0] i;
input [2:0] s;
output reg y;


always @(*) begin

case(s)

3'b000: begin
y = i[0]; 
end

3'b001: begin
y = i[1]; 
end

3'b010: begin
y = i[2]; 
end

3'b011: begin
y = i[3]; 
end

3'b100: begin
y = i[4]; 
end

3'b101: begin
y = i[5]; 
end


3'b110: begin
y = i[6]; 
end

3'b111: begin
y = i[7]; 
end

default: begin
y = 1'bx; 
end

endcase

end

endmodule