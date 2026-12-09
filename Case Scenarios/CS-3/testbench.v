`timescale 1ns/100ps
module PUDC_testbench;
  reg clk,rst_n,enable,load, direction;
  reg [7:0] load_value;
  wire [7:0] count;
  
  programmable_up_down_counter dut(clk,rst_n,enable,load,direction,load_value,count);
  
  always #5 clk=~clk;
  initial begin
    clk=0; rst_n=0; load_value=8'd10; load=1'd0; enable=1'd0; #10
    
    rst_n=1; load=1'd1; #10;
    
    load=1'd0;
    
    enable=1'd1; 
        direction=1'd1; #30;  //Count Up
        direction=1'd0; #30;  //Count Down
    enable=1'd0;  #20;        //Values remains same
    
    $finish;
  end
endmodule

    
    
