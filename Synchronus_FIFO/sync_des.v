module sync_des(clk, rst, wr_en, rd_en, wdata, rdata, overflow, underflow, full, empty);

	parameter DEPTH = 16;
	parameter PTR_WIDTH = $clog2(DEPTH);
	parameter WIDTH = 8;

	input clk, rst, wr_en, rd_en;
	input [WIDTH-1:0] wdata;
	output reg [WIDTH-1:0] rdata;
	output reg overflow, underflow;
	output reg full, empty;
	
	reg [WIDTH-1:0] fifo [DEPTH-1:0];

	reg [PTR_WIDTH-1:0] wr_ptr, rd_ptr;
	reg wr_toggle_f, rd_toggle_f;
	integer i;

	always @(posedge clk)begin

		if(rst == 1) begin

			full = 0;
			empty = 1;
			rdata = 0;
			overflow = 0;
			underflow = 0;
			wr_ptr = 0;
			rd_ptr = 0;
			wr_toggle_f = 0;
			rd_toggle_f = 0;
			for (i = 0; i < DEPTH; i = i+1)
				fifo[i] = 0;

		end
		else begin
			overflow = 0;
			underflow = 0;
			if(wr_en == 1)begin
				if(full == 1) begin
					overflow = 1;
				end
				else begin
					fifo[wr_ptr] = wdata;
					if(wr_ptr == DEPTH-1)
						wr_toggle_f = ~wr_toggle_f;
					wr_ptr = wr_ptr + 1;
				end
			end
			if(rd_en == 1) begin
				if(empty == 1) begin
					underflow = 1;
				end
				else begin
					rdata = fifo[rd_ptr];
					if(rd_ptr == DEPTH-1)
						rd_toggle_f = ~rd_toggle_f;	
					rd_ptr = rd_ptr + 1;
				end
			end
		end
	end
	always @(*) begin
		if(wr_ptr == rd_ptr && wr_toggle_f == rd_toggle_f)begin
			empty = 1;
		end
		else begin
			empty = 0;
		end
		if(wr_ptr == rd_ptr && wr_toggle_f != rd_toggle_f) begin
			full = 1;
		end
		else begin
			full = 0;
		end
	end
endmodule