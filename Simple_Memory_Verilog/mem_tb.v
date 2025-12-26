`include "mem_design.v"

module tb;

	parameter DEPTH = 64;
	parameter WIDTH = 32;
	//parameter SIZE = DEPTH*WIDTH;
	parameter ADDR = $clog2(DEPTH);

	reg clk, rst,valid;
	reg [WIDTH-1:0] write;
	reg [ADDR-1:0] addr;
	reg wr_rd;
	wire [WIDTH-1:0] read;
	wire ready;
	integer i;
	integer seed = 1246;
	reg [8*30:1] testname;
	
	mem_des #(.DEPTH(DEPTH), .WIDTH(WIDTH), .ADDR(ADDR)) dut (.clk(clk), .rst(rst), .valid(valid), .wr_rd(wr_rd), .write(write), .addr(addr), .read(read), .ready(ready));

	initial begin

		clk = 0;
		forever #5 clk = ~clk;
	end

	initial begin
		$dumpfile("waveform.vcd");
		$dumpvars(0, tb);       // Dump TB and submodules
		$dumpvars(0, tb.dut);    // Dump DUT explicitly (internal signals)
	end

	initial begin

		rst_mem();
		$value$plusargs("testname=%s", testname);

		case(testname)

			"test_fd_write_fd_read": begin

				write_mem_fd(0, DEPTH/4);
				read_mem_fd(0, DEPTH/4);			

			end

			"test_fd_write_bd_read": begin

				write_mem_fd(0, DEPTH/4);
				read_mem_bd(0, DEPTH/4);

			end
		
			"test_bd_write_fd_read": begin

				write_mem_bd(0, 5);
				read_mem_fd(0, 5);

			end

			"test_bd_write_bd_read": begin

				write_mem_bd(0, DEPTH/4);
				read_mem_bd(0, DEPTH/4);

			end
/*
			default: begin

				write_mem_fd(0, DEPTH-1);
				read_mem_fd(0, DEPTH-1);	

			end
*/
		endcase

		#100;	
		$finish();
	end



	task rst_mem();
		begin
		rst = 1;
		addr = 0;
		write = 0;
		valid = 0;
		wr_rd = 0;
		@(posedge clk);
		rst = 0;
		end
	endtask

	task write_mem_fd(input [ADDR-1:0] start_loc, input [ADDR-1:0] num_loc);
	begin
		for(i = start_loc; i < start_loc+num_loc; i = i+1)begin
			
			@(posedge clk);
			addr = i;
			write = $random(seed);
			valid = 1;
			wr_rd = 1;
			@(posedge clk);
			wait(ready == 1);

		end

		@(posedge clk);
		addr = 0;
		write = 0;
		wr_rd = 0;
		valid = 0;
	end
	endtask

	task read_mem_fd(input [ADDR-1:0] start_loc, input [ADDR-1:0] num_loc);
	begin
		for(i = start_loc; i < start_loc+num_loc; i = i+1)begin
			
			@(posedge clk);
			addr = i;
			valid = 1;
			wr_rd = 0;
			@(posedge clk);
			wait(ready == 1);

		end
	@(posedge clk);
	addr = 0;
	wr_rd = 0;
	valid = 0;
	end
	endtask

	task write_mem_bd(input [ADDR-1:0] start_loc, input [ADDR-1:0] num_loc);
	begin
		
		$readmemh("image.hex", dut.mem, start_loc, num_loc);
		
	end
	endtask

	task read_mem_bd(input [ADDR-1:0] start_loc, input [ADDR-1:0] num_loc);
	begin
			
		$writememh("image_out.hex", dut.mem, start_loc, start_loc+num_loc);

	end
	endtask

endmodule