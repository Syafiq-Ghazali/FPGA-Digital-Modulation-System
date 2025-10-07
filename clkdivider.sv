`timescale 1ns / 1ps
module clkdivider(inclk,outclk,outclk_Not,div_clk_count,Reset);
   input logic inclk;
	 input logic Reset;
    output logic outclk;
	 output logic outclk_Not;
	 input logic [31:0] div_clk_count;
	 

	logic [31:0] count = 32'b0;
	
	always_ff @(posedge inclk, posedge Reset)
	begin
		if (Reset) // if reset is true restart the count and turn outclk off
		 begin
			count <= 32'b0;
			outclk <= 1'b0;
		end
		else if  (count >= div_clk_count)
		 begin // if the count has reach div_clk_count (div_clk_count = inputfreq/(2*desiredfreq)) [-_-_-_-_-]    [-_-_-_-_-]    [-_-_-_-_-]
		 	   //                                                                                 div_clk_count  div_clk_count  div_clk_count
		    count <= 32'b0;  // restart the counter
			outclk <= ~outclk; //switch the new clk output
		end
		else count <= count + 1; // add one to counter
	end

	assign outclk_Not = ~outclk; // to produce a outclk_Not

endmodule

