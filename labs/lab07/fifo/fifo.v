// The (fixed) FIFO of lab 6, with parameters: DEPTH entries of WIDTH
// bits each. DEPTH must be a power of 2, so that the pointers wrap
// around by themselves.
module fifo(clk, rst, push, pop, din, dout);

parameter  DEPTH = 8;
parameter  WIDTH = 8;
localparam PTRW  = $clog2(DEPTH);

input              clk, rst, push, pop;
input  [WIDTH-1:0] din;
output [WIDTH-1:0] dout;

reg [WIDTH-1:0] mem [0:DEPTH-1];  // the entries
reg [DEPTH-1:0] vld;              // vld[i]: entry i holds an unread word
reg [PTRW-1:0]  wr_ptr, rd_ptr;
reg [PTRW:0]    count;            // number of unread words, 0..DEPTH

assign dout = mem[rd_ptr];

always @(posedge clk)
  if (rst) begin
    wr_ptr <= 0; rd_ptr <= 0; count <= 0; vld <= 0;
  end
  else begin
    if (pop) begin
      vld[rd_ptr] <= 1'b0;                       rd_ptr <= rd_ptr + 1'b1;
    end
    if (push) begin
      mem[wr_ptr] <= din;  vld[wr_ptr] <= 1'b1;  wr_ptr <= wr_ptr + 1'b1;
    end
    count <= count + push - pop;
  end

endmodule
