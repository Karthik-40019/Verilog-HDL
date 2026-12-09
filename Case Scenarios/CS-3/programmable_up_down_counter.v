module programmable_up_down_counter(
  input clk,rst_n,enable,load,direction,
  input [7:0] load_value,
  output reg [7:0] count
);
  always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
      count<=8'd0;
    end
    
    else begin
      if(load==1'd1) begin
        count<=load_value;
      end
      
      else if(enable) begin
        if(direction) 
          count<=count+1'd1;
        else
          count<=count-1'd1;
      end
    end
  end
endmodule
         

    
      
