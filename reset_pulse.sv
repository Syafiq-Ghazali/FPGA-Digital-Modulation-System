module reset_pulse
(
    input logic clk,
    output logic reset

);
logic  [ 3:0] reset_count = 4'd0; // 4 bit signal 


always @(posedge clk) begin
    if (reset_count < 4'd10) begin // if counter is less than 10 start
        reset_count <= reset_count + 4'd1; // reset_counter++ 
    end
end

assign reset = (reset_count >= 4'd10);  // stays 0 for first 10 clocks, then goes 1



endmodule
