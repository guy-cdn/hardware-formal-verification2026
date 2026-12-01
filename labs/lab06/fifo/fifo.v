// An 8-entry FIFO of 8-bit words. Besides wr_ptr, rd_ptr and count,
// it keeps a valid bit per entry: vld[i] is 1 when entry i holds an
// unread word. The environment drives push, pop and din.
//
// This FIFO has a bug. Find it with the asserts of fifo_prop_split.v
// and fifo_prop_free.v.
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
    if (push) begin
      mem[wr_ptr] <= din;  vld[wr_ptr] <= 1'b1;  wr_ptr <= wr_ptr + 3'd1;
    end
    if (pop) begin
      vld[rd_ptr] <= 1'b0;                       rd_ptr <= rd_ptr + 3'd1;
    end
    count <= count + push - pop;
  end

endmodule
