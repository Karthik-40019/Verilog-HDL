
`timescale 1ns/100ps

module sync_fifo_tb;

    reg clk, rst_n;
    reg wr_en, rd_en;
    reg [7:0] data_in;

    wire [7:0] data_out;
    wire full, empty;

  synchronous_fifo dut (clk,rst_n, wr_en, rd_en, data_in, data_out, full, empty);

    // Clock generation
    always #5 clk = ~clk;

    initial begin

        // Initial conditions
        clk = 0;
        rst_n = 0;
        wr_en = 0;
        rd_en = 0;
        data_in = 8'd0;

        // Reset
        #12;
        rst_n = 1;

        // TEST 1: Multiple writes
        @(negedge clk);
        wr_en = 1;
        data_in = 8'd140;

        @(negedge clk);
        data_in = 8'd150;

        @(negedge clk);
        data_in = 8'd160;

        @(negedge clk);
        data_in = 8'd170;

        // Stop writing
        @(negedge clk);
        wr_en = 0;

        // TEST 2: Multiple reads
        rd_en = 1;

        repeat (4) @(negedge clk);

        rd_en = 0;

        // TEST 3: Simultaneous read and write
        @(negedge clk);
        wr_en = 1;
        rd_en = 1;
        data_in = 8'd180;

        @(negedge clk);
        data_in = 8'd190;

        @(negedge clk);
        wr_en = 0;
        rd_en = 0;

        // TEST 4: Fill FIFO
        repeat (8) begin
            @(negedge clk);
            wr_en = 1;
            data_in = data_in + 1'b1;
        end

        @(negedge clk);
        wr_en = 0;

        // TEST 5: Attempt write when full
        @(negedge clk);
        wr_en = 1;
        data_in = 8'd250;

        @(negedge clk);
        wr_en = 0;

        // TEST 6: Empty FIFO
        rd_en = 1;
        repeat (8) @(negedge clk);

        @(negedge clk);
        rd_en = 0;

        // TEST 7: Attempt read when empty
        @(negedge clk);
        rd_en = 1;

        @(negedge clk);
        rd_en = 0;

        #10;
        $finish;

    end

    // Monitor FIFO activity
    initial begin
        $monitor(
            "Time=%0t | WR=%b | RD=%b | DATA_IN=%d | DATA_OUT=%d | COUNT=%d | FULL=%b | EMPTY=%b",
            $time, wr_en, rd_en, data_in, data_out,
            dut.count, full, empty
        );
    end

endmodule
