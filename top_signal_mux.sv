module top_signal_mux(
input  [3:0]  modulation_selector,

input  [11:0] sinwave_3carrier,

input  [11:0] dds_carrier_ASK,
input  [11:0] dds_carrier_BPSK,
input  [11:0] dds_carrier_FSK,
input         lfsr_lsb, 


input         clk,

output [11:0] actual_selected_modulation_unsync


);


always_ff @(posedge clk)
begin   
    case(modulation_selector)           // A mux that sleects which signal

    4'd0: actual_selected_modulation_unsync <= dds_carrier_ASK;

    4'd1: actual_selected_modulation_unsync <= dds_carrier_FSK;

    4'd2: actual_selected_modulation_unsync <= dds_carrier_BPSK;

    4'd3: 
    begin
        actual_selected_modulation_unsync <= lfsr_lsb ?  12'b0 : 12'b1000_0000_0000;  // 2 complenents ( 0 -> middle : 100.. -> bot ) 
    end

    endcase
end


0
endmodule