`timescale 1ns / 1ps

module waveform_gen_tb;

  // Inputs
  reg clk = 0;
  reg reset = 0;
  reg en = 1;
  reg [31:0] phase_inc = 32'h045A1CAC;

  // Outputs
  wire [11:0] sin_out;
  wire [11:0] cos_out;
  wire [11:0] squ_out;
  wire [11:0] saw_out;

  // Internal capture flag

  // Clock generation: 100 MHz
  always #5 clk = ~clk;

  // DUT instantiation
  waveform_gen DUT (
    .clk(clk),
    .reset(reset),
    .en(en),
    .phase_inc(phase_inc),
    .sin_out(sin_out),
    .cos_out(cos_out),
    .squ_out(squ_out),
    .saw_out(saw_out)
  );

  // Output file handle

  // Stimulus
  initial begin
    #1000;  
    reset = 1;
    phase_inc = 32'h045A1CAC;
    #10000000
    phase_inc = 32'hCF850;

    #10000000
        $stop;

  end
endmodule
