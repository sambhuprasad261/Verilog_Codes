
module mem_des(clk, rst, write, read, wr_rd, ready, valid, addr);

	parameter DEPTH = 1024;
	parameter WIDTH = 32;
	//parameter SIZE = DEPTH*WIDTH;
	parameter ADDR = $clog2(DEPTH);

	input clk, rst,valid;
	input [WIDTH-1:0] write;
	input [ADDR-1:0] addr;
	input wr_rd;
	output reg [WIDTH-1:0] read;
	output reg ready;
	integer i;

	reg [WIDTH-1:0] mem [DEPTH-1:0];

	always @(posedge clk) begin

		if(rst == 1) begin

			ready <= 0;
			read <= 0;
			for(i = 0; i < DEPTH; i = i+1)begin

				mem[i] <= 0;

			end

		end

		else begin

			if(valid == 1) begin

				ready <= 1;
				if(wr_rd == 1) begin

					mem[addr] <= write;

				end

				else begin

					read <= mem[addr];

				end

			end

			else begin

				ready <= 0;

			end

		end
	
	end

endmodule
