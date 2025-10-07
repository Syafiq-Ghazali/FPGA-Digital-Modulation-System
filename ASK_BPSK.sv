module ASK_BPSK
(
input         clk,
input         LFSR_lsb,
input  [11:0] sinwave_3carrier,
output [11:0] dds_carrier_ASK,
output [11:0] dds_carrier_BPSK

);

always_ff @(posedge clk)
begin
 dds_carrier_ASK  <= LFSR_lsb ? sinwave_3carrier : 12'b0;                   // when LFSR[0] is true keep the oringal sin wave then if is off turn it off
 dds_carrier_BPSK <= LFSR_lsb ? sinwave_3carrier : (0 - sinwave_3carrier);  // Keep the sinwave and when is off flip the signal
end


endmodule