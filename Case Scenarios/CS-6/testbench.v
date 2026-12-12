`timescale 1ns/100ps 

module water_tank_tb;
  reg clk, rst, low_level, high_level;
  wire pump;
  
  water_tank dut(clk, rst, low_level, high_level, pump);
  always #5 clk=~clk;
  
  initial begin
    clk=0; rst=0;
    low_level=0; high_level=0;
    
    #2 rst=1;
    #2 rst=0;
    
    #10;
    low_level=1; #10;
    low_level=0; #20;
    
    high_level=1; #10;
    high_level=0; #20;
    
    low_level=1; #10;
    low_level=0; #20;
    
    high_level=1; #10;
    high_level=0; #10;
    
    $finish;
  end
endmodule

    
  
  
  
