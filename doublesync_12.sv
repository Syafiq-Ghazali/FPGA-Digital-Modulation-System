module doublesync_12(indata,
				  outdata,
				  clk,
				  reset);

input [11:0] indata;
input clk,reset;
output [11:0] outdata;

reg [11:0] reg1;
reg [11:0] reg2;

always @(posedge clk or negedge reset)
begin
	 if (!reset)
	 begin
	 	reg1 <= 1'b0;
		reg2 <= 1'b0;
	 end else 
	 begin
	 	reg1 <= indata;
		reg2 <= reg1;
	 end
end

assign outdata = reg2;

endmodule
