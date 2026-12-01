// The FIFO of ../fifo, with the bug fixed: the pop block now comes
// before the push block, so on a full FIFO with push and pop in the
// same cycle, the push's write to vld comes last and wins.
// Used by setup_ex1.tcl (Example 1 checkers of ../fifo), setup_ex2.tcl
// (fifo_data_prop.v) and setup_ex3.tcl (fifo_tag_prop.v).
module fifo(clk, rst, push, pop, din, dout);

input        clk, rst, push, pop;
input  [7:0] din;
output [7:0] dout;

reg [7:0] mem [0:7];      // the 8 entries
reg [7:0] vld;            // vld[i]: entry i holds an unread word
reg [2:0] wr_ptr, rd_ptr;
reg [3:0] count;          // number of unread words, 0..8

assign dout = mem[rd_ptr];

always @(posedge clk)
  if (rst) begin
    wr_ptr <= 3'd0; rd_ptr <= 3'd0; count <= 4'd0; vld <= 8'd0;
  end
  else begin
    if (pop) begin
      vld[rd_ptr] <= 1'b0;                       rd_ptr <= rd_ptr + 3'd1;
    end
    if (push) begin
      mem[wr_ptr] <= din;  vld[wr_ptr] <= 1'b1;  wr_ptr <= wr_ptr + 3'd1;
    end
    count <= count + push - pop;
  end

endmodule
