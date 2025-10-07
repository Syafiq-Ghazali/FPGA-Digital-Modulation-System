module slow2fast_tb();

    logic [12 -1: 0 ] indata;
    logic slowclk;
    logic fastclk;

    logic [12 - 1: 0 ] outdata;


slow2fast_clk
#(.width(12)) DUT(
    .indata(indata),
    .slowclk(slowclk),
    .fastclk(fastclk),

    .outdata(outdata)

);


initial slowclk = 0;
always #7 slowclk = ~slowclk;

initial fastclk = 0;
always #2 fastclk = ~fastclk;

    always_ff @(posedge slowclk) begin
        indata <= $urandom % 4096; 
    end


    initial begin
        #2000 $stop;
    end

endmodule 


