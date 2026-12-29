    `timescale 1ns / 1ps
    //////////////////////////////////////////////////////////////////////////////////
    // Synchronous FIFO, 8-bit x 16 (parameterised; DEPTH must be a power of 2).
    //////////////////////////////////////////////////////////////////////////////////
    
    module fifo#(
    parameter int WIDTH = 8,
    parameter int DEPTH = 16
    )(
    input logic clk, rst_n, wr_en, rd_en,
    input logic  [WIDTH-1:0] din,
    output logic [WIDTH-1:0] dout,
    output logic full,
    output logic empty
        );  
     localparam int AW = $clog2(DEPTH); 
     logic [WIDTH-1:0]memory[DEPTH-1:0];
     logic [AW:0] wptr;
     logic [AW:0] rptr;
      // write logic
     always_ff@(posedge clk or negedge rst_n) begin
     if(!rst_n) begin 
          wptr<=0;
       end
     else if ( wr_en && !full) begin
          memory[wptr[AW-1:0]]<=din;
          wptr<=wptr+1;
       end
     end
     //read logic 
     always_ff@(posedge clk or negedge rst_n) begin
     if(!rst_n) begin 
         rptr<=0;
         dout<=0;
       end
     else if ( rd_en && !empty) begin
         dout<=memory[rptr[AW-1:0]];
         rptr<=rptr+1;
       end
     end
     // flags
     assign empty = ( wptr[AW:0]==rptr[AW:0] );
     assign full =(wptr[AW] != rptr[AW] && wptr [AW-1:0] == rptr[AW-1:0] );
     
    endmodule
