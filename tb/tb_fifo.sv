    `timescale 1ns / 1ps
    
    module tb_fifo;
     localparam WIDTH=8;
     localparam DEPTH=16;
     
     logic             clk,rst_n,wr_en,rd_en;
     logic [WIDTH-1:0] din,dout;
     logic             full,empty;
     //instantiate the dut
     fifo #(.WIDTH(WIDTH), .DEPTH(DEPTH)) dut( .clk(clk), .rst_n(rst_n), .wr_en(wr_en),
            .rd_en(rd_en), .din(din), .dout(dout), .full(full), .empty(empty) );
     // 10 ns clock
      initial begin clk = 0; end
      always #5 clk = ~clk;
    
      // reset
      initial begin
        rst_n = 0; wr_en = 0; rd_en = 0; din = 0;
        repeat (2) @(negedge clk);
        rst_n = 1;
        #50 $finish;
      end
    
    endmodule
