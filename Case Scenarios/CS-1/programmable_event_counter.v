module programmable_event_counter(
  input clk,
  input rst_n,
  input event_in,
  input [7:0] terminal_cnt,
  output reg done
);
  reg [7:0] count;
  
  always @(posedge clk or negedge rst_n) begin 
    //This indicates active-low asynchronous reset.
    if(!rst_n) begin
      count<=1'd0;
      done<=1'd0;
    end
    
    else begin
      done<=1'b0;
      
      if(event_in) begin
        if(count==terminal_cnt-1'd1) begin
          count<=1'd0;
          done<=1'd1;
        end
        else begin
          count<=count+1;
        end
      end
    end
  end
endmodule

