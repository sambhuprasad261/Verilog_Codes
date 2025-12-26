`include "sync_des.v"

module tb;

	parameter DEPTH = 16;
	parameter PTR_WIDTH = $clog2(DEPTH);
	parameter WIDTH = 8;
	reg clk, rst, wr_en, rd_en;
	reg [WIDTH-1:0] wdata;
	wire[WIDTH-1:0] rdata;
	wire overflow, underflow;
	wire full, empty;
	integer i;
	integer seed;
	reg [8*30:1] testname;
	
	sync_des #(.DEPTH(DEPTH), .PTR_WIDTH(PTR_WIDTH), .WIDTH(WIDTH)) dut (.clk(clk), .rst(rst), .wr_en(wr_en), .rd_en(rd_en), .wdata(wdata), .rdata(rdata), .overflow(overflow), .underflow(underflow), .full(full), .empty(empty));
	
	initial begin

		clk = 0;
		forever #5 clk = ~clk;

	end

	initial begin
		seed = 1657;
		$value$plusargs("testname=%s", testname);
		rst_fifo();
		case(testname)
		"t1_full":begin
			write_fifo(DEPTH);
		end
		"t2_empty":begin
			write_fifo(10);
			read_fifo(10);
		end
		"t3_overflow":begin
			write_fifo(DEPTH+1);
		end
		"t4_underflow":begin
			write_fifo(20);
			read_fifo(25);
		end
		"t5_concur_wr_rd":begin
		end
		endcase
		#100;
		$finish();

	end

	task rst_fifo();

	begin

		rst = 1;
		wr_en = 0;
		rd_en = 0;
		wdata = 0;
		@(posedge clk);
		rst = 0;

	end

	endtask

	task write_fifo(input integer num_write);

	begin

		for(i = 0; i<num_write; i = i+1) begin

			@(posedge clk);
			wr_en = 1;
			wdata = $random(seed);

		end
			@(posedge clk);
			wr_en = 0;
			wdata = 0;
	
	end

	endtask


	task read_fifo(input integer num_read);

	begin

		for(i = 0; i<num_read; i = i+1) begin

			@(posedge clk);
			rd_en = 1;
			
		end
			@(posedge clk);
			rd_en = 0;
	
	end

	endtask

endmodule
