module LSFR_5bit
(
input logic        clk,
input logic        reset,

output logic [4:0] lsfr
);


always_ff @(posedge clk, negedge reset)
begin
    if ( !reset ) // If reset is 0 then set a intial value ( 1 )for lsfr to not make it 0 
    begin 
       lsfr <= 5'd1; 
    end else 
    begin

        lsfr     <= {lsfr[0] ^ lsfr[2], lsfr[4], lsfr[3], lsfr[2], lsfr[1]};    // follows the LFSR logic
    end
end 


endmodule