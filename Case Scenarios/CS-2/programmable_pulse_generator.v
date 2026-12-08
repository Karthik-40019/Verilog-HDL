module programmable_pulse_generator(
  input clk,
  input rst_n,
  input [7:0] program_period,
  output reg pulse_out
);
  reg [7:0] counter;
  
  always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        counter<=8'd0;
        pulse_out<=1'd0;
    end
    
    else begin
        pulse_out<=1'd0;
      
      if(counter==program_period-1'd1) begin
          counter<=8'd0;
          pulse_out<=1'd1;
      end
      
      else begin
          counter<=counter+1'd1;
      end
    end
  end
endmodule

      
