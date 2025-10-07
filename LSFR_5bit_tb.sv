module LSFR_5bit_tb();


logic       clk;
logic       reset;
logic [4:0] lsfr;

LSFR_5bit DUT(.clk(clk), .lsfr(lsfr), .reset(reset));


initial clk = 0;
always #2 clk = ~clk;

initial begin
    reset = 0;

    #4

    reset = 1;



end 


endmodule