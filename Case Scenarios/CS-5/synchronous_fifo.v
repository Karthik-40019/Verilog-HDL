module synchronous_fifo(
  input clk,rst_n,
  input wr_en,rd_en,
  input [7:0] data_in,
  output reg [7:0] data_out,
  output full, empty
);
  reg [7:0] mem [0:7];
  
  reg [2:0] write_ptr;
  reg [2:0] read_ptr;
  
  //Occupancy Counter: 0 to 8
  reg [3:0] count; 
  
  // FIFO Status flags
  assign full  = (count == 4'd8);
  assign empty = (count == 4'd0);
  
  always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
      write_ptr <= 3'd0;
      read_ptr  <= 3'd0;
      count     <= 4'd0;
      data_out  <= 8'd0;
    end
    
    else begin
      //Write Operation
      if(wr_en && !full) begin
        mem[write_ptr] <= data_in;
        
        if(write_ptr == 3'd7)
           write_ptr <= 3'd0;
        else 
          write_ptr <= write_ptr + 1'b1;
      end
      
      //Read Operation
      if(rd_en && !empty) begin
        data_out <= mem[read_ptr];
        
        if(read_ptr == 3'd7)
           read_ptr <= 3'd0;
        else 
          read_ptr <= read_ptr + 1'b1;
      end
      
      //Occupancy counter update
      case ({wr_en && !full,rd_en && !empty})
        2'b10: count <= count + 1'b1;
        2'b01: count <= count - 1'b1;
        default: count <= count;
      endcase
      
    end
  end
endmodule 
      
     
      
    
