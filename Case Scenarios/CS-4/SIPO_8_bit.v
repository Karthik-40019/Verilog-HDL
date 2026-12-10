module SIPO_8_bit(
  input clk,rst_n,serial_in,
  input serial_en,
  output reg [7:0] parallel_out
);
  always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
      parallel_out<=8'd0;
    end
    
    else begin
      if(serial_en) 
        parallel_out<={parallel_out[6:0],serial_in};
      else
        parallel_out<=parallel_out;
    end
  end
endmodule

