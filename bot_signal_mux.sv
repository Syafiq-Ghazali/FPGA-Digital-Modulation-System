module bot_signal_mux
(
    input logic         clk,
    input logic [7:0]   signal_selector,
    input  [3:0]  modulation_selector,


    input logic [11:0]  sinwave_3carrier,
    input logic [11:0]  coswave_3carrier,
    input logic [11:0]  squwave_3carrier,
    input logic [11:0]  sawwave_3carrier,

    input logic [11:0] FSK_carrier_sin,
    input logic [11:0] FSK_carrier_cos,
    input logic [11:0] FSK_carrier_squ,
    input logic [11:0] FSK_carrier_saw,



    output logic [11:0] actual_selected_signal_unsync
);


always_ff @(posedge clk)
begin

if ( modulation_selector == 4'd1)           // If FSK is selected use the FSK waveform
    begin
        case(signal_selector)

        3'd0: actual_selected_signal_unsync <= FSK_carrier_sin;

        3'd1: actual_selected_signal_unsync <= FSK_carrier_cos;
        
        3'd2: actual_selected_signal_unsync <= FSK_carrier_saw;

        3'd3: actual_selected_signal_unsync <= FSK_carrier_squ;

        endcase

    end
else 
    begin
        case(signal_selector)               // select the 3 hz waves 

        3'd0: actual_selected_signal_unsync <= sinwave_3carrier;

        3'd1: actual_selected_signal_unsync <= coswave_3carrier;
        
        3'd2: actual_selected_signal_unsync <= sawwave_3carrier;

        3'd3: actual_selected_signal_unsync <= squwave_3carrier;

        endcase
    end
end 


endmodule