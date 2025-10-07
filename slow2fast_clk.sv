module slow2fast_clk
#(parameter width = 8)
(
    input logic [width - 1: 0 ] indata,
    input logic slowclk,
    input logic fastclk,

    output logic [width - 1: 0 ] outdata

);
// A parameter that changes the size of the bus
logic [width - 1:0 ] reg1;
logic [width - 1:0 ] reg3;


logic               clkreg1;
logic               clkreg2;


always_ff @(posedge slowclk)
begin
    reg1 <= indata;         // when slowclk is high make indata go into reg1
end


always_ff @(negedge fastclk)
begin  
    clkreg1 <= slowclk;     // sets up a enable for reg3 
    clkreg2 <= clkreg1;
end

always_ff @(posedge fastclk) 
begin
    if ( clkreg2 ) reg3 <= reg1;
end

always_ff @(posedge fastclk) 
begin
    outdata <= reg3;
end


endmodule