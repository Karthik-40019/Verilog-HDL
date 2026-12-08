`timescale 1ns/100ps
module ppgen_tb;
  reg clk, rst_n;
  reg [7:0] program_period;
  wire pulse_out;
  
  programmable_pulse_generator dut(clk,rst_n,program_period,pulse_out);
  
  always #5 clk=~clk;
  initial begin
    clk=0; rst_n=0; 
    program_period=8'd4;
    #10;
    
    rst_n=1; #100;
    $finish;
    
  end
endmodule

