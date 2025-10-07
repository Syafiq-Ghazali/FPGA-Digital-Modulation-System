module bot_signal_mux_FSK
(
    input logic         clk,
    input logic [7:0]   signal_selector,


    input logic [11:0]  sinwave_3carrier,
    input logic [11:0]  coswave_3carrier,
    input logic [11:0]  squwave_3carrier,
    input logic [11:0]  sawwave_3carrier,


    output logic [11:0] actual_selected_signal_unsync
);


always_ff @(posedge clk)
begin
    case(signal_selector)

    3'd0: actual_selected_signal_unsync <= sinwave_3carrier;

    3'd1: actual_selected_signal_unsync <= coswave_3carrier;
    
    3'd2: actual_selected_signal_unsync <= sawwave_3carrier;

    3'd3: actual_selected_signal_unsync <= squwave_3carrier;

    endcase

end 


endmodule