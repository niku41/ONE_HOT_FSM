`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.02.2026 10:26:15
// Design Name: 
// Module Name: tb_one_hot_fsm
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module tb_one_hot_fsm();

reg tb_clk;
reg tb_rst;
reg tb_in;
wire tb_out;

 one_hot_fsm DUT(.clk(tb_clk),.rst(tb_rst),.in(tb_in),.out(tb_out));

 // clock
 initial
 begin
	 tb_clk = 1'b0;
 forever
 #5 tb_clk = ~tb_clk;
 end

 // generating stimulus
 integer i;
 initial
 begin
 	tb_rst <= 1'b1;
	tb_in <= 0;
	#10;
	tb_rst <= 1'b0;
	#15;
	tb_in <= 1;
	#10;
	tb_in <= 0;
	#10;
	tb_in <= 1;
	#10;
	tb_in <= 0;
	#10;
	tb_in <= 1;
	#10;
	tb_in <= 1;
	#10;
	tb_in <= 0;
	#10;
	tb_in <= 1;
	#10;
	tb_in <= 1;
	#10;
	tb_in <= 0;
	#10;
	tb_in <= 0;
	#10;
	tb_in <= 0;
	#10;
	tb_in <= 1;
	#10;
	tb_in <= 0;
	#10;
	tb_in <= 1;
	#10;
	tb_in <= 1;
	#10;
	tb_in <= 0;
	#10;
	tb_in <= 1;
	#10;
	for(i=0;i<512;i=i+1)
	begin
	  tb_in <= $urandom_range(0,1);
	  @(posedge tb_clk);
	end
	#100;
	$finish();
 end
 

 initial
 begin
 	$monitor("Time - %d | tb_rst - %b | tb_in - %b ",$time,tb_rst,tb_in);
 end

endmodule
