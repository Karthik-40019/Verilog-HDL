`timescale 1ns/100ps
module SIPO_tb;
  reg clk,rst_n,serial_in,serial_en;
  wire [7:0] parallel_out;
  
  SIPO_8_bit dut(clk,rst_n,serial_in,serial_en,parallel_out);
  always #5 clk=~clk;
  
  initial begin
    clk=0; rst_n=0; serial_in=0; serial_en=0; #10;
    rst_n=1;
    
    serial_en=1;
    
    serial_in=1; #10;
    serial_in=0; #10;
    serial_in=1; #10;
    
    serial_en=0; #10; //Retain the value
    
    serial_in=1; #10;
    $finish;
  end
endmodule


