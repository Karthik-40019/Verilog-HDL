`timescale 1ns/100ps
module event_counter_tb;
  reg clk;
  reg rst_n;
  reg event_in;
  reg [7:0] terminal_cnt;
  wire done;
  
  programmable_event_counter dut(clk,rst_n,event_in,terminal_cnt,done);
  
  always #5 clk=~clk;
  
  initial begin
    terminal_cnt=8'd5;
    clk=0; rst_n=0; event_in=0; #10;
    
    rst_n=1; 
    event_in=1; #10;
    event_in=1; #10;
    event_in=1; #10;
    event_in=0; #10;
    event_in=1; #10;
    event_in=0; #10;
    event_in=1; #10;
    
    $finish;
    
  end
endmodule


    
