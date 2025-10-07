module fast2slow_clk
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


always_ff @(posedge fastclk)
begin
    reg1 <= indata;
    if ( clkreg2 ) reg3 <= reg1;
end


always_ff @(negedge fastclk)
begin  
    clkreg1 <= slowclk; // sets a enable to reg3 flip flop
    clkreg2 <= clkreg1;
end

always_ff @(posedge slowclk) 
begin
        outdata <= reg3;    // when slowclk is on and reg3 is on outdata because the reg3
end



endmodule